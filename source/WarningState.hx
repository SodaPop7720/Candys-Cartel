package;

import VhsShader;

import flixel.FlxG;
import flixel.FlxState;
import flixel.sound.FlxSound;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;

import openfl.filters.ShaderFilter;

class WarningState extends FlxState
{
	var warningText:FlxText;
	var warningSound:FlxSound;
	var shader:VhsShader;

	override public function create()
	{
		warningText = new FlxText(0, 0, 800, "WARNING:\nThis game contains flashing lights, terrible optimization, drug and gambling references, and a few jumpscares.");
		warningText.setFormat("assets/fonts/OCRAEXT.TTF", 50, FlxColor.WHITE, "center");
		warningText.screenCenter();
		add(warningText);

		shader = new VhsShader();
		FlxG.camera.filters = [new ShaderFilter(shader)];
		
		FlxG.sound.play("assets/sounds/startup.ogg");

		super.create();

		new FlxTimer().start(5, function(_) 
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
