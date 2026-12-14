package rhythm.receptorbg;

class ReceptorBg extends FlxSpriteGroup
{
    var mainColor:FlxColor;

    public var bg:CtSprite;
    
    public function new(xPos:Float, width:Float, color:FlxColor):Void{
        super();

        bg = new CtSprite().createColorBlock(Std.int(width), FlxG.height, color);
        bg.x = xPos - width / 2;
        add(bg);

        for(i in 0...350){
            var ball = new ReceptorBall(bg, i % 2 == 0 ? LEFT : RIGHT, UP, color);
            add(ball);
        }
    }
}