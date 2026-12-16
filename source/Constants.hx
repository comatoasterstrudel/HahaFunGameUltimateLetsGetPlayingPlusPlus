class Constants
{
    public static final lanes:Int = 4;

    public static final defaultSong:String = "test";

    public static final font:String = "assets/font/OpenDyslexic-Bold.otf";

    public static final ratingTime:Float = 2;
    
    public static final startTimer:Float = 1.5;

    public static final windowTitle = "Haha! Fun Game Ultimate! Let's.. Get.. Playing!!! ++";
    
    // RULES
    public static final ratings:Map<Rating, RatingData> = [
        AMAZING => {percent: 1, text: "AMAZING!!", score: 1000},
        GOOD => {percent: .8, text: "GOOD", score: 800},
        BAD => {percent: .6, text: "BAD", score: 400},
        TERRIBLE => {percent: .2, text: "TERRIBLE..", score: 100},
        MISS => {percent: -1, text: "MISS..", score: 0}
    ];

    public static final hitWindow:Float = 150; // in ms
}