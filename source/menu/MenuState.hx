package menu;

class MenuState extends FlxState
{
    var menuManager:CtMenuManager;

    var texts:Array<CtText> = [];

    var logo:CtSprite;
    var bgDark:CtSprite;
    var bgNotch:FlxBackdrop;

    var transition:Transition;

    var mainCamera:CtCamera;
    var topCamera:CtCamera;

    override function create():Void{
        super.create();

        bgColor = FlxColor.WHITE;

        mainCamera = new CtCamera();
        mainCamera.bgColor = FlxColor.TRANSPARENT;
        FlxG.cameras.add(mainCamera, true);

        topCamera = new CtCamera();
        topCamera.bgColor = FlxColor.TRANSPARENT;
        FlxG.cameras.add(topCamera, false);

        logo = new CtSprite().createFromImage("assets/menu/logo.png");
        logo.antialiasing = false;
        logo.screenCenter(Y);
        logo.x = FlxG.width - logo.width - 200;
        add(logo);

        bgDark = new CtSprite().createColorBlock(400, FlxG.height, FlxColor.BLACK);
        bgDark.alpha = .3;
        add(bgDark);

        bgNotch = new FlxBackdrop("assets/menu/notch.png", Y);
        bgNotch.x = bgDark.x + bgDark.width;
        bgNotch.velocity.y = 30;
        bgNotch.alpha = .3;
        add(bgNotch);
        
        initMenu();

        transition = new Transition();
        transition.camera = topCamera;
        add(transition);

	    transition.tranOut(1, function():Void{
            addMainMenu();
        });
    }

    override function update(elapsed:Float):Void{
        super.update(elapsed);

        menuManager.update();
    }

    function initMenu():Void{
        menuManager = new CtMenuManager();

        var cursor = new CtSprite().createColorBlock(20, 20, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawCircle(cursor, -1, -1, -1, FlxColor.BLACK);
        add(cursor);

        menuManager.addCursor(cursor, 20, true, true);
    }

    function addMainMenu():Void{
        clearTexts();

        var menuOptions:Array<Array<CtMenuOption>> = [];

        menuOptions.push([{sprite: addText("start", 1), cursorDirection: LEFT, clickFunction: function(f):Void{
            addSongsMenu();    
        }}]);

        menuOptions.push([{sprite: addText("quit", 2), cursorDirection: LEFT, clickFunction: function(f):Void{
            Sys.exit(1);
        }}]);

        menuManager.setMenuOptions(menuOptions);
        menuManager.enable();
    }

    function addSongsMenu():Void{
        clearTexts();

        var menuOptions:Array<Array<CtMenuOption>> = [];

        menuOptions.push([{sprite: addText("back", 1), cursorDirection: LEFT, clickFunction: function(f):Void{
            addMainMenu();
        }}]);

        var i:Int = 2;

        for(song in ["test", "antonymph", "stresspicomix"]){
            menuOptions.push([{sprite: addText(song, i), cursorDirection: LEFT, clickFunction: function(f):Void{
                menuManager.disable();

                transition.tranIn(1, function():Void{
                    FlxG.switchState(()->new PlayState(song));
                });
            }}]);

            i++;
        }

        menuManager.setMenuOptions(menuOptions);
        menuManager.enable();
    }

    function clearTexts():Void{
        for(text in texts){
            text.destroy();
        }

        texts = [];
    }

    function addText(text:String, i):CtText
    {
        var text = new CtText(60, i * 80, text);
        text.setFormat(Constants.font, 30, FlxColor.BLACK);
        add(text);

        texts.push(text);
        return text;
    }
}