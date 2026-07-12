package;

import VhsShader;

import flixel.FlxG;
import flixel.FlxState;
import flixel.sound.FlxSound;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import openfl.filters.ShaderFilter;

class StartState extends FlxState
{
	var startText:FlxText;
	var shader:VhsShader;

	override public function create()
	{
		startText = new FlxText(0, 0, 800, "Let's Do\nThis Shit!");
		startText.setFormat("assets/fonts/OCRAEXT.TTF", 100, FlxColor.WHITE, "center");
		startText.screenCenter();
		add(startText);

		shader = new VhsShader();
		FlxG.camera.filters = [new ShaderFilter(shader)];
		FlxG.camera.flash();

		FlxG.sound.destroy(true);
		FlxG.sound.play("assets/sounds/startup.ogg");

		super.create();

		new FlxTimer().start(5, function(_) 
		{
			FlxG.switchState(PlayState.new);
		});
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
		shader.update(elapsed);
	}
}
