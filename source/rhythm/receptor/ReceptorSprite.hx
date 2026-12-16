package rhythm.receptor;

class ReceptorSprite extends CtSprite
{
    public var lane:Int;
    
    public function new(lane:Int):Void{
        super(0, 50);

        createColorBlock(60, 60, FlxColor.TRANSPARENT);

        FlxSpriteUtil.drawCircle(this, -1, -1, -1, FlxColor.GRAY.getDarkened(.7));
        FlxSpriteUtil.drawCircle(this, -1, -1, 25, FlxColor.WHITE);
        
        this.lane = lane;
    }
}