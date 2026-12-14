package rhythm.sparkle;

class Sparkle extends FlxSpriteGroup
{
    var balls:Array<CtSprite> = [];

    public function new():Void{
        super();

        for(i in 0...8){
            var ball = new CtSprite().createColorBlock(30, 30, FlxColor.TRANSPARENT);
            FlxSpriteUtil.drawCircle(ball, -1, -1, -1, FlxColor.BLACK);
            add(ball);

            balls.push(ball);
        }

        trace("poop");
        
        kill();
    }

    public function play(receptor:ReceptorSprite):Void{
        for(ball in balls){
            ball.revive();
            ball.alpha = FlxG.random.float(.5, .8);

            var randomScale = FlxG.random.float(.6, 1.4);
            ball.scale.set(randomScale, randomScale);
            ball.updateHitbox();

            CtUtil.centerSpriteOnSprite(ball, receptor, true, true);

            ball.velocity.set(FlxG.random.float(-140, 140), FlxG.random.float(-40, -160));
            ball.acceleration.set(0, 200);

            FlxTween.tween(ball.velocity, {x: 0, y: ball.velocity.y + 300}, .7);
            FlxTween.tween(ball, {alpha: 0}, 1, {onComplete: function(f):Void{
                kill();
            }});
        }
    }
}