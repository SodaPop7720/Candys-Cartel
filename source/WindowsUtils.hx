package;

#if windows
@:buildXml('
<target id="haxe">
    <lib name="dwmapi.lib" if="windows" />
</target>
')

@:cppFileCode('
#include <Windows.h>
#include <dwmapi.h>
')
#end

class WindowsUtils
{
    #if windows
    @:functionCode('
        int darkMode = enable ? 1 : 0;

        HWND window = FindWindowA(NULL, title.c_str());
        // Look for child windows if top level aint found
        if (window == NULL) window = FindWindowExA(GetActiveWindow(), NULL, NULL, title.c_str());

        if (window != NULL && S_OK != DwmSetWindowAttribute(window, 19, &darkMode, sizeof(darkMode))) {
            DwmSetWindowAttribute(window, 20, &darkMode, sizeof(darkMode));
        }
    ')
    #end
    public static function setDarkMode(title:String, enable:Bool) {}
}