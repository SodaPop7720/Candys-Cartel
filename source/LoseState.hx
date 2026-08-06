package;

import MenuState;
import PlayState;
import VhsShader;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.sound.FlxSound;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import openfl.filters.ShaderFilter;

class LoseState extends FlxState
{
	var character:FlxSprite;
	var udie:FlxText;
	var enter2retry:FlxText;
	var shader:VhsShader;

	override public function create()
	{
		FlxG.timeScale = 1.0;
		
		character = new FlxSprite().loadGraphic("assets/images/icons/" + PlayState.whoKilledU + ".png");
		character.screenCenter();
		character.y += 120;
		add(character);

		if(PlayState.whoKilledU < 0) character.visible = false;

		udie = new FlxText(0, 0, 800, "You Died");
		udie.setFormat("assets/fonts/OCRAEXT.TTF", 100, FlxColor.WHITE, "center");
		udie.screenCenter();
		udie.y -= 150;
		add(udie);

		enter2retry = new FlxText(0, 0, 800, "Press Enter to Retry");
		enter2retry.setFormat("assets/fonts/OCRAEXT.TTF", 50, FlxColor.WHITE, "center");
		enter2retry.screenCenter();
		enter2retry.y -= 90;
		add(enter2retry);

		shader = new VhsShader();
		FlxG.camera.filters = [new ShaderFilter(shader)];
		FlxG.camera.flash();

		FlxG.sound.destroy(true);
		FlxG.sound.play("assets/sounds/startup.ogg");

		super.create();
	}

	override public function update(elapsed:Float)
	{
		if(FlxG.keys.justPressed.ENTER) FlxG.switchState(PlayState.new);
		if(FlxG.keys.justPressed.ESCAPE) FlxG.switchState(MenuState.new);
		
		super.update(elapsed);
		shader.update(elapsed);
	}
}
