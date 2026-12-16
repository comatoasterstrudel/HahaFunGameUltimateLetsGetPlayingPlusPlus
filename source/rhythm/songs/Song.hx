package rhythm.songs;

class Song
{
    public var name:String;

    public var info:SongInfo;
    public var chart:ChartData;

    public function new(song:String):Void{
        name = song;
        info = new SongInfo(song);
        chart = new ChartData(song);
    }
}