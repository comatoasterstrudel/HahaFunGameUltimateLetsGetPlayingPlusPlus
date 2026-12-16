package rhythm.songs;

class SongInfo extends CtJsonLoader
{
    public var name:String;
    public var composer:String;
    public var charter:String;

    public function new(id:String):Void{
        super('assets/rhythm/songs/${id}/info.json');

        this.name = data.name ?? id;
        this.composer = data.composer ?? "";
        this.charter = data.charter ?? "";
    }
}