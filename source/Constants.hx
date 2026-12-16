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
        AMAZING => {percent: 1, text: "AMAZING!!"},
        GOOD => {percent: .8, text: "GOOD"},
        BAD => {percent: .6, text: "BAD"},
        TERRIBLE => {percent: 0, text: "TERRIBLE.."},
        MISS => {percent: -1, text: "MISS.."}
    ];

    public static final hitWindow:Float = 150; // in ms
}