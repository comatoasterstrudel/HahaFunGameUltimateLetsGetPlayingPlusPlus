package rhythm.results;

import flixel.util.FlxSignal;

class ResultsPage extends FlxSpriteGroup
{
    var bg:CtSprite;
    var song:Song;

    var percent:CtText;
    var scoreT:CtText;
    var ratingLeft:CtText;
    var ratingRight:CtText;

    var texts:Array<CtText>;

    var finishText:CtText;

    var menuManager:CtMenuManager;

    var cursor:CtSprite;

    public var finishSignal = new FlxSignal();

    public function new(bg:CtSprite, song:Song):Void{
        super();

        this.bg = bg;
        this.song = song;

        percent = new CtText();
        percent.setFormat(Constants.font, 50, FlxColor.BLACK);
        add(percent);

        scoreT = new CtText();
        scoreT.setFormat(Constants.font, 30, FlxColor.BLACK);
        add(scoreT);

        ratingLeft = new CtText();
        ratingLeft.setFormat(Constants.font, 30, FlxColor.BLACK, LEFT);
        add(ratingLeft);

        ratingRight = new CtText();
        ratingRight.setFormat(Constants.font, 30, FlxColor.BLACK, RIGHT);
        add(ratingRight);

        texts = [percent, scoreT, ratingLeft, ratingRight];

        for(text in texts){
            text.lerpManager.lerpAlpha = true;
            text.lerpManager.targetAlpha = 0;
            text.lerpManager.lerpSpeed = 5;
            text.alpha = 0;
        }

        finishText = new CtText(0,0,"Finish");
        finishText.setFormat(Constants.font, 20, FlxColor.GRAY);
        finishText.visible = false;
        add(finishText);

        menuManager = new CtMenuManager();
        
        cursor = new CtSprite().createColorBlock(20, 20, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawCircle(cursor, -1, -1, -1, FlxColor.BLACK);
        cursor.visible = false;
        add(cursor);

        menuManager.addCursor(cursor, 20, true, true);

        kill();
    }

    override function update(elapsed:Float):Void{
        super.update(elapsed);

        menuManager.update();
    }

    public function updateResults(score:Int, ratingCount:Map<Rating, Int>):Void{
        var percentage = Std.int((score / song.chart.maxScore) * 100);

        percent.text = '${percentage}%';
        CtUtil.centerSpriteOnSprite(percent, bg, true, true);
        percent.y -= 200;

        scoreT.text = 'Score: ' + score;
        CtUtil.centerSpriteOnSprite(scoreT, bg, true, false);
        scoreT.y = percent.y + percent.height + 30;

        ratingLeft.text = "";

        for(rating => ratingData in Constants.ratings){
            ratingLeft.text += ratingData.text + "\n";
            ratingRight.text += '${ratingCount.get(rating)}\n';
        }

        ratingLeft.x = bg.x;
        ratingRight.x = bg.x + bg.width - ratingRight.width;

        ratingLeft.y = scoreT.y + scoreT.height + 30;
        ratingRight.y = scoreT.y + scoreT.height + 30;
    }
    
    public function open():Void{
        revive();
        
        for(text in texts){
            text.lerpManager.targetAlpha = 1;
        }

        new FlxTimer().start(2, function(f):Void{
            CtUtil.centerSpriteOnSprite(finishText, bg, true, false);
            finishText.y = 40;
            finishText.visible = true;

            menuManager.setMenuOptions([[{sprite: finishText, cursorDirection: LEFT, clickFunction: function(f):Void{
                cursor.visible = false;
                finishText.visible = false;

                menuManager.disable();
                finishSignal.dispatch();
            }}]]);
            cursor.visible = true;

            menuManager.enable();
        });
    }
}