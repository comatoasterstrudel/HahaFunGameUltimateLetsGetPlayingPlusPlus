package rhythm.chart;

class ChartData extends CtJsonLoader
{
    public var notes:Array<Note> = [];

    public function new(song:String):Void{
        super('assets/rhythm/songs/${song}/chart.json');

        var chartNotes:Array<Dynamic> = cast data.charts[0].notes;

        // load notes 
        if(chartNotes != null){
            for(note in chartNotes){
                notes.push({
                    lane: Std.int(note.lane - 1),
                    time: note.songPos,
                    type: "NORMAL"
                });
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