package rhythm;

import rhythm.results.ResultsPage;

class PlayState extends FlxState
{
	var status:PlayStatus;

	// Current song id
	var song:String;
	var songData:Song;

	// UI STUFF
	var receptorBg:ReceptorBg;
	var receptorGlows:Array<ReceptorGlow> = [];
	var receptors:Receptors;
	var noteGroup:FlxTypedSpriteGroup<NoteSprite>;
	var ratingText:RatingText;
	var sparkles:FlxTypedGroup<Sparkle>;

	// Audio for current song
	var songAudio:FlxSound;
	var songDelay:Float = Constants.startTimer * 1000;
	var visualTime:Float = 0;
	var songTween:FlxTween;

	// Notes for the song
	var notes:Array<Note>;
	var notesPerLane:Map<Int, Array<Note>>;

	//cameras and transition
    var mainCamera:CtCamera;
    var topCamera:CtCamera;
	var transition:Transition;

	// Scoring
	var combo:Int = 0;
	var score:Int = 0;
	var ratingCount:Map<Rating, Int>;

	// Results
	var results:ResultsPage;

	public function new(?song:Null<String>):Void{
		super();

		if(song == null){
			song = Constants.defaultSong;
		}

		this.song = song;

		songData = new Song(song);

		initCameras();

		loadSong();

		FlxG.stage.window.title = songData.info.name + " - " + Constants.windowTitle;
	}

	override public function update(elapsed:Float)
	{
		positionNoteSprites();

		if(status == PLAYING){
			if(CtControls.checkInput("back", JUSTPRESSED)){
				leaveSong();
			} else {
				handleInput();
			}
		}

		super.update(elapsed);
	}

	function initCameras():Void{
		mainCamera = new CtCamera();
        mainCamera.bgColor = FlxColor.GRAY.getLightened(.5);
        FlxG.cameras.add(mainCamera, true);

        topCamera = new CtCamera();
        topCamera.bgColor.alpha = 0;
        FlxG.cameras.add(topCamera, false);
	}

	/**
	 *  This aligns their notes with the song and receptors
	**/
	function positionNoteSprites():Void{
		for(noteSprite in noteGroup.members){
			var receptor:ReceptorSprite = receptors.receptors[noteSprite.note.lane];

			CtUtil.centerSpriteOnSprite(noteSprite, receptor, true, false);
	
			var speed = songData.info.speed;

			noteSprite.y = (receptor.y - ((songAudio.time - songDelay) - noteSprite.note.time) * (0.45 * FlxMath.roundDecimal(speed, 2)));

			if(noteSprite.isOnScreen() && !noteSprite.pressed) noteSprite.revive(); else noteSprite.kill();
		}
	}

	/**
	 * MOST IMPORTANT FUNCTION!!
	 * Handles input and pressing notes and all that !! ^^
	 **/
	function handleInput():Void{		
		var curTime:Float = songAudio.time - songDelay;

		// CHECK MISSED NOTES
		for(note in notes){
			var noteSpr = getNoteSpriteFromNote(note);

			if(noteSpr.pressed) continue;
			
			var pureTime = note.time - curTime;

			if(pureTime <= -Constants.hitWindow){
				noteSpr.pressed = true;
				noteSpr.kill();
				doRating(MISS, receptors.receptors[note.lane]);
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
							doRating(curRating, receptors.receptors[closestNote.lane]);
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

	function doRating(rating:Rating, receptor:ReceptorSprite):Void{
		var ratingData:RatingData = Constants.ratings.get(rating);

		if(rating == AMAZING){
			var sparkle = sparkles.recycle(Sparkle.new);
			sparkles.add(sparkle);

			sparkle.play(receptor);
		} 
		
		if(rating == MISS || rating == BAD || rating == TERRIBLE){
			combo = 0;
			receptorGlows[receptor.lane].glow();
		} else {
			combo ++;
		}

		score += ratingData.score;

		ratingText.doAnim(ratingData.text + '\nx ${combo}');

		ratingCount.set(rating, ratingCount.get(rating) + 1);
	}

	/**
	 * This is the function that loads the song, and creates the bg and such..
	 **/
	function loadSong():Void{
		// idk if this does anything LOl
		status = LOADING;

		// Make UI
		receptorBg = new ReceptorBg(FlxG.width / 2, 400, FlxColor.WHITE);
		add(receptorBg);

		receptors = new Receptors(4);

		for(receptor in receptors.receptors){
			var glow = new ReceptorGlow(receptor);
			add(glow);
			receptorGlows.push(glow);
		}

		add(receptors);

		noteGroup = new FlxTypedSpriteGroup<NoteSprite>();
		add(noteGroup);

		// Load audio
		songAudio = CtSound.loadEmbedded('assets/rhythm/songs/${song}/song.ogg');
		songAudio.onComplete = function():Void{
			endSong();
		};
		FlxG.sound.list.add(songAudio);

		// Load notes
		
		notes = songData.chart.notes ?? ChartData.generatePlaceholderChart();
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
 
		ratingCount = [];
		for(rating => ratingData in Constants.ratings){
			ratingCount.set(rating, 0);
		}

		sparkles = new FlxTypedGroup<Sparkle>();
		add(sparkles);

		for(i in 0...16){
			var sparkle = new Sparkle();
			sparkles.add(sparkle);
		}

		results = new ResultsPage(receptorBg.bg, songData);
		add(results);

		// Finish up, make transition and make ready screen

		transition = new Transition();
        transition.camera = topCamera;
        add(transition);

		transition.tranOut(1, function():Void{
			startSong();			
        });
	}

	function startSong():Void{
		FlxTween.tween(this, {songDelay: 0}, Constants.startTimer);

		status = PLAYING;

		new FlxTimer().start(Constants.startTimer, function(f):Void{
			songAudio.play();

			songTween = FlxTween.tween(this, {visualTime: songAudio.length}, songAudio.length / 1000);
		});
	}

	function endSong():Void{
		status = READY;

		for(receptor in receptors.receptors){
			FlxTween.tween(receptor, {alpha: 0}, 1);
		}

		new FlxTimer().start(1.3, function(f):Void{
			results.updateResults(score, ratingCount);
			results.open();
			results.finishSignal.add(function():Void{
				leaveSong();
			});
		});
	}

	function leaveSong():Void{
		status = READY;
		if(songTween != null) songTween.cancel();
		songAudio.stop();
		transition.tranIn(1, function():Void{
			FlxG.switchState(()->new MenuState());
		});
		FlxG.stage.window.title = Constants.windowTitle;
	}
} 