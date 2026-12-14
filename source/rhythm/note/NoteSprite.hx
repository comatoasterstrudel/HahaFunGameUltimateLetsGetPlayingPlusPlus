package rhythm.note;

class NoteSprite extends CtSprite
{
    public var note:Note;

    public var pressed:Bool = false;
    
    public function new(note:Note){
        super();

        this.note = note;

        createColorBlock(30, 30, FlxColor.WHITE);
    }
}