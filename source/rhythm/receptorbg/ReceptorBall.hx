package rhythm.receptorbg;

class ReceptorBall extends CtSprite
{
    var bg:CtSprite;
    var side:FlxDirectionFlags;
    var scroll:FlxDirectionFlags;

    public function new(bg:CtSprite, side:FlxDirectionFlags, scroll:FlxDirectionFlags, color:FlxColor){
        super();

        this.bg = bg;
        this.side = side;
        this.scroll = scroll;

        createColorBlock(50, 50, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawCircle(this, -1, -1, -1, color);

        makeBall();

        y = FlxG.random.float(0 - 20, FlxG.height - height + 20);
    }

    override function update(elapsed:Float):Void{
        super.update(elapsed);

        if(!isOnScreen()) makeBall();
    }

    function makeBall():Void{
        var size = FlxG.random.float(.5, 1.5);
        scale.set(size, size);

        updateHitbox();

        switch(side){
            case LEFT:
                setPosition(bg.x + bg.width - width / 1.5, scroll == UP ? FlxG.height : -height);
                x += FlxG.random.float(-160, 50);
            case RIGHT:
                setPosition(bg.x - width / 1.5, scroll == UP ? FlxG.height : -height);
                x += FlxG.random.float(-50, 160);
            default: //
        }

        var veloc:Float = FlxG.random.float(10, 80);

        velocity.y = scroll == UP ? -veloc : veloc;
    }
}