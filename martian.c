//─────────────────────────────────────────────────────────────────────────────
//  MARTIAN WAR 2024 Fausto Pracek (fpracek@gmail.com)
//─────────────────────────────────────────────────────────────────────────────

// FILE: sampradv.c


// *** INCLUDES ***
#include "msxgl.h"
#include "bios.h"
#include "vdp.h"
#include "martian.h"
#include "sprites.h"
#include "tiles.h"
#include "screens.h"

// *** STRUCTURES ***
typedef struct {    	
    u8	 location;					// Ship location
	signed char currentDirection; 	// Current direction
	bool directionChanged;			// Direction changed flag
	u8   bulletLocationX;			// Bullet location X
	u8   bulletLocationY;			// Bullet location Y
	bool bulletActive;				// Bullet active
} HumanShip;

typedef struct {    	
    u8	 locationX;						// Ship location X
	u8	 locationY;						// Ship location Y
	signed char	 currentDirection;   	// Current direction
	bool directionChanged;				// Direction changed
	u8   active;						// Active shape
	u8   old;							// Previous shape
	u16  changeShapeTimer;				// Change shape timer
} MartianShip;

typedef struct {
	u8 vBlank;
	u8 seconds;
	u8 minutes;
	u8 houres;
} Timer;

// *** DEFINES **
#define VRAM_LAYOUT_TABLE			0x1800
#define VRAM_COLOR_TABLE			0x2000
#define VRAM_PATTERN_TABLE			0x0000
#define VRAM_SPRITE_ATTRIBUTE		0x1B00
#define VRAM_SPRITE_PATTERN			0x3800
#define GAME_COLOR					0xC0

#define TILE_SPACE					0x26
#define TILE_BORDER_VERTICAL		0xA1
#define TILE_BORDER_HORIZONTAL		0xA0
#define TILE_BORDER_TOP_LEFT		0xA2
#define TILE_BORDER_TOP_RIGHT		0xA3
#define TILE_BORDER_BOTTOM_LEFT		0xA4
#define TILE_BORDER_BOTTOM_RIGHT	0xA5
#define TILE_MARTIANS_TITLE_1		0xA6
#define TILE_MARTIANS_TITLE_2		0xA7
#define TILE_MARTIANS_TITLE_3		0xA8
#define TILE_MARTIANS_TITLE_4		0xA9
#define TILE_MARTIANS_TITLE_5		0xAA
#define TILE_MARTIANS_TITLE_6		0xAB
#define TILE_HUMANS_TITLE_1			0xAC
#define TILE_HUMANS_TITLE_2			0xAD
#define TILE_HUMANS_TITLE_3			0xAE
#define TILE_HUMANS_TITLE_4			0xAF
#define TILE_HUMANS_TITLE_5			0xB0
#define TILE_HUMAN_STATIC_1_1		0xB1
#define TILE_HUMAN_STATIC_1_2		0xB2
#define TILE_HUMAN_STATIC_2_1		0xB3
#define TILE_HUMAN_STATIC_2_2		0xB4
#define TILE_HUMAN_STATIC_3_1		0xB5
#define TILE_HUMAN_STATIC_3_2		0xB6

#define TILE_HUMAN_JUMPING_1_1_1	0xB7
#define TILE_HUMAN_JUMPING_1_1_2	0xB8
#define TILE_HUMAN_JUMPING_1_2_1	0xB9
#define TILE_HUMAN_JUMPING_1_2_2	0xBA
#define TILE_HUMAN_JUMPING_1_3_1	0xBB
#define TILE_HUMAN_JUMPING_1_3_2	0xBC

#define TILE_HUMAN_JUMPING_2_1_1	0xBD
#define TILE_HUMAN_JUMPING_2_1_2	0xBE
#define TILE_HUMAN_JUMPING_2_2_1	0xBF
#define TILE_HUMAN_JUMPING_2_2_2	0xC0
#define TILE_HUMAN_JUMPING_2_3_1	0xC1
#define TILE_HUMAN_JUMPING_2_3_2	0xC2

#define TILE_HUMAN_JUMPING_3_1_1	0xC3
#define TILE_HUMAN_JUMPING_3_1_2	0xC4
#define TILE_HUMAN_JUMPING_3_2_1	0xC5
#define TILE_HUMAN_JUMPING_3_2_2	0xC6
#define TILE_HUMAN_JUMPING_3_3_1	0xC7
#define TILE_HUMAN_JUMPING_3_3_2	0xC8
#define TILE_HUMAN_JUMPING_3_3_3	0xC9

#define TILE_HUMAN_RUNNING_R_1_1_1	0xCA
#define TILE_HUMAN_RUNNING_R_1_1_2	0xCB
#define TILE_HUMAN_RUNNING_R_1_2_1	0xCC
#define TILE_HUMAN_RUNNING_R_1_2_2	0xCD
#define TILE_HUMAN_RUNNING_R_1_3_1	0xCE
#define TILE_HUMAN_RUNNING_R_1_3_2	0xCF

#define TILE_HUMAN_RUNNING_R_2_1_1	0xD0
#define TILE_HUMAN_RUNNING_R_2_1_2	0xD1
#define TILE_HUMAN_RUNNING_R_2_2_1	0xD2
#define TILE_HUMAN_RUNNING_R_2_2_2	0xD3
#define TILE_HUMAN_RUNNING_R_2_3_1	0xD4
#define TILE_HUMAN_RUNNING_R_2_3_2	0xD5

#define TILE_HUMAN_RUNNING_R_3_1_1	0xD6
#define TILE_HUMAN_RUNNING_R_3_1_2	0xD7
#define TILE_HUMAN_RUNNING_R_3_2_1	0xD8
#define TILE_HUMAN_RUNNING_R_3_2_2	0xD9
#define TILE_HUMAN_RUNNING_R_3_3_1	0xDA
#define TILE_HUMAN_RUNNING_R_3_3_2	0xDB

#define TILE_HUMAN_RUNNING_L_1_1_1	0xDC
#define TILE_HUMAN_RUNNING_L_1_1_2	0xDE
#define TILE_HUMAN_RUNNING_L_1_2_1	0xDF
#define TILE_HUMAN_RUNNING_L_1_2_2	0xE0
#define TILE_HUMAN_RUNNING_L_1_3_1	0xE1
#define TILE_HUMAN_RUNNING_L_1_3_2	0xE2

#define TILE_HUMAN_RUNNING_L_2_1_1	0xE3
#define TILE_HUMAN_RUNNING_L_2_1_2	0xE4
#define TILE_HUMAN_RUNNING_L_2_2_1	0xE5
#define TILE_HUMAN_RUNNING_L_2_2_2	0xE6
#define TILE_HUMAN_RUNNING_L_2_3_1	0xE7
#define TILE_HUMAN_RUNNING_L_2_3_2	0xE8

#define TILE_HUMAN_RUNNING_L_3_1_1	0xE9
#define TILE_HUMAN_RUNNING_L_3_1_2	0xEA
#define TILE_HUMAN_RUNNING_L_3_2_1	0xEB
#define TILE_HUMAN_RUNNING_L_3_2_2	0xEC
#define TILE_HUMAN_RUNNING_L_3_3_1	0xED
#define TILE_HUMAN_RUNNING_L_3_3_2	0xEF

#define TILE_MARTIAN_SHIPS			0xF0

// *** ENUMERATOR ***

enum SPRITES{
	SPRITE_HUMAN_SHIP=0,
	SPRITE_BULLET=1,
	SPRITE_EXPLOSION=20
};

enum CONTROLLER_POSITIONS{
	CONTROLLER_DIRECTION_NONE=0,
	CONTROLLER_DIRECTION_RIGHT=3,
	CONTROLLER_DIRECTION_DOWN=5,
	CONTROLLER_DIRECTION_LEFT=7
};

enum KEYBOARD_KEYS {
	KEYBOARD_KEY_1=0xFD,
	KEYBOARD_KEY_2=0xFB,
	KEYBOARD_KEY_3=0xF7,
	KEYBOARD_KEY_4=0xEF,
	KEYBOARD_KEY_5=0xDF,
	KEYBOARD_KEY_6=0xBF,
	KEYBOARD_KEY_8=0xFE,
	KEYBOARD_KEY_ENTER=0x7F
};
// *** GLOBAL VARIABLES ***
u8	g_GameScreenRamBuffer[32][24];
HumanShip g_HumanShip;
Timer g_Timer;
bool g_VBlank = FALSE;
u8 g_6thFrameCount = 0;
MartianShip g_MartianShip[4];
u8 g_HumanPositions[15];

// *** FUNCTIONS ***

// Timer reset
void TimerReset(){
	g_Timer.vBlank=0;
	g_Timer.seconds=0;
	g_Timer.minutes=0;
	g_Timer.houres=0;
}

// Wait for V-Blank period
void WaitVBlank()
{
wait_loop:

	while (!g_VBlank)
	{
	} // Wait for VDP interruption
	g_VBlank = FALSE;

	// Skip the 6th frame on 60 Hz VDP
	if (!g_6thFrameCount)
		goto wait_loop; // Wait 1 more frame

}

// TIMI hook callback
void VSyncCallback()
{
	g_VBlank = TRUE;

	g_6thFrameCount++;
	if (g_6thFrameCount == 6)
		g_6thFrameCount = 0;

	if (g_6thFrameCount)
	{
		g_Timer.vBlank++;
		if(g_Timer.vBlank==60){
			g_Timer.vBlank=0;
			if (g_Timer.seconds==59){
				g_Timer.seconds=0;
				if (g_Timer.minutes==59){
					g_Timer.minutes=0;
					g_Timer.houres++;
				}
				else{
					g_Timer.minutes++;
				}
			}
			else{
				g_Timer.seconds++;
			}

		}
		//PT3_Decode();	 // Update data to write to the PSG regiters from the music
		//ayFX_Update();	 // Overwrite PSG registers data for the SFX
		//PT3_UpdatePSG(); // Update PSG registers
	}
}

// Load tiles definition
void LoadTiles(){
	VDP_WriteVRAM_16K(g_VerticalBorderTile,TILE_BORDER_VERTICAL*8,8);
	VDP_WriteVRAM_16K(g_HorizontalBorderTile,TILE_BORDER_HORIZONTAL*8,8);
	VDP_WriteVRAM_16K(g_TopLeftBorderTile,TILE_BORDER_TOP_LEFT*8,8);
	VDP_WriteVRAM_16K(g_TopRightBorderTile,TILE_BORDER_TOP_RIGHT*8,8);
	VDP_WriteVRAM_16K(g_BottomLeftBorderTile,TILE_BORDER_BOTTOM_LEFT*8,8);
	VDP_WriteVRAM_16K(g_BottomRightBorderTile,TILE_BORDER_BOTTOM_RIGHT*8,8);
	VDP_WriteVRAM_16K(g_MartiansTitle1Tile,TILE_MARTIANS_TITLE_1*8,8);
	VDP_WriteVRAM_16K(g_MartiansTitle2Tile,TILE_MARTIANS_TITLE_2*8,8);
	VDP_WriteVRAM_16K(g_MartiansTitle3Tile,TILE_MARTIANS_TITLE_3*8,8);
	VDP_WriteVRAM_16K(g_MartiansTitle4Tile,TILE_MARTIANS_TITLE_4*8,8);
	VDP_WriteVRAM_16K(g_MartiansTitle5Tile,TILE_MARTIANS_TITLE_5*8,8);
	VDP_WriteVRAM_16K(g_MartiansTitle6Tile,TILE_MARTIANS_TITLE_6*8,8);
	VDP_WriteVRAM_16K(g_HumansTitle1Tile,TILE_HUMANS_TITLE_1*8,8);
	VDP_WriteVRAM_16K(g_HumansTitle2Tile,TILE_HUMANS_TITLE_2*8,8);
	VDP_WriteVRAM_16K(g_HumansTitle3Tile,TILE_HUMANS_TITLE_3*8,8);
	VDP_WriteVRAM_16K(g_HumansTitle4Tile,TILE_HUMANS_TITLE_4*8,8);
	VDP_WriteVRAM_16K(g_HumansTitle5Tile,TILE_HUMANS_TITLE_5*8,8);
	VDP_WriteVRAM_16K(g_HumanStatic_1_1Tile,TILE_HUMAN_STATIC_1_1*8,8);
	VDP_WriteVRAM_16K(g_HumanStatic_1_2Tile,TILE_HUMAN_STATIC_1_2*8,8);
	VDP_WriteVRAM_16K(g_HumanStatic_2_1Tile,TILE_HUMAN_STATIC_2_1*8,8);
	VDP_WriteVRAM_16K(g_HumanStatic_2_2Tile,TILE_HUMAN_STATIC_2_2*8,8);
	VDP_WriteVRAM_16K(g_HumanStatic_3_1Tile,TILE_HUMAN_STATIC_3_1*8,8);
	VDP_WriteVRAM_16K(g_HumanStatic_3_2Tile,TILE_HUMAN_STATIC_3_2*8,8);	
	VDP_WriteVRAM_16K(g_JumpingHumansTile,TILE_HUMAN_JUMPING_1_1_1*8,144);
	VDP_WriteVRAM_16K(g_RunningHumansRTile,TILE_HUMAN_RUNNING_R_1_1_1*8,144);
	VDP_WriteVRAM_16K(g_RunningHumansLTile,TILE_HUMAN_RUNNING_L_1_1_1*8,144);
	VDP_WriteVRAM_16K(g_MartianShipsTile,TILE_MARTIAN_SHIPS*8,128);
	VDP_WriteVRAM_16K(g_SpaceTile,TILE_SPACE*8,8);
	
}

// Change number font offest
void ChangeNumberFontOffset(bool status){
	if(status==TRUE){
		for(u8 i=48;i<58;i++){
			for(signed char b=6;b>=0;b--){
				VDP_Poke_16K(VDP_Peek_16K(i*8+b),i*8+b+1);
			}
			VDP_Poke_16K(0x00,i*8);
		}
	}
	else{
		for(u8 i=48;i<58;i++){
			for(u8 b=1;b<8;b++){
				VDP_Poke_16K(VDP_Peek_16K(i*8+b),i*8+b-1);
			}
			VDP_Poke_16K(0x00,i*8+7);
		}
		
	}
}

// Print a tale into VDP layout location
void PrintTileAt(u8 x, u8 y, u8 tile){
	u16 pos=VRAM_LAYOUT_TABLE+y*32+x;
	VDP_Poke_16K(tile,pos);
}

// Screen setup
void InitScreen(){
	VDP_SetMode(VDP_MODE_GRAPHIC1);
	VDP_SetColor(0x11);
	VDP_SetSpriteFlag(VDP_SPRITE_SIZE_16); 
	for(u8 i=0;i<32;i++){
		VDP_Poke_16K(GAME_COLOR,VRAM_COLOR_TABLE+i);
	}  					
}

// Put static human at position
void PutHumanOnScreen(u8 id, u8 shape){
		PrintTileAt(1+2*id,20,shape);
		PrintTileAt(2+2*id,20,shape+1);
		PrintTileAt(1+2*id,21,shape+2);
		PrintTileAt(2+2*id,21,shape+3);
		PrintTileAt(1+2*id,22,shape+4);
		PrintTileAt(2+2*id,22,shape+5);
}

// Game screen redraw
void GameScreenRedraw(){
	VDP_WriteVRAM_16K((u8 *)g_GameScreenRamBuffer,VRAM_LAYOUT_TABLE,768);
}

// VDP initialization
void InitVDP(){
	VDP_SetLayoutTable(VRAM_LAYOUT_TABLE);
	VDP_SetColorTable(VRAM_COLOR_TABLE);
	VDP_SetPatternTable(VRAM_PATTERN_TABLE);
	VDP_SetSpritePatternTable(VRAM_SPRITE_PATTERN);
	VDP_SetSpriteAttributeTable(VRAM_SPRITE_ATTRIBUTE);
}

// Load sprites
void LoadSprites(){
	VDP_LoadSpritePattern(g_HumanShipSprite,0,4);
	VDP_LoadSpritePattern(g_BulletSprite,4,4);
	for(u8 i=0;i<4;i++){
		VDP_LoadSpritePattern(g_MartianShip1Sprites[i],8+(4*i),4);
	}
	for(u8 i=0;i<4;i++){
		VDP_LoadSpritePattern(g_MartianShip2Sprites[i],24+(4*i),4);
	}
	for(u8 i=0;i<10;i++){
		VDP_LoadSpritePattern(g_BulletSprite,40+(4*i),4);
	}
	for(u8 i=0;i<5;i++){
		VDP_LoadSpritePattern(g_Explosion,80+(4*i),4);
	}
	
}

// Display sprite on screen
void PutSprite(u8 x, u8 y, u8 id){
	u8 color=0x0c;
	if(id==1){
		color=0x03;
	}
	if(id>1 && id<10){
		if(id>5){
			VDP_HideSprite(id-4);
		}
		else{
			VDP_HideSprite(id+4);
		}
	}

	VDP_SetSpriteSM1(id,x,y,4*id,color);

}

// Remove martian ships sprites from display
void RemoveMartianShips(){
	for(u8 i=2;i<10;i++){
		VDP_HideSprite(i);
	}
}

// Return first not hide martian ship ID
u8 GetFirstMartianHideShip(){
	for(u8 i=0;i<4;i++){
		if(g_MartianShip[i].locationY==208){
			return i;
		}
	}
	return 255;
}

// Return how many martian ships are present on display
u8 GetMartianShipsOnScreen(){
	u8 c=0;
	for(u8 i=0;i<4;i++){
		if(g_MartianShip[i].locationY!=208){
			c++;
		}
	}
	return c;
}

// Running human loop
void RunningHumanLoop(signed char direction,u8 finalPosition){
	u8 shape;
	u8 shapeCounter=0;
	switch (direction)
	{
	case -1:
		shape=TILE_HUMAN_RUNNING_R_1_1_1;
		for(u8 i=29;i>=finalPosition;i--){
			
			TimerReset();
			for(;;){
				if(g_Timer.vBlank==3){
					break;
				}
			}
			if(i<29){
				PrintTileAt(i+2,20,TILE_SPACE);
				PrintTileAt(i+2,21,TILE_SPACE);
				PrintTileAt(i+2,22,TILE_SPACE);
			}
			PrintTileAt(i,20,shape);
			PrintTileAt(i+1,20,shape+1);
			PrintTileAt(i,21,shape+2);
			PrintTileAt(i+1,21,shape+3);
			PrintTileAt(i,22,shape+4);
			PrintTileAt(i+1,22,shape+5);
			shape+=6;
			shapeCounter++;
			if(shapeCounter>2){
				shapeCounter=0;
				shape=TILE_HUMAN_RUNNING_R_1_1_1;
			}
		}
		break;
	
	case 1:
		shape=TILE_HUMAN_RUNNING_L_1_1_1;
		for(u8 i=1;i<=finalPosition;i++){
			
			TimerReset();
			for(;;){
				if(g_Timer.vBlank==3){
					break;
				}
			}
			if(i>1){
				PrintTileAt(i-1,20,TILE_SPACE);
				PrintTileAt(i-1,21,TILE_SPACE);
				PrintTileAt(i-1,22,TILE_SPACE);
			}
			PrintTileAt(i,20,shape+1);
			PrintTileAt(i+1,20,shape);
			PrintTileAt(i,21,shape+3);
			PrintTileAt(i+1,21,shape+2);
			PrintTileAt(i,22,shape+5);
			PrintTileAt(i+1,22,shape+4);
			shape+=6;
			shapeCounter++;
			if(shapeCounter>2){
				shapeCounter=0;
				shape=TILE_HUMAN_RUNNING_L_1_1_1;
			}
		}
		break;
	}
	TimerReset();
	for(;;){
		if(g_Timer.vBlank==3){
			break;
		}
	}
	PrintTileAt(finalPosition,20,TILE_SPACE);
	PrintTileAt(finalPosition,21,TILE_SPACE);
	PrintTileAt(finalPosition,22,TILE_SPACE);
	PrintTileAt(finalPosition+1,20,TILE_SPACE);
	PrintTileAt(finalPosition+1,21,TILE_SPACE);
	PrintTileAt(finalPosition+1,22,TILE_SPACE);
}

//Game loop
u8 GameLoop(u8 selectedLevel){
	u8 martianShipAltitudes[7];
	u8 martianShipsMovDelay=1;
	u8 martians=0;
	u8 humans=15;
	u8 martianBombsFrequency=0;
	u8 bombs=0;
	u8 activeBombs[10][3];
	u8 maxBombs=0;
	u8 bombSpeed=3;
	u8 bombSpeedTimer=3;
	u8 humanExplosions[15];
	u8 endGame=0;
	u8 weaponRepairTime=0;
	u8 weaponRepairTimeTimer=0;
	u8 finalPosR=7;
	u8 finalPosL=6;

	for(u8 i=0;i<10;i++){
		activeBombs[i][0]=0;
		activeBombs[i][1]=208;
		activeBombs[i][2]=0;
	}

	ChangeNumberFontOffset(TRUE);

	g_HumanShip.bulletActive=FALSE;
	
	

	Mem_Copy(&g_GameField[0],&g_GameScreenRamBuffer[0][0],768);

	

	GameScreenRedraw();
	
	

	g_HumanShip.location=104;
	g_HumanShip.currentDirection=0;
	g_HumanShip.bulletLocationY=208;

	

	RemoveMartianShips();


	
	switch(selectedLevel){
		case 1:
			martianBombsFrequency=10;
			martians=15;
			maxBombs=6;
			weaponRepairTime=3;
			break;
		case 2:
			martianBombsFrequency=15;
			martians=18;
			maxBombs=8;
			weaponRepairTime=4;
			break;
		case 3:
			martianBombsFrequency=20;
			martians=20;
			maxBombs=10;
			weaponRepairTime=5;
			break;
	}



	PrintNumberAt(30,1,martians);
	PrintNumberAt(30,2,humans);

	for(u8 i=0;i<15;i++){
		if(i%2==0){
			RunningHumanLoop(-1,1+2*finalPosR);
			PutHumanOnScreen(finalPosR,TILE_HUMAN_STATIC_1_1);
			finalPosR++;
		}
		else{
			RunningHumanLoop(1,1+2*finalPosL);
			PutHumanOnScreen(finalPosL,TILE_HUMAN_STATIC_1_1);
			finalPosL--;
		}
		g_HumanPositions[i]=10+16*i;
	}
		

	PutSprite(g_HumanShip.location,145,SPRITE_HUMAN_SHIP);
 
	for(u8 i=0;i<4;i++){
		g_MartianShip[i].active=i+2;
		g_MartianShip[i].old=i+6;
		g_MartianShip[i].locationY=208;
	}

	for(u8 i=0;i<15;i++){
		humanExplosions[i]=0;
	}

	for(;;){
		u8 martiansOnScreen=GetMartianShipsOnScreen();

		if(weaponRepairTimeTimer>0){
			if(g_Timer.seconds>=weaponRepairTimeTimer){
				weaponRepairTimeTimer=0;
			}
		}
		for(u8 i=0;i<5;i++){
			if(humanExplosions[i]>0){
				humanExplosions[i]--;
				if(humanExplosions[i]==0){
					VDP_HideSprite(SPRITE_EXPLOSION+i);
				}
			}
		}
		if(bombSpeedTimer>=bombSpeed){
			bombSpeedTimer=0;
			for(u8 b=0;b<10;b++){
				if(activeBombs[b][1]!=208){
					PutSprite(activeBombs[b][0],activeBombs[b][1],activeBombs[b][2]);
					
					activeBombs[b][1]++;
					if(activeBombs[b][1]!=208){
						if(activeBombs[b][1]>170){
							activeBombs[b][1]=208;
							VDP_HideSprite(activeBombs[b][2]);
							bombs--;
						}
						else{
							if(activeBombs[b][1]>145){
								if(weaponRepairTimeTimer==0 && activeBombs[b][0]+10>=g_HumanShip.location && activeBombs[b][0]+10<=g_HumanShip.location+16){
									VDP_HideSprite(SPRITE_HUMAN_SHIP);
									VDP_HideSprite(activeBombs[b][2]);
									g_HumanShip.currentDirection=0;
									activeBombs[b][1]=208;
									bombs--;
									for(u8 z=0;z<5;z++){
										if(humanExplosions[z]==0){
											humanExplosions[z]=10;
											PutSprite(g_HumanShip.location+3,145,SPRITE_EXPLOSION+z);
											TimerReset();
											weaponRepairTimeTimer=weaponRepairTime;
											break;
										}
									}

								}
								else{
									for(u8 i=0;i<15;i++){
										if(activeBombs[b][0]+10>=g_HumanPositions[i] && activeBombs[b][0]+10<=g_HumanPositions[i]+14){
											VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+20*32+1+i*2);
											VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+20*32+2+i*2);
											VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+21*32+1+i*2);
											VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+21*32+2+i*2);
											VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+22*32+1+i*2);
											VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+22*32+2+i*2);

											activeBombs[b][1]=208;
											
											for(u8 z=0;z<5;z++){
												if(humanExplosions[z]==0){
													humanExplosions[z]=10;
													PutSprite(i*2*8,168,SPRITE_EXPLOSION+z);
													break;
												}
											}
											
											g_HumanPositions[i]=0;
											VDP_HideSprite(activeBombs[b][2]);
											bombs--;
											humans--;
											PrintNumberAt(30,2,humans);
											if(humans==0){

												endGame=1;
											}
											break;
										}
									}
								}
								
							}
						}										
					}
				}
				
			}
		}
		if(endGame!=0){
			bool canExit=TRUE;
			for(u8 i=0;i<5;i++){
				if(humanExplosions[i]>0){
					canExit=FALSE;
					break;
				}
			}
			if(canExit==TRUE){
				for(u8 i=0;i<30;i++){
					VDP_HideSprite(i);
				}
				ChangeNumberFontOffset(FALSE);
				break;
			}
		}
		bombSpeedTimer++;

		if(g_Timer.vBlank%5==0){
			if(martians>martiansOnScreen && martiansOnScreen<4){
				if(Math_GetRandomRange8(0,255)<2){
					u8 martianShipId=GetFirstMartianHideShip();
					if(martianShipId!=255){
						bool altitudeOk=FALSE;
						while(altitudeOk==FALSE){
							altitudeOk=TRUE;
		
							martianShipAltitudes[0]=8;
							martianShipAltitudes[1]=18;
							martianShipAltitudes[2]=28;
							martianShipAltitudes[3]=38;
							martianShipAltitudes[4]=48;
							martianShipAltitudes[5]=68;
							martianShipAltitudes[6]=78;
							g_MartianShip[martianShipId].locationY=martianShipAltitudes[Math_GetRandomRange8(0,69)/10];
							
							for (u8 i=0;i<4;i++){
								if(i!=martianShipId){
									if(g_MartianShip[martianShipId].locationY==g_MartianShip[i].locationY){
										altitudeOk=FALSE;
										break;
									}
								}
							}
							
						}

						g_MartianShip[martianShipId].changeShapeTimer=0;
						g_MartianShip[martianShipId].directionChanged=FALSE;
						if(Math_GetRandomRange8(0,100)<50){
							if(g_MartianShip[martianShipId].locationY<28){
								g_MartianShip[martianShipId].locationX=160;
							}
							else{
								g_MartianShip[martianShipId].locationX=232;
							}
							
							g_MartianShip[martianShipId].currentDirection=-1;
						}
						else{
							g_MartianShip[martianShipId].locationX=6;
							g_MartianShip[martianShipId].currentDirection=1;
						}
						
					}
				}
				
			}
			martianShipsMovDelay++;
			if(weaponRepairTimeTimer==0){
				switch(GetControllerDirection()){
					case CONTROLLER_DIRECTION_DOWN:
						g_HumanShip.currentDirection=0;
						break;
					case CONTROLLER_DIRECTION_LEFT:
						g_HumanShip.currentDirection=-1;
						break;
					case CONTROLLER_DIRECTION_RIGHT:
						g_HumanShip.currentDirection=1;
						break;
				}
				if(g_HumanShip.location>232){
					g_HumanShip.location=232;
					if(g_HumanShip.currentDirection!=0){
						g_HumanShip.currentDirection=-1;
					}
				}
				if(g_HumanShip.location<10){
					g_HumanShip.location=10;
					if(g_HumanShip.currentDirection!=0){
						g_HumanShip.currentDirection=1;
					}
				}
				g_HumanShip.location=g_HumanShip.location+g_HumanShip.currentDirection;
				if(weaponRepairTimeTimer==0){
					PutSprite(g_HumanShip.location,145,SPRITE_HUMAN_SHIP);
				}
			}
			
			
			if(martianShipsMovDelay==1){

			
				for(u8 i=0;i<4;i++){



					if(g_MartianShip[i].locationY!=208){
						g_MartianShip[i].locationX=g_MartianShip[i].locationX+g_MartianShip[i].currentDirection;
						if(g_MartianShip[i].currentDirection<0){
							if(g_MartianShip[i].locationX<=4){
								g_MartianShip[i].locationY=208;
								VDP_HideSprite(g_MartianShip[i].active);
							}
							
						}
						else{
							if(g_MartianShip[i].locationX>=232){
								g_MartianShip[i].locationY=208;
								VDP_HideSprite(g_MartianShip[i].active);
							}
							else{
								if(g_MartianShip[i].locationY<28){
									if(g_MartianShip[i].locationX>=160){
										g_MartianShip[i].locationY=208;
										VDP_HideSprite(g_MartianShip[i].active);
									}
								}
							}
						}
						g_MartianShip[i].changeShapeTimer++;
						if(g_MartianShip[i].directionChanged==FALSE){
							if(g_MartianShip[i].locationX==50 || g_MartianShip[i].locationX==100 || g_MartianShip[i].locationX==150){
								if(Math_GetRandomRange8(0,99)<25){
									g_MartianShip[i].directionChanged=TRUE;
									g_MartianShip[i].currentDirection=g_MartianShip[i].currentDirection*-1;
								}
							}
						}
						
						if(g_MartianShip[i].changeShapeTimer>=5){
							VDP_HideSprite(g_MartianShip[i].active);

							g_MartianShip[i].changeShapeTimer=0;
							if(g_MartianShip[i].active==i+6){
								g_MartianShip[i].active=i+2;
								g_MartianShip[i].old=i+6;
							}
							else{
								g_MartianShip[i].active=i+6;
								g_MartianShip[i].old=i+2;
							}
						}
						
						if(g_MartianShip[i].locationY!=208 && (g_MartianShip[i].active==i+2 || g_MartianShip[i].active==i+6)){
							PutSprite(g_MartianShip[i].locationX,g_MartianShip[i].locationY,g_MartianShip[i].active);
							
							
							if(bombs<maxBombs){
								if(Math_GetRandomRange8(0,100)<martianBombsFrequency){
									signed char bombId=-1;
									for(u8 b=0;b<10;b++){
										if(activeBombs[i][1]==208){
											if(bombId==-1){
												bombId=b;
												break;
											}
										}
										
									}
									for(u8 s=0;s<10;s++){
										if(activeBombs[s][1]==208){
											activeBombs[bombId][2]=s+10;
											break;
										}
									}
									activeBombs[bombId][1]=g_MartianShip[i].locationY+8;
									activeBombs[bombId][0]=g_MartianShip[i].locationX;
									bombs++;
								}
							}
						}
						

					}
				}
			}
			martianShipsMovDelay++;
			if(martianShipsMovDelay>1){
				martianShipsMovDelay=0;
			}
		}
		else{
			if(g_Timer.vBlank%1==0){
				if(g_HumanShip.bulletActive==FALSE){
					if(weaponRepairTimeTimer==0 && CheckControllerTriggerButtonPressed()){
						g_HumanShip.bulletActive=TRUE;
						g_HumanShip.bulletLocationX=g_HumanShip.location;
						g_HumanShip.bulletLocationY=128;
					}
				}
				else{

					if((g_HumanShip.bulletLocationX<168 && g_HumanShip.bulletLocationY>5) || (g_HumanShip.bulletLocationX>=168 && g_HumanShip.bulletLocationY>25)){
							g_HumanShip.bulletLocationY--;
							for(u8 z=0;z<4;z++){
								if(g_MartianShip[z].locationY!=208){
									if(g_HumanShip.bulletLocationY<=g_MartianShip[z].locationY && g_HumanShip.bulletLocationY>=g_MartianShip[z].locationY && g_HumanShip.bulletLocationX+10>=g_MartianShip[z].locationX && g_HumanShip.bulletLocationX+10<=g_MartianShip[z].locationX+16){
										for(u8 j=0;j<5;j++){
											if(humanExplosions[j]==0){
												g_HumanShip.bulletActive=FALSE;
												humanExplosions[j]=10;
												VDP_HideSprite(g_MartianShip[z].active);
												VDP_HideSprite(g_MartianShip[z].old);
												VDP_HideSprite(SPRITE_BULLET);
												g_MartianShip[z].locationY=208;
												martians--;
												PrintNumberAt(30,1,martians);
												if(martians==0){
													endGame=2;
												}
												PutSprite(g_HumanShip.bulletLocationX,g_HumanShip.bulletLocationY,SPRITE_EXPLOSION+j);
												g_HumanShip.bulletLocationY=208;
												break;
											}
										}
									}
								}
							}
							//for(u8 z=0;z<10;z++){
							//	if(activeBombs[z][1]!=208 && activeBombs[z][1]==g_HumanShip.bulletLocationY){
							//		if(activeBombs[z][0]+6>=g_HumanShip.bulletLocationX+6 && activeBombs[z][0]+6<=g_HumanShip.bulletLocationX+10){
							//			
							//			VDP_HideSprite(SPRITE_BULLET);
							//			VDP_HideSprite(activeBombs[z][2]);
							//			g_HumanShip.bulletActive=FALSE;
							//			activeBombs[z][1]=208;
							//			for(u8 s=0;s<5;s++){
							//				if(humanExplosions[s]==0){
							//					PutSprite(g_HumanShip.bulletLocationX,g_HumanShip.bulletLocationY,SPRITE_EXPLOSION+z);
							//					humanExplosions[s]=10;
							//					break;
							//				}
							//			}
							//			g_HumanShip.bulletLocationY=208;
							//		}
							//	}
							//}
							if(g_HumanShip.bulletLocationY!=208){
								PutSprite(g_HumanShip.bulletLocationX,g_HumanShip.bulletLocationY,SPRITE_BULLET);
							}
						}
						else{
							g_HumanShip.bulletActive=FALSE;
							VDP_HideSprite(SPRITE_BULLET);
						}
						
					}
				}
		}
			
	}
	return endGame;
	
}

// Get controller trigger button pressed
bool CheckControllerTriggerButtonPressed(){
	if(Bios_GetJoystickTrigger(0)||Bios_GetJoystickTrigger(1)||Bios_GetJoystickTrigger(2)||Bios_GetKeyboardMatrix(1)==KEYBOARD_KEY_8){
		return TRUE;
	}
	return FALSE;
}

// Get controllers direction
u8 GetControllerDirection(){
	u8 inputControllerDirection=Bios_GetJoystickDirection(0);
	if(inputControllerDirection==0){
		inputControllerDirection=Bios_GetJoystickDirection(1);
	}
	if(inputControllerDirection==0){
		inputControllerDirection=Bios_GetJoystickDirection(2);
	}
	if(Bios_GetKeyboardMatrix(0)==KEYBOARD_KEY_4)	
	{
		return CONTROLLER_DIRECTION_LEFT;
	}
	if(Bios_GetKeyboardMatrix(0)==KEYBOARD_KEY_5)	
	{
		return CONTROLLER_DIRECTION_DOWN;
	}
	if(Bios_GetKeyboardMatrix(0)==KEYBOARD_KEY_6)	
	{
		return CONTROLLER_DIRECTION_RIGHT;
	}
	return inputControllerDirection;
}

// Print text at position
void PrintTextAt(u8 x, u8 y, const c8* str){
	Bios_SetCursorPosition(x,y);
	Bios_TextPrintSting(str);
}

// Print a number at position
void PrintNumberAt(u8 x, u8 y, u8 value){
	u8 buffer[3];
	String_Format(buffer, "%d\0", value);
	if(value<10){
		VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+y*32+x);
		x++;
		VDP_Poke_16K(buffer[0],VRAM_LAYOUT_TABLE+y*32+x);
	}
	else{
		for(u8 i=0;i<2;i++){
			VDP_Poke_16K(buffer[i],VRAM_LAYOUT_TABLE+y*32+x);
			x++;
		}
	}
	
	
	//PrintTextAt(x,y,buffer);
}

// Level selection
void LevelSelection(){
	u8 selectedLevel=0;
	u8 currentJumpingHuman=0;
	u8 humanJumpingState=0;
	signed char humanJumpingDirection=1;
	u8 humanJumpingCounter=0;
	u8 gameLoopResult=0;
	

	Bios_ClearScreen();
	PrintTextAt(10,1,"MARTIAN  WAR\0");
	PrintTextAt(10,2,"------------\0");

	PrintTextAt(1,5,"WHAT LEVEL OF PLAY\0");
	PrintTextAt(1,6,"WOULD YOU LIKE (1 - 3) ?\0");
	
	PrintTextAt(1,20,"WANG 2200: Ralf Berger (1981)\0");
	PrintTextAt(1,21,"  MSX: Fausto Pracek (2024)\0");
	for(;;){

		switch(GetControllerDirection()){
			case CONTROLLER_DIRECTION_DOWN:
				selectedLevel=1;
				break;
			case CONTROLLER_DIRECTION_LEFT:
				selectedLevel=2;
				break;
			case CONTROLLER_DIRECTION_RIGHT:
				selectedLevel=3;
				break;
		}

		switch(Bios_GetKeyboardMatrix(0)){
			case KEYBOARD_KEY_1:
				selectedLevel=1;
				break;
			case KEYBOARD_KEY_2:
				selectedLevel=2;
				break;
			case KEYBOARD_KEY_3:
				selectedLevel=3;
				break;
		}
		if(selectedLevel!=0){
			break;
		}
	};


	gameLoopResult=GameLoop(selectedLevel);
	InvertAlphabetCharsMode();
	if(gameLoopResult==2){
		PrintTextAt(10,9,"CONGRATULATION!\0");
		PrintTextAt(1,11,"You have saved Earth from the\0");
		PrintTextAt(1,12,"martian attack!\0");
		PrintTextAt(2,18,"HIT 'RETURN' TO PLAY AGAIN\0");
	}
	
	while(Bios_GetKeyboardMatrix(7)!=KEYBOARD_KEY_ENTER && !CheckControllerTriggerButtonPressed()){
		if(gameLoopResult==2 ){
			if(g_HumanPositions[currentJumpingHuman]!=0){

				humanJumpingState+=humanJumpingDirection;

				if(humanJumpingState==4){
					humanJumpingDirection=-1;
					humanJumpingState=2;
				}
				if(humanJumpingState==0){
					humanJumpingCounter++;
					humanJumpingDirection=1;
					humanJumpingState=0;
				}
				
				
				switch(humanJumpingState){
					case 0:
						PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_STATIC_1_1);
						break;
					case 1:
						PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_JUMPING_1_1_1);
						break;
					case 2:
						PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_JUMPING_2_1_1);
						break;
					case 3:
						PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_JUMPING_3_1_1);
						break;
				}
				TimerReset();
				for(;;){
					if(g_Timer.vBlank==3){
						break;
					}
				}
				if(humanJumpingCounter==10){
					humanJumpingCounter=0;
					humanJumpingState=0;
					humanJumpingDirection=1;
					PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_STATIC_1_1);
					currentJumpingHuman++;
					if(currentJumpingHuman==15){
						currentJumpingHuman=0;
					}
				}
			}
			else{
				currentJumpingHuman++;
				if(currentJumpingHuman==15){
					currentJumpingHuman=0;
				}
			}
			
		}
		else{
			u8 x=0;
			u8 y=0;
			u8 shape=0;
			
				TimerReset();
				for(;;){
					if(g_Timer.vBlank==3){
						break;
					}
				}
				y=Math_GetRandomRange8(1,22);
				x=Math_GetRandomRange8(1,29);
				shape=Math_GetRandomRange8(0,7);
				if(y<4){
					if(x>20){
						x=20;
					}
				}
				VDP_Poke_16K(TILE_MARTIAN_SHIPS+shape*2,VRAM_LAYOUT_TABLE+y*32+x);
				VDP_Poke_16K(TILE_MARTIAN_SHIPS+shape*2+1,VRAM_LAYOUT_TABLE+y*32+x+1);
				PrintTextAt(10,9,"SORRY CHUMP!\0");
				PrintTextAt(1,11,"The martians have succesfully\0");
				PrintTextAt(1,12,"destroyed the life on Earth!\0");
				PrintTextAt(2,18,"HIT 'RETURN' TO PLAY AGAIN\0");
			
			
		}

		
		
	};
	InvertAlphabetCharsMode();
	LevelSelection();
}

// Invert alphabet characters mode
void InvertAlphabetCharsMode() {
	for(u16 z=0x40*8;z<0x80*8;z++){
		u8 character;
		character=VDP_Peek_16K(z);
		for (u8 i = 0; i < 8; i++) {
			VDP_Poke_16K(~character,z);  
		}
	}
	for(u16 z=0x20*8;z<0x21*8;z++){
		u8 character;
		character=VDP_Peek_16K(z);
		for (u8 i = 0; i < 8; i++) {
			VDP_Poke_16K(~character,z);  
		}
	}
    
}

// Show menu
void ShowPresentation(){
	u8 seedValue=0;
	Bios_ClearScreen();
	PrintTextAt(10,1,"MARTIAN  WAR\0");
	PrintTextAt(10,2,"------------\0");


	PrintTextAt(1,4,"There is one weapon remaining\0");
	PrintTextAt(1,5,"on Earth.\0");

	/*
	PrintTextAt(1,7,"This weapon is controlled\0");
	PrintTextAt(1,8,"with the following keys:\0");
	PrintTextAt(1,10,"4/Left  - > Move to left\0");
	PrintTextAt(1,11,"5/Up     -> Stop\0");
	PrintTextAt(1,12,"6/Right  -> Move to right\0");
	PrintTextAt(1,13,"8/Space  -> Fire a bullet\0");
	*/
	PrintTextAt(1,7,"There will be martian ships\0");
	PrintTextAt(1,8,"flying all over the place and\0");
	PrintTextAt(1,9,"dropping bombs down on you\0");
	PrintTextAt(1,10,"and the human population.\0");

	PrintTextAt(1,11,"Your mission is quite simple.\0");

	PrintTextAt(1,12,"There are a limited number of\0");
	PrintTextAt(1,13,"martian ships and if you\0");
	PrintTextAt(1,14,"destroy all of them before\0");
	PrintTextAt(1,15,"they destroy the whole\0");
	PrintTextAt(1,16,"population of Earth you win.\0");
	PrintTextAt(1,17,"If your weapon is hit it will\0");
	PrintTextAt(1,18,"have to be repaired and the\0");
	PrintTextAt(1,19,"refore will be unusable for a\0");
	PrintTextAt(1,20,"period of time.\0");
	PrintTextAt(3,22,"HIT \'RETURN\' TO CONTINUE\0");



	for(;;){
		seedValue++;
		if(seedValue==0xFF){
			seedValue=0;
		}
		if(Bios_GetKeyboardMatrix(7)==KEYBOARD_KEY_ENTER||CheckControllerTriggerButtonPressed()){
			break;
		}
	};
	Math_SetRandomSeed8(seedValue);
	LevelSelection();
}

// Entry point function
void main(){
	Bios_SetHookCallback(H_TIMI, VSyncCallback);
	Bios_SetKeyClick(FALSE);
	InitVDP();
	InitScreen();
	LoadTiles();
	LoadSprites();
	VDP_EnableVBlank(TRUE);
	ShowPresentation();
}
