package rhythm.chart;

class ChartData extends CtJsonLoader
{
    public var notes:Array<Note> = [];
    public var maxScore:Int;

    public function new(song:String):Void{
        super('assets/rhythm/songs/${song}/chart.json');

        loadNotes();

        maxScore = notes.length * Constants.ratings.get(AMAZING).score;
    }

    function loadNotes():Void{
        if(data.charts != null){
            var chartNotesBeatrice:Array<Dynamic> = data.charts[0].notes;

            if(chartNotesBeatrice != null){ 
                for(note in chartNotesBeatrice){
                    notes.push({
                        lane: Std.int(note.lane - 1),
                        time: note.songPos,
                        type: "NORMAL"
                    });
                }
                return;
            }
        }

        if(data.notes != null){
            var chartNotesModernFNF:Array<Dynamic> = data.notes.hard;

            if(chartNotesModernFNF != null){ 
                for(note in chartNotesModernFNF){
                    if(note.d < 4){
                        notes.push({
                            lane: Std.int(FlxMath.bound(note.d, 0, Constants.lanes)),
                            time: note.t,
                            type: "NORMAL"
                        });
                    }
                }
                return;
            }
        }
    }

    public static function generatePlaceholderChart():Array<Note>{
        var notes = [];
        var lane:Int = 0;
		for(i in 0...300){
			notes.push({time: 400 * i, lane: lane, type: "NORMAL"});
			lane ++;
			if(lane >= Constants.lanes){
				lane = 0;
			}
		}
        return notes;
    }
}