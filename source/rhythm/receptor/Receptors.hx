package rhythm.receptor;

class Receptors extends FlxSpriteGroup
{
    public var receptors:Array<ReceptorSprite> = [];

    public function new(laneCount:Int)
    {
        super();

        for(i in 0...laneCount){
            var receptor = new ReceptorSprite(i);
            receptors.push(receptor);
            add(receptor);
        }

        CtUtil.centerGroup(X, cast receptors, 30);
    }
}