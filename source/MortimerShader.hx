package;

import flixel.system.FlxAssets.FlxShader;

class MortimerShader extends FlxShader
{
	@:glFragmentSource('
		#pragma header

        uniform float grayness;

        void main()
        {
            vec2 uv = openfl_TextureCoordv;

            vec4 color = flixel_texture2D(bitmap, uv);
            vec3 greyScale = vec3(dot(color.rgb, vec3(.5)));
            gl_FragColor = vec4((color.rgb*abs(1.-grayness))+(greyScale*grayness), color.a);
        }
    ')

	public function new()
	{
		super();
        grayness.value = [0.0];
	}

    public function setGrayness(daGrayness:Float)
    {
        grayness.value = [daGrayness];
    }
}