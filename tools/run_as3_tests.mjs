#!/usr/bin/env node
/**
 * Lightweight ActionScript 3 unit test runner for TDD (Red-Green-Refactor).
 * Transpiles pure AS3 classes and test suites to ESM/JS in-memory and runs them in Node.js.
 *
 * Usage:
 *   node tools/run_as3_tests.mjs tests/LimbDamageServiceTest.as
 */
import fs from 'fs';
import path from 'path';
import vm from 'vm';
import { fileURLToPath } from 'url';

function transpileAS3(source) {
  let code = source;
  // Strip package { ... } wrapper
  code = code.replace(/^\s*package(?:\s+[\w.]+)?\s*\{/m, '');
  const lastBrace = code.lastIndexOf('}');
  if (lastBrace !== -1) {
    code = code.slice(0, lastBrace);
  }
  // Remove import lines
  code = code.replace(/^\s*import\s+[\w.*]+;\s*$/gm, '');
  // Convert `public class Foo implements Bar` -> `class Foo`
  code = code.replace(/\b(?:public|internal)\s+(?:dynamic\s+|final\s+)?class\s+(\w+)(?:\s+extends\s+\w+)?(?:\s+implements\s+[\w,\s]+)?/g, 'class $1');
  // Convert `public static const NAME:Type = val;` -> `static NAME = val;`
  code = code.replace(/\b(?:public|private|protected|internal)\s+static\s+(?:const|var)\s+(\w+)\s*(?::\s*[\w.<>*]+)?/g, 'static $1');
  // Convert `public static function name(...):Ret` -> `static name(...)`
  code = code.replace(/\b(?:public|private|protected|internal)\s+static\s+function\s+(\w+)\s*\(([^)]*)\)\s*(?::\s*[\w.<>*]+)?/g, (_, name, params) => {
    return `static ${name}(${stripParamTypes(params)})`;
  });
  // Convert constructor `public function ClassName(...)` -> `constructor(...)`
  const classMatch = code.match(/\bclass\s+(\w+)/);
  const className = classMatch ? classMatch[1] : null;
  if (className) {
    const ctorRe = new RegExp(`\\b(?:public|private|protected|internal)\\s+function\\s+${className}\\s*\\(([^)]*)\\)`, 'g');
    code = code.replace(ctorRe, (_, params) => `constructor(${stripParamTypes(params)})`);
  }
  // Convert instance methods `public function foo(...):Ret` -> `foo(...)`
  code = code.replace(/\b(?:override\s+)?(?:public|private|protected|internal)\s+function\s+(\w+)\s*\(([^)]*)\)\s*(?::\s*[\w.<>*]+)?/g, (_, name, params) => {
    return `${name}(${stripParamTypes(params)})`;
  });
  // Convert anonymous `function(a:Type):Ret` -> `function(a)`
  code = code.replace(/\bfunction\s*\(([^)]*)\)\s*(?::\s*[\w.<>*]+)?/g, (_, params) => {
    return `function(${stripParamTypes(params)})`;
  });
  // Convert instance fields `private var _host:Object;` -> `_host;`
  code = code.replace(/^\s*(?:public|private|protected|internal)\s+(?:var|const)\s+(\w+)\s*(?::\s*[\w.<>*]+)?/gm, '   $1');
  // Convert local `var x:Type`, `const x:Type`, and `catch (e:Error)`
  code = code.replace(/\b(var|const)\s+(\w+)\s*:\s*[\w.<>*]+/g, '$1 $2');
  code = code.replace(/\bcatch\s*\(\s*(\w+)\s*:\s*[\w.<>*]+\s*\)/g, 'catch ($1)');
  // Convert AS3 `int(expr)` cast to `Math.trunc(expr)` and strip `as TypeName` casts
  code = code.replace(/\bint\s*\(/g, 'Math.trunc(');
  code = code.replace(/\s+as\s+[A-Z]\w*/g, '');
  // Auto-qualify static constants referenced bare inside the same class (AS3 implicit class scope)
  if (className) {
    const staticConsts = [...code.matchAll(/\bstatic\s+(\w+)\s*=/g)].map((m) => m[1]);
    for (const sc of staticConsts) {
      const re = new RegExp(`(?<!static\\s)(?<![.\\w])${sc}\\b(?!\\s*=)`, 'g');
      code = code.replace(re, `${className}.${sc}`);
    }
  }
  return { code, className };
}

function stripParamTypes(params) {
  if (!params.trim()) return '';
  return params
    .split(',')
    .map((p) => p.replace(/(\w+)\s*:\s*[\w.<>*]+/, '$1').trim())
    .join(', ');
}

const args = process.argv.slice(2);
if (args.length === 0) {
  console.error('Usage: node tools/run_as3_tests.mjs <test-file.as> [...]');
  process.exit(2);
}

const repoDir = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const srcDir = path.join(repoDir, 'src');

const sandbox = {
  console,
  Math,
  Array,
  Object,
  Number,
  String,
  Boolean,
  Error,
  isNaN,
  parseInt,
  parseFloat,
  SharedObject: { getLocal: () => null },
  trace: (...a) => console.log('[trace]', ...a),
};
vm.createContext(sandbox);

const loadedFiles = new Set();

// Helper to load an AS3 source file into the VM sandbox
function loadAS3(filePath) {
  const full = path.isAbsolute(filePath) ? filePath : path.join(repoDir, filePath);
  if (loadedFiles.has(full)) {
    return null;
  }
  if (!fs.existsSync(full)) {
    throw new Error(`Missing AS3 file: ${full}`);
  }
  const src = fs.readFileSync(full, 'utf8');
  const { code, className } = transpileAS3(src);
  vm.runInContext(`${code}\n${className ? `globalThis.${className} = ${className};` : ''}`, sandbox, {
    filename: full,
  });
  loadedFiles.add(full);
  return className;
}

// Auto-load any `// @require src/...` directives from test files
let passed = 0;
let failed = 0;

for (const testArg of args) {
  const testPath = path.isAbsolute(testArg) ? testArg : path.join(repoDir, testArg);
  const raw = fs.readFileSync(testPath, 'utf8');
  const requires = [...raw.matchAll(/^\s*\/\/\s*@require\s+(.+)$/gm)].map((m) => m[1].trim());
  for (const req of requires) {
    try {
      loadAS3(req);
    } catch (e) {
      console.error(`FAIL [load ${req}]: ${e.message}`);
      failed++;
      process.exit(1);
    }
  }
  const testClassName = loadAS3(testPath);
  const TestClass = sandbox[testClassName];
  const instance = new TestClass();
  const proto = Object.getPrototypeOf(instance);
  const methods = Object.getOwnPropertyNames(proto).filter((m) => m.startsWith('test'));

  console.log(`\nRunning ${testClassName} (${methods.length} tests):`);
  for (const m of methods) {
    try {
      instance[m]();
      console.log(`  PASS  ${m}`);
      passed++;
    } catch (err) {
      console.error(`  FAIL  ${m}: ${err.message}`);
      failed++;
    }
  }
}

console.log(`\nSummary: ${passed} passed, ${failed} failed`);
process.exit(failed > 0 ? 1 : 0);
