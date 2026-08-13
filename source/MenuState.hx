package;

import InitialState;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.sound.FlxSound;
import flixel.text.FlxText;
import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.util.FlxArrayUtil;
import flixel.util.FlxColor;

class MenuState extends FlxState
{
	var bg:FlxSprite;
	var icons:FlxTypedGroup<FlxSprite>;
	var aiLevelsTxt:FlxTypedGroup<FlxText>;
	var challengeTxt:FlxText;
	var controlsTxt:FlxText;
	var charTxt:FlxText;

	var charDesc = [
		"Candy on Cocaine:
		\n* He starts in the stage camera and will randomly move around the map
		\n* If he moves to either hallway or the window, close the corresponding door
		\n* If he moves to his stash, he will move 4 times faster
		\n* He can be lured to adjacent cameras with the lure
		\n* The lure will only work on him if he hasn't been to his stash",
		"Freddy on Foxy:
		\n* They will run to either door, close the coresponding door when you hear the sound cue",
		"Chester on Caffeine:
		\n* He will progress through his camera to either door
		\n* Looking at him stalls his progress
		\n* If he moves to either hallway, close the corresponding door",
		"Scrap Baby on Saliva:
		\n* She will appear in the office after flipping down the camera
		\n* Click on her to shock her and make her go away",
		"Toy Freddy on Tylenol:
		\n* He will randomly appear and ask for food
		\n* Buy a burger from the 7/11 to make him go away",
		"Mr. Hugs on Meth:
		\n* He will appear in the office and slide across the screen
		\n* Click him to make him go away",
		"Vinnie on Viagra:
		\n* He will constantly do figure-eights around the office
		\n* Hover your mouse on him to reduce his constantly increasing anger
		\n* If he gets too angry, he will kill you",
		"Bonnie on Botox:
		\n* He crawls in the vents, making his way to your office
		\n* The vent snare will send him back to his starting position
		\n* If he gets into your office, click on him to make him go away",
		"El Chip on Ebola:
		\n* He will randomly play an ad that covers the entire screen
		\n* Press Enter or Space to make him go away",
		"Marionette on Marijuana:
		\n* It will be on the camera with the gift box
		\n* A bar will be on that camera constantly ticking down
		\n* Click the 'reset music' button on that camera to reset the bar",
		"Funtime Foxy on Fetichinni:
		\n* On the Funtime Cove camera, he will request you to see him on that camera at a certain time
		\n* Failing to see him in time will result in a death
		\n* He will only want to be seen twice per night",
		"Lolbit on Linguini:
		\n* They will randomly appear and make noise while obscuring your vision
		\n* Type 'LOL' to make them go away",
		"Springtrap on Speed Coil:
		\n* He will slowly, and I mean SLOWLY make his way to the office through the vents
		\n* He will always go directly towards the right vent, never the left
		\n* The vent snare will send him back to his starting position
		\n* If he gets into your office, click on him to make him go away",
		"Golden Freddy on Gravity Coil:
		\n* He will randomly appear after flipping down cameras
		\n* Quickly flip the cameras back up to avoid his attack",
		"Nightmare on Nicotine:
		\n* It will appear at either door
		\n* Close the door when it appears or you hear its sound cue",
		"Chica on Canada:
		\n* She will randomly appear and ask for weed
		\n* Buy weed from the 7/11 to make her go away",
		"TheBones5 on Fox4:
		\n* Bones will be in his room fucking Fox4
		\n* He will randomly ask a question during the night, giving a sound cue
		\n* Answering right will make him leave you alone",
		"Bear5:
		\n* He will randomly appear when flipping up cams
		\n* Quickly change the camera or flip the cameras down to get rid of him
		\n* Failing to do so will temporarily make you unable to see on the cameras",
		"Scraptrap on Spongebob:
		\n* Either one of them will laugh during the night
		\n* If it's Scraptrap, close the door the laugh panned to
		\n* If it's Spongebob, close the opposite door",
		"Phone Guy on Protons:
		\n* He will randomly appear, making a bunch of noise
		\n* Click the mute call button to make him shut up",
		"Shadow Freddy On Sodium Fluoride:
		\n* He will slowly appear in both halls at once
		\n* Keep the office above 70 degrees to make him go away",
		"Helpy on Heroine:
		\n* He will appear once per night between 12 and 5am
		\n* When he appears, click on him to snap his neck
		\n* Failing to kill him will make him permanently blast loud music",
		"Afton on Alcohal:
		\n* He starts in the office
		\n* Buy him a beer before 6am",
		"Cindy on Cyanide:
		\n* She will appear on a random camera, meowing when she does so
		\n* Find her camera and she will meow again, going away",
		"Gregory on Gambling:
		\n* He will summon a random character from his roster of characters
		\n* Look at guide.txt to see what they do or go in blind because I AINT ADDING THEIR DESCRIPTIONS HERE",
		""
	];

	var charDescRehab = [
		"Candy on Cocaine:
		\n* He starts stashed",
		"Freddy on Foxy:
		\n* After clearing them from a door, they instantly will run to the other door",
		"Chester on Caffeine:
		\n* If he gets to one of your doors, he will never leave",
		"Scrap Baby on Saliva:
		\n* She will quickly drain power while she is in the office",
		"Toy Freddy on Tylenol:
		\n* He will never leave and will constantly ask for food",
		"Mr. Hugs on Meth:
		\n* He will appear inverted half the time
		\n* Clicking him while he's inverted will result in death",
		"Vinnie on Viagra:
		\n* He will be a bit smaller",
		"Bonnie on Botox:
		\n* If he gets into your office, its an instant game over",
		"El Chip on Ebola:
		\n* While his ad is playing, he will drain power",
		"Marionette on Marijuana:
		\n* The bar on it's camera only will fill a portion of the bar when clicking it",
		"Funtime Foxy on Fetichinni:
		\n* He will want you to see them every hour of the night",
		"Lolbit on Linguini:
		\n* They will increase your temperature while they are active",
		"Springtrap on Speed Coil:
		\n* He will be immune to the vent snare",
		"Golden Freddy on Gravity Coil:
		\n* He will obscure the entire office while he's active",
		"Nightmare on Nicotine:
		\n* It will be fully invisible, forcing you to rely on the sound cue",
		"Chica on Canada:
		\n* She will never leave and will constantly ask for weed",
		"TheBones5 on Fox4:
		\n* The questions will be a bit more difficult",
		"Bear5:
		\n* He will permanently make you unable to see on the cameras if you dont get rid of him",
		"Scraptrap on Spongebob:
		\n* Their kill timer is much tighter",
		"Phone Guy on Protons:
		\n* The mute call button will move around like a DVD logo",
		"Shadow Freddy On Sodium Fluoride:
		\n* Instead of going away, his progress is only paused",
		"Helpy on Heroine:
		\n* He will appear multiple times in a night",
		"Afton on Alcohal:
		\n* Nothing changes about him, $60 is hard enough to get",
		"Cindy on Cyanide:
		\n* Her kill timer is halved",
		"Gregory on Gambling:
		\n* He will summon everyone",
		""
	];

	var challenges = [
		"Chemistry Class",
		"Caffine Crashout",
		"Addictions Anonymous",
		"Cokeless Pursuit",
		"Nicotine Nightmare",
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
		
		controlsTxt = new FlxText(990, 440, 270, "Menu Controls:\n\nClick an icon to select it\nLeft and right: Change Selected Characters AI (Max is 30)
			Up and Down: Change Challenge\nR: Set All 0\nM: Toggle Menu Music\nENTER: Start Game");
			
		controlsTxt.setFormat("assets/fonts/OCRAEXT.TTF", 20, FlxColor.WHITE, "left");
		add(controlsTxt);
		
		charTxt = new FlxText(0, 0, 250, "i love big booty faggots");
		charTxt.setFormat("assets/fonts/OCRAEXT.TTF", 15, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(charTxt);

		if (FlxG.sound.music == null) FlxG.sound.playMusic('assets/sounds/cctheme.ogg', 1, true);

		super.create();
	}

	var curHovered = 25;
	var curSelected = 0;
	var curChallenge = 7;
	var hovering = false;

	var musicMuted = false;

	public static var rehabOn = false;
	public static var fentOn = false;

	override public function update(elapsed:Float)
	{
		hovering = false;

		icons.forEach(function(shit:FlxSprite) 
		{
			if(FlxG.mouse.overlaps(shit))
			{
				hovering = true;
				curHovered = shit.ID;

				if(FlxG.mouse.justPressed) curSelected = shit.ID;
			}
			else
			{
				if(!hovering) curHovered = 25;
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
			if(curChallenge > 6)
				curChallenge = 0;
		}

		if(FlxG.keys.justPressed.DOWN)
		{
			curChallenge -= 1;
			if(curChallenge < 0)
				curChallenge = 6;
		}

		if(FlxG.keys.justPressed.LEFT)
		{
			curChallenge = 7;
			InitialState.aiLevels[curSelected] -= 1;
			if(InitialState.aiLevels[curSelected] < 0)
				InitialState.aiLevels[curSelected] = 0;
		}

		if(FlxG.keys.justPressed.RIGHT)
		{
			curChallenge = 7;
			InitialState.aiLevels[curSelected] += 1;
			if(InitialState.aiLevels[curSelected] > 30)
				InitialState.aiLevels[curSelected] = 30;
		}
		
		if(FlxG.keys.justPressed.R)
		{
			curChallenge = 7;
			InitialState.aiLevels = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
		}

		setChallenge();
		
		if (FlxG.keys.justPressed.M) musicMuted = !musicMuted;

		FlxG.camera.color = FlxColor.WHITE;
		FlxG.sound.music.volume = musicMuted ? 0 : 1;
		rehabOn = false;

		if(curChallenge == 6)
		{
			FlxG.camera.color = FlxColor.RED;
			FlxG.sound.music.volume = 0;
			rehabOn = true;
		}

		fentOn = false;
		if(curChallenge == 5)
			fentOn = true;

		aiLevelsTxt.forEach(function(shit:FlxText)
		{
			shit.text = "< " + InitialState.aiLevels[shit.ID] + " >";
			if(curChallenge == 5)
				shit.text = "< " + FlxG.random.int(0, 99) + " >";
		});
		challengeTxt.text = challenges[curChallenge];
		
		charTxt.x = FlxG.mouse.x + 3;
		charTxt.y = FlxG.mouse.y + 3;

		if(charTxt.x > 1024) charTxt.x = 1024;
		if(charTxt.y > 720 - charTxt.height) charTxt.y = 720 - charTxt.height;

		if(rehabOn) charTxt.text = charDescRehab[curHovered]; else charTxt.text = charDesc[curHovered];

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
			case 6: InitialState.aiLevels = [60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60, 60];
		}
	}
}