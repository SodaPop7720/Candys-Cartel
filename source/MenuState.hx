package;

import InitialState;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.sound.FlxSound;
import flixel.text.FlxText;
import flixel.util.FlxArrayUtil;
import flixel.util.FlxColor;

class MenuState extends FlxState
{
	var bg:FlxSprite;
	var icons:FlxTypedGroup<FlxSprite>;
	var aiLevelsTxt:FlxTypedGroup<FlxText>;
	var challengeTxt:FlxText;
	var controlsTxt:FlxText;

	var challenges = [
		"Chemistry Class",
		"Caffine Crashout",
		"Addictions Anonymous",
		"Cokeless Pursuit",
		"Fent Fenatic",
		"Rehabilitation",
		"Custom Challenge"
	];

	override public function create()
	{
		bg = new FlxSprite().loadGraphic('assets/images/menuBG.png');
		add(bg);

		icons = new FlxTypedGroup();
		add(icons);

		aiLevelsTxt = new FlxTypedGroup();
		add(aiLevelsTxt);

		for(i in 0...9)
		{
			var faggot:FlxSprite = new FlxSprite(25 + (i * 135)).loadGraphic('assets/images/icons/' + i + '.png');
			faggot.scale.set(0.8, 0.8);
			faggot.ID = i;
			icons.add(faggot);
		}

		for(i in 0...9)
		{
			var faggot:FlxSprite = new FlxSprite(25 + (i * 135), 210).loadGraphic('assets/images/icons/' + (i + 9) + '.png');
			faggot.scale.set(0.8, 0.8);
			faggot.ID = i + 9;
			icons.add(faggot);
		}

		for(i in 0...7)
		{
			var faggot:FlxSprite = new FlxSprite(25 + (i * 135), 420).loadGraphic('assets/images/icons/' + (i + 18) + '.png');
			faggot.scale.set(0.8, 0.8);
			faggot.ID = i + 18;
			icons.add(faggot);
		}

		for(i in 0...25)
		{
			var cunt:FlxText = new FlxText(icons.members[i].x + 20, icons.members[i].y + 200, 120, "< 0 >");
			cunt.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "center");
			cunt.ID = i;
			aiLevelsTxt.add(cunt);
		}
		
		challengeTxt = new FlxText(0, 680, 1280, "Custom Challenge");
		challengeTxt.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "center");
		add(challengeTxt);
		
		controlsTxt = new FlxText(990, 440, 270, "Menu Controls:\n\nClick an icon to select it\nLeft and right: Change Selected Characters AI (Max is 30)\nUp and Down: Change Challenge\nR: Set All 0\nENTER: Start Game");
		controlsTxt.setFormat("assets/fonts/OCRAEXT.TTF", 20, FlxColor.WHITE, "left");
		add(controlsTxt);

		if (FlxG.sound.music == null) FlxG.sound.playMusic('assets/sounds/cctheme.ogg', 1, true);

		super.create();
	}

	var curSelected = 0;
	var curChallenge = 6;

	public static var rehabOn = false;
	public static var fentOn = false;

	override public function update(elapsed:Float)
	{
		icons.forEach(function(shit:FlxSprite) 
		{
			if(FlxG.mouse.overlaps(shit) && FlxG.mouse.justPressed)
			{
				curSelected = shit.ID;
			}

			if(curSelected == shit.ID)
			{
				shit.alpha = 1;
			}
			else
			{
				shit.alpha = 0.5;
			}
		});

		if(FlxG.keys.justPressed.UP)
		{
			curChallenge += 1;
			if(curChallenge > 5)
				curChallenge = 0;
		}

		if(FlxG.keys.justPressed.DOWN)
		{
			curChallenge -= 1;
			if(curChallenge < 0)
				curChallenge = 5;
		}

		if(FlxG.keys.justPressed.LEFT)
		{
			curChallenge = 6;
			InitialState.aiLevels[curSelected] -= 1;
			if(InitialState.aiLevels[curSelected] < 0)
				InitialState.aiLevels[curSelected] = 0;
		}

		if(FlxG.keys.justPressed.RIGHT)
		{
			curChallenge = 6;
			InitialState.aiLevels[curSelected] += 1;
			if(InitialState.aiLevels[curSelected] > 30)
				InitialState.aiLevels[curSelected] = 30;
		}
		
		if(FlxG.keys.justPressed.R)
		{
			curChallenge = 6;
			InitialState.aiLevels = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
		}

		setChallenge();

		FlxG.camera.color = FlxColor.WHITE;
		FlxG.sound.music.volume = 1;
		rehabOn = false;

		if(curChallenge == 5)
		{
			FlxG.camera.color = FlxColor.RED;
			FlxG.sound.music.volume = 0;
			rehabOn = true;
		}

		fentOn = false;
		if(curChallenge == 4)
			fentOn = true;

		aiLevelsTxt.forEach(function(shit:FlxText)
		{
			shit.text = "< " + InitialState.aiLevels[shit.ID] + " >";
			if(curChallenge == 4)
				shit.text = "< " + FlxG.random.int(0, 99) + " >";
		});
		challengeTxt.text = challenges[curChallenge];

		if(FlxG.keys.justPressed.ENTER)
			FlxG.switchState(StartState.new);

		super.update(elapsed);
	}

	function setChallenge()
	{
		switch(curChallenge)
		{
			case 0: InitialState.aiLevels = [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10];
			case 1: InitialState.aiLevels = [20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20];
			case 2: InitialState.aiLevels = [30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30];
			case 3: InitialState.aiLevels = [45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45];
			case 4: InitialState.aiLevels = [60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60];
			case 5: InitialState.aiLevels = [60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60];
		}
	}
}