package;

import InitialState;
import MenuState;
import MortimerShader;
import VhsShader;

import flixel.FlxCamera;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.math.FlxMath;
import flixel.sound.FlxSound;
import flixel.text.FlxText;
import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.tweens.FlxTween;
import flixel.ui.FlxBar;
import flixel.util.FlxColor;
import flixel.util.FlxStringUtil;
import flixel.util.FlxTimer;

import openfl.filters.ShaderFilter;

class PlayState extends FlxState
{
	var camCamera:FlxCamera;
	var camUI:FlxCamera;
	var camShader:VhsShader;

	var office:FlxSprite;
    var curTimeTxt:FlxText;
    var moneyTxt:FlxText;
    var temperatureTxt:FlxText;
    var powerTxt:FlxText;
	
	var skittles:FlxSprite; // rest in peace Mixlas <3

	var camButtons:FlxTypedGroup<FlxSprite>;
	var dollars:FlxTypedGroup<FlxSprite>;

	var cams:FlxSprite;
    var camNameTxt:FlxText;
    var sysNameTxt:FlxText;
	var camLayout:FlxSprite;
	
	var shopburger:FlxSprite;
    var shopburgerprice:FlxText;
	var shopweed:FlxSprite;
    var shopweedprice:FlxText;
	var shopbeer:FlxSprite;
    var shopbeerprice:FlxText;
	
	var candy:FlxSprite;
	var chester:FlxSprite;
	var scrapbaby:FlxSprite;
	var toyfreddy:FlxSprite;
	var mrhugs:FlxSprite;
	var vinnie:FlxSprite;
	var bonnie:FlxSprite;
	var bonnieOffice:FlxSprite;
	var bonnieOfficeHitboxL:FlxSprite;
	var bonnieOfficeHitboxR:FlxSprite;
	var elchip:FlxSprite;
	var elchipMusic:FlxSound;
    var ffoxy:FlxText;
	var lolbit:FlxSprite;
	var lolbitNoise:FlxSound;
	var springtrap:FlxSprite;
	var springtrapOffice:FlxSprite;
	var springtrapOfficeHitboxR:FlxSprite;
	var gfreddy:FlxSprite;
	var nightmare:FlxSprite;
	var chica:FlxSprite;
	var bones5:FlxSprite;
    var bones5question:FlxText;
    var bones5answer1:FlxText;
    var bones5answer2:FlxText;
    var bones5answer3:FlxText;
	var bear5:FlxSprite;
	var bear5attack:FlxSprite;
	var phoneguy:FlxSprite;
	var phoneguyMusic:FlxSound;
	var sfreddyl:FlxSprite;
	var sfreddyr:FlxSprite;
	var helpy:FlxSprite;
	var helpyMusic:FlxSound;
	var afton:FlxSprite;
	var cindy:FlxSprite;
	var gregory:FlxSprite;
	var gregorySummon:FlxSprite;
	
	var flumpty:FlxSprite;
	var flumptyHead:FlxSprite;
	var mortimerShader:MortimerShader;
	var omc:FlxSprite;
	var omcfish:FlxSprite;
	var omcerror:FlxSprite;
	var omcHitbox:FlxSprite;
	var sans:FlxSprite;
	var sansHitbox:FlxSprite;
	var violet:FlxSprite;

	var camSystemButton:FlxSprite;
	var ventSystemButton:FlxSprite;
	var lureButton:FlxSprite;
	var musicButton:FlxSprite;
	var musicBar:FlxBar;
	var snareButton:FlxSprite;
	
	var leftSnare:FlxSprite;
	var rightSnare:FlxSprite;

	var ldoorHitbox:FlxSprite;
	var rdoorHitbox:FlxSprite;
	var windowHitbox:FlxSprite;

	var panel:FlxSprite;
	var monitor:FlxSprite;

	override public function create()
	{
		camCamera = new FlxCamera(0, 0, FlxG.width, FlxG.height);
		camCamera.bgColor = 0;
		FlxG.cameras.add(camCamera, false);
		camCamera.visible = false;
		
		camUI = new FlxCamera(0, 0, FlxG.width, FlxG.height);
		camUI.bgColor = 0;
		FlxG.cameras.add(camUI, false);
		
		camShader = new VhsShader();
		mortimerShader = new MortimerShader();
		camCamera.filters = [new ShaderFilter(camShader), new ShaderFilter(mortimerShader)];

		office = new FlxSprite(-120, -2160).loadGraphic('assets/images/Office.png');
		office.updateHitbox();
		add(office);

		skittles = new FlxSprite(-180, 30).loadGraphic('assets/images/Skittles.png');
		skittles.updateHitbox();
		add(skittles);
		
		sans = new FlxSprite(-120).loadGraphic('assets/images/characters/gregory/sans/Yeah.png');
		sans.updateHitbox();
		add(sans);

		sansHitbox = new FlxSprite(620, 500).makeGraphic(70, 100, FlxColor.RED);
		sansHitbox.updateHitbox();
		sansHitbox.alpha = 0;
		add(sansHitbox);

		helpy = new FlxSprite(600, 335).loadGraphic('assets/images/characters/helpy/Idle.png');
		helpy.scale.set(0.3, 0.3);
		helpy.updateHitbox();
		helpy.visible = false;
		add(helpy);

		helpyMusic = FlxG.sound.load('assets/sounds/helpy.ogg', 1, true);

		nightmare = new FlxSprite(-120, 0).loadGraphic('assets/images/characters/nightmare/LDoor.png');
		nightmare.updateHitbox();
		nightmare.visible = false;
		add(nightmare);

		bonnieOffice = new FlxSprite(-120, 0).loadGraphic('assets/images/characters/bonnie/LVent.png');
		bonnieOffice.updateHitbox();
		bonnieOffice.visible = false;
		add(bonnieOffice);

		springtrapOffice = new FlxSprite(-120, 0).loadGraphic('assets/images/characters/springtrap/RVent.png');
		springtrapOffice.updateHitbox();
		springtrapOffice.visible = false;
		add(springtrapOffice);
		
		bonnieOfficeHitboxL = new FlxSprite(130, 200).makeGraphic(120, 100, FlxColor.RED);
		bonnieOfficeHitboxL.updateHitbox();
		bonnieOfficeHitboxL.alpha = 0;
		add(bonnieOfficeHitboxL);
		
		bonnieOfficeHitboxR = new FlxSprite(930, 200).makeGraphic(120, 100, FlxColor.RED);
		bonnieOfficeHitboxR.updateHitbox();
		bonnieOfficeHitboxR.alpha = 0;
		add(bonnieOfficeHitboxR);
		
		springtrapOfficeHitboxR = new FlxSprite(930, 200).makeGraphic(120, 100, FlxColor.RED);
		springtrapOfficeHitboxR.updateHitbox();
		springtrapOfficeHitboxR.alpha = 0;
		add(springtrapOfficeHitboxR);

		scrapbaby = new FlxSprite(600, 200).loadGraphic('assets/images/characters/scrapbaby/Yeah.png');
		scrapbaby.scale.set(0.8, 0.8);
		scrapbaby.updateHitbox();
		scrapbaby.visible = false;
		if(InitialState.aiLevels[3] > 0) add(scrapbaby);

		flumpty = new FlxSprite(200, 300).loadGraphic('assets/images/characters/gregory/flumpty/Yeah.png');
		flumpty.updateHitbox();
		flumpty.visible = false;
		add(flumpty);
		
		toyfreddy = new FlxSprite(0, 150).loadGraphic('assets/images/characters/toyfreddy/Yeah.png');
		toyfreddy.scale.set(0.54, 0.54);
		toyfreddy.updateHitbox();
		toyfreddy.visible = false;
		if(InitialState.aiLevels[4] > 0) add(toyfreddy);
		
		chica = new FlxSprite().loadGraphic('assets/images/characters/chica/Yeah.png');
		chica.updateHitbox();
		chica.visible = false;
		if(InitialState.aiLevels[15] > 0) add(chica);
		
		afton = new FlxSprite(0, 100).loadGraphic('assets/images/characters/afton/Normal.png');
		afton.updateHitbox();
		if(InitialState.aiLevels[22] > 0) add(afton);
		
		gfreddy = new FlxSprite().loadGraphic('assets/images/characters/gfreddy/Yeah.png');
		gfreddy.updateHitbox();
		gfreddy.visible = false;
		gfreddy.alpha = MenuState.rehabOn ? 1 : 0.5;
		if(MenuState.rehabOn) 
		{
			gfreddy.loadGraphic('assets/images/characters/gfreddy/Rehab.png');
		}
		if(InitialState.aiLevels[13] > 0 && !MenuState.rehabOn) add(gfreddy);
		
		mrhugs = new FlxSprite(-350, 150).loadGraphic('assets/images/characters/mrhugs/Yeah.png');
		mrhugs.scale.set(0.9, 0.9);
		mrhugs.updateHitbox();
		mrhugs.visible = false;
		if(InitialState.aiLevels[5] > 0) add(mrhugs);
		
		vinnie = new FlxSprite().loadGraphic('assets/images/characters/vinnie/Yeah.png');
		if(MenuState.rehabOn) vinnie.scale.set(0.15, 0.15); else vinnie.scale.set(0.2, 0.2);
		vinnie.updateHitbox();
		if(InitialState.aiLevels[6] > 0) add(vinnie);

		if(MenuState.rehabOn) add(gfreddy);

		monitor = new FlxSprite().loadGraphic('assets/images/Monitor.png');
		monitor.frames = FlxAtlasFrames.fromSparrow('assets/images/Monitor.png', 'assets/images/Monitor.xml');
		monitor.animation.addByPrefix('flip', 'flip', 24, false);
		monitor.updateHitbox();
		monitor.visible = false;
		add(monitor);

		cams = new FlxSprite().loadGraphic('assets/images/cams/Stage.png');
		cams.updateHitbox();
		cams.cameras = [camCamera];
		add(cams);
		
		shopburger = new FlxSprite(100, 100).loadGraphic('assets/images/burger.png');
		shopburger.scale.set(0.1, 0.1);
		shopburger.updateHitbox();
		shopburger.cameras = [camCamera];
		add(shopburger);
		
		shopburgerprice = new FlxText(100, 70, 200, "$5");
		shopburgerprice.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		shopburgerprice.borderSize = 2;
		shopburgerprice.cameras = [camCamera];
		add(shopburgerprice);
		
		shopweed = new FlxSprite(100, 260).loadGraphic('assets/images/weed.png');
		shopweed.scale.set(0.15, 0.15);
		shopweed.updateHitbox();
		shopweed.cameras = [camCamera];
		add(shopweed);
		
		shopweedprice = new FlxText(100, 230, 200, "$5");
		shopweedprice.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		shopweedprice.borderSize = 2;
		shopweedprice.cameras = [camCamera];
		add(shopweedprice);
		
		shopbeer = new FlxSprite(100, 420).loadGraphic('assets/images/beer.png');
		shopbeer.updateHitbox();
		shopbeer.cameras = [camCamera];
		add(shopbeer);
		
		shopbeerprice = new FlxText(100, 390, 200, "$0");
		shopbeerprice.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		shopbeerprice.borderSize = 2;
		shopbeerprice.cameras = [camCamera];
		add(shopbeerprice);

		chester = new FlxSprite().loadGraphic('assets/images/characters/chester/Phase1.png');
		chester.updateHitbox();
		chester.cameras = [camCamera];
		if(InitialState.aiLevels[2] > 0) add(chester);
		
		sfreddyl = new FlxSprite().loadGraphic('assets/images/characters/sfreddy/LeftHall.png');
		sfreddyl.updateHitbox();
		sfreddyl.cameras = [camCamera];
		sfreddyl.alpha = 0;
		if(InitialState.aiLevels[20] > 0) add(sfreddyl);
		
		sfreddyr = new FlxSprite().loadGraphic('assets/images/characters/sfreddy/RightHall.png');
		sfreddyr.updateHitbox();
		sfreddyr.cameras = [camCamera];
		sfreddyr.alpha = 0;
		if(InitialState.aiLevels[20] > 0) add(sfreddyr);

		candy = new FlxSprite().loadGraphic('assets/images/characters/candy/Stage.png');
		candy.updateHitbox();
		candy.cameras = [camCamera];
		if(InitialState.aiLevels[0] > 0) add(candy);
		
		ffoxy = new FlxText(100, 400, 600, "");
		ffoxy.setFormat("assets/fonts/OCRAEXT.TTF", 40, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		ffoxy.borderSize = 3;
		ffoxy.cameras = [camCamera];
		add(ffoxy);

		bones5 = new FlxSprite().loadGraphic('assets/images/characters/bones5/Yeah.png');
		bones5.updateHitbox();
		bones5.cameras = [camCamera];
		if(InitialState.aiLevels[16] > 0) add(bones5);
		
		bones5question = new FlxText(100, 400, 1000, "");
		bones5question.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		bones5question.borderSize = 2;
		bones5question.cameras = [camCamera];
		add(bones5question);
		
		bones5answer1 = new FlxText(100, 430, 1000, "");
		bones5answer1.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		bones5answer1.borderSize = 2;
		bones5answer1.cameras = [camCamera];
		bones5answer1.ID = 0;
		add(bones5answer1);
		
		bones5answer2 = new FlxText(100, 460, 1000, "");
		bones5answer2.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		bones5answer2.borderSize = 2;
		bones5answer2.cameras = [camCamera];
		bones5answer2.ID = 1;
		add(bones5answer2);
		
		bones5answer3 = new FlxText(100, 490, 1000, "");
		bones5answer3.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left", FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		bones5answer3.borderSize = 2;
		bones5answer3.cameras = [camCamera];
		bones5answer3.ID = 2;
		add(bones5answer3);
		
		flumptyHead = new FlxSprite(0, 300).loadGraphic('assets/images/characters/gregory/flumpty/Head.png');
		flumptyHead.updateHitbox();
		flumptyHead.cameras = [camCamera];
		flumptyHead.visible = false;
		add(flumptyHead);
		
		cindy = new FlxSprite().loadGraphic('assets/images/characters/cindy/Yeah.png');
		cindy.updateHitbox();
		cindy.cameras = [camCamera];
		cindy.visible = false;
		if(InitialState.aiLevels[23] > 0) add(cindy);
		
		bear5 = new FlxSprite().loadGraphic('assets/images/characters/bear5/Yeah.png');
		bear5.updateHitbox();
		bear5.cameras = [camCamera];
		bear5.visible = false;
		if(InitialState.aiLevels[17] > 0) add(bear5);

		dollars = new FlxTypedGroup();
		dollars.cameras = [camCamera];
		add(dollars);

		for(i in 0...7)
		{
			var dollHair:FlxSprite = new FlxSprite().loadGraphic('assets/images/dollar.png');
			dollars.add(dollHair);
		}

		camLayout = new FlxSprite().loadGraphic('assets/images/mapLayout.png');
		camLayout.updateHitbox();
		camLayout.screenCenter();
		camLayout.cameras = [camCamera];
		add(camLayout);
		
		camNameTxt = new FlxText(800, 280, 400, "STAGE");
		camNameTxt.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left");
		camNameTxt.cameras = [camCamera];
		add(camNameTxt);
		
		sysNameTxt = new FlxText(800, 240, 450, "AC");
		sysNameTxt.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "right");
		sysNameTxt.cameras = [camCamera];
		add(sysNameTxt);

		camSystemButton = new FlxSprite(1060, 80).loadGraphic('assets/images/camButton.png');
		camSystemButton.updateHitbox();
		camSystemButton.cameras = [camCamera];
		add(camSystemButton);

		ventSystemButton = new FlxSprite(1060, 160).loadGraphic('assets/images/ventButton.png');
		ventSystemButton.updateHitbox();
		ventSystemButton.cameras = [camCamera];
		add(ventSystemButton);
		
		lureButton = new FlxSprite(670, 320).loadGraphic('assets/images/lureButton.png');
		lureButton.updateHitbox();
		lureButton.cameras = [camCamera];
		add(lureButton);
		
		musicButton = new FlxSprite(670, 390).loadGraphic('assets/images/musicButton.png');
		musicButton.updateHitbox();
		musicButton.cameras = [camCamera];
		add(musicButton);

		musicBar = new FlxBar(670, 460, LEFT_TO_RIGHT, 85, 15, this, 'musicHealth', 0, 15);
		musicBar.createFilledBar(FlxColor.BLACK, FlxColor.WHITE);
		musicBar.cameras = [camCamera];
		add(musicBar);

		snareButton = new FlxSprite(670, 320).loadGraphic('assets/images/snareButton.png');
		snareButton.updateHitbox();
		snareButton.cameras = [camCamera];
		add(snareButton);
		
		camButtons = new FlxTypedGroup();
		camButtons.cameras = [camCamera];
		add(camButtons);

		createCamButton(770, 320, 0);
		createCamButton(930, 320, 1);
		createCamButton(1090, 320, 2);
		createCamButton(770, 490, 3);
		createCamButton(930, 490, 4);
		createCamButton(1090, 490, 5);
		createCamButton(670, 560, 6);
		createCamButton(770, 560, 7);
		createCamButton(930, 560, 8);
		createCamButton(1090, 560, 9);
		createCamButton(1190, 560, 10);
		createCamButton(770, 650, 11);
		createCamButton(1090, 650, 12);

		bonnie = new FlxSprite(970 - 25, 340 - 30).loadGraphic('assets/images/characters/bonnie/Yeah.png');
		bonnie.updateHitbox();
		bonnie.cameras = [camCamera];
		if(InitialState.aiLevels[7] > 0) add(bonnie);
		
		springtrap = new FlxSprite(970 - 25, 340 - 30).loadGraphic('assets/images/characters/springtrap/Yeah.png');
		springtrap.updateHitbox();
		springtrap.cameras = [camCamera];
		if(InitialState.aiLevels[12] > 0) add(springtrap);
		
		leftSnare = new FlxSprite(910, 650).makeGraphic(10, 49, FlxColor.RED);
		leftSnare.updateHitbox();
		leftSnare.alpha = 0.5;
		leftSnare.cameras = [camCamera];
		add(leftSnare);

		rightSnare = new FlxSprite(1004, 650).makeGraphic(10, 49, FlxColor.RED);
		rightSnare.updateHitbox();
		rightSnare.alpha = 0.5;
		rightSnare.cameras = [camCamera];
		add(rightSnare);
		
		bear5attack = new FlxSprite().loadGraphic('assets/images/characters/bear5/CamsDead.png');
		bear5attack.updateHitbox();
		bear5attack.cameras = [camCamera];
		bear5attack.visible = false;
		if(InitialState.aiLevels[17] > 0) add(bear5attack);

		ldoorHitbox = new FlxSprite(130, 330).makeGraphic(120, 250, FlxColor.RED);
		ldoorHitbox.updateHitbox();
		ldoorHitbox.alpha = 0;
		add(ldoorHitbox);
		
		rdoorHitbox = new FlxSprite(940, 330).makeGraphic(120, 250, FlxColor.RED);
		rdoorHitbox.updateHitbox();
		rdoorHitbox.alpha = 0;
		add(rdoorHitbox);
		
		windowHitbox = new FlxSprite(470, 290).makeGraphic(260, 130, FlxColor.RED);
		windowHitbox.updateHitbox();
		windowHitbox.alpha = 0;
		add(windowHitbox);

		gregory = new FlxSprite().loadGraphic('assets/images/characters/gregory/Yeah.png');
		if(MenuState.rehabOn) gregory.loadGraphic('assets/images/characters/gregory/Rehab.png');
		gregory.updateHitbox();
		gregory.screenCenter();
		gregory.cameras = [camUI];
		add(gregory);

		gregorySummon = new FlxSprite(400, 400).loadGraphic('assets/images/icons/' + (gregoryChoice + 25) + '.png');
		gregorySummon.updateHitbox();
		gregorySummon.cameras = [camUI];
		if(!MenuState.rehabOn) add(gregorySummon);

		moneyTxt = new FlxText(20, 20, 1280, "$0");
		moneyTxt.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left");
		moneyTxt.cameras = [camUI];
		add(moneyTxt);

		temperatureTxt = new FlxText(20, 670, 1280, "60°F");
		temperatureTxt.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "left");
		temperatureTxt.cameras = [camUI];
		add(temperatureTxt);

		curTimeTxt = new FlxText(0, 20, 1280, "0:00.00");
		curTimeTxt.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "center");
		curTimeTxt.cameras = [camUI];
		add(curTimeTxt);

		powerTxt = new FlxText(-20, 20, 1280, "Power Left: 100%");
		powerTxt.setFormat("assets/fonts/OCRAEXT.TTF", 30, FlxColor.WHITE, "right");
		powerTxt.cameras = [camUI];
		add(powerTxt);

		panel = new FlxSprite(60, 630).loadGraphic('assets/images/Panel.png');
		panel.updateHitbox();
		panel.cameras = [camUI];
		add(panel);
		
		phoneguy = new FlxSprite().loadGraphic('assets/images/characters/phoneguy/Yeah.png');
		phoneguy.updateHitbox();
		phoneguy.visible = false;
		phoneguy.cameras = [camUI];
		add(phoneguy);

		phoneguyMusic = FlxG.sound.load('assets/sounds/phoneguy.ogg', 1, true);
		
		omc = new FlxSprite(100, 100).loadGraphic('assets/images/characters/gregory/omc/Yeah.png');
		omc.scale.set(0.75, 0.75);
		omc.updateHitbox();
		omc.visible = false;
		omc.cameras = [camUI];
		add(omc);

		omcfish = new FlxSprite(150, omc.y + omc.height - 40).loadGraphic('assets/images/characters/gregory/omc/Fish.png');
		omcfish.scale.set(0.75, 0.75);
		omcfish.updateHitbox();
		omcfish.visible = false;
		omcfish.cameras = [camUI];
		add(omcfish);

		omcHitbox = new FlxSprite(omc.x + (omc.width / 2), omc.y + omc.height - 40).makeGraphic(10, 10, FlxColor.RED);
		omcHitbox.updateHitbox();
		omcHitbox.alpha = 0;
		omcHitbox.cameras = [camUI];
		add(omcHitbox);
		
		omcerror = new FlxSprite(120, 600).loadGraphic('assets/images/characters/gregory/omc/Error.png');
		omcerror.updateHitbox();
		omcerror.visible = false;
		omcerror.cameras = [camUI];
		add(omcerror);

		lolbit = new FlxSprite().loadGraphic('assets/images/characters/lolbit/BetterThanFrickbearsLolbit.png');
		lolbit.scale.set(0.5, 0.5);
		lolbit.updateHitbox();
		lolbit.screenCenter();
		lolbit.visible = false;
		lolbit.cameras = [camUI];
		add(lolbit);

		lolbitNoise = FlxG.sound.load('assets/sounds/lolbit.ogg', 1, true);
		
		elchip = new FlxSprite().loadGraphic('assets/images/characters/elchip/0.png');
		elchip.updateHitbox();
		elchip.screenCenter();
		elchip.visible = false;
		elchip.cameras = [camUI];
		add(elchip);

		elchipMusic = FlxG.sound.load('assets/sounds/elchip.ogg', 1, true);

		violet = new FlxSprite().loadGraphic('assets/images/characters/gregory/violet/Yeah.png');
		violet.scale.set(5.15, 5.15);
		violet.updateHitbox();
		violet.screenCenter();
		violet.visible = false;
		violet.cameras = [camUI];
		add(violet);

		if (FlxG.sound.music == null) FlxG.sound.playMusic('assets/sounds/ambience.ogg', 0.7, true);

		if(MenuState.rehabOn)
		{
			FlxG.camera.color = FlxColor.RED;
			camCamera.color = FlxColor.RED;
			camUI.color = FlxColor.RED;
		}

		if(MenuState.fentOn) FlxG.timeScale = 4.0;

		super.create();

		camUI.flash(FlxColor.BLACK, 2);
	}

	function createCamButton(x:Float, y:Float, id:Int)
	{
		var camButton:FlxSprite = new FlxSprite(x, y).loadGraphic('assets/images/mapButton.png');
		camButton.updateHitbox();
		camButton.ID = id;
		camButtons.add(camButton);
	}

	var canClick = true;
	var flipIt = true;
	var curState = 'office';

	var curCam = 1;
	var curTime = 0.0;
	var power = 100.0;
	var money = 0;
	var temp = 60.0;

	var musicHealth = 15;
	var trueMusicHealth = 1500.0;

	var curVent = 0;
	
	var viewingVents = false;
	var sysActive = 1;

	var camNames = [
		"STORAGE",
		"STAGE",
		"LAB",
		"CHESTER'S ROOM",
		"7/11",
		"PUPPET BOX",
		"BONES'S ROOM",
		"FUNTIME COVE",
		"WINDER",
		"OTHER COVE",
		"THE STASH",
		"LEFT HALL",
		"RIGHT HALL"
	];

	var sysNames = [
		"AC",
		"HEATER",
		"GENERATOR"
	];

	var possibleVentLocationsX = [
		800,
		960,
		1120,
		800,
		1120,
		800,
		960,
		1120,
		800,
		900,
		1020,
		1120
	];

	var possibleVentLocationsY = [
		340,
		340,
		340,
		510,
		510,
		590,
		590,
		590,
		670,
		670,
		670,
		670
	];

	var ldoorClosed = false;
	var rdoorClosed = false;
	var windowClosed = false;

	var hasBurger = false;
	var hasWeed = false;

	var luredCam = -1;
	var lureTimer = 0.0;

	public static var whoKilledU = 0;

	var candyCam = 1;
	var candyStashed = false;
	var candyIntervalTimer = 0.0;
	var candyKillTimer = 0.0;
	
	var freddyAttackTimer = 0.0;
	var freddyKillTimer = 0.0;
	var freddyDoor = 0;
	var freddyRunning = false;
	var freddyGoingAround = false;
	
	var chesterCam = 3;
	var chesterPhase = 1;
	var chesterIntervalTimer = 0.0;
	var chesterKillTimer = 0.0;

	var scrapbabyIntervalTimer = 0.0;
	var scrapbabyKillTimer = 0.0;

	var toyfreddyIntervalTimer = 0.0;
	var toyfreddyKillTimer = 0.0;
	
	var mrhugsIntervalTimer = 0.0;
	var mrHugsEvil = false;
	
	var vinnieTimer = 0.0;
	var vinnieAnger = 0.0;

	var bonnieLocation = 1;
	var bonnieIntervalTimer = 0.0;
	var bonnieKillTimer = 0.0;
	var bonnieLVent = false;
	var bonnieRVent = false;
	
	var elchipIntervalTimer = 0.0;

	var ffoxyTime = MenuState.rehabOn ? 1 : FlxG.random.int(1, 3);

	var lolbitIntervalTimer = 0.0;
	var lolbitLPressed = false;
	var lolbitOPressed = false;
	
	var springtrapLocation = 1;
	var springtrapIntervalTimer = 0.0;
	var springtrapKillTimer = 0.0;
	var springtrapRVent = false;
	
	var gfreddyIntervalTimer = 0.0;
	var gfreddyKillTimer = 0.0;
	var gfreddyInOffice = false;

	var nightmareIntervalTimer = 0.0;
	var nightmareKillTimer = 0.0;
	var nightmareDoor = 0;
	
	var chicaIntervalTimer = 0.0;
	var chicaKillTimer = 0.0;
	
	var bones5IntervalTimer = 0.0;
	var bones5KillTimer = 0.0;
	var bones5questions = [
		"What is Bones named after?",
		"What max mode did Markiplier cheat?",
		"What max mode in this game turns everything red?",
		"What camera do you stay on in True Old Strat?",
		"Who made the mimic?"
	];
	var bones5questionsrehab = [
		"Who verified Oblivion?",
		"When was FNAF 1 released?",
		"What is Shadow Bonnie's legal name?",
		"What is Bones's real life 1st name?",
		"What is Soda's hardest max mode?"
	];
	var bones5answers1 = [
		"His dog",
		"50/20",
		"Fent Fenatic",
		"1A",
		"Edwin"
	];
	var bones5answers1rehab = [
		"serdnALof",
		"August 8th, 2014",
		"RWQSFAXFXC",
		"Aiden",
		"play the max mode"
	];
	var bones5answers2 = [
		"His cat",
		"4/20",
		"Rehabilitation",
		"1C",
		"Ralph"
	];
	var bones5answers2rehab = [
		"mirk8lik3",
		"September 15th, 2014",
		"RWQFSFASXC",
		"Mason",
		"Hopeless Pursuit"
	];
	var bones5answers3 = [
		"sans",
		"10/20",
		"Cokeless Pursuit",
		"4B",
		"William"
	];
	var bones5answers3rehab = [
		"TheBones5",
		"June 7th, 2014",
		"RWQFSFASCX",
		"Athan",
		"4/20"
	];
	var bones5correctanswers = [0, 2, 1, 1, 0];
	var bones5correctanswersrehab = [1, 0, 1, 2, 0];
	var bones5curquestion = 0;
	var bones5curanswer = 0;
	
	var bear5camera = 0;
	var bear5IntervalTimer = 0.0;
	var bear5KillTimer = 0.0;
	var bear5InCams = false;
	var bear5DeadTimer = 0.0;

	var scraptrapIntervalTimer = 0.0;
	var scraptrapKillTimer = 0.0;
	var scraptrapDoor = 0;
	var scraptrapSpongebob = 0;
	var scraptrapAtDoor = false;
	
	var phoneguyIntervalTimer = 0.0;
	var phoneguyspeedX = 300;
	var phoneguyspeedY = 300;
	
	var helpyShowUp = FlxG.random.int(1, 300);
	var helpyIntervalTimer = 0.0;
	var helpyChudTimer = 0.0;
	var helpyDead = false;

	var aftonClear = false;
	
	var cindycamera = -1;
	var cindyIntervalTimer = 0.0;
	var cindyKillTimer = 0.0;

	var gregoryTimer = 0.0;
	var gregoryChoice = FlxG.random.int(0, 4);

	var flumptyAI = 0;
	var flumptycamera = -1;
	var flumptyIntervalTimer = 0.0;
	var flumptyKillTimer = 0.0;

	var mortimerAI = 0;
	var mortimercamera = -1;
	var mortimerIntervalTimer = 0.0;
	var mortimerLookTimer = 0.0;

	var omcAI = 0;
	var omcIntervalTimer = 0.0;
	var omcChudTimer = 0.0;
	var omcCamTimer = 0.0;
	var omcfishspeed = 500;

	var sansAI = 0;
	var sansProgress = 0.0;
	var sansProgressed = false;
	var sansKillState = false;

	var violetAI = 0;

	override public function update(elapsed:Float)
	{
		if(mortimercamera < 0) curTime += elapsed;
		curTimeTxt.text = FlxStringUtil.formatTime(curTime, true);
		
		violet.visible = false;

		if(FlxG.mouse.justPressed && canClick && curState == 'office')
		{
			if(FlxG.mouse.overlaps(ldoorHitbox) || FlxG.mouse.overlaps(windowHitbox) || FlxG.mouse.overlaps(rdoorHitbox))
			{
				FlxG.sound.play("assets/sounds/door.ogg");
			}

			if(FlxG.mouse.overlaps(ldoorHitbox))
			{
				office.y = 0;
				ldoorClosed = true;
			}
			else if(FlxG.mouse.overlaps(rdoorHitbox))
			{
				office.y = -1440;
				rdoorClosed = true;
			}
			else if(FlxG.mouse.overlaps(windowHitbox))
			{
				office.y = -720;
				windowClosed = true;
			}
		}

		if(FlxG.mouse.pressed && canClick && curState == 'office')
		{
			if(!FlxG.mouse.overlaps(ldoorHitbox) && !FlxG.mouse.overlaps(windowHitbox) && !FlxG.mouse.overlaps(rdoorHitbox))
			{
				ldoorClosed = false;
				rdoorClosed = false;
				windowClosed = false;
				office.y = -2160;
			}
		}

		if(FlxG.mouse.released && curState == 'office')
		{
			ldoorClosed = false;
			rdoorClosed = false;
			windowClosed = false;
			office.y = -2160;
		}

		if(FlxG.mouse.overlaps(panel))
		{
			if(canClick && flipIt && !omcerror.visible)
			{
				FlxG.sound.play("assets/sounds/flip.ogg");
				canClick = false;
				monitor.visible = true;

				if(curState == 'office')
				{
					monitor.animation.play('flip', true, true);
					curState = '';
					new FlxTimer().start(0.33, function(_) {
						showCamShit();
						createMoney();
						curState = 'monitor';
						canClick = true;
					});
				}
				if(curState == 'monitor')
				{
					showCamShit();
					monitor.animation.play('flip', true);
					curState = '';
					new FlxTimer().start(0.33, function(_) {
						curState = 'office';
						canClick = true;
					});
				}
			}

			flipIt = false;
		}
		else
		{
			flipIt = true;
		}

		camButtons.forEach(function(shit:FlxSprite) 
		{
			if(curState == 'monitor' && !viewingVents && FlxG.mouse.overlaps(shit) && FlxG.mouse.justPressed && canClick)
			{
				curCam = shit.ID;
				camNameTxt.text = camNames[curCam];
				FlxG.sound.play("assets/sounds/cam.ogg");
				
				createMoney();

				switch(curCam)
				{
					case 0: cams.loadGraphic('assets/images/cams/Storage.png');
					case 1: cams.loadGraphic('assets/images/cams/Stage.png');
					case 2: cams.loadGraphic('assets/images/cams/Lab.png');
					case 3: cams.loadGraphic('assets/images/cams/Chester.png');
					case 4: cams.loadGraphic('assets/images/cams/711.png');
					case 5: cams.loadGraphic('assets/images/cams/Box.png');
					case 6: cams.loadGraphic('assets/images/cams/Bones.png');
					case 7: cams.loadGraphic('assets/images/cams/Cove.png');
					case 8: cams.loadGraphic('assets/images/cams/Winder.png');
					case 9: cams.loadGraphic('assets/images/cams/Freddy.png');
					case 10: cams.loadGraphic('assets/images/cams/Stash.png');
					case 11: cams.loadGraphic('assets/images/cams/LeftHall.png');
					case 12: cams.loadGraphic('assets/images/cams/RightHall.png');
				}
			}
		});

		candyStuff(elapsed);
		freddyStuff(elapsed);
		chesterStuff(elapsed);
		scrapbabyStuff(elapsed);
		toyfreddyStuff(elapsed);
		mrhugsStuff(elapsed);
		vinnieStuff(elapsed);
		bonnieStuff(elapsed);
		elchipStuff(elapsed);
		marionetteStuff(elapsed);
		ffoxyStuff(elapsed);
		lolbitStuff(elapsed);
		springtrapStuff(elapsed);
		gfreddyStuff(elapsed);
		nightmareStuff(elapsed);
		chicaStuff(elapsed);
		bones5Stuff(elapsed);
		bear5Stuff(elapsed);
		scraptrapStuff(elapsed);
		phoneguyStuff(elapsed);
		sfreddyStuff(elapsed);
		helpyStuff(elapsed);
		aftonStuff(elapsed);
		cindyStuff(elapsed);
		gregoryStuff(elapsed);
		flumptyStuff(elapsed);
		mortimerStuff(elapsed);
		omcStuff(elapsed);
		sansStuff(elapsed);
		violetStuff(elapsed);

		dollars.forEach(function(shit:FlxSprite) 
		{
			if(curState == 'monitor' && !viewingVents && FlxG.mouse.overlaps(shit) && FlxG.mouse.justPressed && canClick)
			{
				FlxG.sound.play("assets/sounds/money.ogg", 0.7);

				shit.x = -200;
				money += 1;
			}
		});
		moneyTxt.text = "$" + money;
		
		if(FlxG.mouse.justPressed && canClick && curState == 'monitor' && !viewingVents && FlxG.mouse.overlaps(lureButton) && lureTimer <= 0)
		{
			luredCam = curCam;
			lureTimer = 10;
		}
		lureTimer -= elapsed;
		if(lureTimer <= 0) luredCam = -1;

		if(curState == 'monitor' && FlxG.mouse.overlaps(shopburger) && FlxG.mouse.justPressed && canClick && shopburger.visible)
		{
			if(money < 5)
			{
				FlxG.sound.play("assets/sounds/notEnough.ogg");
			}
			else
			{
				FlxG.sound.play("assets/sounds/buy.ogg");
				FlxG.sound.play("assets/sounds/buy.ogg");
				money -= 5;
				hasBurger = true;
			}
		}

		if(curState == 'monitor' && FlxG.mouse.overlaps(shopweed) && FlxG.mouse.justPressed && canClick && shopweed.visible)
		{
			if(money < 5)
			{
				FlxG.sound.play("assets/sounds/notEnough.ogg");
			}
			else
			{
				FlxG.sound.play("assets/sounds/buy.ogg");
				FlxG.sound.play("assets/sounds/buy.ogg");
				money -= 5;
				hasWeed = true;
			}
		}

		if(curState == 'monitor' && FlxG.mouse.overlaps(camSystemButton) && FlxG.mouse.justPressed && canClick)
		{
			FlxG.sound.play("assets/sounds/cam.ogg");
			viewingVents = false;
		}

		if(curState == 'monitor' && FlxG.mouse.overlaps(ventSystemButton) && FlxG.mouse.justPressed && canClick)
		{
			FlxG.sound.play("assets/sounds/cam.ogg");
			viewingVents = true;
		}
		
		if(curState == 'monitor' && viewingVents && FlxG.mouse.overlaps(snareButton) && FlxG.mouse.justPressed && canClick)
		{
			FlxG.sound.play("assets/sounds/cam.ogg");
			curVent += 1;
			if(curVent > 1) curVent = 0;
		}

		if(curVent == 0)
		{
			leftSnare.alpha = 1;
			rightSnare.alpha = 0.5;
		}
		else
		{
			leftSnare.alpha = 0.5;
			rightSnare.alpha = 1;
		}

		if(viewingVents)
		{
			bonnie.alpha = 0.67;
			springtrap.alpha = 0.67;

			camButtons.visible = false;
			cams.visible = false;
			camNameTxt.visible = false;
			ffoxy.visible = false;
			dollars.visible = false;

			shopburger.visible = false;
    		shopburgerprice.visible = false;
			shopweed.visible = false;
    		shopweedprice.visible = false;
			shopbeer.visible = false;
    		shopbeerprice.visible = false;

			lureButton.visible = false;
			musicButton.visible = false;
			musicBar.visible = false;
			snareButton.visible = true;

			leftSnare.visible = true;
			rightSnare.visible = true;
		}
		else
		{
			bonnie.alpha = 0;
			springtrap.alpha = 0;

			camButtons.visible = true;
			cams.visible = true;
			camNameTxt.visible = true;
			if(curCam == 7) ffoxy.visible = true; else ffoxy.visible = false;
			dollars.visible = true;

			if(curCam == 4) shopburger.visible = true; else shopburger.visible = false;
    		if(curCam == 4) shopburgerprice.visible = true; else shopburgerprice.visible = false;
			if(curCam == 4) shopweed.visible = true; else shopweed.visible = false;
    		if(curCam == 4) shopweedprice.visible = true; else shopweedprice.visible = false;
			if(curCam == 4) shopbeer.visible = true; else shopbeer.visible = false;
    		if(curCam == 4) shopbeerprice.visible = true; else shopbeerprice.visible = false;
			
			if(lureTimer > 0) lureButton.visible = false; else lureButton.visible = true;
			if(curCam == 5) musicButton.visible = true; else musicButton.visible = false;
			if(curCam == 5) musicBar.visible = true; else musicBar.visible = false;
			snareButton.visible = false;
			
			leftSnare.visible = false;
			rightSnare.visible = false;
		}

		if(FlxG.keys.justPressed.ONE) sysActive = 1;
		if(FlxG.keys.justPressed.TWO) sysActive = 2;
		if(FlxG.keys.justPressed.THREE) sysActive = 3;
		
		sysNameTxt.text = sysNames[sysActive - 1];
		
		switch(sysActive)
		{
			case 1:
				temp -= elapsed * .5;
				if(temp < 60.0)
					temp = 60.0;
			case 2:
				temp += elapsed;
			case 3:
				power += elapsed * .5;
				if(power > 100.0)
					power = 100.0;

				temp += elapsed * .5;
		}

		temperatureTxt.text = Math.round(temp) + "°F";

		if(curState == 'monitor')
		{
			power -= elapsed * .5;
		}
		powerTxt.text = "Power Left: " + Math.round(power) + "%";

		if(temp > 120 || power < 0)
		{
			whoKilledU = -1;
			FlxG.switchState(LoseState.new);
		}
		
		if(FlxG.keys.justPressed.F2) FlxG.switchState(PlayState.new);
		if(FlxG.keys.justPressed.ESCAPE) FlxG.switchState(MenuState.new);

		super.update(elapsed);
		camShader.update(elapsed);

		if(curTime > 360) FlxG.switchState(WinState.new);
	}

	override public function destroy()
	{
		FlxG.sound.music.stop();
		FlxG.sound.music = null;
	}

	function showCamShit()
	{
		camCamera.visible = !camCamera.visible;
	}
	
	function candyStuff(elapsed:Float)
	{
		if(MenuState.rehabOn && !candyStashed)
		{
			candyStashed = true;
		}

		if(candyCam == 8 || candyCam == 11 || candyCam == 12)
		{
			candyKillTimer += elapsed;

			switch(candyCam)
			{
				case 8: 
					if(windowClosed) 
					{
						candyKillTimer = 0;
						FlxG.sound.play("assets/sounds/bonk.ogg");
						candyCam = 1; 
						
						money += 1;
					}
				case 11: 
					if(ldoorClosed) 
					{
						candyKillTimer = 0;
						FlxG.sound.play("assets/sounds/bonk.ogg");
						candyCam = 1; 

						money += 1;
					}
				case 12: 
					if(rdoorClosed) 
					{
						candyKillTimer = 0;
						FlxG.sound.play("assets/sounds/bonk.ogg");
						candyCam = 1; 
						
						money += 1;
					}
			}
			if(candyKillTimer > 5) 
			{
				whoKilledU = 0;
				FlxG.switchState(LoseState.new);
			}
		}

		if(candyCam != 8 && candyCam != 11 && candyCam != 12)
		{
			var candyInterval = candyStashed ? 1.25 : 5;
			candyIntervalTimer += elapsed;
			if(candyIntervalTimer > candyInterval)
			{
				candyIntervalTimer = elapsed;

				if(!candyStashed)
				{
					switch(candyCam)
					{
						case 0: 
							if(luredCam == 1) candyCam = 1; 
							if(luredCam == 3) candyCam = 3;
						case 1: 
							if(luredCam == 0) candyCam = 0; 
							if(luredCam == 2) candyCam = 2;
						case 2: 
							if(luredCam == 1) candyCam = 1; 
							if(luredCam == 5) candyCam = 5;
						case 3: 
							if(luredCam == 0) candyCam = 0; 
							if(luredCam == 7) candyCam = 7;
						case 5: 
							if(luredCam == 2) candyCam = 2; 
							if(luredCam == 9) candyCam = 9;
						case 7: 
							if(luredCam == 8) candyCam = 8; 
							if(luredCam == 11) candyCam = 11;
							if(luredCam == 3) candyCam = 3;
						case 9: 
							if(luredCam == 8) candyCam = 8; 
							if(luredCam == 12) candyCam = 12;
							if(luredCam == 5) candyCam = 5;
							if(luredCam == 10) candyCam = 10;
					}
				}

				if(FlxG.random.int(1, 60) < InitialState.aiLevels[0])
				{
					switch(candyCam)
					{
						case 0: 
							if(FlxG.random.int(1, 2) == 1) 
								candyCam = 1; 
							else 
								candyCam = 3;
						case 1: 
							if(FlxG.random.int(1, 2) == 1) 
								candyCam = 0; 
							else 
								candyCam = 2;
						case 2: 
							if(FlxG.random.int(1, 2) == 1) 
								candyCam = 1; 
							else 
								candyCam = 5;
						case 3: 
							if(FlxG.random.int(1, 2) == 1) 
								candyCam = 0; 
							else 
								candyCam = 7;
						case 5: 
							if(FlxG.random.int(1, 2) == 1) 
								candyCam = 2; 
							else 
								candyCam = 9;
						case 7: 
							if(FlxG.random.int(1, 3) == 1) 
								candyCam = 8; 
							else 
							{
								if(FlxG.random.int(1, 2) == 1) 
									candyCam = 11;
								else
									candyCam = 3;
							}
						case 9: 
							if(FlxG.random.int(1, 4) == 1) 
								candyCam = 8; 
							else 
							{
								if(FlxG.random.int(1, 3) == 1) 
									candyCam = 12;
								else
								{
									if(FlxG.random.int(1, 2) == 1) 
										candyCam = 5;
									else
										candyCam = 10;
								}
							}
						case 10: candyCam = 9; 
					}
				}
			}
		}
		switch(candyCam)
		{
			case 0: candy.loadGraphic('assets/images/characters/candy/Storage.png');
			case 1: candy.loadGraphic('assets/images/characters/candy/Stage.png');
			case 2: candy.loadGraphic('assets/images/characters/candy/Lab.png');
			case 3: candy.loadGraphic('assets/images/characters/candy/Chester.png');
			case 5: candy.loadGraphic('assets/images/characters/candy/Box.png');
			case 7: candy.loadGraphic('assets/images/characters/candy/Cove.png');
			case 8: candy.loadGraphic('assets/images/characters/candy/Winder.png');
			case 9: candy.loadGraphic('assets/images/characters/candy/Freddy.png');
			case 10: candy.loadGraphic('assets/images/characters/candy/Stash.png');
			case 11: candy.loadGraphic('assets/images/characters/candy/LeftHall.png');
			case 12: candy.loadGraphic('assets/images/characters/candy/RightHall.png');
		}

		if(candyCam == 10 && !candyStashed)
		{
			candyStashed = true;
		}
		if(candyCam != curCam || viewingVents)
		{
			candy.visible = false;
		}
		else
		{
			candy.visible = true;
		}
	}

	function freddyStuff(elapsed:Float)
	{
		freddyAttackTimer += elapsed;
		if(freddyAttackTimer > 10) 
		{
			freddyAttackTimer = elapsed;
			if(FlxG.random.int(1, 60) < InitialState.aiLevels[1])
			{
				freddyRunning = true;
				freddyDoor = FlxG.random.int(0, 1);
				if(freddyDoor == 0)
				{
					FlxG.sound.play("assets/sounds/fofrunningleft.ogg");
					FlxG.sound.play("assets/sounds/fofrunningleft.ogg");
				}
				else 
				{
					FlxG.sound.play("assets/sounds/fofrunningright.ogg");
					FlxG.sound.play("assets/sounds/fofrunningright.ogg");
				}
			}
		}

		if(freddyRunning)
		{
			freddyKillTimer += elapsed;
		}

		if(freddyKillTimer > 2) 
		{
			if(freddyDoor == 0)
			{
				if(!ldoorClosed)
				{
					whoKilledU = 1;
					FlxG.switchState(LoseState.new);
				}
				else
				{
					FlxG.sound.play("assets/sounds/bonk.ogg");
					money += 1;
					freddyKillTimer = 0;
					if(freddyGoingAround)
					{
						freddyGoingAround = false;
						freddyRunning = false;
					}
					else
					{
						if(MenuState.rehabOn)
						{
							freddyGoingAround = true;
							FlxG.sound.play("assets/sounds/fofrunningright.ogg");
							FlxG.sound.play("assets/sounds/fofrunningright.ogg");
							freddyDoor = 1;
						}
						else
						{
							freddyRunning = false;
						}
					}
				}
			}
			else
			{
				if(!rdoorClosed)
				{
					whoKilledU = 1;
					FlxG.switchState(LoseState.new);
				}
				else
				{
					FlxG.sound.play("assets/sounds/bonk.ogg");
					money += 1;
					freddyKillTimer = 0;
					if(freddyGoingAround)
					{
						freddyGoingAround = false;
						freddyRunning = false;
					}
					else
					{
						if(MenuState.rehabOn)
						{
							freddyGoingAround = true;
							FlxG.sound.play("assets/sounds/fofrunningleft.ogg");
							FlxG.sound.play("assets/sounds/fofrunningleft.ogg");
							freddyDoor = 0;
						}
						else
						{
							freddyRunning = false;
						}
					}
				}
			}
		}
	}

	function chesterStuff(elapsed:Float)
	{
		if(chesterCam == 11 || chesterCam == 12)
		{
			chesterKillTimer += elapsed;

			switch(chesterCam)
			{
				case 11: 
					if(ldoorClosed) 
					{
						chesterKillTimer = 0;
						if(!MenuState.rehabOn)
						{
							FlxG.sound.play("assets/sounds/bonk.ogg");
							chesterCam = 3;
							chesterPhase = 1;
							
							money += 1;
						}
					}
				case 12: 
					if(rdoorClosed) 
					{
						chesterKillTimer = 0;
						if(!MenuState.rehabOn)
						{
							FlxG.sound.play("assets/sounds/bonk.ogg");
							chesterCam = 3;
							chesterPhase = 1;
							
							money += 1;
						}
					}
			}
			if(chesterKillTimer > 5) 
			{
				whoKilledU = 2;
				FlxG.switchState(LoseState.new);
			}
		}

		var chesterStalled = false;
		if(curCam == 3 && !viewingVents && curState == 'monitor') chesterStalled = true;

		if(chesterCam != 11 && chesterCam != 12)
		{
			chesterIntervalTimer += elapsed;
			if(chesterIntervalTimer > 17)
			{
				chesterIntervalTimer = elapsed;
				if(FlxG.random.int(1, 60) < InitialState.aiLevels[2] && !chesterStalled && chesterCam == 3)
				{
					chesterPhase += 1;
					if(chesterPhase > 5) chesterCam = FlxG.random.int(11, 12);
				}
			}
		}
		switch(chesterCam)
		{
			case 3: chester.loadGraphic('assets/images/characters/chester/Phase' + chesterPhase + '.png');
			case 11: chester.loadGraphic('assets/images/characters/chester/LeftHall.png');
			case 12: chester.loadGraphic('assets/images/characters/chester/RightHall.png');
		}

		if(chesterCam != curCam || viewingVents)
		{
			chester.visible = false;
		}
		else
		{
			chester.visible = true;
		}
	}

	function scrapbabyStuff(elapsed:Float)
	{
		if(curState == 'monitor')
		{
			scrapbabyIntervalTimer += elapsed;
			if(scrapbabyIntervalTimer > 3)
			{
				scrapbabyIntervalTimer = elapsed;
				if(FlxG.random.int(1, 60) < InitialState.aiLevels[3] && !scrapbaby.visible) 
				{
					scrapbaby.visible = true;
					FlxG.sound.play("assets/sounds/appear.ogg");
				}
			}
		}

		if(scrapbaby.visible && curState == 'office') scrapbabyKillTimer += elapsed;

		if(FlxG.mouse.justPressed && canClick && curState == 'office' && FlxG.mouse.overlaps(scrapbaby) && scrapbaby.visible)
		{
			FlxG.sound.play("assets/sounds/shock.ogg");
			scrapbaby.visible = false;
			scrapbabyKillTimer = 0;
			
			money += 1;
		}

		if(MenuState.rehabOn && scrapbaby.visible && curState == 'office') power -= elapsed * 1.5;

		if(scrapbabyKillTimer > 3) 
		{
			whoKilledU = 3;
			FlxG.switchState(LoseState.new);
		}
	}

	function toyfreddyStuff(elapsed:Float)
	{
		var toyFreddyAppear = false;
		if(toyfreddyIntervalTimer > 21 || MenuState.rehabOn) toyFreddyAppear = true;

		toyfreddyIntervalTimer += elapsed;
		if(toyFreddyAppear && !toyfreddy.visible)
		{
			toyfreddyIntervalTimer = elapsed;
			if(FlxG.random.int(1, 60) < InitialState.aiLevels[4]) 
			{
				toyfreddy.visible = true;
				FlxG.sound.play("assets/sounds/toyfreddy.ogg");
			}
		}

		if(toyfreddy.visible) toyfreddyKillTimer += elapsed;

		if(hasBurger && toyfreddy.visible)
		{
			toyfreddyKillTimer = 0;
			FlxG.sound.play("assets/sounds/toyfreddycleared.ogg");
			toyfreddy.visible = false;
			hasBurger = false;
		}

		if(toyfreddyKillTimer > 30)
		{
			whoKilledU = 4;
			FlxG.switchState(LoseState.new);
		}
	}

	function mrhugsStuff(elapsed:Float)
	{
		mrhugsIntervalTimer += elapsed;
		if(mrhugsIntervalTimer > 5 && !mrhugs.visible)
		{
			mrhugsIntervalTimer = elapsed;
			if(FlxG.random.int(1, 60) < InitialState.aiLevels[5]) 
			{
				if(MenuState.rehabOn && FlxG.random.int(1, 2) == 1) 
				{
					mrHugsEvil = true;
					mrhugs.loadGraphic('assets/images/characters/mrhugs/Inverted.png');
					FlxG.sound.play("assets/sounds/mrhugsevil.ogg");
				} 
				else 
				{
					mrHugsEvil = false;
					mrhugs.loadGraphic('assets/images/characters/mrhugs/Yeah.png');
					FlxG.sound.play("assets/sounds/mrhugs.ogg");
				}

				mrhugs.visible = true;
			}
		}

		if(mrhugs.visible) mrhugs.x += elapsed * 100 * (InitialState.aiLevels[5] / 15);

		if(FlxG.mouse.justPressed && canClick && curState == 'office' && FlxG.mouse.overlaps(mrhugs))
		{
			if(mrHugsEvil)
			{
				whoKilledU = 5;
				FlxG.switchState(LoseState.new);
			}
			else
			{
				mrhugs.x = -350;
				mrhugs.visible = false;
							
				money += 1;
			}
		}

		if(mrhugs.x > 1500)
		{
			if(!mrHugsEvil)
			{
				whoKilledU = 5;
				FlxG.switchState(LoseState.new);
			}
			else
			{
				mrhugs.x = -350;
				mrhugs.visible = false;
							
				money += 1;
			}
		}
	}

	function vinnieStuff(elapsed:Float)
	{
		vinnieTimer += 1.5 * elapsed;
		vinnieAnger += (InitialState.aiLevels[6] / 2) * elapsed;

		vinnie.x = 580 + (Math.cos(vinnieTimer) * 300);
        vinnie.y = 288 + (Math.sin(vinnieTimer * 2) * 200);

		if(curState == 'office' && FlxG.mouse.overlaps(vinnie))
		{
			vinnieAnger -= 1000 * elapsed;
		}

		if(vinnieAnger > 500)
		{
			whoKilledU = 6;
			FlxG.switchState(LoseState.new);
		}
	}

	function bonnieStuff(elapsed:Float)
	{
		bonnie.x = possibleVentLocationsX[bonnieLocation] - 20;
		bonnie.y = possibleVentLocationsY[bonnieLocation] - 30;

		if(!bonnieLVent && !bonnieRVent)
		{
			bonnieIntervalTimer += elapsed;
			if(bonnieIntervalTimer > 4)
			{
				bonnieIntervalTimer = elapsed;
				if(FlxG.random.int(1, 60) < InitialState.aiLevels[7]) 
				{
					switch(bonnieLocation)
					{
						case 0: if(FlxG.random.int(1, 2) == 1) bonnieLocation = 1; else bonnieLocation = 3;
						case 1: if(FlxG.random.int(1, 2) == 1) bonnieLocation = 0; else bonnieLocation = 2;
						case 2: if(FlxG.random.int(1, 2) == 1) bonnieLocation = 1; else bonnieLocation = 4;
						case 3: bonnieLocation = 5;
						case 4: bonnieLocation = 7;
						case 5: if(FlxG.random.int(1, 2) == 1) bonnieLocation = 6; else bonnieLocation = 8;
						case 6: if(FlxG.random.int(1, 2) == 1) bonnieLocation = 5; else bonnieLocation = 7;
						case 7: if(FlxG.random.int(1, 2) == 1) bonnieLocation = 6; else bonnieLocation = 11;
						case 8: bonnieLocation = 9;
						case 9: if(curVent == 0) {bonnieLocation = 1; FlxG.sound.play("assets/sounds/bonk.ogg"); money += 1;} else {bonnieLVent = true; bonnie.visible = false;}
						case 10: if(curVent == 1) {bonnieLocation = 1; FlxG.sound.play("assets/sounds/bonk.ogg"); money += 1;} else {bonnieRVent = true; bonnie.visible = false;}
						case 11: bonnieLocation = 10;
					}
				}
			}
		}

		if(bonnieLVent)
		{
			bonnieKillTimer += elapsed;
			bonnieOffice.visible = true;
			bonnieOffice.loadGraphic('assets/images/characters/bonnie/LVent.png');
		}
		if(bonnieRVent)
		{
			bonnieKillTimer += elapsed;
			bonnieOffice.visible = true;
			bonnieOffice.loadGraphic('assets/images/characters/bonnie/RVent.png');
		}

		if(FlxG.mouse.justPressed && canClick && curState == 'office' && FlxG.mouse.overlaps(bonnieOfficeHitboxL) && bonnieLVent && bonnieOffice.visible)
		{
			FlxG.sound.play("assets/sounds/bonk.ogg");
			bonnieOffice.visible = false;
			bonnie.visible = true;
			bonnieKillTimer = 0;
			bonnieLocation = 1;
			bonnieLVent = false;
			
			money += 1;
		}
		if(FlxG.mouse.justPressed && canClick && curState == 'office' && FlxG.mouse.overlaps(bonnieOfficeHitboxR) && bonnieRVent && bonnieOffice.visible)
		{
			FlxG.sound.play("assets/sounds/bonk.ogg");
			bonnieOffice.visible = false;
			bonnie.visible = true;
			bonnieKillTimer = 0;
			bonnieLocation = 1;
			bonnieRVent = false;
			
			money += 1;
		}

		var timeTillBonnieDeath = MenuState.rehabOn ? 0 : 5;
		if(bonnieKillTimer > timeTillBonnieDeath)
		{
			whoKilledU = 7;
			FlxG.switchState(LoseState.new);
		}
	}
	
	function elchipStuff(elapsed:Float)
	{
		elchipIntervalTimer += elapsed;
		if(elchipIntervalTimer > 6)
		{
			elchipIntervalTimer = elapsed;
			if(FlxG.random.int(1, 80) < InitialState.aiLevels[8] && !elchip.visible)
			{
				elchipMusic.play(true);
				elchip.loadGraphic('assets/images/characters/elchip/' + FlxG.random.int(0, 2) + '.png');
				elchip.visible = true;
			}
		}

		if(FlxG.keys.justPressed.ENTER || FlxG.keys.justPressed.SPACE || FlxG.keys.justPressed.SHIFT)
		{
			if(elchip.visible)
			{
				elchipMusic.stop();
				elchip.visible = false;
				money += 1;
			}
		}

		if(elchip.visible && MenuState.rehabOn)
		{
			power -= elapsed * 3;
		}
	}

	function marionetteStuff(elapsed:Float)
	{
		trueMusicHealth -= InitialState.aiLevels[9] * elapsed;
		musicHealth = Math.ceil(trueMusicHealth / 100);
		
		if(FlxG.mouse.justPressed && canClick && FlxG.mouse.overlaps(musicButton) && musicButton.visible)
		{
			FlxG.sound.play("assets/sounds/cam.ogg");
			trueMusicHealth = MenuState.rehabOn ? trueMusicHealth + 40 : 1500;
		}

		if(trueMusicHealth < 0)
		{
			whoKilledU = 9;
			FlxG.switchState(LoseState.new);
		}
	}

	function ffoxyStuff(elapsed:Float)
	{
		if(InitialState.aiLevels[10] > 0)
		{
			if(ffoxyTime <= 6) ffoxy.text = "Come see me at " + ffoxyTime + "am ;3"; else ffoxy.text = "";

			if(curTime > (ffoxyTime * 60))
			{
				if(curCam == 7 && curState == 'monitor') 
				{
					ffoxyTime += MenuState.rehabOn ? 1 : 3;
					money += 1;
				}
				else
				{
					whoKilledU = 10;
					FlxG.switchState(LoseState.new);
				}
			}
		}
	}
	
	function lolbitStuff(elapsed:Float)
	{
		lolbitIntervalTimer += elapsed;
		if(lolbitIntervalTimer > 7)
		{
			lolbitIntervalTimer = elapsed;
			if(FlxG.random.int(1, 80) < InitialState.aiLevels[11] && !lolbit.visible)
			{
				lolbitNoise.play(true);
				lolbit.visible = true;
			}
		}

		if(lolbit.visible)
		{
			if(FlxG.keys.justPressed.L || FlxG.keys.justPressed.Q)
			{
				if(lolbitOPressed)
				{
					lolbitLPressed = false;
					lolbitOPressed = false;

					lolbitNoise.stop();
					lolbit.visible = false;
					money += 1;
				}
				else
				{
					lolbitLPressed = true;
				}
			}
			if((FlxG.keys.justPressed.O || FlxG.keys.justPressed.E) && lolbitLPressed)
			{
				lolbitOPressed = true;
			}

			if(MenuState.rehabOn)
			{
				temp += elapsed * 3;
			}
		}
	}

	function springtrapStuff(elapsed:Float)
	{
		springtrap.x = possibleVentLocationsX[springtrapLocation] - 20;
		springtrap.y = possibleVentLocationsY[springtrapLocation] - 30;

		if(!springtrapRVent)
		{
			springtrapIntervalTimer += elapsed;
			if(springtrapIntervalTimer > 8)
			{
				springtrapIntervalTimer = elapsed;
				if(FlxG.random.int(1, 60) < InitialState.aiLevels[12]) 
				{
					switch(springtrapLocation)
					{
						case 0: springtrapLocation = 1;
						case 1: springtrapLocation = 2;
						case 2: springtrapLocation = 4;
						case 4: springtrapLocation = 7;
						case 7: springtrapLocation = 11;
						case 10: if(curVent == 1 && !MenuState.rehabOn) {springtrapLocation = 1; FlxG.sound.play("assets/sounds/bonk.ogg"); money += 1;} else {springtrapRVent = true; springtrap.visible = false;}
						case 11: springtrapLocation = 10;
					}
				}
			}
		}

		if(springtrapRVent)
		{
			springtrapKillTimer += elapsed;
			springtrapOffice.visible = true;
		}

		if(FlxG.mouse.justPressed && canClick && curState == 'office' && FlxG.mouse.overlaps(springtrapOfficeHitboxR) && springtrapRVent && springtrapOffice.visible)
		{
			FlxG.sound.play("assets/sounds/bonk.ogg");
			springtrapOffice.visible = false;
			springtrap.visible = true;
			springtrapKillTimer = 0;
			springtrapLocation = 1;
			springtrapRVent = false;
			
			money += 1;
		}

		if(springtrapKillTimer > 5)
		{
			whoKilledU = 12;
			FlxG.switchState(LoseState.new);
		}
	}

	function gfreddyStuff(elapsed:Float)
	{
		if(curState == 'monitor')
		{
			if(!gfreddyInOffice)
			{
				gfreddyIntervalTimer += elapsed;
				if(gfreddyIntervalTimer > 2)
				{
					gfreddyIntervalTimer = elapsed;
					if(FlxG.random.int(1, 100) < InitialState.aiLevels[13])
					{
						gfreddy.visible = true;
					}
				}
			}
		}
		else
		{
			if(gfreddy.visible)
			{
				gfreddyInOffice = true;
			}
		}

		if(gfreddyInOffice && curState == 'office')
		{
			gfreddyKillTimer += elapsed;
		}
		if(curState == 'monitor' && gfreddyInOffice)
		{
			gfreddyKillTimer = 0;
			gfreddy.visible = false;
		}
		if(curState == 'office' && !gfreddy.visible)
		{
			gfreddyInOffice = false;
		}

		if(gfreddyKillTimer > 3)
		{
			whoKilledU = 13;
			FlxG.switchState(LoseState.new);
		}
	}

	function nightmareStuff(elapsed:Float)
	{
		if(MenuState.rehabOn) nightmare.alpha = 0; else nightmare.alpha = 1;

		nightmareIntervalTimer += elapsed;
		if(nightmareIntervalTimer > 5) 
		{
			nightmareIntervalTimer = elapsed;
			if(FlxG.random.int(1, 60) < InitialState.aiLevels[14])
			{
				nightmareDoor = FlxG.random.int(0, 1);
				nightmare.visible = true;
				if(nightmareDoor == 0) 
				{
					FlxG.sound.play("assets/sounds/nightmareleft.ogg");
					nightmare.loadGraphic('assets/images/characters/nightmare/LDoor.png');
				}
				else
				{
					FlxG.sound.play("assets/sounds/nightmareright.ogg");
					nightmare.loadGraphic('assets/images/characters/nightmare/RDoor.png');
				}
			}
		}

		if(nightmare.visible)
		{
			nightmareKillTimer += elapsed;
			if(nightmareDoor == 0)
			{
				if(ldoorClosed)
				{
					FlxG.sound.play("assets/sounds/bonk.ogg");
					money += 1;
					nightmareKillTimer = 0;
					nightmare.visible = false;
				}
			}
			else
			{
				if(rdoorClosed)
				{
					FlxG.sound.play("assets/sounds/bonk.ogg");
					money += 1;
					nightmareKillTimer = 0;
					nightmare.visible = false;
				}
			}
		}

		if(nightmareKillTimer > 5) 
		{
			whoKilledU = 14;
			FlxG.switchState(LoseState.new);
		}
	}

	function chicaStuff(elapsed:Float)
	{
		var chicaAppear = false;
		if(chicaIntervalTimer > 21 || MenuState.rehabOn) chicaAppear = true;

		chicaIntervalTimer += elapsed;
		if(chicaAppear && !chica.visible)
		{
			chicaIntervalTimer = elapsed;
			if(FlxG.random.int(1, 60) < InitialState.aiLevels[15]) 
			{
				chica.visible = true;
				FlxG.sound.play("assets/sounds/chica.ogg");
			}
		}

		if(chica.visible) chicaKillTimer += elapsed;

		if(hasWeed && chica.visible)
		{
			chicaKillTimer = 0;
			FlxG.sound.play("assets/sounds/chicacleared.ogg");
			chica.visible = false;
			hasWeed = false;
		}

		if(chicaKillTimer > 30)
		{
			whoKilledU = 15;
			FlxG.switchState(LoseState.new);
		}
	}

	function bones5Stuff(elapsed:Float)
	{
		if(bones5question.text == "")
		{
			bones5IntervalTimer += elapsed;
			if(bones5IntervalTimer > 26) 
			{
				bones5IntervalTimer = elapsed;
				if(FlxG.random.int(1, 60) < InitialState.aiLevels[16])
				{
					FlxG.sound.play("assets/sounds/bones5.ogg");
					bones5curquestion = FlxG.random.int(0, 4);

					if(MenuState.rehabOn)
					{
						bones5question.text = bones5questionsrehab[bones5curquestion];
						bones5answer1.text = bones5answers1rehab[bones5curquestion];
						bones5answer2.text = bones5answers2rehab[bones5curquestion];
						bones5answer3.text = bones5answers3rehab[bones5curquestion];
						bones5curanswer = bones5correctanswersrehab[bones5curquestion];
					}
					else
					{
						bones5question.text = bones5questions[bones5curquestion];
						bones5answer1.text = bones5answers1[bones5curquestion];
						bones5answer2.text = bones5answers2[bones5curquestion];
						bones5answer3.text = bones5answers3[bones5curquestion];
						bones5curanswer = bones5correctanswers[bones5curquestion];
					}
				}
			}
		}
		else
		{
			bones5KillTimer += elapsed;

			if(FlxG.mouse.justPressed && canClick && curState == 'monitor' && FlxG.mouse.overlaps(bones5answer1) && bones5answer1.visible)
			{
				if(bones5answer1.ID == bones5curanswer)
				{
					bones5question.text = "";
					bones5answer1.text = "";
					bones5answer2.text = "";
					bones5answer3.text = "";
					
					bones5KillTimer = 0;
					money += 1;

					FlxG.sound.play("assets/sounds/money.ogg", 0.7);
				}
				else
				{
					whoKilledU = 16;
					FlxG.switchState(LoseState.new);
				}
			}
			if(FlxG.mouse.justPressed && canClick && curState == 'monitor' && FlxG.mouse.overlaps(bones5answer2) && bones5answer2.visible)
			{
				if(bones5answer2.ID == bones5curanswer)
				{
					bones5question.text = "";
					bones5answer1.text = "";
					bones5answer2.text = "";
					bones5answer3.text = "";
					
					bones5KillTimer = 0;
					money += 1;

					FlxG.sound.play("assets/sounds/money.ogg", 0.7);
				}
				else
				{
					whoKilledU = 16;
					FlxG.switchState(LoseState.new);
				}
			}
			if(FlxG.mouse.justPressed && canClick && curState == 'monitor' && FlxG.mouse.overlaps(bones5answer3) && bones5answer3.visible)
			{
				if(bones5answer3.ID == bones5curanswer)
				{
					bones5question.text = "";
					bones5answer1.text = "";
					bones5answer2.text = "";
					bones5answer3.text = "";
					
					bones5KillTimer = 0;
					money += 1;

					FlxG.sound.play("assets/sounds/money.ogg", 0.7);
				}
				else
				{
					whoKilledU = 16;
					FlxG.switchState(LoseState.new);
				}
			}

			if(bones5KillTimer > 30) 
			{
				whoKilledU = 16;
				FlxG.switchState(LoseState.new);
			}
		}
		
		if(curCam != 6 || viewingVents)
		{
			bones5.visible = false;
			bones5question.visible = false;
			bones5answer1.visible = false;
			bones5answer2.visible = false;
			bones5answer3.visible = false;
		}
		else
		{
			bones5.visible = true;
			bones5question.visible = true;
			bones5answer1.visible = true;
			bones5answer2.visible = true;
			bones5answer3.visible = true;
		}
	}

	function bear5Stuff(elapsed:Float)
	{
		if(curState == 'office')
		{
			if(!bear5InCams)
			{
				bear5IntervalTimer += elapsed;
				if(bear5IntervalTimer > 2)
				{
					bear5IntervalTimer = elapsed;
					if(FlxG.random.int(1, 100) < InitialState.aiLevels[17] && !viewingVents && !bear5attack.visible)
					{
						bear5.visible = true;
						bear5camera = curCam;
					}
				}
			}
		}
		else
		{
			if(bear5.visible)
			{
				bear5InCams = true;
			}
		}

		if(bear5InCams && curState == 'monitor')
		{
			bear5KillTimer += elapsed;
		}
		if(curState == 'office' && bear5InCams)
		{
			bear5KillTimer = 0;
			bear5InCams = false;
			bear5.visible = false;
		}
		if(curCam != bear5camera && bear5InCams)
		{
			bear5KillTimer = 0;
			bear5InCams = false;
			bear5.visible = false;
		}

		if(bear5KillTimer > 1)
		{
			bear5attack.visible = true;
			FlxG.sound.play("assets/sounds/bear5.ogg");

			bear5KillTimer = 0;
			bear5InCams = false;
			bear5.visible = false;
		}

		if(bear5attack.visible)
		{
			bear5DeadTimer += elapsed;
			if(bear5DeadTimer > 10)
			{
				bear5DeadTimer = 0;
				if(!MenuState.rehabOn) bear5attack.visible = false;
			}
		}
	}

	function scraptrapStuff(elapsed:Float)
	{
		scraptrapIntervalTimer += elapsed;
		if(scraptrapIntervalTimer > 5) 
		{
			scraptrapIntervalTimer = elapsed;
			if(FlxG.random.int(1, 60) < InitialState.aiLevels[18])
			{
				scraptrapDoor = FlxG.random.int(0, 1);
				scraptrapSpongebob = FlxG.random.int(0, 1);
				scraptrapAtDoor = true;
				if(scraptrapDoor == 0) 
				{
					if(scraptrapSpongebob == 0) 
					{
						FlxG.sound.play("assets/sounds/scraptrapleft.ogg");
					}
					else
					{
						FlxG.sound.play("assets/sounds/spongebobleft.ogg");
					}
				}
				else
				{
					if(scraptrapSpongebob == 0) 
					{
						FlxG.sound.play("assets/sounds/scraptrapright.ogg");
					}
					else
					{
						FlxG.sound.play("assets/sounds/spongebobright.ogg");
					}
				}
			}
		}

		if(scraptrapAtDoor)
		{
			scraptrapKillTimer += elapsed;
			if(scraptrapDoor == 0)
			{
				if(scraptrapSpongebob == 0) 
				{
					if(ldoorClosed)
					{
						FlxG.sound.play("assets/sounds/bonk.ogg");
						money += 1;
						scraptrapKillTimer = 0;
						scraptrapAtDoor = false;
					}
				}
				else
				{
					if(rdoorClosed)
					{
						FlxG.sound.play("assets/sounds/bonk.ogg");
						money += 1;
						scraptrapKillTimer = 0;
						scraptrapAtDoor = false;
					}
				}
			}
			else
			{
				if(scraptrapSpongebob == 0) 
				{
					if(rdoorClosed)
					{
						FlxG.sound.play("assets/sounds/bonk.ogg");
						money += 1;
						scraptrapKillTimer = 0;
						scraptrapAtDoor = false;
					}
				}
				else
				{
					if(ldoorClosed)
					{
						FlxG.sound.play("assets/sounds/bonk.ogg");
						money += 1;
						scraptrapKillTimer = 0;
						scraptrapAtDoor = false;
					}
				}
			}
		}

		var scraptrapTime2Kill = MenuState.rehabOn ? 2 : 5;
		if(scraptrapKillTimer > scraptrapTime2Kill) 
		{
			whoKilledU = 18;
			FlxG.switchState(LoseState.new);
		}
	}
	
	function phoneguyStuff(elapsed:Float)
	{
		phoneguyIntervalTimer += elapsed;
		if(phoneguyIntervalTimer > 9)
		{
			phoneguyIntervalTimer = elapsed;
			if(FlxG.random.int(1, 80) < InitialState.aiLevels[19] && !phoneguy.visible)
			{
				phoneguy.x = FlxG.random.int(100, 1000);
				phoneguy.y = FlxG.random.int(50, 650);
				phoneguyMusic.play(true);
				phoneguy.visible = true;
			}
		}

		if(FlxG.mouse.justPressed && canClick && FlxG.mouse.overlaps(phoneguy) && phoneguy.visible)
		{
			phoneguyMusic.stop();
			phoneguy.visible = false;
			money += 1;
		}

		if(phoneguy.visible && MenuState.rehabOn)
		{
			phoneguy.x += phoneguyspeedX * elapsed;
			phoneguy.y += phoneguyspeedY * elapsed;

			if (phoneguy.x <= 0)
			{
				phoneguy.x = 0;
				phoneguyspeedX = -phoneguyspeedX;
			}
			else if (phoneguy.x >= FlxG.width - phoneguy.width)
			{
				phoneguy.x = FlxG.width - phoneguy.width;
				phoneguyspeedX = -phoneguyspeedX;
			}

			if (phoneguy.y <= 0)
			{
				phoneguy.y = 0;
				phoneguyspeedY = -phoneguyspeedY;
			}
			else if (phoneguy.y >= FlxG.height - phoneguy.height)
			{
				phoneguy.y = FlxG.height - phoneguy.height;
				phoneguyspeedY = -phoneguyspeedY;
			}
		}
	}
	
	function sfreddyStuff(elapsed:Float)
	{
		if(InitialState.aiLevels[20] > 0)
		{
			if(temp < 70)
			{
				sfreddyl.alpha += elapsed / 100;
				sfreddyr.alpha += elapsed / 100;
			}
			else
			{
				if(!MenuState.rehabOn)
				{
					sfreddyl.alpha -= (elapsed * ((temp - 70) / 10)) / 100;
					sfreddyr.alpha -= (elapsed * ((temp - 70) / 10)) / 100;
				}
			}

			if(curCam != 11 || viewingVents)
			{
				sfreddyl.visible = false;
			}
			else
			{
				sfreddyl.visible = true;
			}
			if(curCam != 12 || viewingVents)
			{
				sfreddyr.visible = false;
			}
			else
			{
				sfreddyr.visible = true;
			}

			if(sfreddyl.alpha >= 1)
			{
				whoKilledU = 20;
				FlxG.switchState(LoseState.new);
			}
		}
	}

	function helpyStuff(elapsed:Float)
	{
		if(InitialState.aiLevels[21] > 0)
		{
			if(!helpy.visible)
			{
				if(MenuState.rehabOn)
				{
					helpyIntervalTimer += elapsed;
					if(helpyIntervalTimer > 29 && helpyChudTimer < 4)
					{
						helpyDead = false;
						helpy.loadGraphic('assets/images/characters/helpy/Idle.png');
						FlxG.sound.play("assets/sounds/pop.ogg");
						helpy.visible = true;
					}
				}
				else
				{
					if(helpyShowUp < curTime && helpyChudTimer < 4)
					{
						FlxG.sound.play("assets/sounds/pop.ogg");
						helpy.visible = true;
					}
				}
			}
			else
			{
				helpyChudTimer += elapsed;
				if(helpyChudTimer > 4 && !helpyDead)
				{
					helpyMusic.play(true);
					helpyDead = true;
				}

				if(FlxG.mouse.justPressed && canClick && curState == 'office' && FlxG.mouse.overlaps(helpy) && helpy.visible && !helpyDead)
				{
					helpy.loadGraphic('assets/images/characters/helpy/Dead.png');
					FlxG.sound.play("assets/sounds/crack.ogg");
					helpyDead = true;
				}

				if(helpyDead) helpyChudTimer = 0;
			}
		}
	}

	function aftonStuff(elapsed:Float)
	{
		shopbeerprice.text = "$" + InitialState.aiLevels[22];
		
		if(curState == 'monitor' && FlxG.mouse.overlaps(shopbeer) && FlxG.mouse.justPressed && canClick && shopbeer.visible)
		{
			if(money < InitialState.aiLevels[22])
			{
				FlxG.sound.play("assets/sounds/notEnough.ogg");
			}
			else
			{
				FlxG.sound.play("assets/sounds/buy.ogg");
				FlxG.sound.play("assets/sounds/buy.ogg");
				money -= InitialState.aiLevels[22];
				aftonClear = true;
				afton.loadGraphic('assets/images/characters/afton/Beer.png');
			}
		}

		if(curTime > 360 && !aftonClear)
		{
			whoKilledU = 22;
			FlxG.switchState(LoseState.new);
		}
	}

	function cindyStuff(elapsed:Float)
	{
		cindy.alpha = 0;

		if(curState == 'office')
		{
			cindyIntervalTimer += elapsed;
			if(cindyIntervalTimer > 25)
			{
				cindyIntervalTimer = elapsed;
				if(FlxG.random.int(1, 60) < InitialState.aiLevels[23] && !viewingVents)
				{
					cindycamera = FlxG.random.int(0, 12);
					FlxG.sound.play("assets/sounds/cindy.ogg");
				}
			}
		}

		if(cindycamera == curCam && !viewingVents)
		{
			cindy.visible = true;
		}
		else
		{
			cindy.visible = false;
		}

		if(cindycamera > -1)
		{
			cindyKillTimer += elapsed;
		}

		if(curState == 'monitor' && FlxG.mouse.overlaps(cindy) && FlxG.mouse.justPressed && canClick && cindy.visible)
		{
			cindyKillTimer = 0;
			cindy.visible = false;
			cindycamera = -1;
			money += 1;
			FlxG.sound.play("assets/sounds/cindy.ogg");
		}

		var cindyMaxTimeLooking = MenuState.rehabOn ? 4 : 8;

		if(cindyKillTimer > cindyMaxTimeLooking)
		{
			whoKilledU = 23;
			FlxG.switchState(LoseState.new);
		}
	}

	function gregoryStuff(elapsed:Float)
	{
		if(InitialState.aiLevels[24] > 0)
		{
			gregoryTimer += elapsed;
			if(gregoryTimer > 5)
			{
				gregory.alpha -= 0.01;
				gregorySummon.alpha -= 0.01;
			}

			if(MenuState.rehabOn)
			{
				flumptyAI = 1;
				mortimerAI = 1;
				omcAI = 1;
				sansAI = 1;
				violetAI = 1;
			}
			else
			{
				switch(gregoryChoice)
				{
					case 0: flumptyAI = 1;
					case 1: mortimerAI = 1;
					case 2: omcAI = 1;
					case 3: sansAI = 1;
					case 4: violetAI = 1;
				}
			}
		}
		else
		{
			gregory.alpha = 0;
			gregorySummon.alpha = 0;
		}
	}

	function flumptyStuff(elapsed:Float)
	{
		if(flumptyAI > 0)
		{
			flumptyIntervalTimer += elapsed;
			if(flumptyIntervalTimer > 14)
			{
				flumptyIntervalTimer = elapsed;
				if(!viewingVents && curState == 'monitor')
				{
					flumpty.visible = true;
					flumptycamera = FlxG.random.int(0, 12);
					FlxG.sound.play("assets/sounds/flumpty.ogg");
				}
			}

			if(flumptycamera == curCam && !viewingVents)
			{
				flumptyHead.visible = true;
			}
			else
			{
				flumptyHead.visible = false;
			}

			if(flumptycamera > -1)
			{
				flumptyKillTimer += elapsed;
			}

			if(curState == 'monitor' && FlxG.mouse.overlaps(flumptyHead) && FlxG.mouse.justPressed && canClick && flumptyHead.visible)
			{
				flumptyKillTimer = 0;
				flumpty.visible = false;
				flumptycamera = -1;
				money += 1;
				FlxG.sound.play("assets/sounds/money.ogg");
			}

			if(flumptyKillTimer > 15)
			{
				whoKilledU = 25;
				FlxG.switchState(LoseState.new);
			}
		}
	}

	function mortimerStuff(elapsed:Float)
	{
		if(mortimerAI > 0)
		{
			if(curState == 'office')
			{
				mortimerIntervalTimer += elapsed;
				if(mortimerIntervalTimer > 119)
				{
					mortimerIntervalTimer = elapsed;
					if(!viewingVents)
					{
						mortimercamera = FlxG.random.int(0, 12);
						FlxG.sound.play("assets/sounds/mortimer.ogg");
					}
				}
			}

			if(mortimercamera == curCam && !viewingVents)
			{
				mortimerLookTimer += elapsed;
				mortimerShader.setGrayness(1.0);
			}
			else
			{
				mortimerShader.setGrayness(0.0);
			}

			if(mortimerLookTimer > 1)
			{
				mortimerLookTimer = 0;
				mortimercamera = -1;
				money += 1;
			}
		}
	}

	function omcStuff(elapsed:Float)
	{
		if(omcAI > 0)
		{
			omcIntervalTimer += elapsed;
			if(omcIntervalTimer > 12)
			{
				omcIntervalTimer = elapsed;
				if(!omcerror.visible)
				{
					omc.visible = true;
					omcfish.visible = true;
				}
			}

			if(omc.visible)
			{
				omcChudTimer += elapsed;
				if(FlxG.keys.justPressed.C)
				{
					omcChudTimer = 0;
					omcIntervalTimer -= 15;
					omc.visible = false;
					omcfish.visible = false;

					if(omcfish.overlaps(omcHitbox))
					{
						FlxG.sound.play("assets/sounds/omcclear.ogg");
					}
					else
					{
						omcerror.visible = true;
						omcCamTimer = 0;
					}
				}
			}

			if(omcChudTimer > 5)
			{
				omcChudTimer = 0;
				omcIntervalTimer -= 15;
				omc.visible = false;
				omcfish.visible = false;
				omcerror.visible = true;
				omcCamTimer = 0;
			}

			omcCamTimer += elapsed;
			if(omcCamTimer > 10)
			{
				omcerror.visible = false;
			}

			omcfish.x += omcfishspeed * elapsed;

			if (omcfish.x <= 150)
			{
				omcfish.x = 150;
				omcfishspeed = -omcfishspeed;
				omcfish.flipX = false;

				if(omc.visible) FlxG.sound.play("assets/sounds/omc.ogg");
			}
			else if (omcfish.x >= 410 - omcfish.width)
			{
				omcfish.x = 410 - omcfish.width;
				omcfishspeed = -omcfishspeed;
				omcfish.flipX = true;

				if(omc.visible) FlxG.sound.play("assets/sounds/omc.ogg");
			}
			
			if(curState == 'monitor' && omcerror.visible)
			{
				FlxG.sound.play("assets/sounds/flip.ogg");
				canClick = false;
				monitor.visible = true;
				showCamShit();
				monitor.animation.play('flip', true);
				curState = '';
				new FlxTimer().start(0.33, function(_) {
					curState = 'office';
					canClick = true;
				});
			}
		}
	}

	function sansStuff(elapsed:Float)
	{
		if(sansAI > 0)
		{
			if(curState == 'monitor')
			{
				sansProgress += elapsed * 2;
			}
			else
			{
				sansProgress += elapsed;
			}

			if(sansProgress > 18)
			{
				sansProgress = 0;
				if(curState == 'monitor')
				{
					sansProgressed = true;
					sans.loadGraphic('assets/images/characters/gregory/sans/Kill.png');
				}
			}

			if(curState == 'office' && sansProgressed)
			{
				sansProgressed = false;
				sansKillState = true;
			}

			if(FlxG.mouse.justPressed && canClick && curState == 'office' && FlxG.mouse.overlaps(sansHitbox) && sansKillState)
			{
				sansKillState = false;
				sans.loadGraphic('assets/images/characters/gregory/sans/Yeah.png');
			}

			if(sansKillState && curState == 'monitor')
			{
				whoKilledU = 28;
				FlxG.switchState(LoseState.new);
			}
		}
		else
		{
			sans.visible = false;
		}
	}

	function violetStuff(elapsed:Float)
	{
		if(violetAI > 0 && FlxG.random.int(0, 1000) == 0) violet.visible = true;
	}

	function createMoney()
	{
		dollars.forEach(function(shit:FlxSprite) 
		{
			shit.x = FlxG.random.int(50, 1100);
			shit.y = FlxG.random.int(50, 600);

			if(!FlxG.random.bool(20))
				shit.x = -200;
		});
	}
}