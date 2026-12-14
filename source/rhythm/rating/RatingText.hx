package rhythm.rating;

class RatingText extends FlxSpriteGroup
{
    public var bg:CtSprite;
    public var text:CtText;

    var timer:Float = 0;

    public function new(){
        super();

        bg = new CtSprite().createColorBlock(50, 50, FlxColor.BLACK);
        add(bg);

        text = new CtText();
        text.setFormat(Constants.font, 50, FlxColor.WHITE);
        text.lerpManager.lerpScaleX = true;
        text.lerpManager.lerpScaleY = true;
        text.lerpManager.targetScale.set(1,1);
        text.antialiasing = false;
        add(text);

        kill();
    }

    override function update(elapsed:Float):Void{
        super.update(elapsed);

        timer -= elapsed;
        if(timer <= 0){
            timer = 0;
            kill();
        } else {
            text.alpha = (timer / Constants.ratingTime);
            bg.alpha = (timer / Constants.ratingTime) * .7;
        }
    }

    override function draw():Void{
        text.updateHitbox();

        text.screenCenter();
        text.y += 200;
        
        bg.setGraphicSize(text.width + 10, (text.height / 2) + 10);
        
        CtUtil.centerSpriteOnSprite(bg, text, true, true);
        bg.y += text.height / 3;

        super.draw();
    }

    public function doAnim(text:String):Void{
        revive();
        timer = Constants.ratingTime;

        this.text.text = text;

        this.text.scale.set(1.3, 1.3);
    }  
}