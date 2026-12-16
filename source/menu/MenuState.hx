package menu;

class MenuState extends FlxState
{
    var menuManager:CtMenuManager;

    var texts:Array<CtText> = [];

    var logo:CtSprite;
    var bg:ReceptorBg;

    var songtext:CtText;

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

        logo = new CtSprite().createFromImage("assets/menu/logo.png", .4);
        logo.antialiasing = false;
        logo.screenCenter(Y);
        logo.x = FlxG.width - logo.width - 120;
        logo.lerpManager.lerpAlpha = true;
        logo.lerpManager.targetAlpha = 1;
        logo.lerpManager.lerpSpeed = 11;
        add(logo);

        songtext = new CtText();
        songtext.setFormat(Constants.font, 25, FlxColor.BLACK, CENTER);
        songtext.fieldWidth = 550;
        add(songtext);

        bg = new ReceptorBg(0, 950, FlxColor.GRAY.getLightened(.5));
        add(bg);
        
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
        logo.lerpManager.targetAlpha = 1;
        
        clearTexts();

        var menuOptions:Array<Array<CtMenuOption>> = [];

        menuOptions.push([{sprite: addText("Start", 1), cursorDirection: LEFT, clickFunction: function(f):Void{
            addSongsMenu();    
        }}]);

        #if windows
        menuOptions.push([{sprite: addText("Quit", 2), cursorDirection: LEFT, clickFunction: function(f):Void{
            Sys.exit(1);
        }}]);
        #end

        menuManager.setMenuOptions(menuOptions);
        menuManager.enable();
    }

    function addSongsMenu():Void{
        logo.lerpManager.targetAlpha = 0;

        clearTexts();

        var menuOptions:Array<Array<CtMenuOption>> = [];

        menuOptions.push([{sprite: addText("Back", 1), cursorDirection: LEFT, hoverFunction: function(f):Void{
            songtext.text = "";
        }, clickFunction: function(f):Void{
            addMainMenu();
        }}]);

        var i:Int = 2;

        var list = new SongList().songs;

        for(song in list){
            var songData = new Song(song);

            menuOptions.push([{sprite: addText(songData.info.name, i), cursorDirection: LEFT, hoverFunction: function(f):Void{
                songtext.text = '${songData.info.name}\nFrom: ${songData.info.from}\n\nComposed by: ${songData.info.composer}\n\nCharted by: ${songData.info.charter}';
                CtUtil.centerSpriteOnSprite(songtext, logo, true, true);
            }, clickFunction: function(f):Void{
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
        while(text.width > 350){
            text.scale.x -= 0.001;
            text.updateHitbox();
        }
        text.x = bg.bg.x + (bg.bg.width / 2 + ((bg.bg.width / 2) / 2)) - text.width / 2;
        add(text);

        texts.push(text);
        return text;
    }
}