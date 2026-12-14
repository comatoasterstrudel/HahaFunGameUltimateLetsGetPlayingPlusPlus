package;

class InitState extends FlxState
{
    override function create(){
        super.create();

        // init controls
        CtControls.registerControl({id: "lane0", inputKey: [FlxKey.A, FlxKey.LEFT]});
        CtControls.registerControl({id: "lane1", inputKey: [FlxKey.S, FlxKey.DOWN]});
        CtControls.registerControl({id: "lane2", inputKey: [FlxKey.K, FlxKey.UP]});
        CtControls.registerControl({id: "lane3", inputKey: [FlxKey.L, FlxKey.RIGHT]});
        CtControls.registerControl({id: "accept", inputKey: [FlxKey.ENTER, FlxKey.SPACE]});

        // switch to playstate, heh.
        FlxG.switchState(()->new PlayState("antonymph"));
    }
}