package rhythm.note;

class NoteSprite extends ReceptorSprite
{
    public var note:Note;

    public var pressed:Bool = false;
    
    public function new(note:Note){
        super(note.lane);

        this.note = note;

        this.color = FlxColor.BLACK;
    }
}