package rhythm.ready;

class ReadyScreen extends FlxSpriteGroup
{
    var cover:CtSprite;
    var text:CtText;

    var onReady:Void->Void;

    public function new(onReady:Void->Void){
        super();

        this.onReady = onReady;

        cover = new CtSprite().createColorBlock(FlxG.width, FlxG.height, FlxColor.BLACK);
        cover.alpha = .2;
        cover.screenCenter();
        add(cover);

        text = new CtText(0,0,"press enter to start!!");
        text.setFormat(Constants.font, 60, FlxColor.WHITE);
        text.screenCenter();
        text.antialiasing = false;
        add(text);
    }

    override function update(elapsed:Float):Void{
        super.update(elapsed);

        if(CtControls.checkInput("accept", JUSTPRESSED)){
            removeReady();
        }
    }

    function removeReady():Void{
        onReady();
        destroy();
    }
}