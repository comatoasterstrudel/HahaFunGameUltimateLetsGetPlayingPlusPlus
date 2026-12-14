package rhythm.receptor;

class ReceptorSprite extends CtSprite
{
    public function new(lane:Int):Void{
        super(0, 50);

        createColorBlock(30, 30, FlxColor.GRAY);
    }
}