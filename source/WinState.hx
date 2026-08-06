package;

import VhsShader;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.sound.FlxSound;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import openfl.filters.ShaderFilter;

class WinState extends FlxState
{
	var win:FlxSprite;
	var shader:VhsShader;

	override public function create()
	{
		FlxG.timeScale = 1.0;

		win = new FlxSprite();
		win.frames = FlxAtlasFrames.fromSparrow('assets/images/6AM.png', 'assets/images/6AM.xml');
		win.animation.addByPrefix('five', 'five', 12, false);
		win.animation.addByPrefix('six', 'six', 12, false);
		win.scale.set(2, 2);
		win.screenCenter();
		add(win);

		shader = new VhsShader();
		FlxG.camera.filters = [new ShaderFilter(shader)];
		FlxG.camera.flash();

		FlxG.sound.destroy(true);
		FlxG.sound.play("assets/sounds/startup.ogg");
		FlxG.sound.play("assets/sounds/win.ogg");

		super.create();

		new FlxTimer().start(1.5, function(_) 
		{
			win.animation.play('five', true);
		});

		new FlxTimer().start(3.5, function(_) 
		{
			win.animation.play('six', true);
		});

		new FlxTimer().start(8, function(_) 
		{
			FlxG.switchState(MenuState.new);
		});
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
		shader.update(elapsed);
	}
}
