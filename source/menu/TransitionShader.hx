package menu;

class TransitionShader extends FlxShader
{
    @:glFragmentSource('
        #pragma header

        uniform float uAmount;

        float rand(vec2 co)
        {
            return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
        }

        void main()
        {
            vec2 uv = openfl_TextureCoordv;
            vec4 color = flixel_texture2D(bitmap, uv);

            vec2 pixelCoord = floor(uv * openfl_TextureSize);
            float randomValue = rand(pixelCoord);

            if (randomValue < uAmount)
            {
                gl_FragColor = vec4(1.0, 1.0, 1.0, 1.0);
            }
            else
            {
                gl_FragColor = color;
            }
        }
    ')
    
    public function new()
    {
        super();
        this.uAmount.value = [1.0];
    }
}