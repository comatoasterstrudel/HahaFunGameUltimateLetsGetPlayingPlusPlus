package;



class InitState extends FlxState
{
    override function create(){
        super.create();

        openfl.ui.Mouse.hide();
        FlxG.mouse.visible = false;
        
        initControls();

        // switch to playstate, heh.
        FlxG.switchState(()->new MenuState());
    }

    function initControls():Void{
        //gameplay
        CtControls.registerControl({id: "lane0", inputKey: [FlxKey.A, FlxKey.LEFT], inputPad: [DPAD_LEFT, X]});
        CtControls.registerControl({id: "lane1", inputKey: [FlxKey.S, FlxKey.DOWN], inputPad: [DPAD_DOWN, A]});
        CtControls.registerControl({id: "lane2", inputKey: [FlxKey.K, FlxKey.UP], inputPad: [DPAD_UP, Y]});
        CtControls.registerControl({id: "lane3", inputKey: [FlxKey.L, FlxKey.RIGHT], inputPad: [DPAD_RIGHT, B]});

        //menu
        CtControls.registerControl({id: "accept", inputKey: [FlxKey.ENTER, FlxKey.SPACE], inputPad: [A]});
        CtControls.registerControl({id: "back", inputKey: [FlxKey.ESCAPE, FlxKey.BACKSPACE], inputPad: [B]});
        CtControls.registerControl({id: "left", inputKey: [FlxKey.LEFT, FlxKey.A], inputPad: [DPAD_LEFT, LEFT_STICK_DIGITAL_LEFT]});
        CtControls.registerControl({id: "down", inputKey: [FlxKey.DOWN, FlxKey.S], inputPad: [DPAD_DOWN, LEFT_STICK_DIGITAL_DOWN]});
        CtControls.registerControl({id: "up", inputKey: [FlxKey.UP, FlxKey.W], inputPad: [DPAD_UP, LEFT_STICK_DIGITAL_UP]});
        CtControls.registerControl({id: "right", inputKey: [FlxKey.RIGHT, FlxKey.D], inputPad: [DPAD_RIGHT, LEFT_STICK_DIGITAL_RIGHT]});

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