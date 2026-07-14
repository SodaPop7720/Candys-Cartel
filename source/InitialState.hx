package;

import WindowsUtils;

import flixel.FlxG;
import flixel.FlxState;

import lime.app.Application;

class InitialState extends FlxState 
{
    public static var aiLevels = [
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0,
        0
    ];

    override public function create()
    {
        FlxG.mouse.useSystemCursor = true;
        
        #if windows
		WindowsUtils.setDarkMode(Application.current.window.title, true);
		FlxG.stage.window.borderless = true;
		FlxG.stage.window.borderless = false;
		#end
        
		FlxG.sound.cacheAll();

        super.create();

        FlxG.switchState(WarningState.new);
    }
}