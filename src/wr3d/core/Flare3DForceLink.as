package wr3d.core
{
   import flare.core.Particles3D;
   import flare.materials.Material3D;
   import flare.materials.NullMaterial;
   import flare.materials.QuadMaterial;
   import flare.materials.Shader3D;
   import flare.materials.filters.AlphaMaskFilter;
   import flare.materials.filters.ColorFilter;
   import flare.materials.filters.ColorMatrixFilter;
   import flare.materials.filters.ColorTransformFilter;
   import flare.materials.filters.CubeMapFilter;
   import flare.materials.filters.EnvironmentMapFilter;
   import flare.materials.filters.FlipNormalsFilter;
   import flare.materials.filters.FogFilter;
   import flare.materials.filters.LightFilter;
   import flare.materials.filters.LightMapFilter;
   import flare.materials.filters.NormalMapFilter;
   import flare.materials.filters.PlanarMapFilter;
   import flare.materials.filters.ReflectionMapFilter;
   import flare.materials.filters.SelfColorFilter;
   import flare.materials.filters.SkinTransformFilter;
   import flare.materials.filters.SpecularFilter;
   import flare.materials.filters.SpecularMapFilter;
   import flare.materials.filters.TextureMapFilter;
   import flare.materials.filters.TransformFilter;
   import flare.materials.filters.VertexColorFilter;
   import flare.modifiers.Modifier;
   import flare.modifiers.SkinModifier;

   /**
    * Forces mxmlc to link all Flare3D classes that ZF3DLoader instantiates
    * dynamically via getDefinitionByName() when loading .zf3d models.
    */
   public class Flare3DForceLink
   {
      public static const CLASSES:Array = [
         Particles3D,
         Material3D,
         NullMaterial,
         QuadMaterial,
         Shader3D,
         AlphaMaskFilter,
         ColorFilter,
         ColorMatrixFilter,
         ColorTransformFilter,
         CubeMapFilter,
         EnvironmentMapFilter,
         FlipNormalsFilter,
         FogFilter,
         LightFilter,
         LightMapFilter,
         NormalMapFilter,
         PlanarMapFilter,
         ReflectionMapFilter,
         SelfColorFilter,
         SkinTransformFilter,
         SpecularFilter,
         SpecularMapFilter,
         TextureMapFilter,
         TransformFilter,
         VertexColorFilter,
         Modifier,
         SkinModifier
      ];
   }
}
