package options;

class JokeSettingsSubState extends BaseOptionsMenu
{
	public function new()
	{
		title = 'Joke Settings';
		rpcTitle = 'Joke Settings Menu'; //for Discord Rich Presence

		var option:Option = new Option('BOI Video Chance',
			"Chance (in %) for boi.mp4 to play when opening a menu.\n0 = off. It loops forever when it hits.",
			'boiVideoChance',
			'int');
		option.minValue = 0;
		option.maxValue = 100;
		option.scrollSpeed = 20;
		option.changeValue = 1;
		option.displayFormat = '%v%%';
		addOption(option);

		var option:Option = new Option('Goofy Rating Names',
			"If checked, uses silly rating names like SLAY! and SKILL ISSUE.\n(scoring stays the same)",
			'goofyRatings',
			'bool');
		addOption(option);

		var option:Option = new Option('Goofy Miss Shake',
			"If checked, misses have a rare tiny camera bonk.",
			'goofyMissShake',
			'bool');
		addOption(option);

		var option:Option = new Option('Goofy Pause Messages',
			"If checked, the pause screen shows a random silly message.",
			'goofyPauseMessages',
			'bool');
		addOption(option);

		super();
	}
}
