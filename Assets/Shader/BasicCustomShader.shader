Shader "Unlit/CustomShaderTests"
{
    // The properties block of the Unity shader
    Properties
    {
        _AFloat("AFloat", Float) = 1.0
        _AColor("AColor", Color) = (1.0, 1.0, 1.0, 1.0)
        _AColor("AVector", Vector) = (1.0, 1.0, 1.0)
    }

    // The SubShader block containing the Shader code.
    SubShader
    {
        // Tags define when and under which conditions a SubShader block or a pass is executed.
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent" "RenderPipeline" = "UniversalPipeline" }

        Pass
        {
            Blend SrcAlpha OneMinusSrcAlpha
            BlendOp Add
            ZWrite On  
			ZTest LEqual
            Cull Back

            // The HLSL code block. Unity SRP uses the HLSL language.
            HLSLPROGRAM
            // Names of the vertex and fragment shader functions
            #pragma vertex vert 
            #pragma fragment frag

            // The Core.hlsl file contains frequently used HLSL macros and functions
            // Also contains references to other HLSL files (Common.hlsl, SpaceTransforms.hlsl)
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            

            // Input struct to the vertex shader
            struct Attributes
            {
                // The positionOS variable contains the vertex positions in object
                // space.
                float4 positionOS   : POSITION;
                float3 normalOS   : NORMAL;
                float4 uv  : TEXCOORD0;
            };

            // Input struct to the fragment shader
            struct Varyings
            {
                float4 positionHCS  : SV_POSITION;
                float3 positionWS   : TEXCOORD0;
                float3 normalWS   : NORMAL;
                float4 uv  : TEXCOORD1;
            };

            // Declaration of the properties of the shader defined above
            float _AFloat;
            float4 _AColor;
            float3 _AVector;

            // The vertex shader definition
            // The return type must match the input type of the struct of the fragment shader
            Varyings vert(Attributes IN)
            {
                Varyings OUT;
                // The TransformObjectToHClip function transforms vertex positions
                // from object space to homogenous clip space.
                OUT.positionHCS = TransformObjectToHClip(IN.positionOS.xyz);

                OUT.positionWS = TransformObjectToWorld(IN.positionOS);

                OUT.uv = IN.uv;
                
                return OUT;
            }

            // The fragment shader definition
            half4 frag(Varyings IN) : SV_Target
            {
                
                
                return IN.uv;
            }
            ENDHLSL
        }
    }
}
