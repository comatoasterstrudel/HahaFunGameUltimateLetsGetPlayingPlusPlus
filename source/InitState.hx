package;



class InitState extends FlxState
{
    override function create(){
        super.create();

        openfl.ui.Mouse.hide();
        FlxG.mouse.visible = false;
        
        FlxG.autoPause = false;

        initControls();

        // switch to playstate, heh.
        FlxG.switchState(()->new MenuState());
    }

    function initControls():Void{
        //gameplay
        CtControls.registerControl({id: "lane0", inputKey: [FlxKey.A, FlxKey.LEFT]});
        CtControls.registerControl({id: "lane1", inputKey: [FlxKey.S, FlxKey.DOWN]});
        CtControls.registerControl({id: "lane2", inputKey: [FlxKey.K, FlxKey.UP]});
        CtControls.registerControl({id: "lane3", inputKey: [FlxKey.L, FlxKey.RIGHT]});

        //menu
        CtControls.registerControl({id: "accept", inputKey: [FlxKey.ENTER, FlxKey.SPACE]});
        CtControls.registerControl({id: "back", inputKey: [FlxKey.ESCAPE, FlxKey.BACKSPACE]});
        CtControls.registerControl({id: "left", inputKey: [FlxKey.LEFT, FlxKey.A]});
        CtControls.registerControl({id: "down", inputKey: [FlxKey.DOWN, FlxKey.S]});
        CtControls.registerControl({id: "up", inputKey: [FlxKey.UP, FlxKey.W]});
        CtControls.registerControl({id: "right", inputKey: [FlxKey.RIGHT, FlxKey.D]});

        //menu manager
        CtMenuManager.setDefaultControls(
            CtControls.getInputFunction("right", JUSTPRESSED),
            CtControls.getInputFunction("left", JUSTPRESSED),
            CtControls.getInputFunction("accept", JUSTPRESSED),
            CtControls.getInputFunction("back", JUSTPRESSED),
            CtControls.getInputFunction("down", JUSTPRESSED),
            CtControls.getInputFunction("up", JUSTPRESSED)
        );
    }
}