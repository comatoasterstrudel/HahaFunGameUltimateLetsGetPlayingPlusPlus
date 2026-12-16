package rhythm.receptor;

class ReceptorGlow extends CtSprite{
    public function new(receptor:ReceptorSprite):Void{
        super(receptor.x, 0);

        createColorBlock(Std.int(receptor.width), FlxG.height, FlxColor.RED);
        alpha = 0;
        lerpManager.lerpAlpha = true;
        lerpManager.lerpSpeed = 10;
    }

    public function glow():Void{
        alpha = .4;
    }
}