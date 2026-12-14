package menu;

class Transition extends CtSprite
{
    var tran:TransitionShader;

    var transitionTween:FlxTween;

    public function new():Void{
        super();

        createColorBlock(FlxG.width, FlxG.height, FlxColor.TRANSPARENT);
        tran = new TransitionShader();
        shader = tran;
    }

    public function tranIn(time:Float, onComplete:Void->Void):Void{
        if(transitionTween != null){
            transitionTween.cancel();
        }

        transitionTween = FlxTween.num(0, 1, time, {ease: FlxEase.quartOut, onComplete: function(f):Void{
            onComplete();
        }}, function(val:Float)
        {
            tran.uAmount.value = [val];
        });
    }

    public function tranOut(time:Float, onComplete:Void->Void):Void{
        if(transitionTween != null){
            transitionTween.cancel();
        }

        transitionTween = FlxTween.num(1, 0, time, {ease: FlxEase.quartOut, onComplete: function(f):Void{
            onComplete();
        }}, function(val:Float)
        {
            tran.uAmount.value = [val];
        });
    }
}