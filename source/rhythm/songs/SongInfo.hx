package rhythm.songs;

class SongInfo extends CtJsonLoader
{
    public var name:String;
    public var composer:String;
    public var charter:String;
    public var speed:Float;
    public var from:String;

    public function new(id:String):Void{
        super('assets/rhythm/songs/${id}/info.json');

        this.name = data.name ?? id;
        this.composer = data.composer ?? "";
        this.charter = data.charter ?? "";
        this.speed = data.speed == null ? 1 : data.speed;
        this.from = data.from ?? "";
    }
}