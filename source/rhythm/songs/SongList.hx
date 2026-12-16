package rhythm.songs;

class SongList extends CtJsonLoader
{
    public var songs:Array<String>;

    public function new():Void{
        super("assets/rhythm/songs/songs.json");

        this.songs = data.songs;
    }
}