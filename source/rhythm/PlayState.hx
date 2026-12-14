package rhythm;

import rhythm.rating.RatingText;

class PlayState extends FlxState
{
	var status:PlayStatus;

	// Current song id
	var song:String;

	// UI STUFF
	var receptors:Receptors;
	var noteGroup:FlxTypedSpriteGroup<NoteSprite>;
	var ratingText:RatingText;

	// Audio for current song
	var songAudio:FlxSound;

	// Notes for the song
	var notes:Array<Note>;
	var notesPerLane:Map<Int, Array<Note>>;

	//Ready screen
	var readyScreen:ReadyScreen;

	public function new(?song:Null<String>):Void{
		super();

		if(song == null){
			song = Constants.defaultSong;
		}

		this.song = song;

		loadSong();
	}

	override public function update(elapsed:Float)
	{
		positionNoteSprites();

		if(status == PLAYING){
			handleInput();
		}

		super.update(elapsed);
	}

	/**
	 *  This aligns their notes with the song and receptors
	**/
	function positionNoteSprites():Void{
		for(noteSprite in noteGroup.members){
			var receptor:ReceptorSprite = receptors.receptors[noteSprite.note.lane];

			CtUtil.centerSpriteOnSprite(noteSprite, receptor, true, false);
	
			noteSprite.y = (receptor.y - (songAudio.time - noteSprite.note.time) * (0.45 * FlxMath.roundDecimal(1, 2)));

			if(noteSprite.isOnScreen() && !noteSprite.pressed) noteSprite.revive(); else noteSprite.kill();
		}
	}

	/**
	 * MOST IMPORTANT FUNCTION!!
	 * Handles input and pressing notes and all that !! ^^
	 **/
	function handleInput():Void{
		var curTime:Float = songAudio.time;

		// CHECK MISSED NOTES
		for(note in notes){
			var noteSpr = getNoteSpriteFromNote(note);

			if(noteSpr.pressed) continue;
			
			var pureTime = note.time - curTime;

			if(pureTime <= -Constants.hitWindow){
				noteSpr.pressed = true;
				noteSpr.kill();
				doRating(MISS);
			}
		}

		// CHECK PRESSED NOTES
		for(lane in 0...Constants.lanes){
			if(CtControls.checkInput('lane${lane}', JUSTPRESSED)){
				//find notes in range
				var notesInLane:Array<Note> = notesPerLane.get(lane);

				var closestNote:Note = null;

				for(note in notesInLane){
					var noteSpr = getNoteSpriteFromNote(note);

					if(noteSpr.pressed || !noteSpr.alive) continue;

					var pureTime = Math.abs(note.time - curTime);
					
					if(pureTime <= Constants.hitWindow && (closestNote == null || closestNote != null && Math.abs(closestNote.time - curTime) > pureTime)){
						closestNote = note;
					}
				}

				if(closestNote != null){
					var noteSpr = getNoteSpriteFromNote(closestNote);
					noteSpr.pressed = true;

					var curRating:Rating = null;

					var percent = FlxMath.bound(1 - (Math.abs(closestNote.time - curTime) / Constants.hitWindow), 0, 1);

					for(rating => ratingData in Constants.ratings){
						if(curRating != null && percent > ratingData.percent){
							doRating(curRating);
							break;
						}
						curRating = rating;
					}
					
				}
			}	
		}
	}

	function getNoteSpriteFromNote(note:Note):NoteSprite{
		for(noteSprite in noteGroup.members){
			if(noteSprite.note == note) return noteSprite;
		}
		return null;
	}

	function doRating(rating:Rating):Void{
		var ratingData:RatingData = Constants.ratings.get(rating);

		ratingText.doAnim(ratingData.text);
	}

	/**
	 * This is the function that loads the song, and creates the bg and such..
	 **/
	function loadSong():Void{
		// idk if this does anything LOl
		status = LOADING;

		// Make UI
		receptors = new Receptors(4);
		add(receptors);

		noteGroup = new FlxTypedSpriteGroup<NoteSprite>();
		add(noteGroup);

		// Load audio
		songAudio = CtSound.loadEmbedded('assets/rhythm/songs/${song}/song.ogg');
		FlxG.sound.list.add(songAudio);

		// Load notes
		
		//placeholder chart maker
		notes = [];
		var lane:Int = 0;
		for(i in 0...300){
			notes.push({time: 400 * i, lane: lane, type: "NORMAL"});
			lane ++;
			if(lane >= Constants.lanes){
				lane = 0;
			}
		}

		notesPerLane = [];

		for(note in notes){
			if(!notesPerLane.exists(note.lane)) notesPerLane.set(note.lane, []);

			notesPerLane.get(note.lane).push(note);
		}

		// Add note sprites
		for(note in notes){
			var noteSprite = new NoteSprite(note);
			noteGroup.add(noteSprite);
		}

		positionNoteSprites();

		// Make rating text
		ratingText = new RatingText();
		add(ratingText);

		// Finish up and make ready screen
		readyScreen = new ReadyScreen(function():Void{
			startSong();
		});
		add(readyScreen);
		
		// Done!
		status = READY;
	}

	function startSong():Void{
		status = PLAYING;

		songAudio.play();
	}
} 