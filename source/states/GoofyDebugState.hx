package states;

import backend.MusicBeatState;
import flixel.FlxG;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.FlxSprite;
import flixel.util.FlxTimer;

#if VIDEOS_ALLOWED
#if (hxCodec >= "3.0.0") import hxcodec.flixel.FlxVideo as VideoHandler;
#elseif (hxCodec >= "2.6.1") import hxcodec.VideoHandler as VideoHandler;
#elseif (hxCodec == "2.6.0") import VideoHandler;
#else import vlc.MP4Handler as VideoHandler; #end
#end

class GoofyDebugState extends MusicBeatState
{
	var options:Array<String> = [
		"TRIGGER BOI.MP4",
		"TEST RANDOM (50/50)",
		"BACK"
	];
	var grpTexts:Array<FlxText> = [];
	var curSelected:Int = 0;
	var statusText:FlxText;

	override function create()
	{
		super.create();

		var bg:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF222222);
		bg.scrollFactor.set();
		add(bg);

		var title:FlxText = new FlxText(0, 20, FlxG.width, "GOOFY DEBUG MENU", 32);
		title.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.YELLOW, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		title.scrollFactor.set();
		add(title);

		statusText = new FlxText(20, 70, FlxG.width - 40, "boi.mp4 path: " + Paths.video('boi'), 16);
		statusText.setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		statusText.scrollFactor.set();
		add(statusText);

		for (i in 0...options.length)
		{
			var txt:FlxText = new FlxText(0, 160 + (i * 50), FlxG.width, options[i], 28);
			txt.setFormat(Paths.font("vcr.ttf"), 28, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			txt.scrollFactor.set();
			add(txt);
			grpTexts.push(txt);
		}

		changeSelection();
	}

	function changeSelection(change:Int = 0)
	{
		curSelected += change;
		if (curSelected < 0) curSelected = options.length - 1;
		if (curSelected >= options.length) curSelected = 0;

		for (i in 0...grpTexts.length)
		{
			grpTexts[i].color = (i == curSelected) ? FlxColor.CYAN : FlxColor.WHITE;
			grpTexts[i].alpha = (i == curSelected) ? 1 : 0.7;
		}
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (controls.UI_UP_P) changeSelection(-1);
		if (controls.UI_DOWN_P) changeSelection(1);

		if (controls.BACK)
		{
			MusicBeatState.switchState(new MainMenuState());
		}

		if (controls.ACCEPT)
		{
			switch (options[curSelected])
			{
				case "TRIGGER BOI.MP4":
					triggerBoi();
				case "TEST RANDOM (50/50)":
					var roll = FlxG.random.bool(50);
					statusText.text = "50/50 roll: " + (roll ? "HIT" : "MISS") + " | boi.mp4 path: " + Paths.video('boi');
					if (roll) triggerBoi();
				case "BACK":
					MusicBeatState.switchState(new MainMenuState());
			}
		}
	}

	function triggerBoi()
	{
		#if VIDEOS_ALLOWED
		var filepath:String = Paths.video('boi');
		#if sys
		if (!sys.FileSystem.exists(filepath))
		{
			statusText.text = "NOT FOUND: " + filepath;
			return;
		}
		#end
		statusText.text = "Playing: " + filepath + " (looping forever)";
		if (FlxG.sound.music != null) FlxG.sound.music.stop();
		MusicBeatState.boiTrapped = true;
		playBoiLoop(filepath);
		#else
		statusText.text = "VIDEOS_ALLOWED is not enabled in this build.";
		#end
	}

}

