;--------------------------------------------------------
; File Created by SDCC : free open source ANSI-C Compiler
; Version 4.2.0 #13081 (MINGW64)
;--------------------------------------------------------
	.module sampradv
	.optsdcc -mz80
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _WaitVBlank
	.globl _VSyncCallback
	.globl _ayFX_Update
	.globl _ayFX_Mute
	.globl _ayFX_PlayBank
	.globl _ayFX_InitBank
	.globl _PT3_UpdatePSG
	.globl _PT3_Decode
	.globl _PT3_SetLoop
	.globl _PT3_Resume
	.globl _PT3_Pause
	.globl _PT3_InitSong
	.globl _PT3_Init
	.globl _Math_GetRandom8
	.globl _Math_SetRandomSeed8
	.globl _Print_DrawFormat
	.globl _Print_DrawText
	.globl _Print_SetTextFont
	.globl _Print_SetMode
	.globl _VDP_SetSpriteSM1
	.globl _VDP_LoadSpritePattern
	.globl _VDP_SetSpritePatternTable
	.globl _VDP_SetSpriteAttributeTable
	.globl _VDP_SetPatternTable
	.globl _VDP_SetColorTable
	.globl _VDP_SetLayoutTable
	.globl _VDP_Peek_16K
	.globl _VDP_Poke_16K
	.globl _VDP_WriteVRAM_16K
	.globl _VDP_RegWriteBakMask
	.globl _VDP_RegWrite
	.globl _VDP_SetMode
	.globl _VDP_ClearVRAM
	.globl _Bios_ClearScreen
	.globl _Bios_SetHookCallback
	.globl _Mem_FastCopy
	.globl _g_samEyeClosingTime
	.globl _g_dynamicCharacterArrayPosition
	.globl _g_spriteSpeedCounter
	.globl _g_spriteSpeed
	.globl _g_6thFrameCount
	.globl _g_VBlank
	.globl _g_SamWin2
	.globl _g_Timer
	.globl _g_RamVdpBuffer
	.globl _g_RamVdpBufferVdpBuffer
	.globl _g_SeedValue
	.globl _g_GameSamWalkingSpeed
	.globl _g_Maze
	.globl _g_EnemiesSprites
	.globl _g_SamSprite
	.globl _g_SLTSL
	.globl _g_GRPACY
	.globl _g_GRPACX
	.globl _g_LOGOPR
	.globl _g_CMASK
	.globl _g_CLOC
	.globl _g_FNKSTR
	.globl _g_ATRBYT
	.globl _g_BDRCLR
	.globl _g_BAKCLR
	.globl _g_FORCLR
	.globl _g_CSRX
	.globl _g_CSRY
	.globl _g_CLIKSW
	.globl _g_MLTPAT
	.globl _g_MLTATR
	.globl _g_MLTCGP
	.globl _g_MLTCOL
	.globl _g_MLTNAM
	.globl _g_GRPPAT
	.globl _g_GRPATR
	.globl _g_GRPCGP
	.globl _g_GRPCOL
	.globl _g_GRPNAM
	.globl _g_T32PAT
	.globl _g_T32ATR
	.globl _g_T32CGP
	.globl _g_T32COL
	.globl _g_T32NAM
	.globl _g_TXTPAT
	.globl _g_TXTATR
	.globl _g_TXTCGP
	.globl _g_TXTCOL
	.globl _g_TXTNAM
	.globl _g_CLMLST
	.globl _g_CRTCNT
	.globl _g_LINLEN
	.globl _g_LINL32
	.globl _g_LINL40
	.globl _g_AssMsxDynamicMenuText
	.globl _g_FaustoDynamicMenuText
	.globl _g_MazeMusic
	.globl _g_Game_bank
	.globl _g_MenuMusic
	.globl _g_ChallengeMusic
	.globl _g_WinMusic
	.globl _PT3_NT2
	.globl _g_BigCoin9
	.globl _g_BigCoin8
	.globl _g_BigCoin7
	.globl _g_BigCoin6
	.globl _g_BigCoin5
	.globl _g_BigCoin4
	.globl _g_BigCoin3
	.globl _g_BigCoin2
	.globl _g_BigCoin1
	.globl _g_CoinTile_Pattern
	.globl _g_EyeUpperTile_Pattern
	.globl _g_EyeTile_Pattern
	.globl _g_PathTile_Pattern
	.globl _g_FinishTile_Pattern
	.globl _g_WallTile_Pattern
	.globl _g_SamWin1
	.globl _g_MenuScreen
	.globl _g_AlphabeticalFontPatterns_Patterns
	.globl _g_Coin
	.globl _g_Skull
	.globl _g_Bullet
	.globl _g_SamSpritesPatterns
	.globl _g_BDOS
	.globl _g_MASTER
	.globl _g_RAMAD3
	.globl _g_RAMAD2
	.globl _g_RAMAD1
	.globl _g_RAMAD0
	.globl _g_BREAKV
	.globl _g_DISKVE
	.globl _g_KANJTABLE
	.globl _g_STRSRC
	.globl _g_SUBRID
	.globl _g_CHAR_16
	.globl _g_MSXMID
	.globl _g_MSXVER
	.globl _g_ROMVersion
	.globl _g_BASRVN
	.globl _g_VDP_DW
	.globl _g_VDP_DR
	.globl _g_CGTABL
	.globl _g_SVFFFD
	.globl _g_RG27SAV
	.globl _g_RG26SAV
	.globl _g_RG25SAV
	.globl _g_SVFFF8
	.globl _g_MINROM
	.globl _g_RG23SAV
	.globl _g_RG22SAV
	.globl _g_RG21SAV
	.globl _g_RG20SAV
	.globl _g_RG19SAV
	.globl _g_RG18SAV
	.globl _g_RG17SAV
	.globl _g_RG16SAV
	.globl _g_RG15SAV
	.globl _g_RG14SAV
	.globl _g_RG13SAV
	.globl _g_RG12SAV
	.globl _g_RG11SAV
	.globl _g_RG10SAV
	.globl _g_RG09SAV
	.globl _g_RG08SAV
	.globl _g_PROCNM
	.globl _g_SLTWRK
	.globl _g_SLTATR
	.globl _g_SLTTBL
	.globl _g_EXPTBL
	.globl _g_MNROM
	.globl _g_DRWANG
	.globl _g_DRWSCL
	.globl _g_DRWFLG
	.globl _g_GYPOS
	.globl _g_GXPOS
	.globl _g_BRDATR
	.globl _g_CASPRV
	.globl _g_OLDSCR
	.globl _g_SCRMOD
	.globl _g_FLBMEM
	.globl _g_KANAMD
	.globl _g_KANAST
	.globl _g_CAPST
	.globl _g_CSTYLE
	.globl _g_CSRSW
	.globl _g_INSFLG
	.globl _g_ESCCNT
	.globl _g_GRPHED
	.globl _g_WINWID
	.globl _g_LOWLIM
	.globl _g_INTCNT
	.globl _g_INTVAL
	.globl _g_JIFFY
	.globl _g_PADX
	.globl _g_PADY
	.globl _g_INTFLG
	.globl _g_RTYCNT
	.globl _g_TRPTBL
	.globl _g_HIMEM
	.globl _g_BOTTOM
	.globl _g_PATWRK
	.globl _g_LINWRK
	.globl _g_KEYBUF
	.globl _g_NEWKEY
	.globl _g_OLDKEY
	.globl _g_CLIKFL
	.globl _g_ONGSBF
	.globl _g_FNKFLG
	.globl _g_FNKSWI
	.globl _g_CODSAV
	.globl _g_FSTPOS
	.globl _g_LINTTB
	.globl _g_BASROM
	.globl _g_ENSTOP
	.globl _g_VCBC
	.globl _g_VCBB
	.globl _g_VCBA
	.globl _g_PLYCNT
	.globl _g_MUSICF
	.globl _g_QUEUEN
	.globl _g_MCLPTR
	.globl _g_MCLLEN
	.globl _g_SAVVOL
	.globl _g_VOICEN
	.globl _g_SAVSP
	.globl _g_PRSCNT
	.globl _g_LSTMOD
	.globl _g_LSTCOM
	.globl _g_COMMSK
	.globl _g_ESTBLS
	.globl _g_FLAGS
	.globl _g_ERRORS
	.globl _g_DATCNT
	.globl _g_DEVNUM
	.globl _g_OLDINT
	.globl _g_OLDSTT
	.globl _g_MEXBIh
	.globl _g_RSIQLN
	.globl _g_RSFCB
	.globl _g_TOCNT
	.globl _g_RSTMP
	.globl _g_YSAVE
	.globl _g_XSAVE
	.globl _g_NORUSE
	.globl _g_MODE
	.globl _g_ROMA
	.globl _g_CHRCNT
	.globl _g_EXBRSA
	.globl _g_AVCSAV
	.globl _g_ACPAGE
	.globl _g_DPPAGE
	.globl _g_RS2IQ
	.globl _g_VOICCQ
	.globl _g_VOICBQ
	.globl _g_VOICAQ
	.globl _g_QUEBAK
	.globl _g_QUETAB
	.globl _g_ASPCT2
	.globl _g_ASPCT1
	.globl _g_HEADER
	.globl _g_HIGH
	.globl _g_LOW
	.globl _g_CS240
	.globl _g_CS120
	.globl _g_GETPNT
	.globl _g_PUTPNT
	.globl _g_REPCNT
	.globl _g_SCNCNT
	.globl _g_FRCNEW
	.globl _g_QUEUES
	.globl _g_MINUPD
	.globl _g_MAXUPD
	.globl _g_TRGFLG
	.globl _g_STATFL
	.globl _g_RG7SAV
	.globl _g_RG6SAV
	.globl _g_RG5SAV
	.globl _g_RG4SAV
	.globl _g_RG3SAV
	.globl _g_RG2SAV
	.globl _g_RG1SAV
	.globl _g_RG0SAV
	.globl _g_CNSDFG
	.globl _g_USRTAB
	.globl _g_CLPRIM
	.globl _g_WRPRIM
	.globl _g_RDPRIM
	.globl _LoadTiles
	.globl _HideCursor
	.globl _PlayCoinSound
	.globl _PutSamSprite
	.globl _InitVDP
	.globl _PrintTileAt
	.globl _GetTileAtSpritePosition
	.globl _WriteDynamicCharacter
	.globl _ChangeSelectedMenuItem
	.globl _MusicOn
	.globl _MusicOff
	.globl _InitNewMaze
	.globl _ShowMazeFooterInfo
	.globl _ShowBigCoin
	.globl _MazeCarve
	.globl _MazeRedraw
	.globl _SetMazeCoin
	.globl _MazeCompleted
	.globl _OpenChallengeBox
	.globl _PutChallengeSprites
	.globl _InitChallengeSprites
	.globl _HideChallengeSprites
	.globl _TimerReset
	.globl _ShowSamFace
	.globl _StartNewChallenge
	.globl _PlayLostCoin
	.globl _IsChallengeSpriteInsideBox
	.globl _MoveChallengeEnemiesSprite
	.globl _CheckChallengeSpritesCollision
	.globl _ClearMazeFooterInfo
	.globl _CloseChallengeBox
	.globl _CoinTouched
	.globl _GameSamSpriteStopped
	.globl _GameSamSpriteMoveRight
	.globl _GameSamSpriteMoveLeft
	.globl _GameSamSpriteMoveUp
	.globl _GameSamSpriteMoveDown
	.globl _SamAllMoveAllowed
	.globl _GameLoop
	.globl _SamMenuWalking
	.globl _SamEyesClosing
	.globl _ShowMenu
	.globl _CheckControllerTriggerButtonPressed
	.globl _GetControllerDirection
	.globl _InitScreen
	.globl _PlayBankSFX
	.globl _ChannelSFX
	.globl _InizializeAYFX
	.globl _PausePT3Music
	.globl _RestorePT3Music
	.globl _StopMusicPlayback
	.globl _SetChannel
	.globl _main
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
G$g_PortPrimarySlot$0_0$0 == 0x00a8
_g_PortPrimarySlot	=	0x00a8
G$g_PortReadKeyboard$0_0$0 == 0x00a9
_g_PortReadKeyboard	=	0x00a9
G$g_PortAccessKeyboard$0_0$0 == 0x00aa
_g_PortAccessKeyboard	=	0x00aa
G$g_PortControl$0_0$0 == 0x00ab
_g_PortControl	=	0x00ab
G$g_VDP_DataPort$0_0$0 == 0x0098
_g_VDP_DataPort	=	0x0098
G$g_VDP_RegPort$0_0$0 == 0x0099
_g_VDP_RegPort	=	0x0099
G$g_VDP_AddrPort$0_0$0 == 0x0099
_g_VDP_AddrPort	=	0x0099
G$g_VDP_StatPort$0_0$0 == 0x0099
_g_VDP_StatPort	=	0x0099
G$g_PSG_RegPort$0_0$0 == 0x00a0
_g_PSG_RegPort	=	0x00a0
G$g_PSG_DataPort$0_0$0 == 0x00a1
_g_PSG_DataPort	=	0x00a1
G$g_PSG_StatPort$0_0$0 == 0x00a2
_g_PSG_StatPort	=	0x00a2
G$g_PSG_Ext_RegPort$0_0$0 == 0x0010
_g_PSG_Ext_RegPort	=	0x0010
G$g_PSG_Ext_DataPort$0_0$0 == 0x0011
_g_PSG_Ext_DataPort	=	0x0011
G$g_PSG_Ext_StatPort$0_0$0 == 0x0012
_g_PSG_Ext_StatPort	=	0x0012
G$g_MSXMusic_IndexPort$0_0$0 == 0x007c
_g_MSXMusic_IndexPort	=	0x007c
G$g_MSXMusic_DataPort$0_0$0 == 0x007d
_g_MSXMusic_DataPort	=	0x007d
G$g_MSXAudio_IndexPort$0_0$0 == 0x00c0
_g_MSXAudio_IndexPort	=	0x00c0
G$g_MSXAudio_DataPort$0_0$0 == 0x00c1
_g_MSXAudio_DataPort	=	0x00c1
G$g_MSXAudio_IndexPort2$0_0$0 == 0x00c2
_g_MSXAudio_IndexPort2	=	0x00c2
G$g_MSXAudio_DataPort2$0_0$0 == 0x00c3
_g_MSXAudio_DataPort2	=	0x00c3
G$g_RTC_AddrPort$0_0$0 == 0x00b4
_g_RTC_AddrPort	=	0x00b4
G$g_RTC_DataPort$0_0$0 == 0x00b5
_g_RTC_DataPort	=	0x00b5
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
G$g_LINL40$0_0$0 == 0xf3ae
_g_LINL40	=	0xf3ae
G$g_LINL32$0_0$0 == 0xf3af
_g_LINL32	=	0xf3af
G$g_LINLEN$0_0$0 == 0xf3b0
_g_LINLEN	=	0xf3b0
G$g_CRTCNT$0_0$0 == 0xf3b1
_g_CRTCNT	=	0xf3b1
G$g_CLMLST$0_0$0 == 0xf3b2
_g_CLMLST	=	0xf3b2
G$g_TXTNAM$0_0$0 == 0xf3b3
_g_TXTNAM	=	0xf3b3
G$g_TXTCOL$0_0$0 == 0xf3b5
_g_TXTCOL	=	0xf3b5
G$g_TXTCGP$0_0$0 == 0xf3b7
_g_TXTCGP	=	0xf3b7
G$g_TXTATR$0_0$0 == 0xf3b9
_g_TXTATR	=	0xf3b9
G$g_TXTPAT$0_0$0 == 0xf3bb
_g_TXTPAT	=	0xf3bb
G$g_T32NAM$0_0$0 == 0xf3bd
_g_T32NAM	=	0xf3bd
G$g_T32COL$0_0$0 == 0xf3bf
_g_T32COL	=	0xf3bf
G$g_T32CGP$0_0$0 == 0xf3c1
_g_T32CGP	=	0xf3c1
G$g_T32ATR$0_0$0 == 0xf3c3
_g_T32ATR	=	0xf3c3
G$g_T32PAT$0_0$0 == 0xf3c5
_g_T32PAT	=	0xf3c5
G$g_GRPNAM$0_0$0 == 0xf3c7
_g_GRPNAM	=	0xf3c7
G$g_GRPCOL$0_0$0 == 0xf3c9
_g_GRPCOL	=	0xf3c9
G$g_GRPCGP$0_0$0 == 0xf3cb
_g_GRPCGP	=	0xf3cb
G$g_GRPATR$0_0$0 == 0xf3cd
_g_GRPATR	=	0xf3cd
G$g_GRPPAT$0_0$0 == 0xf3cf
_g_GRPPAT	=	0xf3cf
G$g_MLTNAM$0_0$0 == 0xf3d1
_g_MLTNAM	=	0xf3d1
G$g_MLTCOL$0_0$0 == 0xf3d3
_g_MLTCOL	=	0xf3d3
G$g_MLTCGP$0_0$0 == 0xf3d5
_g_MLTCGP	=	0xf3d5
G$g_MLTATR$0_0$0 == 0xf3d7
_g_MLTATR	=	0xf3d7
G$g_MLTPAT$0_0$0 == 0xf3d9
_g_MLTPAT	=	0xf3d9
G$g_CLIKSW$0_0$0 == 0xf3db
_g_CLIKSW	=	0xf3db
G$g_CSRY$0_0$0 == 0xf3dc
_g_CSRY	=	0xf3dc
G$g_CSRX$0_0$0 == 0xf3dd
_g_CSRX	=	0xf3dd
G$g_FORCLR$0_0$0 == 0xf3e9
_g_FORCLR	=	0xf3e9
G$g_BAKCLR$0_0$0 == 0xf3ea
_g_BAKCLR	=	0xf3ea
G$g_BDRCLR$0_0$0 == 0xf3eb
_g_BDRCLR	=	0xf3eb
G$g_ATRBYT$0_0$0 == 0xf3f2
_g_ATRBYT	=	0xf3f2
G$g_FNKSTR$0_0$0 == 0xf87f
_g_FNKSTR	=	0xf87f
G$g_CLOC$0_0$0 == 0xf92a
_g_CLOC	=	0xf92a
G$g_CMASK$0_0$0 == 0xf92c
_g_CMASK	=	0xf92c
G$g_LOGOPR$0_0$0 == 0xfb02
_g_LOGOPR	=	0xfb02
G$g_GRPACX$0_0$0 == 0xfcb7
_g_GRPACX	=	0xfcb7
G$g_GRPACY$0_0$0 == 0xfcb9
_g_GRPACY	=	0xfcb9
G$g_SLTSL$0_0$0 == 0xffff
_g_SLTSL	=	0xffff
G$g_SamSprite$0_0$0==.
_g_SamSprite::
	.ds 12
G$g_EnemiesSprites$0_0$0==.
_g_EnemiesSprites::
	.ds 120
G$g_Maze$0_0$0==.
_g_Maze::
	.ds 1470
G$g_GameSamWalkingSpeed$0_0$0==.
_g_GameSamWalkingSpeed::
	.ds 1
G$g_SeedValue$0_0$0==.
_g_SeedValue::
	.ds 1
G$g_RamVdpBufferVdpBuffer$0_0$0==.
_g_RamVdpBufferVdpBuffer::
	.ds 704
G$g_RamVdpBuffer$0_0$0==.
_g_RamVdpBuffer::
	.ds 32
G$g_Timer$0_0$0==.
_g_Timer::
	.ds 4
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
G$g_SamWin2$0_0$0==.
_g_SamWin2::
	.ds 768
G$g_VBlank$0_0$0==.
_g_VBlank::
	.ds 1
G$g_6thFrameCount$0_0$0==.
_g_6thFrameCount::
	.ds 1
G$g_spriteSpeed$0_0$0==.
_g_spriteSpeed::
	.ds 1
G$g_spriteSpeedCounter$0_0$0==.
_g_spriteSpeedCounter::
	.ds 1
G$g_dynamicCharacterArrayPosition$0_0$0==.
_g_dynamicCharacterArrayPosition::
	.ds 1
G$g_samEyeClosingTime$0_0$0==.
_g_samEyeClosingTime::
	.ds 2
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area _DABS (ABS)
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area _HOME
	.area _GSINIT
	.area _GSFINAL
	.area _GSINIT
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
	G$LoadTiles$0$0	= .
	.globl	G$LoadTiles$0$0
	C$sampradv.c$171$0_0$549	= .
	.globl	C$sampradv.c$171$0_0$549
;./sampradv.c:171: void LoadTiles(){
;	---------------------------------
; Function LoadTiles
; ---------------------------------
_LoadTiles::
	C$sampradv.c$172$1_0$549	= .
	.globl	C$sampradv.c$172$1_0$549
;./sampradv.c:172: Print_SetMode(PRINT_MODE_TEXT);
	ld	a, #0x04
	call	_Print_SetMode
	C$sampradv.c$174$1_0$549	= .
	.globl	C$sampradv.c$174$1_0$549
;./sampradv.c:174: Print_SetTextFont(g_AlphabeticalFontPatterns_Patterns, 1); // Alphabet
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #_g_AlphabeticalFontPatterns_Patterns
	call	_Print_SetTextFont
	C$sampradv.c$176$1_0$549	= .
	.globl	C$sampradv.c$176$1_0$549
;./sampradv.c:176: VDP_WriteVRAM_16K(g_WallTile_Pattern,0x400,8);  	// Wall
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0400
	ld	hl, #_g_WallTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$177$1_0$549	= .
	.globl	C$sampradv.c$177$1_0$549
;./sampradv.c:177: VDP_WriteVRAM_16K(g_FinishTile_Pattern,0x788,8); 	// Finish
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0788
	ld	hl, #_g_FinishTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$178$1_0$549	= .
	.globl	C$sampradv.c$178$1_0$549
;./sampradv.c:178: VDP_WriteVRAM_16K(g_PathTile_Pattern,0x500,8);  	// Path
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0500
	ld	hl, #_g_PathTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$179$1_0$549	= .
	.globl	C$sampradv.c$179$1_0$549
;./sampradv.c:179: VDP_WriteVRAM_16K(g_PathTile_Pattern,0x508,8); 		// Dynamic menu character
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0508
	ld	hl, #_g_PathTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$180$1_0$549	= .
	.globl	C$sampradv.c$180$1_0$549
;./sampradv.c:180: VDP_WriteVRAM_16K(g_PathTile_Pattern,0x600,8); 		// Pink block
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0600
	ld	hl, #_g_PathTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$181$1_0$549	= .
	.globl	C$sampradv.c$181$1_0$549
;./sampradv.c:181: VDP_WriteVRAM_16K(g_PathTile_Pattern,0x680,8); 		// Green block
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0680
	ld	hl, #_g_PathTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$182$1_0$549	= .
	.globl	C$sampradv.c$182$1_0$549
;./sampradv.c:182: VDP_WriteVRAM_16K(g_PathTile_Pattern,0x700,8);  	// White block
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0700
	ld	hl, #_g_PathTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$183$1_0$549	= .
	.globl	C$sampradv.c$183$1_0$549
;./sampradv.c:183: VDP_WriteVRAM_16K(g_EyeTile_Pattern,0x780,8); 		// Sam eye
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0780
	ld	hl, #_g_EyeTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$184$1_0$549	= .
	.globl	C$sampradv.c$184$1_0$549
;./sampradv.c:184: VDP_WriteVRAM_16K(g_EyeUpperTile_Pattern,0x790,8);  // Sam upper eye
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0790
	ld	hl, #_g_EyeUpperTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$185$1_0$549	= .
	.globl	C$sampradv.c$185$1_0$549
;./sampradv.c:185: VDP_WriteVRAM_16K(g_CoinTile_Pattern,0x7C8,8); 		// Coin
	ld	hl, #0x0008
	push	hl
	ld	de, #0x07c8
	ld	hl, #_g_CoinTile_Pattern
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$187$1_0$549	= .
	.globl	C$sampradv.c$187$1_0$549
;./sampradv.c:187: VDP_WriteVRAM_16K(g_BigCoin1,0x380,8); 		// Big coin 1
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0380
	ld	hl, #_g_BigCoin1
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$188$1_0$549	= .
	.globl	C$sampradv.c$188$1_0$549
;./sampradv.c:188: VDP_WriteVRAM_16K(g_BigCoin2,0x388,8); 		// Big coin 2
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0388
	ld	hl, #_g_BigCoin2
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$189$1_0$549	= .
	.globl	C$sampradv.c$189$1_0$549
;./sampradv.c:189: VDP_WriteVRAM_16K(g_BigCoin3,0x390,8); 		// Big coin 3
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0390
	ld	hl, #_g_BigCoin3
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$190$1_0$549	= .
	.globl	C$sampradv.c$190$1_0$549
;./sampradv.c:190: VDP_WriteVRAM_16K(g_BigCoin4,0x398,8); 		// Big coin 4
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0398
	ld	hl, #_g_BigCoin4
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$191$1_0$549	= .
	.globl	C$sampradv.c$191$1_0$549
;./sampradv.c:191: VDP_WriteVRAM_16K(g_BigCoin5,0x3A0,8); 		// Big coin 5
	ld	hl, #0x0008
	push	hl
	ld	de, #0x03a0
	ld	hl, #_g_BigCoin5
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$192$1_0$549	= .
	.globl	C$sampradv.c$192$1_0$549
;./sampradv.c:192: VDP_WriteVRAM_16K(g_BigCoin6,0x3A8,8); 		// Big coin 6
	ld	hl, #0x0008
	push	hl
	ld	de, #0x03a8
	ld	hl, #_g_BigCoin6
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$193$1_0$549	= .
	.globl	C$sampradv.c$193$1_0$549
;./sampradv.c:193: VDP_WriteVRAM_16K(g_BigCoin7,0x3B0,8); 		// Big coin 7
	ld	hl, #0x0008
	push	hl
	ld	de, #0x03b0
	ld	hl, #_g_BigCoin7
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$194$1_0$549	= .
	.globl	C$sampradv.c$194$1_0$549
;./sampradv.c:194: VDP_WriteVRAM_16K(g_BigCoin8,0x3B8,8); 		// Big coin 8
	ld	hl, #0x0008
	push	hl
	ld	de, #0x03b8
	ld	hl, #_g_BigCoin8
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$195$1_0$549	= .
	.globl	C$sampradv.c$195$1_0$549
;./sampradv.c:195: VDP_WriteVRAM_16K(g_BigCoin9,0x3C0,8); 		// Big coin 9
	ld	hl, #0x0008
	push	hl
	ld	de, #0x03c0
	ld	hl, #_g_BigCoin9
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$197$1_0$549	= .
	.globl	C$sampradv.c$197$1_0$549
;./sampradv.c:197: VDP_Poke_16K(0xB0,VRAM_COLOR_TABLE+0x0E); 	// Big coin color
	ld	de, #0x200e
	ld	a, #0xb0
	call	_VDP_Poke_16K
	C$sampradv.c$198$1_0$549	= .
	.globl	C$sampradv.c$198$1_0$549
;./sampradv.c:198: VDP_Poke_16K(0xB0,VRAM_COLOR_TABLE+0x0F); 	// Big coin color
	ld	de, #0x200f
	ld	a, #0xb0
	call	_VDP_Poke_16K
	C$sampradv.c$199$1_0$549	= .
	.globl	C$sampradv.c$199$1_0$549
;./sampradv.c:199: VDP_Poke_16K(0xF6,VRAM_COLOR_TABLE+0x10); 	// Wall color
	ld	de, #0x2010
	ld	a, #0xf6
	call	_VDP_Poke_16K
	C$sampradv.c$200$1_0$549	= .
	.globl	C$sampradv.c$200$1_0$549
;./sampradv.c:200: VDP_Poke_16K(0x06,VRAM_COLOR_TABLE+0x12); 	// End color
	ld	de, #0x2012
	ld	a, #0x06
	call	_VDP_Poke_16K
	C$sampradv.c$201$1_0$549	= .
	.globl	C$sampradv.c$201$1_0$549
;./sampradv.c:201: VDP_Poke_16K(0x00,VRAM_COLOR_TABLE+0x14); 	// Path color
	ld	de, #0x2014
	xor	a, a
	call	_VDP_Poke_16K
	C$sampradv.c$202$1_0$549	= .
	.globl	C$sampradv.c$202$1_0$549
;./sampradv.c:202: VDP_Poke_16K(0x99,VRAM_COLOR_TABLE+0x18); 	// Pink color
	ld	de, #0x2018
	ld	a, #0x99
	call	_VDP_Poke_16K
	C$sampradv.c$203$1_0$549	= .
	.globl	C$sampradv.c$203$1_0$549
;./sampradv.c:203: VDP_Poke_16K(0x55,VRAM_COLOR_TABLE+0x1A); 	// Green color
	ld	de, #0x201a
	ld	a, #0x55
	call	_VDP_Poke_16K
	C$sampradv.c$204$1_0$549	= .
	.globl	C$sampradv.c$204$1_0$549
;./sampradv.c:204: VDP_Poke_16K(0xFF,VRAM_COLOR_TABLE+0x1C); 	// White color
	ld	de, #0x201c
	ld	a, #0xff
	call	_VDP_Poke_16K
	C$sampradv.c$205$1_0$549	= .
	.globl	C$sampradv.c$205$1_0$549
;./sampradv.c:205: VDP_Poke_16K(0xF9,VRAM_COLOR_TABLE+0x1E); 	// White Trasparent color
	ld	de, #0x201e
	ld	a, #0xf9
	call	_VDP_Poke_16K
	C$sampradv.c$206$1_0$549	= .
	.globl	C$sampradv.c$206$1_0$549
;./sampradv.c:206: VDP_Poke_16K(0xB0,VRAM_COLOR_TABLE+0x1F); 	// Yellow Trasparent color
	ld	de, #0x201f
	ld	a, #0xb0
	C$sampradv.c$208$1_0$549	= .
	.globl	C$sampradv.c$208$1_0$549
;./sampradv.c:208: }
	C$sampradv.c$208$1_0$549	= .
	.globl	C$sampradv.c$208$1_0$549
	XG$LoadTiles$0$0	= .
	.globl	XG$LoadTiles$0$0
	jp	_VDP_Poke_16K
G$g_RDPRIM$0_0$0 == 0xf380
_g_RDPRIM	=	0xf380
G$g_WRPRIM$0_0$0 == 0xf385
_g_WRPRIM	=	0xf385
G$g_CLPRIM$0_0$0 == 0xf38c
_g_CLPRIM	=	0xf38c
G$g_USRTAB$0_0$0 == 0xf39a
_g_USRTAB	=	0xf39a
G$g_CNSDFG$0_0$0 == 0xf3de
_g_CNSDFG	=	0xf3de
G$g_RG0SAV$0_0$0 == 0xf3df
_g_RG0SAV	=	0xf3df
G$g_RG1SAV$0_0$0 == 0xf3e0
_g_RG1SAV	=	0xf3e0
G$g_RG2SAV$0_0$0 == 0xf3e1
_g_RG2SAV	=	0xf3e1
G$g_RG3SAV$0_0$0 == 0xf3e2
_g_RG3SAV	=	0xf3e2
G$g_RG4SAV$0_0$0 == 0xf3e3
_g_RG4SAV	=	0xf3e3
G$g_RG5SAV$0_0$0 == 0xf3e4
_g_RG5SAV	=	0xf3e4
G$g_RG6SAV$0_0$0 == 0xf3e5
_g_RG6SAV	=	0xf3e5
G$g_RG7SAV$0_0$0 == 0xf3e6
_g_RG7SAV	=	0xf3e6
G$g_STATFL$0_0$0 == 0xf3e7
_g_STATFL	=	0xf3e7
G$g_TRGFLG$0_0$0 == 0xf3e8
_g_TRGFLG	=	0xf3e8
G$g_MAXUPD$0_0$0 == 0xf3ec
_g_MAXUPD	=	0xf3ec
G$g_MINUPD$0_0$0 == 0xf3ef
_g_MINUPD	=	0xf3ef
G$g_QUEUES$0_0$0 == 0xf3f3
_g_QUEUES	=	0xf3f3
G$g_FRCNEW$0_0$0 == 0xf3f5
_g_FRCNEW	=	0xf3f5
G$g_SCNCNT$0_0$0 == 0xf3f6
_g_SCNCNT	=	0xf3f6
G$g_REPCNT$0_0$0 == 0xf3f7
_g_REPCNT	=	0xf3f7
G$g_PUTPNT$0_0$0 == 0xf3f8
_g_PUTPNT	=	0xf3f8
G$g_GETPNT$0_0$0 == 0xf3fa
_g_GETPNT	=	0xf3fa
G$g_CS120$0_0$0 == 0xf3fc
_g_CS120	=	0xf3fc
G$g_CS240$0_0$0 == 0xf401
_g_CS240	=	0xf401
G$g_LOW$0_0$0 == 0xf406
_g_LOW	=	0xf406
G$g_HIGH$0_0$0 == 0xf408
_g_HIGH	=	0xf408
G$g_HEADER$0_0$0 == 0xf40a
_g_HEADER	=	0xf40a
G$g_ASPCT1$0_0$0 == 0xf40b
_g_ASPCT1	=	0xf40b
G$g_ASPCT2$0_0$0 == 0xf40d
_g_ASPCT2	=	0xf40d
G$g_QUETAB$0_0$0 == 0xf959
_g_QUETAB	=	0xf959
G$g_QUEBAK$0_0$0 == 0xf971
_g_QUEBAK	=	0xf971
G$g_VOICAQ$0_0$0 == 0xf975
_g_VOICAQ	=	0xf975
G$g_VOICBQ$0_0$0 == 0xf9f5
_g_VOICBQ	=	0xf9f5
G$g_VOICCQ$0_0$0 == 0xfa75
_g_VOICCQ	=	0xfa75
G$g_RS2IQ$0_0$0 == 0xfaf5
_g_RS2IQ	=	0xfaf5
G$g_DPPAGE$0_0$0 == 0xfaf5
_g_DPPAGE	=	0xfaf5
G$g_ACPAGE$0_0$0 == 0xfaf6
_g_ACPAGE	=	0xfaf6
G$g_AVCSAV$0_0$0 == 0xfaf7
_g_AVCSAV	=	0xfaf7
G$g_EXBRSA$0_0$0 == 0xfaf8
_g_EXBRSA	=	0xfaf8
G$g_CHRCNT$0_0$0 == 0xfaf9
_g_CHRCNT	=	0xfaf9
G$g_ROMA$0_0$0 == 0xfafa
_g_ROMA	=	0xfafa
G$g_MODE$0_0$0 == 0xfafc
_g_MODE	=	0xfafc
G$g_NORUSE$0_0$0 == 0xfafd
_g_NORUSE	=	0xfafd
G$g_XSAVE$0_0$0 == 0xfafe
_g_XSAVE	=	0xfafe
G$g_YSAVE$0_0$0 == 0xfb00
_g_YSAVE	=	0xfb00
G$g_RSTMP$0_0$0 == 0xfb03
_g_RSTMP	=	0xfb03
G$g_TOCNT$0_0$0 == 0xfb03
_g_TOCNT	=	0xfb03
G$g_RSFCB$0_0$0 == 0xfb04
_g_RSFCB	=	0xfb04
G$g_RSIQLN$0_0$0 == 0xfb06
_g_RSIQLN	=	0xfb06
G$g_MEXBIh$0_0$0 == 0xfb07
_g_MEXBIh	=	0xfb07
G$g_OLDSTT$0_0$0 == 0xfb0c
_g_OLDSTT	=	0xfb0c
G$g_OLDINT$0_0$0 == 0xfb0c
_g_OLDINT	=	0xfb0c
G$g_DEVNUM$0_0$0 == 0xfb16
_g_DEVNUM	=	0xfb16
G$g_DATCNT$0_0$0 == 0xfb17
_g_DATCNT	=	0xfb17
G$g_ERRORS$0_0$0 == 0xfb1a
_g_ERRORS	=	0xfb1a
G$g_FLAGS$0_0$0 == 0xfb1b
_g_FLAGS	=	0xfb1b
G$g_ESTBLS$0_0$0 == 0xfb1c
_g_ESTBLS	=	0xfb1c
G$g_COMMSK$0_0$0 == 0xfb1d
_g_COMMSK	=	0xfb1d
G$g_LSTCOM$0_0$0 == 0xfb1e
_g_LSTCOM	=	0xfb1e
G$g_LSTMOD$0_0$0 == 0xfb1f
_g_LSTMOD	=	0xfb1f
G$g_PRSCNT$0_0$0 == 0xfb35
_g_PRSCNT	=	0xfb35
G$g_SAVSP$0_0$0 == 0xfb36
_g_SAVSP	=	0xfb36
G$g_VOICEN$0_0$0 == 0xfb38
_g_VOICEN	=	0xfb38
G$g_SAVVOL$0_0$0 == 0xfb39
_g_SAVVOL	=	0xfb39
G$g_MCLLEN$0_0$0 == 0xfb3b
_g_MCLLEN	=	0xfb3b
G$g_MCLPTR$0_0$0 == 0xfb3c
_g_MCLPTR	=	0xfb3c
G$g_QUEUEN$0_0$0 == 0xfb3e
_g_QUEUEN	=	0xfb3e
G$g_MUSICF$0_0$0 == 0xfb3f
_g_MUSICF	=	0xfb3f
G$g_PLYCNT$0_0$0 == 0xfb40
_g_PLYCNT	=	0xfb40
G$g_VCBA$0_0$0 == 0xfb41
_g_VCBA	=	0xfb41
G$g_VCBB$0_0$0 == 0xfb66
_g_VCBB	=	0xfb66
G$g_VCBC$0_0$0 == 0xfb8b
_g_VCBC	=	0xfb8b
G$g_ENSTOP$0_0$0 == 0xfbb0
_g_ENSTOP	=	0xfbb0
G$g_BASROM$0_0$0 == 0xfbb1
_g_BASROM	=	0xfbb1
G$g_LINTTB$0_0$0 == 0xfbb2
_g_LINTTB	=	0xfbb2
G$g_FSTPOS$0_0$0 == 0xfbca
_g_FSTPOS	=	0xfbca
G$g_CODSAV$0_0$0 == 0xfbcc
_g_CODSAV	=	0xfbcc
G$g_FNKSWI$0_0$0 == 0xfbcd
_g_FNKSWI	=	0xfbcd
G$g_FNKFLG$0_0$0 == 0xfbce
_g_FNKFLG	=	0xfbce
G$g_ONGSBF$0_0$0 == 0xfbd8
_g_ONGSBF	=	0xfbd8
G$g_CLIKFL$0_0$0 == 0xfbd9
_g_CLIKFL	=	0xfbd9
G$g_OLDKEY$0_0$0 == 0xfbda
_g_OLDKEY	=	0xfbda
G$g_NEWKEY$0_0$0 == 0xfbe5
_g_NEWKEY	=	0xfbe5
G$g_KEYBUF$0_0$0 == 0xfbf0
_g_KEYBUF	=	0xfbf0
G$g_LINWRK$0_0$0 == 0xfc18
_g_LINWRK	=	0xfc18
G$g_PATWRK$0_0$0 == 0xfc40
_g_PATWRK	=	0xfc40
G$g_BOTTOM$0_0$0 == 0xfc48
_g_BOTTOM	=	0xfc48
G$g_HIMEM$0_0$0 == 0xfc4a
_g_HIMEM	=	0xfc4a
G$g_TRPTBL$0_0$0 == 0xfc4c
_g_TRPTBL	=	0xfc4c
G$g_RTYCNT$0_0$0 == 0xfc9a
_g_RTYCNT	=	0xfc9a
G$g_INTFLG$0_0$0 == 0xfc9b
_g_INTFLG	=	0xfc9b
G$g_PADY$0_0$0 == 0xfc9c
_g_PADY	=	0xfc9c
G$g_PADX$0_0$0 == 0xfc9d
_g_PADX	=	0xfc9d
G$g_JIFFY$0_0$0 == 0xfc9e
_g_JIFFY	=	0xfc9e
G$g_INTVAL$0_0$0 == 0xfca0
_g_INTVAL	=	0xfca0
G$g_INTCNT$0_0$0 == 0xfca2
_g_INTCNT	=	0xfca2
G$g_LOWLIM$0_0$0 == 0xfca4
_g_LOWLIM	=	0xfca4
G$g_WINWID$0_0$0 == 0xfca5
_g_WINWID	=	0xfca5
G$g_GRPHED$0_0$0 == 0xfca6
_g_GRPHED	=	0xfca6
G$g_ESCCNT$0_0$0 == 0xfca7
_g_ESCCNT	=	0xfca7
G$g_INSFLG$0_0$0 == 0xfca8
_g_INSFLG	=	0xfca8
G$g_CSRSW$0_0$0 == 0xfca9
_g_CSRSW	=	0xfca9
G$g_CSTYLE$0_0$0 == 0xfcaa
_g_CSTYLE	=	0xfcaa
G$g_CAPST$0_0$0 == 0xfcab
_g_CAPST	=	0xfcab
G$g_KANAST$0_0$0 == 0xfcac
_g_KANAST	=	0xfcac
G$g_KANAMD$0_0$0 == 0xfcad
_g_KANAMD	=	0xfcad
G$g_FLBMEM$0_0$0 == 0xfcae
_g_FLBMEM	=	0xfcae
G$g_SCRMOD$0_0$0 == 0xfcaf
_g_SCRMOD	=	0xfcaf
G$g_OLDSCR$0_0$0 == 0xfcb0
_g_OLDSCR	=	0xfcb0
G$g_CASPRV$0_0$0 == 0xfcb1
_g_CASPRV	=	0xfcb1
G$g_BRDATR$0_0$0 == 0xfcb2
_g_BRDATR	=	0xfcb2
G$g_GXPOS$0_0$0 == 0xfcb3
_g_GXPOS	=	0xfcb3
G$g_GYPOS$0_0$0 == 0xfcb5
_g_GYPOS	=	0xfcb5
G$g_DRWFLG$0_0$0 == 0xfcbb
_g_DRWFLG	=	0xfcbb
G$g_DRWSCL$0_0$0 == 0xfcbc
_g_DRWSCL	=	0xfcbc
G$g_DRWANG$0_0$0 == 0xfcbd
_g_DRWANG	=	0xfcbd
G$g_MNROM$0_0$0 == 0xfcc1
_g_MNROM	=	0xfcc1
G$g_EXPTBL$0_0$0 == 0xfcc1
_g_EXPTBL	=	0xfcc1
G$g_SLTTBL$0_0$0 == 0xfcc5
_g_SLTTBL	=	0xfcc5
G$g_SLTATR$0_0$0 == 0xfcc9
_g_SLTATR	=	0xfcc9
G$g_SLTWRK$0_0$0 == 0xfd09
_g_SLTWRK	=	0xfd09
G$g_PROCNM$0_0$0 == 0xfd89
_g_PROCNM	=	0xfd89
G$g_RG08SAV$0_0$0 == 0xffe7
_g_RG08SAV	=	0xffe7
G$g_RG09SAV$0_0$0 == 0xffe8
_g_RG09SAV	=	0xffe8
G$g_RG10SAV$0_0$0 == 0xffe9
_g_RG10SAV	=	0xffe9
G$g_RG11SAV$0_0$0 == 0xffea
_g_RG11SAV	=	0xffea
G$g_RG12SAV$0_0$0 == 0xffeb
_g_RG12SAV	=	0xffeb
G$g_RG13SAV$0_0$0 == 0xffec
_g_RG13SAV	=	0xffec
G$g_RG14SAV$0_0$0 == 0xffed
_g_RG14SAV	=	0xffed
G$g_RG15SAV$0_0$0 == 0xffee
_g_RG15SAV	=	0xffee
G$g_RG16SAV$0_0$0 == 0xffef
_g_RG16SAV	=	0xffef
G$g_RG17SAV$0_0$0 == 0xfff0
_g_RG17SAV	=	0xfff0
G$g_RG18SAV$0_0$0 == 0xfff1
_g_RG18SAV	=	0xfff1
G$g_RG19SAV$0_0$0 == 0xfff2
_g_RG19SAV	=	0xfff2
G$g_RG20SAV$0_0$0 == 0xfff3
_g_RG20SAV	=	0xfff3
G$g_RG21SAV$0_0$0 == 0xfff4
_g_RG21SAV	=	0xfff4
G$g_RG22SAV$0_0$0 == 0xfff5
_g_RG22SAV	=	0xfff5
G$g_RG23SAV$0_0$0 == 0xfff6
_g_RG23SAV	=	0xfff6
G$g_MINROM$0_0$0 == 0xfff7
_g_MINROM	=	0xfff7
G$g_SVFFF8$0_0$0 == 0xfff8
_g_SVFFF8	=	0xfff8
G$g_RG25SAV$0_0$0 == 0xfffa
_g_RG25SAV	=	0xfffa
G$g_RG26SAV$0_0$0 == 0xfffb
_g_RG26SAV	=	0xfffb
G$g_RG27SAV$0_0$0 == 0xfffc
_g_RG27SAV	=	0xfffc
G$g_SVFFFD$0_0$0 == 0xfffd
_g_SVFFFD	=	0xfffd
G$g_CGTABL$0_0$0 == 0x0004
_g_CGTABL	=	0x0004
G$g_VDP_DR$0_0$0 == 0x0006
_g_VDP_DR	=	0x0006
G$g_VDP_DW$0_0$0 == 0x0007
_g_VDP_DW	=	0x0007
G$g_BASRVN$0_0$0 == 0x002b
_g_BASRVN	=	0x002b
G$g_ROMVersion$0_0$0 == 0x002b
_g_ROMVersion	=	0x002b
G$g_MSXVER$0_0$0 == 0x002d
_g_MSXVER	=	0x002d
G$g_MSXMID$0_0$0 == 0x002e
_g_MSXMID	=	0x002e
G$g_CHAR_16$0_0$0 == 0x0034
_g_CHAR_16	=	0x0034
G$g_SUBRID$0_0$0 == 0x0000
_g_SUBRID	=	0x0000
G$g_STRSRC$0_0$0 == 0x0002
_g_STRSRC	=	0x0002
G$g_KANJTABLE$0_0$0 == 0xf30f
_g_KANJTABLE	=	0xf30f
G$g_DISKVE$0_0$0 == 0xf323
_g_DISKVE	=	0xf323
G$g_BREAKV$0_0$0 == 0xf325
_g_BREAKV	=	0xf325
G$g_RAMAD0$0_0$0 == 0xf341
_g_RAMAD0	=	0xf341
G$g_RAMAD1$0_0$0 == 0xf342
_g_RAMAD1	=	0xf342
G$g_RAMAD2$0_0$0 == 0xf343
_g_RAMAD2	=	0xf343
G$g_RAMAD3$0_0$0 == 0xf344
_g_RAMAD3	=	0xf344
G$g_MASTER$0_0$0 == 0xf348
_g_MASTER	=	0xf348
G$g_BDOS$0_0$0 == 0xf37d
_g_BDOS	=	0xf37d
G$g_SamSpritesPatterns$0_0$0 == .
_g_SamSpritesPatterns:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x07	; 7
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x1e	; 30
	.db #0x1d	; 29
	.db #0x16	; 22
	.db #0x17	; 23
	.db #0x04	; 4
	.db #0x07	; 7
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0x70	; 112	'p'
	.db #0xf0	; 240
	.db #0xd0	; 208
	.db #0x50	; 80	'P'
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x07	; 7
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x1e	; 30
	.db #0x1d	; 29
	.db #0x06	; 6
	.db #0x07	; 7
	.db #0x04	; 4
	.db #0x07	; 7
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0x70	; 112	'p'
	.db #0xf0	; 240
	.db #0xd0	; 208
	.db #0x50	; 80	'P'
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x07	; 7
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x1e	; 30
	.db #0x1d	; 29
	.db #0x16	; 22
	.db #0x17	; 23
	.db #0x04	; 4
	.db #0x07	; 7
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0x70	; 112	'p'
	.db #0xf0	; 240
	.db #0xc0	; 192
	.db #0x40	; 64
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x1f	; 31
	.db #0x1f	; 31
	.db #0x17	; 23
	.db #0x17	; 23
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x1f	; 31
	.db #0x1f	; 31
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x1f	; 31
	.db #0x1f	; 31
	.db #0x17	; 23
	.db #0x17	; 23
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x07	; 7
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0b	; 11
	.db #0x0f	; 15
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x1f	; 31
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x0d	; 13
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x1b	; 27
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0b	; 11
	.db #0x0f	; 15
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x1f	; 31
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x0b	; 11
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x05	; 5
	.db #0x07	; 7
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x40	; 64
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0xf0	; 240
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xf0	; 240
	.db #0xf8	; 248
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xb0	; 176
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xd8	; 216
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0xf0	; 240
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xf0	; 240
	.db #0xf8	; 248
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xd0	; 208
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
G$g_Bullet$0_0$0 == .
_g_Bullet:
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
G$g_Skull$0_0$0 == .
_g_Skull:
	.db #0xdb	; 219
	.db #0xdb	; 219
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0xdb	; 219
	.db #0xdb	; 219
G$g_Coin$0_0$0 == .
_g_Coin:
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x18	; 24
G$g_AlphabeticalFontPatterns_Patterns$0_0$0 == .
_g_AlphabeticalFontPatterns_Patterns:
	.db #0x8b	; 139
	.db #0x8b	; 139
	.db #0x20	; 32
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x36	; 54	'6'
	.db #0x36	; 54	'6'
	.db #0x24	; 36
	.db #0x48	; 72	'H'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0x6c	; 108	'l'
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x3e	; 62
	.db #0x7e	; 126
	.db #0x58	; 88	'X'
	.db #0x7c	; 124
	.db #0x3e	; 62
	.db #0x1a	; 26
	.db #0x7e	; 126
	.db #0x7c	; 124
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x7c	; 124
	.db #0x6c	; 108	'l'
	.db #0x38	; 56	'8'
	.db #0x3a	; 58
	.db #0x6e	; 110	'n'
	.db #0x6c	; 108	'l'
	.db #0x7e	; 126
	.db #0x3a	; 58
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x1c	; 28
	.db #0x38	; 56	'8'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x38	; 56	'8'
	.db #0x1c	; 28
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x38	; 56	'8'
	.db #0x1c	; 28
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x1c	; 28
	.db #0x38	; 56	'8'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x40	; 64
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x38	; 56	'8'
	.db #0x78	; 120	'x'
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x7c	; 124
	.db #0x0e	; 14
	.db #0x1c	; 28
	.db #0x38	; 56	'8'
	.db #0x1c	; 28
	.db #0x0e	; 14
	.db #0x7c	; 124
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x60	; 96
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x60	; 96
	.db #0x7c	; 124
	.db #0x0e	; 14
	.db #0x06	; 6
	.db #0x66	; 102	'f'
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x1e	; 30
	.db #0x3e	; 62
	.db #0x70	; 112	'p'
	.db #0x7c	; 124
	.db #0x6e	; 110	'n'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x38	; 56	'8'
	.db #0x70	; 112	'p'
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x3e	; 62
	.db #0x06	; 6
	.db #0x66	; 102	'f'
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x40	; 64
	.db #0x80	; 128
	.db #0x04	; 4
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x0c	; 12
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x0c	; 12
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x0e	; 14
	.db #0x1c	; 28
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x06	; 6
	.db #0x76	; 118	'v'
	.db #0x7e	; 126
	.db #0x4e	; 78	'N'
	.db #0x6e	; 110	'n'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x60	; 96
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7c	; 124
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x78	; 120	'x'
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x78	; 120	'x'
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x60	; 96
	.db #0x6e	; 110	'n'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x6c	; 108	'l'
	.db #0x78	; 120	'x'
	.db #0x70	; 112	'p'
	.db #0x78	; 120	'x'
	.db #0x6c	; 108	'l'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x76	; 118	'v'
	.db #0x76	; 118	'v'
	.db #0x7e	; 126
	.db #0x6e	; 110	'n'
	.db #0x6e	; 110	'n'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x7c	; 124
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x6c	; 108	'l'
	.db #0x7e	; 126
	.db #0x36	; 54	'6'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x7c	; 124
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3e	; 62
	.db #0x7e	; 126
	.db #0x70	; 112	'p'
	.db #0x78	; 120	'x'
	.db #0x3c	; 60
	.db #0x1e	; 30
	.db #0x0e	; 14
	.db #0x7e	; 126
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x3e	; 62
	.db #0x1e	; 30
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x3c	; 60
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x3c	; 60
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x3c	; 60
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x3c	; 60
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x38	; 56	'8'
	.db #0x7c	; 124
	.db #0x6c	; 108	'l'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
G$g_MenuScreen$0_0$0 == .
_g_MenuScreen:
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xe0	; 224
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
G$g_SamWin1$0_0$0 == .
_g_SamWin1:
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
G$g_WallTile_Pattern$0_0$0 == .
_g_WallTile_Pattern:
	.db #0x11	; 17
	.db #0xff	; 255
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0xff	; 255
	.db #0x11	; 17
	.db #0x11	; 17
G$g_FinishTile_Pattern$0_0$0 == .
_g_FinishTile_Pattern:
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x0f	; 15
G$g_PathTile_Pattern$0_0$0 == .
_g_PathTile_Pattern:
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
G$g_EyeTile_Pattern$0_0$0 == .
_g_EyeTile_Pattern:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
G$g_EyeUpperTile_Pattern$0_0$0 == .
_g_EyeUpperTile_Pattern:
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
G$g_CoinTile_Pattern$0_0$0 == .
_g_CoinTile_Pattern:
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x18	; 24
G$g_BigCoin1$0_0$0 == .
_g_BigCoin1:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x0f	; 15
	.db #0x1f	; 31
	.db #0x3f	; 63
	.db #0x3e	; 62
G$g_BigCoin2$0_0$0 == .
_g_BigCoin2:
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0xff	; 255
	.db #0xe7	; 231
	.db #0xe7	; 231
	.db #0xc1	; 193
	.db #0x00	; 0
	.db #0x24	; 36
G$g_BigCoin3$0_0$0 == .
_g_BigCoin3:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xe0	; 224
	.db #0xf0	; 240
	.db #0xf8	; 248
	.db #0x78	; 120	'x'
G$g_BigCoin4$0_0$0 == .
_g_BigCoin4:
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x79	; 121	'y'
	.db #0x79	; 121	'y'
	.db #0xf9	; 249
	.db #0x79	; 121	'y'
	.db #0x79	; 121	'y'
	.db #0x7c	; 124
G$g_BigCoin5$0_0$0 == .
_g_BigCoin5:
	.db #0x66	; 102	'f'
	.db #0xe7	; 231
	.db #0xe7	; 231
	.db #0xe7	; 231
	.db #0xe7	; 231
	.db #0xe7	; 231
	.db #0xe7	; 231
	.db #0xe7	; 231
G$g_BigCoin6$0_0$0 == .
_g_BigCoin6:
	.db #0x3c	; 60
	.db #0x3e	; 62
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0x3e	; 62
G$g_BigCoin7$0_0$0 == .
_g_BigCoin7:
	.db #0x7c	; 124
	.db #0x3e	; 62
	.db #0x3f	; 63
	.db #0x1f	; 31
	.db #0x0f	; 15
	.db #0x07	; 7
	.db #0x01	; 1
	.db #0x00	; 0
G$g_BigCoin8$0_0$0 == .
_g_BigCoin8:
	.db #0x66	; 102	'f'
	.db #0x24	; 36
	.db #0x00	; 0
	.db #0xc1	; 193
	.db #0xe7	; 231
	.db #0xe7	; 231
	.db #0xff	; 255
	.db #0x10	; 16
G$g_BigCoin9$0_0$0 == .
_g_BigCoin9:
	.db #0x3e	; 62
	.db #0x78	; 120	'x'
	.db #0xf8	; 248
	.db #0xf0	; 240
	.db #0xe0	; 224
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
G$PT3_NT2$0_0$0 == .
_PT3_NT2:
	.dw #0x0d10
	.dw #0x0c55
	.dw #0x0ba4
	.dw #0x0afc
	.dw #0x0a5f
	.dw #0x09ca
	.dw #0x093d
	.dw #0x08b8
	.dw #0x083b
	.dw #0x07c5
	.dw #0x0755
	.dw #0x06ec
	.dw #0x0688
	.dw #0x062a
	.dw #0x05d2
	.dw #0x057e
	.dw #0x052f
	.dw #0x04e5
	.dw #0x049e
	.dw #0x045c
	.dw #0x041d
	.dw #0x03e2
	.dw #0x03ab
	.dw #0x0376
	.dw #0x0344
	.dw #0x0315
	.dw #0x02e9
	.dw #0x02bf
	.dw #0x0298
	.dw #0x0272
	.dw #0x024f
	.dw #0x022e
	.dw #0x020f
	.dw #0x01f1
	.dw #0x01d5
	.dw #0x01bb
	.dw #0x01a2
	.dw #0x018b
	.dw #0x0174
	.dw #0x0160
	.dw #0x014c
	.dw #0x0139
	.dw #0x0128
	.dw #0x0117
	.dw #0x0107
	.dw #0x00f9
	.dw #0x00eb
	.dw #0x00dd
	.dw #0x00d1
	.dw #0x00c5
	.dw #0x00ba
	.dw #0x00b0
	.dw #0x00a6
	.dw #0x009d
	.dw #0x0094
	.dw #0x008c
	.dw #0x0084
	.dw #0x007c
	.dw #0x0075
	.dw #0x006f
	.dw #0x0069
	.dw #0x0063
	.dw #0x005d
	.dw #0x0058
	.dw #0x0053
	.dw #0x004e
	.dw #0x004a
	.dw #0x0046
	.dw #0x0042
	.dw #0x003e
	.dw #0x003b
	.dw #0x0037
	.dw #0x0034
	.dw #0x0031
	.dw #0x002f
	.dw #0x002c
	.dw #0x0029
	.dw #0x0027
	.dw #0x0025
	.dw #0x0023
	.dw #0x0021
	.dw #0x001f
	.dw #0x001d
	.dw #0x001c
	.dw #0x001a
	.dw #0x0019
	.dw #0x0017
	.dw #0x0016
	.dw #0x0015
	.dw #0x0014
	.dw #0x0012
	.dw #0x0011
	.dw #0x0010
	.dw #0x000f
	.dw #0x000e
	.dw #0x000d
G$g_WinMusic$0_0$0 == .
_g_WinMusic:
	.db #0x08	; 8
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0xcc	; 204
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8b	; 139
	.db #0x03	; 3
	.db #0xd5	; 213
	.db #0x03	; 3
	.db #0xdb	; 219
	.db #0x03	; 3
	.db #0xf1	; 241
	.db #0x03	; 3
	.db #0x57	; 87	'W'
	.db #0x04	; 4
	.db #0xdd	; 221
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x5f	; 95
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x65	; 101	'e'
	.db #0x05	; 5
	.db #0x68	; 104	'h'
	.db #0x05	; 5
	.db #0x6e	; 110	'n'
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x74	; 116	't'
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0xff	; 255
	.db #0xd8	; 216
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x01	; 1
	.db #0xcd	; 205
	.db #0x01	; 1
	.db #0xd8	; 216
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x02	; 2
	.db #0xd7	; 215
	.db #0x02	; 2
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x06	; 6
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x74	; 116	't'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x0c	; 12
	.db #0x40	; 64
	.db #0x5c	; 92
	.db #0xd4	; 212
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x68	; 104	'h'
	.db #0xd3	; 211
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x5c	; 92
	.db #0xd4	; 212
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x68	; 104	'h'
	.db #0xd3	; 211
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x9c	; 156
	.db #0x79	; 121	'y'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x61	; 97	'a'
	.db #0xd4	; 212
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x6d	; 109	'm'
	.db #0xd3	; 211
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x79	; 121	'y'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x61	; 97	'a'
	.db #0xd4	; 212
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x6d	; 109	'm'
	.db #0xd3	; 211
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x5c	; 92
	.db #0xd4	; 212
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x68	; 104	'h'
	.db #0xd3	; 211
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x5c	; 92
	.db #0xd4	; 212
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x68	; 104	'h'
	.db #0xd3	; 211
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x46	; 70	'F'
	.db #0x7b	; 123
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x8c	; 140
	.db #0x63	; 99	'c'
	.db #0xd4	; 212
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x46	; 70	'F'
	.db #0x6f	; 111	'o'
	.db #0xd3	; 211
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x79	; 121	'y'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x61	; 97	'a'
	.db #0xd4	; 212
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x27	; 39
	.db #0x6d	; 109	'm'
	.db #0x00	; 0
	.db #0xf1	; 241
	.db #0x02	; 2
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x06	; 6
	.db #0x7b	; 123
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7b	; 123
	.db #0x7b	; 123
	.db #0x7d	; 125
	.db #0x7b	; 123
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x79	; 121	'y'
	.db #0x7b	; 123
	.db #0x42	; 66	'B'
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x7b	; 123
	.db #0x7f	; 127
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x80	; 128
	.db #0x41	; 65	'A'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x6f	; 111	'o'
	.db #0x6f	; 111	'o'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x6f	; 111	'o'
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x07	; 7
	.db #0x7b	; 123
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7b	; 123
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x7d	; 125
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x79	; 121	'y'
	.db #0x76	; 118	'v'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x7d	; 125
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x7b	; 123
	.db #0x42	; 66	'B'
	.db #0xcd	; 205
	.db #0x79	; 121	'y'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x7b	; 123
	.db #0x41	; 65	'A'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x74	; 116	't'
	.db #0x74	; 116	't'
	.db #0x74	; 116	't'
	.db #0x74	; 116	't'
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x06	; 6
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x50	; 80	'P'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x0a	; 10
	.db #0x40	; 64
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x5c	; 92
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x06	; 6
	.db #0x4f	; 79	'O'
	.db #0x74	; 116	't'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x50	; 80	'P'
	.db #0xd5	; 213
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x5c	; 92
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9c	; 156
	.db #0x06	; 6
	.db #0x4f	; 79	'O'
	.db #0x79	; 121	'y'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x55	; 85	'U'
	.db #0xd5	; 213
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x61	; 97	'a'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x06	; 6
	.db #0x4f	; 79	'O'
	.db #0x79	; 121	'y'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x55	; 85	'U'
	.db #0xd5	; 213
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x61	; 97	'a'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x06	; 6
	.db #0x4f	; 79	'O'
	.db #0x74	; 116	't'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x50	; 80	'P'
	.db #0xd5	; 213
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x5c	; 92
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x06	; 6
	.db #0x4f	; 79	'O'
	.db #0x74	; 116	't'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x50	; 80	'P'
	.db #0xd5	; 213
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x5c	; 92
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x46	; 70	'F'
	.db #0x06	; 6
	.db #0x4f	; 79	'O'
	.db #0x7b	; 123
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x8c	; 140
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x57	; 87	'W'
	.db #0xd5	; 213
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x46	; 70	'F'
	.db #0x63	; 99	'c'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x06	; 6
	.db #0x4f	; 79	'O'
	.db #0x79	; 121	'y'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x55	; 85	'U'
	.db #0xd5	; 213
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x27	; 39
	.db #0x61	; 97	'a'
	.db #0x00	; 0
	.db #0xf1	; 241
	.db #0x02	; 2
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x7f	; 127
	.db #0x42	; 66	'B'
	.db #0xcd	; 205
	.db #0x80	; 128
	.db #0x7b	; 123
	.db #0x78	; 120	'x'
	.db #0x41	; 65	'A'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x7b	; 123
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x74	; 116	't'
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x74	; 116	't'
	.db #0x7f	; 127
	.db #0x42	; 66	'B'
	.db #0xcd	; 205
	.db #0x80	; 128
	.db #0x7b	; 123
	.db #0x79	; 121	'y'
	.db #0x41	; 65	'A'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x7b	; 123
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x74	; 116	't'
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7f	; 127
	.db #0x7d	; 125
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x7f	; 127
	.db #0x80	; 128
	.db #0x42	; 66	'B'
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x80	; 128
	.db #0x41	; 65	'A'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x74	; 116	't'
	.db #0x74	; 116	't'
	.db #0x74	; 116	't'
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x74	; 116	't'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x74	; 116	't'
	.db #0x42	; 66	'B'
	.db #0xcd	; 205
	.db #0x79	; 121	'y'
	.db #0x80	; 128
	.db #0x7b	; 123
	.db #0x74	; 116	't'
	.db #0x7b	; 123
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x41	; 65	'A'
	.db #0xcf	; 207
	.db #0x6f	; 111	'o'
	.db #0x6f	; 111	'o'
	.db #0x6f	; 111	'o'
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x1e	; 30
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x74	; 116	't'
	.db #0xd2	; 210
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x50	; 80	'P'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x1e	; 30
	.db #0x40	; 64
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x5c	; 92
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x1e	; 30
	.db #0x4f	; 79	'O'
	.db #0x74	; 116	't'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x50	; 80	'P'
	.db #0xdf	; 223
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x5c	; 92
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9c	; 156
	.db #0x1e	; 30
	.db #0x4f	; 79	'O'
	.db #0x79	; 121	'y'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x55	; 85	'U'
	.db #0xdf	; 223
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x61	; 97	'a'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x1e	; 30
	.db #0x4f	; 79	'O'
	.db #0x79	; 121	'y'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x55	; 85	'U'
	.db #0xdf	; 223
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x61	; 97	'a'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x1e	; 30
	.db #0x4f	; 79	'O'
	.db #0x74	; 116	't'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x50	; 80	'P'
	.db #0xdf	; 223
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x5c	; 92
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x1e	; 30
	.db #0x4f	; 79	'O'
	.db #0x74	; 116	't'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x50	; 80	'P'
	.db #0xdf	; 223
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x5c	; 92
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x46	; 70	'F'
	.db #0x1e	; 30
	.db #0x4f	; 79	'O'
	.db #0x7b	; 123
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x8c	; 140
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x57	; 87	'W'
	.db #0xdf	; 223
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x46	; 70	'F'
	.db #0x63	; 99	'c'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x4e	; 78	'N'
	.db #0x1e	; 30
	.db #0x4f	; 79	'O'
	.db #0x79	; 121	'y'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x9d	; 157
	.db #0x04	; 4
	.db #0x40	; 64
	.db #0x55	; 85	'U'
	.db #0xdf	; 223
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x34	; 52	'4'
	.db #0x74	; 116	't'
	.db #0xd6	; 214
	.db #0xb9	; 185
	.db #0x00	; 0
	.db #0x27	; 39
	.db #0x61	; 97	'a'
	.db #0x00	; 0
	.db #0x0a	; 10
	.db #0x12	; 18
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x83	; 131
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x89	; 137
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x89	; 137
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x89	; 137
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x89	; 137
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x89	; 137
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x81	; 129
	.db #0x89	; 137
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x89	; 137
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x05	; 5
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x90	; 144
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xe8	; 232
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xdc	; 220
	.db #0x05	; 5
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xc4	; 196
	.db #0x09	; 9
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x19	; 25
	.db #0x05	; 5
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x0e	; 14
	.db #0x80	; 128
	.db #0x01	; 1
	.db #0x09	; 9
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0b	; 11
	.db #0x1e	; 30
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0b	; 11
	.db #0x1e	; 30
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1e	; 30
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1e	; 30
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1d	; 29
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1d	; 29
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1d	; 29
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1b	; 27
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1a	; 26
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x19	; 25
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x17	; 23
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x16	; 22
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x14	; 20
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x13	; 19
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x12	; 18
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x11	; 17
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x21	; 33
	.db #0x01	; 1
	.db #0x0f	; 15
	.db #0x33	; 51	'3'
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x0e	; 14
	.db #0x80	; 128
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x0d	; 13
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1b	; 27
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x19	; 25
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x17	; 23
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x17	; 23
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x17	; 23
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x17	; 23
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x16	; 22
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x16	; 22
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x16	; 22
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x15	; 21
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x15	; 21
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x14	; 20
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x14	; 20
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x13	; 19
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x13	; 19
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x12	; 18
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x11	; 17
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x1d	; 29
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0x1b	; 27
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x13	; 19
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x04	; 4
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
G$g_ChallengeMusic$0_0$0 == .
_g_ChallengeMusic:
	.db #0x03	; 3
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0xd2	; 210
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x15	; 21
	.db #0x01	; 1
	.db #0x67	; 103	'g'
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x91	; 145
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0xff	; 255
	.db #0xea	; 234
	.db #0x00	; 0
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xfb	; 251
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x01	; 1
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0x0d	; 13
	.db #0x01	; 1
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0xd2	; 210
	.db #0xca	; 202
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x6a	; 106	'j'
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0xca	; 202
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x87	; 135
	.db #0x88	; 136
	.db #0x8c	; 140
	.db #0x8e	; 142
	.db #0x8c	; 140
	.db #0x88	; 136
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0xcc	; 204
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x6f	; 111	'o'
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0xd0	; 208
	.db #0x00	; 0
	.db #0xd2	; 210
	.db #0xca	; 202
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x68	; 104	'h'
	.db #0x00	; 0
	.db #0xd1	; 209
	.db #0xcc	; 204
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x6d	; 109	'm'
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x14	; 20
	.db #0x00	; 0
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8b	; 139
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8a	; 138
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8a	; 138
	.db #0xfc	; 252
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x8a	; 138
	.db #0xf8	; 248
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x8a	; 138
	.db #0xfc	; 252
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x8a	; 138
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8a	; 138
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8a	; 138
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8a	; 138
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x09	; 9
	.db #0x0a	; 10
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x1d	; 29
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8b	; 139
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8b	; 139
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8a	; 138
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
G$g_MenuMusic$0_0$0 == .
_g_MenuMusic:
	.db #0x04	; 4
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x84	; 132
	.db #0x04	; 4
	.db #0xae	; 174
	.db #0x04	; 4
	.db #0xe8	; 232
	.db #0x04	; 4
	.db #0x1a	; 26
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x05	; 5
	.db #0x82	; 130
	.db #0x05	; 5
	.db #0xac	; 172
	.db #0x05	; 5
	.db #0xd6	; 214
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x1e	; 30
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x56	; 86	'V'
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xb6	; 182
	.db #0x06	; 6
	.db #0xb9	; 185
	.db #0x06	; 6
	.db #0xbf	; 191
	.db #0x06	; 6
	.db #0xc5	; 197
	.db #0x06	; 6
	.db #0xcb	; 203
	.db #0x06	; 6
	.db #0xd1	; 209
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xd7	; 215
	.db #0x06	; 6
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0x0c	; 12
	.db #0x0f	; 15
	.db #0xff	; 255
	.db #0x1c	; 28
	.db #0x01	; 1
	.db #0x99	; 153
	.db #0x01	; 1
	.db #0xcf	; 207
	.db #0x01	; 1
	.db #0xf4	; 244
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x01	; 1
	.db #0xe8	; 232
	.db #0x01	; 1
	.db #0x76	; 118	'v'
	.db #0x02	; 2
	.db #0xb7	; 183
	.db #0x02	; 2
	.db #0xe3	; 227
	.db #0x02	; 2
	.db #0x63	; 99	'c'
	.db #0x03	; 3
	.db #0x8a	; 138
	.db #0x03	; 3
	.db #0xc3	; 195
	.db #0x03	; 3
	.db #0x0e	; 14
	.db #0x04	; 4
	.db #0x44	; 68	'D'
	.db #0x04	; 4
	.db #0x6c	; 108	'l'
	.db #0x04	; 4
	.db #0x73	; 115	's'
	.db #0x04	; 4
	.db #0x7a	; 122	'z'
	.db #0x04	; 4
	.db #0xd4	; 212
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x78	; 120	'x'
	.db #0x04	; 4
	.db #0x77	; 119	'w'
	.db #0x78	; 120	'x'
	.db #0x7a	; 122	'z'
	.db #0x7c	; 124
	.db #0x7a	; 122	'z'
	.db #0x7c	; 124
	.db #0x7f	; 127
	.db #0x00	; 0
	.db #0xd7	; 215
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x70	; 112	'p'
	.db #0x6f	; 111	'o'
	.db #0x70	; 112	'p'
	.db #0x71	; 113	'q'
	.db #0x73	; 115	's'
	.db #0x71	; 113	'q'
	.db #0x73	; 115	's'
	.db #0x76	; 118	'v'
	.db #0x00	; 0
	.db #0xed	; 237
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x73	; 115	's'
	.db #0x72	; 114	'r'
	.db #0x73	; 115	's'
	.db #0x75	; 117	'u'
	.db #0x76	; 118	'v'
	.db #0x75	; 117	'u'
	.db #0x76	; 118	'v'
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x65	; 101	'e'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x65	; 101	'e'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x62	; 98	'b'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x44	; 68	'D'
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x07	; 7
	.db #0xd4	; 212
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x79	; 121	'y'
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xc0	; 192
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x67	; 103	'g'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x62	; 98	'b'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x60	; 96
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd4	; 212
	.db #0x44	; 68	'D'
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x77	; 119	'w'
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xc0	; 192
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0xd4	; 212
	.db #0x42	; 66	'B'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x84	; 132
	.db #0x02	; 2
	.db #0xb1	; 177
	.db #0x06	; 6
	.db #0x81	; 129
	.db #0x01	; 1
	.db #0x1f	; 31
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x86	; 134
	.db #0x02	; 2
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x81	; 129
	.db #0x01	; 1
	.db #0x31	; 49	'1'
	.db #0x00	; 0
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0xe5	; 229
	.db #0x4f	; 79	'O'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x75	; 117	'u'
	.db #0xd4	; 212
	.db #0x45	; 69	'E'
	.db #0x7a	; 122	'z'
	.db #0x7c	; 124
	.db #0xd3	; 211
	.db #0x7d	; 125
	.db #0xd1	; 209
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0xb1	; 177
	.db #0x05	; 5
	.db #0x7f	; 127
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x5b	; 91
	.db #0xe5	; 229
	.db #0x88	; 136
	.db #0x00	; 0
	.db #0xd7	; 215
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x84	; 132
	.db #0x89	; 137
	.db #0x8c	; 140
	.db #0x84	; 132
	.db #0x8a	; 138
	.db #0x8d	; 141
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x5d	; 93
	.db #0xd7	; 215
	.db #0x41	; 65	'A'
	.db #0x8d	; 141
	.db #0x86	; 134
	.db #0x8b	; 139
	.db #0x8e	; 142
	.db #0x86	; 134
	.db #0x88	; 136
	.db #0x8e	; 142
	.db #0x84	; 132
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x65	; 101	'e'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x65	; 101	'e'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x62	; 98	'b'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd4	; 212
	.db #0x44	; 68	'D'
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x79	; 121	'y'
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xc0	; 192
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x65	; 101	'e'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x60	; 96
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x59	; 89	'Y'
	.db #0x05	; 5
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0xd0	; 208
	.db #0x04	; 4
	.db #0xd4	; 212
	.db #0x44	; 68	'D'
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7d	; 125
	.db #0x05	; 5
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x02	; 2
	.db #0x09	; 9
	.db #0x7d	; 125
	.db #0x02	; 2
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x04	; 4
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x05	; 5
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x02	; 2
	.db #0x09	; 9
	.db #0x7b	; 123
	.db #0x02	; 2
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x04	; 4
	.db #0x09	; 9
	.db #0x7d	; 125
	.db #0x05	; 5
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0xd0	; 208
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0xd4	; 212
	.db #0x42	; 66	'B'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x84	; 132
	.db #0x02	; 2
	.db #0xb1	; 177
	.db #0x06	; 6
	.db #0x81	; 129
	.db #0x01	; 1
	.db #0x1f	; 31
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x86	; 134
	.db #0x02	; 2
	.db #0xb1	; 177
	.db #0x06	; 6
	.db #0x81	; 129
	.db #0x01	; 1
	.db #0x31	; 49	'1'
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x4f	; 79	'O'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x7d	; 125
	.db #0x7f	; 127
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x81	; 129
	.db #0xd1	; 209
	.db #0x43	; 67	'C'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x7f	; 127
	.db #0xd4	; 212
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x81	; 129
	.db #0x4f	; 79	'O'
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7f	; 127
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x7e	; 126
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7f	; 127
	.db #0x81	; 129
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x7f	; 127
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x81	; 129
	.db #0x84	; 132
	.db #0x83	; 131
	.db #0x84	; 132
	.db #0x00	; 0
	.db #0xd7	; 215
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x84	; 132
	.db #0x89	; 137
	.db #0x8c	; 140
	.db #0x84	; 132
	.db #0x8a	; 138
	.db #0xd8	; 216
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0x8d	; 141
	.db #0xd2	; 210
	.db #0x5d	; 93
	.db #0xd8	; 216
	.db #0x8d	; 141
	.db #0xd7	; 215
	.db #0x41	; 65	'A'
	.db #0x78	; 120	'x'
	.db #0x7d	; 125
	.db #0x80	; 128
	.db #0x78	; 120	'x'
	.db #0xd4	; 212
	.db #0x4f	; 79	'O'
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7d	; 125
	.db #0x7c	; 124
	.db #0x7d	; 125
	.db #0xd8	; 216
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x90	; 144
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x5b	; 91
	.db #0xd8	; 216
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0xd4	; 212
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x5e	; 94
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x65	; 101	'e'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x5e	; 94
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd4	; 212
	.db #0x43	; 67	'C'
	.db #0x09	; 9
	.db #0x82	; 130
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x82	; 130
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x81	; 129
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x78	; 120	'x'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x59	; 89	'Y'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x84	; 132
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x60	; 96
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x04	; 4
	.db #0xe5	; 229
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0x7a	; 122	'z'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd2	; 210
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x62	; 98	'b'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0xd4	; 212
	.db #0x43	; 67	'C'
	.db #0x09	; 9
	.db #0x7f	; 127
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x7f	; 127
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x7e	; 126
	.db #0x06	; 6
	.db #0xd3	; 211
	.db #0x4f	; 79	'O'
	.db #0x09	; 9
	.db #0x62	; 98	'b'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xc0	; 192
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0xd3	; 211
	.db #0x45	; 69	'E'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x81	; 129
	.db #0xd4	; 212
	.db #0x4f	; 79	'O'
	.db #0x85	; 133
	.db #0x89	; 137
	.db #0x8b	; 139
	.db #0x8c	; 140
	.db #0x8b	; 139
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x89	; 137
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x85	; 133
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x89	; 137
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x8b	; 139
	.db #0xb1	; 177
	.db #0x05	; 5
	.db #0x8e	; 142
	.db #0xd2	; 210
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x5d	; 93
	.db #0xd4	; 212
	.db #0x43	; 67	'C'
	.db #0x7f	; 127
	.db #0x00	; 0
	.db #0xd4	; 212
	.db #0x4f	; 79	'O'
	.db #0xb1	; 177
	.db #0x06	; 6
	.db #0x92	; 146
	.db #0xd7	; 215
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x92	; 146
	.db #0x01	; 1
	.db #0xd0	; 208
	.db #0x01	; 1
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0xd4	; 212
	.db #0x02	; 2
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x91	; 145
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0xed	; 237
	.db #0xff	; 255
	.db #0xe5	; 229
	.db #0x8f	; 143
	.db #0xd2	; 210
	.db #0x65	; 101	'e'
	.db #0x43	; 67	'C'
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x82	; 130
	.db #0xd7	; 215
	.db #0x4f	; 79	'O'
	.db #0x6d	; 109	'm'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x6c	; 108	'l'
	.db #0x69	; 105	'i'
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x6c	; 108	'l'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x6e	; 110	'n'
	.db #0xd3	; 211
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x6f	; 111	'o'
	.db #0xe5	; 229
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x83	; 131
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x6e	; 110	'n'
	.db #0x00	; 0
	.db #0xd9	; 217
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x5b	; 91
	.db #0x08	; 8
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x0c	; 12
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0xd0	; 208
	.db #0x0b	; 11
	.db #0xd4	; 212
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x60	; 96
	.db #0x04	; 4
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0xd0	; 208
	.db #0x04	; 4
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x05	; 5
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x04	; 4
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x05	; 5
	.db #0xd9	; 217
	.db #0x09	; 9
	.db #0x54	; 84	'T'
	.db #0x05	; 5
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x05	; 5
	.db #0x09	; 9
	.db #0xc0	; 192
	.db #0x06	; 6
	.db #0xed	; 237
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x60	; 96
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0xd0	; 208
	.db #0x0a	; 10
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x05	; 5
	.db #0x59	; 89	'Y'
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x08	; 8
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x06	; 6
	.db #0xd0	; 208
	.db #0x09	; 9
	.db #0x00	; 0
	.db #0xe1	; 225
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x67	; 103	'g'
	.db #0xeb	; 235
	.db #0x42	; 66	'B'
	.db #0x7f	; 127
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7f	; 127
	.db #0x7e	; 126
	.db #0x7f	; 127
	.db #0xd3	; 211
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x84	; 132
	.db #0xeb	; 235
	.db #0xb1	; 177
	.db #0x07	; 7
	.db #0x86	; 134
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0xc0	; 192
	.db #0x4f	; 79	'O'
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x8d	; 141
	.db #0x02	; 2
	.db #0xb1	; 177
	.db #0x08	; 8
	.db #0x8b	; 139
	.db #0x01	; 1
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0xd4	; 212
	.db #0x02	; 2
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x89	; 137
	.db #0x01	; 1
	.db #0x0d	; 13
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0xd7	; 215
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x78	; 120	'x'
	.db #0x75	; 117	'u'
	.db #0x00	; 0
	.db #0xd4	; 212
	.db #0x4f	; 79	'O'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x5b	; 91
	.db #0xe2	; 226
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7a	; 122	'z'
	.db #0x7c	; 124
	.db #0x7d	; 125
	.db #0xd7	; 215
	.db #0x6c	; 108	'l'
	.db #0x6b	; 107	'k'
	.db #0x6c	; 108	'l'
	.db #0x6d	; 109	'm'
	.db #0x70	; 112	'p'
	.db #0x6f	; 111	'o'
	.db #0x70	; 112	'p'
	.db #0x71	; 113	'q'
	.db #0x73	; 115	's'
	.db #0x72	; 114	'r'
	.db #0x73	; 115	's'
	.db #0x74	; 116	't'
	.db #0x75	; 117	'u'
	.db #0x74	; 116	't'
	.db #0x75	; 117	'u'
	.db #0x76	; 118	'v'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x8d	; 141
	.db #0x8b	; 139
	.db #0x89	; 137
	.db #0x86	; 134
	.db #0x84	; 132
	.db #0x81	; 129
	.db #0x7f	; 127
	.db #0x7d	; 125
	.db #0x00	; 0
	.db #0xd4	; 212
	.db #0x42	; 66	'B'
	.db #0xcc	; 204
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x45	; 69	'E'
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x67	; 103	'g'
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x4f	; 79	'O'
	.db #0xcc	; 204
	.db #0xb1	; 177
	.db #0x03	; 3
	.db #0x6c	; 108	'l'
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x0a	; 10
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8f	; 143
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8b	; 139
	.db #0xfc	; 252
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8a	; 138
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x88	; 136
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x88	; 136
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x0e	; 14
	.db #0x15	; 21
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x80	; 128
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x81	; 129
	.db #0x8e	; 142
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x09	; 9
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x0f	; 15
	.db #0x80	; 128
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x01	; 1
	.db #0x0d	; 13
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xf8	; 248
	.db #0xff	; 255
	.db #0x81	; 129
	.db #0x8e	; 142
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x81	; 129
	.db #0x8e	; 142
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8e	; 142
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8e	; 142
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0a	; 10
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8f	; 143
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xfc	; 252
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x0f	; 15
	.db #0x15	; 21
	.db #0x1f	; 31
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x09	; 9
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0d	; 13
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0a	; 10
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x09	; 9
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8b	; 139
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0a	; 10
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8b	; 139
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8c	; 140
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8f	; 143
	.db #0xfc	; 252
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x81	; 129
	.db #0x8b	; 139
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8a	; 138
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0a	; 10
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0f	; 15
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x81	; 129
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x0c	; 12
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x0f	; 15
	.db #0xfc	; 252
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x0e	; 14
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x81	; 129
	.db #0x0b	; 11
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x0a	; 10
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0a	; 10
	.db #0x05	; 5
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3b	; 59
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3d	; 61
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3b	; 59
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3d	; 61
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3b	; 59
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x07	; 7
	.db #0x0f	; 15
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x1e	; 30
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0f	; 15
	.db #0x1d	; 29
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x06	; 6
	.db #0x11	; 17
	.db #0x1f	; 31
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0d	; 13
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x0d	; 13
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x07	; 7
	.db #0x0f	; 15
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x1e	; 30
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x0f	; 15
	.db #0x0d	; 13
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x09	; 9
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8d	; 141
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x09	; 9
	.db #0x0e	; 14
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8e	; 142
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0xfa	; 250
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x04	; 4
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
G$g_Game_bank$0_0$0 == .
_g_Game_bank:
	.db #0x13	; 19
	.db #0x25	; 37
	.db #0x00	; 0
	.db #0x56	; 86	'V'
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0xb6	; 182
	.db #0x00	; 0
	.db #0xca	; 202
	.db #0x00	; 0
	.db #0xdc	; 220
	.db #0x00	; 0
	.db #0x64	; 100	'd'
	.db #0x01	; 1
	.db #0x99	; 153
	.db #0x01	; 1
	.db #0xc3	; 195
	.db #0x01	; 1
	.db #0xd4	; 212
	.db #0x01	; 1
	.db #0x28	; 40
	.db #0x02	; 2
	.db #0x59	; 89	'Y'
	.db #0x02	; 2
	.db #0x89	; 137
	.db #0x02	; 2
	.db #0xba	; 186
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0x2f	; 47
	.db #0x03	; 3
	.db #0x62	; 98	'b'
	.db #0x03	; 3
	.db #0x75	; 117	'u'
	.db #0x03	; 3
	.db #0xb4	; 180
	.db #0x03	; 3
	.db #0xef	; 239
	.db #0x6f	; 111	'o'
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0xae	; 174
	.db #0x32	; 50	'2'
	.db #0x01	; 1
	.db #0xad	; 173
	.db #0x1a	; 26
	.db #0x01	; 1
	.db #0xa6	; 166
	.db #0xe9	; 233
	.db #0x00	; 0
	.db #0xa5	; 165
	.db #0xdd	; 221
	.db #0x00	; 0
	.db #0xa5	; 165
	.db #0x32	; 50	'2'
	.db #0x01	; 1
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0xa4	; 164
	.db #0x4b	; 75	'K'
	.db #0x01	; 1
	.db #0xab	; 171
	.db #0x1a	; 26
	.db #0x01	; 1
	.db #0xa9	; 169
	.db #0xac	; 172
	.db #0x00	; 0
	.db #0xa8	; 168
	.db #0x56	; 86	'V'
	.db #0x00	; 0
	.db #0xa3	; 163
	.db #0x3e	; 62
	.db #0x00	; 0
	.db #0xa3	; 163
	.db #0x4a	; 74	'J'
	.db #0x00	; 0
	.db #0xa2	; 162
	.db #0x56	; 86	'V'
	.db #0x00	; 0
	.db #0x82	; 130
	.db #0xa1	; 161
	.db #0x3e	; 62
	.db #0x00	; 0
	.db #0xa1	; 161
	.db #0x31	; 49	'1'
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0x6f	; 111	'o'
	.db #0x94	; 148
	.db #0x01	; 1
	.db #0x1a	; 26
	.db #0x6e	; 110	'n'
	.db #0x1a	; 26
	.db #0x02	; 2
	.db #0x18	; 24
	.db #0xec	; 236
	.db #0x0f	; 15
	.db #0x03	; 3
	.db #0x17	; 23
	.db #0xeb	; 235
	.db #0xc6	; 198
	.db #0x03	; 3
	.db #0x10	; 16
	.db #0xea	; 234
	.db #0x40	; 64
	.db #0x04	; 4
	.db #0x0e	; 14
	.db #0xe9	; 233
	.db #0x35	; 53	'5'
	.db #0x05	; 5
	.db #0x10	; 16
	.db #0xe8	; 232
	.db #0xec	; 236
	.db #0x05	; 5
	.db #0x13	; 19
	.db #0xe7	; 231
	.db #0xe1	; 225
	.db #0x06	; 6
	.db #0x11	; 17
	.db #0xe5	; 229
	.db #0x67	; 103	'g'
	.db #0x07	; 7
	.db #0x0c	; 12
	.db #0xe4	; 228
	.db #0x1f	; 31
	.db #0x08	; 8
	.db #0x09	; 9
	.db #0xe3	; 227
	.db #0x80	; 128
	.db #0x08	; 8
	.db #0x07	; 7
	.db #0xe2	; 226
	.db #0x07	; 7
	.db #0x09	; 9
	.db #0x02	; 2
	.db #0xe2	; 226
	.db #0x38	; 56	'8'
	.db #0x09	; 9
	.db #0x00	; 0
	.db #0xa1	; 161
	.db #0x69	; 105	'i'
	.db #0x09	; 9
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xef	; 239
	.db #0x3f	; 63
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xaa	; 170
	.db #0x97	; 151
	.db #0x00	; 0
	.db #0xa6	; 166
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x44	; 68	'D'
	.db #0x1f	; 31
	.db #0x44	; 68	'D'
	.db #0x11	; 17
	.db #0xea	; 234
	.db #0x4c	; 76	'L'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa7	; 167
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x64	; 100	'd'
	.db #0xc9	; 201
	.db #0x00	; 0
	.db #0x1f	; 31
	.db #0x64	; 100	'd'
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x11	; 17
	.db #0xc2	; 194
	.db #0x00	; 0
	.db #0x82	; 130
	.db #0xa1	; 161
	.db #0x2e	; 46
	.db #0x01	; 1
	.db #0xa1	; 161
	.db #0x60	; 96
	.db #0x01	; 1
	.db #0xa1	; 161
	.db #0x92	; 146
	.db #0x01	; 1
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xef	; 239
	.db #0x65	; 101	'e'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xaf	; 175
	.db #0x97	; 151
	.db #0x00	; 0
	.db #0x8e	; 142
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0x83	; 131
	.db #0x82	; 130
	.db #0x81	; 129
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0x6f	; 111	'o'
	.db #0xab	; 171
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0xe8	; 232
	.db #0x6e	; 110	'n'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa5	; 165
	.db #0x49	; 73	'I'
	.db #0x00	; 0
	.db #0xa4	; 164
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x21	; 33
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0x69	; 105	'i'
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x09	; 9
	.db #0x09	; 9
	.db #0xa9	; 169
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x89	; 137
	.db #0x89	; 137
	.db #0xa8	; 168
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x88	; 136
	.db #0x88	; 136
	.db #0xa8	; 168
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x88	; 136
	.db #0x88	; 136
	.db #0xa7	; 167
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x87	; 135
	.db #0x87	; 135
	.db #0xa7	; 167
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x87	; 135
	.db #0x87	; 135
	.db #0xa6	; 166
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x86	; 134
	.db #0x86	; 134
	.db #0xa6	; 166
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x86	; 134
	.db #0x86	; 134
	.db #0xa5	; 165
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0xa5	; 165
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0xa5	; 165
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0xa5	; 165
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0xa4	; 164
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0xa4	; 164
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0xa4	; 164
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0xa4	; 164
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0xa3	; 163
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xa3	; 163
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xa3	; 163
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xa3	; 163
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xa2	; 162
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x82	; 130
	.db #0x82	; 130
	.db #0xa2	; 162
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x82	; 130
	.db #0x82	; 130
	.db #0xa3	; 163
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xa3	; 163
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xa1	; 161
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x81	; 129
	.db #0xa1	; 161
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x81	; 129
	.db #0xa1	; 161
	.db #0x2f	; 47
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x81	; 129
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0x6f	; 111	'o'
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x1f	; 31
	.db #0x4e	; 78	'N'
	.db #0x15	; 21
	.db #0x4c	; 76	'L'
	.db #0x14	; 20
	.db #0x0b	; 11
	.db #0x4a	; 74	'J'
	.db #0x12	; 18
	.db #0x49	; 73	'I'
	.db #0x11	; 17
	.db #0x68	; 104	'h'
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x08	; 8
	.db #0x67	; 103	'g'
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x0e	; 14
	.db #0x06	; 6
	.db #0x26	; 38
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x65	; 101	'e'
	.db #0x0a	; 10
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x65	; 101	'e'
	.db #0x0b	; 11
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x64	; 100	'd'
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x12	; 18
	.db #0x63	; 99	'c'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x14	; 20
	.db #0x62	; 98	'b'
	.db #0x29	; 41
	.db #0x00	; 0
	.db #0x19	; 25
	.db #0x22	; 34
	.db #0x45	; 69	'E'
	.db #0x00	; 0
	.db #0x61	; 97	'a'
	.db #0x67	; 103	'g'
	.db #0x00	; 0
	.db #0x1c	; 28
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xef	; 239
	.db #0xdf	; 223
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xac	; 172
	.db #0x94	; 148
	.db #0x00	; 0
	.db #0xab	; 171
	.db #0x89	; 137
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa8	; 168
	.db #0xdf	; 223
	.db #0x00	; 0
	.db #0xa5	; 165
	.db #0x94	; 148
	.db #0x00	; 0
	.db #0xa4	; 164
	.db #0x89	; 137
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xa5	; 165
	.db #0xdf	; 223
	.db #0x00	; 0
	.db #0xa2	; 162
	.db #0x94	; 148
	.db #0x00	; 0
	.db #0xa1	; 161
	.db #0x89	; 137
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xec	; 236
	.db #0x25	; 37
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x89	; 137
	.db #0x88	; 136
	.db #0x87	; 135
	.db #0x86	; 134
	.db #0x85	; 133
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x82	; 130
	.db #0x82	; 130
	.db #0x81	; 129
	.db #0x81	; 129
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xef	; 239
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x8f	; 143
	.db #0xaf	; 175
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xaf	; 175
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xaf	; 175
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xaf	; 175
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xaf	; 175
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xaf	; 175
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xaf	; 175
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xaf	; 175
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xaf	; 175
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xab	; 171
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xab	; 171
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xab	; 171
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x8b	; 139
	.db #0xa7	; 167
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xa7	; 167
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xa7	; 167
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x87	; 135
	.db #0xa5	; 165
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xa5	; 165
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xa5	; 165
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x85	; 133
	.db #0xa3	; 163
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xa3	; 163
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xa3	; 163
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x83	; 131
	.db #0xa1	; 161
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xa1	; 161
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xa1	; 161
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xef	; 239
	.db #0xd0	; 208
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x8f	; 143
	.db #0xaf	; 175
	.db #0xe0	; 224
	.db #0x01	; 1
	.db #0x8f	; 143
	.db #0xad	; 173
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x8d	; 141
	.db #0xad	; 173
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0xac	; 172
	.db #0xb4	; 180
	.db #0x00	; 0
	.db #0x8c	; 140
	.db #0xac	; 172
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x8c	; 140
	.db #0xa7	; 167
	.db #0xd0	; 208
	.db #0x02	; 2
	.db #0x87	; 135
	.db #0xa7	; 167
	.db #0xe0	; 224
	.db #0x01	; 1
	.db #0x87	; 135
	.db #0xa7	; 167
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x87	; 135
	.db #0xa7	; 167
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0x87	; 135
	.db #0xa7	; 167
	.db #0xb4	; 180
	.db #0x00	; 0
	.db #0x87	; 135
	.db #0xa7	; 167
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x87	; 135
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xef	; 239
	.db #0x5a	; 90	'Z'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8e	; 142
	.db #0xad	; 173
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x8c	; 140
	.db #0xab	; 171
	.db #0xb4	; 180
	.db #0x00	; 0
	.db #0x8a	; 138
	.db #0xa9	; 169
	.db #0x5a	; 90	'Z'
	.db #0x00	; 0
	.db #0x88	; 136
	.db #0xa7	; 167
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0xa0	; 160
	.db #0xb4	; 180
	.db #0x00	; 0
	.db #0x87	; 135
	.db #0xa7	; 167
	.db #0x5a	; 90	'Z'
	.db #0x00	; 0
	.db #0x86	; 134
	.db #0xa6	; 166
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x85	; 133
	.db #0xa5	; 165
	.db #0xb4	; 180
	.db #0x00	; 0
	.db #0x84	; 132
	.db #0xa4	; 164
	.db #0x5a	; 90	'Z'
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0xa3	; 163
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x82	; 130
	.db #0xa2	; 162
	.db #0xb4	; 180
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xef	; 239
	.db #0x68	; 104	'h'
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0xaf	; 175
	.db #0x40	; 64
	.db #0x01	; 1
	.db #0xad	; 173
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xac	; 172
	.db #0x40	; 64
	.db #0x01	; 1
	.db #0xab	; 171
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xaa	; 170
	.db #0x0e	; 14
	.db #0x01	; 1
	.db #0xa9	; 169
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0xa8	; 168
	.db #0x0e	; 14
	.db #0x01	; 1
	.db #0xa7	; 167
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xa6	; 166
	.db #0x0e	; 14
	.db #0x01	; 1
	.db #0xa5	; 165
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xa4	; 164
	.db #0xd8	; 216
	.db #0x00	; 0
	.db #0xa4	; 164
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0xa3	; 163
	.db #0xd8	; 216
	.db #0x00	; 0
	.db #0xa2	; 162
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0xa2	; 162
	.db #0xaf	; 175
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0x6f	; 111	'o'
	.db #0x32	; 50	'2'
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0xef	; 239
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x48	; 72	'H'
	.db #0x02	; 2
	.db #0x08	; 8
	.db #0xec	; 236
	.db #0x32	; 50	'2'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xac	; 172
	.db #0xbc	; 188
	.db #0x00	; 0
	.db #0xa8	; 168
	.db #0x07	; 7
	.db #0x01	; 1
	.db #0xa8	; 168
	.db #0x46	; 70	'F'
	.db #0x01	; 1
	.db #0xa6	; 166
	.db #0x92	; 146
	.db #0x01	; 1
	.db #0xa6	; 166
	.db #0xab	; 171
	.db #0x01	; 1
	.db #0xa4	; 164
	.db #0x35	; 53	'5'
	.db #0x02	; 2
	.db #0xa4	; 164
	.db #0x80	; 128
	.db #0x02	; 2
	.db #0xa6	; 166
	.db #0x07	; 7
	.db #0x01	; 1
	.db #0xa6	; 166
	.db #0x46	; 70	'F'
	.db #0x01	; 1
	.db #0xa4	; 164
	.db #0x92	; 146
	.db #0x01	; 1
	.db #0xa4	; 164
	.db #0xab	; 171
	.db #0x01	; 1
	.db #0xa2	; 162
	.db #0x35	; 53	'5'
	.db #0x02	; 2
	.db #0xa2	; 162
	.db #0x80	; 128
	.db #0x02	; 2
	.db #0xa4	; 164
	.db #0x07	; 7
	.db #0x01	; 1
	.db #0xa4	; 164
	.db #0x46	; 70	'F'
	.db #0x01	; 1
	.db #0xa3	; 163
	.db #0x92	; 146
	.db #0x01	; 1
	.db #0xa3	; 163
	.db #0xab	; 171
	.db #0x01	; 1
	.db #0xa1	; 161
	.db #0x35	; 53	'5'
	.db #0x02	; 2
	.db #0xa1	; 161
	.db #0x80	; 128
	.db #0x02	; 2
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xef	; 239
	.db #0x54	; 84	'T'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xad	; 173
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0xab	; 171
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0xa9	; 169
	.db #0x3a	; 58
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xa3	; 163
	.db #0x54	; 84	'T'
	.db #0x00	; 0
	.db #0x86	; 134
	.db #0x88	; 136
	.db #0xa7	; 167
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0xa6	; 166
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0xa5	; 165
	.db #0x3a	; 58
	.db #0x00	; 0
	.db #0x82	; 130
	.db #0x82	; 130
	.db #0xa2	; 162
	.db #0x54	; 84	'T'
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x85	; 133
	.db #0xa4	; 164
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0xa3	; 163
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0xa2	; 162
	.db #0x3a	; 58
	.db #0x00	; 0
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0x6f	; 111	'o'
	.db #0x3e	; 62
	.db #0x00	; 0
	.db #0x17	; 23
	.db #0x4e	; 78	'N'
	.db #0x10	; 16
	.db #0x4d	; 77	'M'
	.db #0x0b	; 11
	.db #0x4d	; 77	'M'
	.db #0x10	; 16
	.db #0x0c	; 12
	.db #0x6b	; 107	'k'
	.db #0x25	; 37
	.db #0x00	; 0
	.db #0x11	; 17
	.db #0x4a	; 74	'J'
	.db #0x0f	; 15
	.db #0x68	; 104	'h'
	.db #0x3e	; 62
	.db #0x00	; 0
	.db #0x17	; 23
	.db #0x48	; 72	'H'
	.db #0x10	; 16
	.db #0x47	; 71	'G'
	.db #0x0b	; 11
	.db #0x46	; 70	'F'
	.db #0x10	; 16
	.db #0x05	; 5
	.db #0x64	; 100	'd'
	.db #0x25	; 37
	.db #0x00	; 0
	.db #0x11	; 17
	.db #0x44	; 68	'D'
	.db #0x0f	; 15
	.db #0x66	; 102	'f'
	.db #0x3e	; 62
	.db #0x00	; 0
	.db #0x17	; 23
	.db #0x45	; 69	'E'
	.db #0x10	; 16
	.db #0x44	; 68	'D'
	.db #0x0b	; 11
	.db #0x43	; 67	'C'
	.db #0x10	; 16
	.db #0x02	; 2
	.db #0x62	; 98	'b'
	.db #0x25	; 37
	.db #0x00	; 0
	.db #0x11	; 17
	.db #0x41	; 65	'A'
	.db #0x0f	; 15
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xef	; 239
	.db #0x32	; 50	'2'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xae	; 174
	.db #0x4b	; 75	'K'
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x81	; 129
	.db #0x81	; 129
	.db #0x8a	; 138
	.db #0x89	; 137
	.db #0xa8	; 168
	.db #0x32	; 50	'2'
	.db #0x00	; 0
	.db #0xa3	; 163
	.db #0x25	; 37
	.db #0x00	; 0
	.db #0x82	; 130
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xed	; 237
	.db #0xb3	; 179
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xab	; 171
	.db #0xb5	; 181
	.db #0x00	; 0
	.db #0xaa	; 170
	.db #0xb7	; 183
	.db #0x00	; 0
	.db #0x88	; 136
	.db #0xad	; 173
	.db #0x75	; 117	'u'
	.db #0x00	; 0
	.db #0xad	; 173
	.db #0x77	; 119	'w'
	.db #0x00	; 0
	.db #0xab	; 171
	.db #0x79	; 121	'y'
	.db #0x00	; 0
	.db #0x89	; 137
	.db #0x8d	; 141
	.db #0xad	; 173
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0x8b	; 139
	.db #0x89	; 137
	.db #0x8d	; 141
	.db #0xad	; 173
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x8c	; 140
	.db #0x8b	; 139
	.db #0x89	; 137
	.db #0x87	; 135
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0x85	; 133
	.db #0xa9	; 169
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0xa8	; 168
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x86	; 134
	.db #0x85	; 133
	.db #0x84	; 132
	.db #0x83	; 131
	.db #0x82	; 130
	.db #0x82	; 130
	.db #0x82	; 130
	.db #0xa7	; 167
	.db #0x6b	; 107	'k'
	.db #0x00	; 0
	.db #0xa5	; 165
	.db #0x47	; 71	'G'
	.db #0x00	; 0
	.db #0x84	; 132
	.db #0x83	; 131
	.db #0x82	; 130
	.db #0x81	; 129
	.db #0x81	; 129
	.db #0xd0	; 208
	.db #0x20	; 32
	.db #0xec	; 236
	.db #0x5c	; 92
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0xaf	; 175
	.db #0x5a	; 90	'Z'
	.db #0x01	; 1
	.db #0x8e	; 142
	.db #0x8e	; 142
	.db #0x8e	; 142
	.db #0x86	; 134
	.db #0x88	; 136
	.db #0x88	; 136
	.db #0x87	; 135
	.db #0x87	; 135
	.db #0x87	; 135
	.db #0x87	; 135
	.db #0x87	; 135
	.db #0x87	; 135
	.db #0x87	; 135
	.db #0x86	; 134
	.db #0x86	; 134
	.db #0x84	; 132
	.db #0x82	; 130
	.db #0xd0	; 208
	.db #0x20	; 32
G$g_MazeMusic$0_0$0 == .
_g_MazeMusic:
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0x00	; 0
	.db #0xd3	; 211
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x06	; 6
	.db #0xa1	; 161
	.db #0x06	; 6
	.db #0xf3	; 243
	.db #0x06	; 6
	.db #0x15	; 21
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x37	; 55	'7'
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x61	; 97	'a'
	.db #0x07	; 7
	.db #0x64	; 100	'd'
	.db #0x07	; 7
	.db #0x6e	; 110	'n'
	.db #0x07	; 7
	.db #0x77	; 119	'w'
	.db #0x07	; 7
	.db #0x80	; 128
	.db #0x07	; 7
	.db #0x89	; 137
	.db #0x07	; 7
	.db #0x92	; 146
	.db #0x07	; 7
	.db #0x9b	; 155
	.db #0x07	; 7
	.db #0xa4	; 164
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xad	; 173
	.db #0x07	; 7
	.db #0xb2	; 178
	.db #0x07	; 7
	.db #0xb6	; 182
	.db #0x07	; 7
	.db #0xbc	; 188
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0x0c	; 12
	.db #0x03	; 3
	.db #0x06	; 6
	.db #0x09	; 9
	.db #0x0c	; 12
	.db #0xff	; 255
	.db #0xf1	; 241
	.db #0x00	; 0
	.db #0x51	; 81	'Q'
	.db #0x01	; 1
	.db #0x84	; 132
	.db #0x01	; 1
	.db #0xa7	; 167
	.db #0x01	; 1
	.db #0x8c	; 140
	.db #0x02	; 2
	.db #0xc8	; 200
	.db #0x02	; 2
	.db #0xee	; 238
	.db #0x02	; 2
	.db #0xd3	; 211
	.db #0x03	; 3
	.db #0x0f	; 15
	.db #0x04	; 4
	.db #0x35	; 53	'5'
	.db #0x04	; 4
	.db #0x8c	; 140
	.db #0x02	; 2
	.db #0x1a	; 26
	.db #0x05	; 5
	.db #0x41	; 65	'A'
	.db #0x05	; 5
	.db #0x26	; 38
	.db #0x06	; 6
	.db #0x63	; 99	'c'
	.db #0x06	; 6
	.db #0xfe	; 254
	.db #0x0c	; 12
	.db #0xcf	; 207
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x76	; 118	'v'
	.db #0x06	; 6
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7b	; 123
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7b	; 123
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0x00	; 0
	.db #0xf1	; 241
	.db #0x02	; 2
	.db #0xce	; 206
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x6a	; 106	'j'
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x6a	; 106	'j'
	.db #0xce	; 206
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x68	; 104	'h'
	.db #0xcc	; 204
	.db #0x68	; 104	'h'
	.db #0xce	; 206
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x6a	; 106	'j'
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x6a	; 106	'j'
	.db #0xce	; 206
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x68	; 104	'h'
	.db #0xcc	; 204
	.db #0x68	; 104	'h'
	.db #0xce	; 206
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x6a	; 106	'j'
	.db #0xc7	; 199
	.db #0x68	; 104	'h'
	.db #0xce	; 206
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x6a	; 106	'j'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x6d	; 109	'm'
	.db #0xc8	; 200
	.db #0x6a	; 106	'j'
	.db #0xcf	; 207
	.db #0x68	; 104	'h'
	.db #0xc8	; 200
	.db #0x6d	; 109	'm'
	.db #0x00	; 0
	.db #0xf0	; 240
	.db #0x04	; 4
	.db #0xc1	; 193
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x82	; 130
	.db #0xc2	; 194
	.db #0xd0	; 208
	.db #0xc3	; 195
	.db #0xd0	; 208
	.db #0xc4	; 196
	.db #0xd0	; 208
	.db #0xc5	; 197
	.db #0xd0	; 208
	.db #0xc6	; 198
	.db #0xd0	; 208
	.db #0xc7	; 199
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0xd0	; 208
	.db #0xc8	; 200
	.db #0xd0	; 208
	.db #0xc9	; 201
	.db #0xd0	; 208
	.db #0xca	; 202
	.db #0xd0	; 208
	.db #0xc5	; 197
	.db #0xd0	; 208
	.db #0xc4	; 196
	.db #0xd0	; 208
	.db #0xc3	; 195
	.db #0xd0	; 208
	.db #0xc2	; 194
	.db #0xd0	; 208
	.db #0x00	; 0
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x76	; 118	'v'
	.db #0x03	; 3
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x7b	; 123
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7b	; 123
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x7b	; 123
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7b	; 123
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x7b	; 123
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7b	; 123
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x7b	; 123
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7b	; 123
	.db #0x00	; 0
	.db #0xf1	; 241
	.db #0x02	; 2
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x6a	; 106	'j'
	.db #0xce	; 206
	.db #0x6a	; 106	'j'
	.db #0x42	; 66	'B'
	.db #0xcf	; 207
	.db #0x89	; 137
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x68	; 104	'h'
	.db #0xcd	; 205
	.db #0x68	; 104	'h'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x6a	; 106	'j'
	.db #0xce	; 206
	.db #0x6a	; 106	'j'
	.db #0x43	; 67	'C'
	.db #0xcf	; 207
	.db #0x8c	; 140
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x68	; 104	'h'
	.db #0xcd	; 205
	.db #0x68	; 104	'h'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x6a	; 106	'j'
	.db #0xce	; 206
	.db #0x6a	; 106	'j'
	.db #0x42	; 66	'B'
	.db #0xcf	; 207
	.db #0x89	; 137
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x68	; 104	'h'
	.db #0xcd	; 205
	.db #0x68	; 104	'h'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x6d	; 109	'm'
	.db #0xce	; 206
	.db #0x6d	; 109	'm'
	.db #0x44	; 68	'D'
	.db #0xcf	; 207
	.db #0x8e	; 142
	.db #0x41	; 65	'A'
	.db #0xce	; 206
	.db #0x68	; 104	'h'
	.db #0x00	; 0
	.db #0xf0	; 240
	.db #0x04	; 4
	.db #0xc3	; 195
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x82	; 130
	.db #0x85	; 133
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x82	; 130
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x80	; 128
	.db #0xcc	; 204
	.db #0x82	; 130
	.db #0xcd	; 205
	.db #0x80	; 128
	.db #0xcc	; 204
	.db #0x82	; 130
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x89	; 137
	.db #0xc8	; 200
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0xd0	; 208
	.db #0xcd	; 205
	.db #0x87	; 135
	.db #0xc8	; 200
	.db #0x89	; 137
	.db #0xcd	; 205
	.db #0x80	; 128
	.db #0xc8	; 200
	.db #0x87	; 135
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0x06	; 6
	.db #0xcb	; 203
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x76	; 118	'v'
	.db #0x03	; 3
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x79	; 121	'y'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x79	; 121	'y'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x79	; 121	'y'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x79	; 121	'y'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x79	; 121	'y'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x79	; 121	'y'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x79	; 121	'y'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x79	; 121	'y'
	.db #0x00	; 0
	.db #0xf1	; 241
	.db #0x02	; 2
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x66	; 102	'f'
	.db #0xce	; 206
	.db #0x66	; 102	'f'
	.db #0x45	; 69	'E'
	.db #0xcf	; 207
	.db #0x8a	; 138
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x64	; 100	'd'
	.db #0xcd	; 205
	.db #0x64	; 100	'd'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x66	; 102	'f'
	.db #0xce	; 206
	.db #0x66	; 102	'f'
	.db #0x46	; 70	'F'
	.db #0xcf	; 207
	.db #0x8c	; 140
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x64	; 100	'd'
	.db #0xcd	; 205
	.db #0x64	; 100	'd'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x66	; 102	'f'
	.db #0xce	; 206
	.db #0x66	; 102	'f'
	.db #0x45	; 69	'E'
	.db #0xcf	; 207
	.db #0x8a	; 138
	.db #0x41	; 65	'A'
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x64	; 100	'd'
	.db #0xcd	; 205
	.db #0x64	; 100	'd'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x68	; 104	'h'
	.db #0xce	; 206
	.db #0x68	; 104	'h'
	.db #0x47	; 71	'G'
	.db #0xcf	; 207
	.db #0x8e	; 142
	.db #0x41	; 65	'A'
	.db #0xce	; 206
	.db #0x6d	; 109	'm'
	.db #0x00	; 0
	.db #0xc5	; 197
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x87	; 135
	.db #0x80	; 128
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x82	; 130
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x80	; 128
	.db #0xcc	; 204
	.db #0x82	; 130
	.db #0xcd	; 205
	.db #0x80	; 128
	.db #0xcc	; 204
	.db #0x82	; 130
	.db #0x4c	; 76	'L'
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x89	; 137
	.db #0xc8	; 200
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0xd0	; 208
	.db #0x4f	; 79	'O'
	.db #0xcd	; 205
	.db #0x8c	; 140
	.db #0xc8	; 200
	.db #0x89	; 137
	.db #0xcd	; 205
	.db #0x87	; 135
	.db #0xc8	; 200
	.db #0x8c	; 140
	.db #0x87	; 135
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0x06	; 6
	.db #0xcb	; 203
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x76	; 118	'v'
	.db #0x03	; 3
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x7b	; 123
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7b	; 123
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x7b	; 123
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7b	; 123
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x7b	; 123
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7b	; 123
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x7b	; 123
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7d	; 125
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7b	; 123
	.db #0x00	; 0
	.db #0xc5	; 197
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x8c	; 140
	.db #0x87	; 135
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x82	; 130
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x80	; 128
	.db #0xcc	; 204
	.db #0x82	; 130
	.db #0xcd	; 205
	.db #0x80	; 128
	.db #0xcc	; 204
	.db #0x82	; 130
	.db #0x4c	; 76	'L'
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x89	; 137
	.db #0xc8	; 200
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0xd0	; 208
	.db #0x4f	; 79	'O'
	.db #0xcd	; 205
	.db #0x87	; 135
	.db #0xc8	; 200
	.db #0x89	; 137
	.db #0xcd	; 205
	.db #0x80	; 128
	.db #0xc8	; 200
	.db #0x87	; 135
	.db #0xcd	; 205
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0x06	; 6
	.db #0xcb	; 203
	.db #0x09	; 9
	.db #0xb1	; 177
	.db #0x01	; 1
	.db #0x76	; 118	'v'
	.db #0x03	; 3
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7d	; 125
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x79	; 121	'y'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x79	; 121	'y'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x79	; 121	'y'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x79	; 121	'y'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcf	; 207
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xce	; 206
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcd	; 205
	.db #0x79	; 121	'y'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xcc	; 204
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x79	; 121	'y'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xcb	; 203
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xca	; 202
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xc9	; 201
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xc8	; 200
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xc7	; 199
	.db #0x82	; 130
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x7e	; 126
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xc6	; 198
	.db #0x76	; 118	'v'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x82	; 130
	.db #0xd3	; 211
	.db #0x4e	; 78	'N'
	.db #0xc5	; 197
	.db #0x79	; 121	'y'
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x76	; 118	'v'
	.db #0xd6	; 214
	.db #0x4e	; 78	'N'
	.db #0xc4	; 196
	.db #0x7e	; 126
	.db #0xd4	; 212
	.db #0x4d	; 77	'M'
	.db #0x79	; 121	'y'
	.db #0x00	; 0
	.db #0xf1	; 241
	.db #0x02	; 2
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x66	; 102	'f'
	.db #0xce	; 206
	.db #0x66	; 102	'f'
	.db #0x48	; 72	'H'
	.db #0xcf	; 207
	.db #0x8e	; 142
	.db #0x41	; 65	'A'
	.db #0xcc	; 204
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x64	; 100	'd'
	.db #0xcd	; 205
	.db #0x64	; 100	'd'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x66	; 102	'f'
	.db #0xce	; 206
	.db #0x66	; 102	'f'
	.db #0x48	; 72	'H'
	.db #0xcf	; 207
	.db #0x8e	; 142
	.db #0x41	; 65	'A'
	.db #0xcc	; 204
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x64	; 100	'd'
	.db #0xcd	; 205
	.db #0x64	; 100	'd'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x66	; 102	'f'
	.db #0xce	; 206
	.db #0x66	; 102	'f'
	.db #0x48	; 72	'H'
	.db #0xcf	; 207
	.db #0x8e	; 142
	.db #0x41	; 65	'A'
	.db #0xcc	; 204
	.db #0xb1	; 177
	.db #0x02	; 2
	.db #0x64	; 100	'd'
	.db #0xcd	; 205
	.db #0x64	; 100	'd'
	.db #0xcf	; 207
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x68	; 104	'h'
	.db #0xcd	; 205
	.db #0x68	; 104	'h'
	.db #0xce	; 206
	.db #0xb1	; 177
	.db #0x08	; 8
	.db #0x6d	; 109	'm'
	.db #0x00	; 0
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0xd0	; 208
	.db #0xc8	; 200
	.db #0xb1	; 177
	.db #0x08	; 8
	.db #0xd0	; 208
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x80	; 128
	.db #0xc8	; 200
	.db #0x7e	; 126
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x82	; 130
	.db #0xc8	; 200
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x80	; 128
	.db #0xcd	; 205
	.db #0xb1	; 177
	.db #0x0c	; 12
	.db #0x85	; 133
	.db #0xc8	; 200
	.db #0xb1	; 177
	.db #0x04	; 4
	.db #0x82	; 130
	.db #0xc5	; 197
	.db #0x85	; 133
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x01	; 1
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x8d	; 141
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8c	; 140
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8b	; 139
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x8a	; 138
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x89	; 137
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x88	; 136
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0c	; 12
	.db #0x14	; 20
	.db #0x00	; 0
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8f	; 143
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8e	; 142
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0xfd	; 253
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x8d	; 141
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x08	; 8
	.db #0x03	; 3
	.db #0x4d	; 77	'M'
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0xca	; 202
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x87	; 135
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x84	; 132
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x83	; 131
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x82	; 130
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x81	; 129
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x08	; 8
	.db #0x01	; 1
	.db #0xc5	; 197
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x84	; 132
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x83	; 131
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x82	; 130
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x82	; 130
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x81	; 129
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x81	; 129
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x09	; 9
	.db #0x0a	; 10
	.db #0x01	; 1
	.db #0xca	; 202
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x01	; 1
	.db #0x89	; 137
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x87	; 135
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x84	; 132
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x83	; 131
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x82	; 130
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x81	; 129
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x08	; 8
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0xf9	; 249
	.db #0xf9	; 249
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0xfd	; 253
	.db #0xfd	; 253
	.db #0xf9	; 249
	.db #0xf9	; 249
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0xfb	; 251
	.db #0xfb	; 251
	.db #0xf7	; 247
	.db #0xf7	; 247
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0xfb	; 251
	.db #0xfb	; 251
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0xf9	; 249
	.db #0xf9	; 249
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0xfb	; 251
	.db #0xfb	; 251
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0xf7	; 247
	.db #0xf7	; 247
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0xfe	; 254
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x04	; 4
	.db #0x13	; 19
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
G$g_FaustoDynamicMenuText$0_0$0 == .
_g_FaustoDynamicMenuText:
	.ascii "KECARP OTSUAF 4202"
	.db 0x00
G$g_AssMsxDynamicMenuText$0_0$0 == .
_g_AssMsxDynamicMenuText:
	.ascii "ASSOCIAZIONE MSX  ITALIA"
	.db 0x00
	G$HideCursor$0$0	= .
	.globl	G$HideCursor$0$0
	C$sampradv.c$211$1_0$550	= .
	.globl	C$sampradv.c$211$1_0$550
;./sampradv.c:211: void HideCursor(){
;	---------------------------------
; Function HideCursor
; ---------------------------------
_HideCursor::
	C$sampradv.c$217$1_0$550	= .
	.globl	C$sampradv.c$217$1_0$550
;./sampradv.c:217: __endasm;
	di
	xor	a
	ld	(#0xFCA9),a
	ret
	C$sampradv.c$219$1_0$550	= .
	.globl	C$sampradv.c$219$1_0$550
;./sampradv.c:219: }
	C$sampradv.c$219$1_0$550	= .
	.globl	C$sampradv.c$219$1_0$550
	XG$HideCursor$0$0	= .
	.globl	XG$HideCursor$0$0
	ret
	G$PlayCoinSound$0$0	= .
	.globl	G$PlayCoinSound$0$0
	C$sampradv.c$222$1_0$551	= .
	.globl	C$sampradv.c$222$1_0$551
;./sampradv.c:222: void PlayCoinSound(){
;	---------------------------------
; Function PlayCoinSound
; ---------------------------------
_PlayCoinSound::
	C$sampradv.c$223$1_0$551	= .
	.globl	C$sampradv.c$223$1_0$551
;./sampradv.c:223: PlayBankSFX(9, 0);
	ld	l, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x09
	C$sampradv.c$224$1_0$551	= .
	.globl	C$sampradv.c$224$1_0$551
;./sampradv.c:224: }
	C$sampradv.c$224$1_0$551	= .
	.globl	C$sampradv.c$224$1_0$551
	XG$PlayCoinSound$0$0	= .
	.globl	XG$PlayCoinSound$0$0
	jp	_PlayBankSFX
	G$PutSamSprite$0$0	= .
	.globl	G$PutSamSprite$0$0
	C$sampradv.c$226$1_0$552	= .
	.globl	C$sampradv.c$226$1_0$552
;./sampradv.c:226: void PutSamSprite(){
;	---------------------------------
; Function PutSamSprite
; ---------------------------------
_PutSamSprite::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	push	af
	C$sampradv.c$228$2_0$552	= .
	.globl	C$sampradv.c$228$2_0$552
;./sampradv.c:228: u8 spriteColors[4]={14,9,4,15}; // Sprites colors
	ld	-4 (ix), #0x0e
	ld	-3 (ix), #0x09
	ld	-2 (ix), #0x04
	ld	-1 (ix), #0x0f
	C$sampradv.c$232$1_0$552	= .
	.globl	C$sampradv.c$232$1_0$552
;./sampradv.c:232: VDP_LoadSpritePattern(g_SamSpritesPatterns+g_SamSprite.active*128,0,12); // Put sprites pattern into VRAM
	ld	bc, #_g_SamSpritesPatterns+0
	ld	a, (#_g_SamSprite + 5)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	de, #0xc00
	push	de
	call	_VDP_LoadSpritePattern
	C$sampradv.c$234$3_0$554	= .
	.globl	C$sampradv.c$234$3_0$554
;./sampradv.c:234: for(u8 i=0;i<4;i++)
	ld	c, #0x00
00103$:
	ld	a, c
	sub	a, #0x04
	jr	NC, 00105$
	C$sampradv.c$236$3_0$554	= .
	.globl	C$sampradv.c$236$3_0$554
;./sampradv.c:236: VDP_SetSpriteSM1(i,g_SamSprite.location.x,g_SamSprite.location.y,i*4,spriteColors[i]);
	ld	e, c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	b, (hl)
	ld	a, c
	add	a, a
	add	a, a
	ld	hl, #_g_SamSprite + 2
	ld	d, (hl)
	ld	hl, #_g_SamSprite
	ld	l, (hl)
;	spillPairReg hl
	push	bc
	push	bc
	inc	sp
	push	af
	inc	sp
	push	de
	inc	sp
	ld	a, c
	call	_VDP_SetSpriteSM1
	pop	bc
	C$sampradv.c$234$2_0$553	= .
	.globl	C$sampradv.c$234$2_0$553
;./sampradv.c:234: for(u8 i=0;i<4;i++)
	inc	c
	jr	00103$
00105$:
	C$sampradv.c$238$2_0$552	= .
	.globl	C$sampradv.c$238$2_0$552
;./sampradv.c:238: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$238$2_0$552	= .
	.globl	C$sampradv.c$238$2_0$552
	XG$PutSamSprite$0$0	= .
	.globl	XG$PutSamSprite$0$0
	ret
	G$InitVDP$0$0	= .
	.globl	G$InitVDP$0$0
	C$sampradv.c$241$2_0$555	= .
	.globl	C$sampradv.c$241$2_0$555
;./sampradv.c:241: void InitVDP(){
;	---------------------------------
; Function InitVDP
; ---------------------------------
_InitVDP::
	C$sampradv.c$242$1_0$555	= .
	.globl	C$sampradv.c$242$1_0$555
;./sampradv.c:242: VDP_SetLayoutTable(VRAM_LAYOUT_TABLE);
	ld	hl, #0x1800
	call	_VDP_SetLayoutTable
	C$sampradv.c$243$1_0$555	= .
	.globl	C$sampradv.c$243$1_0$555
;./sampradv.c:243: VDP_SetColorTable(VRAM_COLOR_TABLE);
	ld	hl, #0x2000
	call	_VDP_SetColorTable
	C$sampradv.c$244$1_0$555	= .
	.globl	C$sampradv.c$244$1_0$555
;./sampradv.c:244: VDP_SetPatternTable(VRAM_PATTERN_TABLE);
	ld	hl, #0x0000
	call	_VDP_SetPatternTable
	C$sampradv.c$245$1_0$555	= .
	.globl	C$sampradv.c$245$1_0$555
;./sampradv.c:245: VDP_SetSpritePatternTable(VRAM_SPRITE_PATTERN);
	ld	hl, #0x3800
	call	_VDP_SetSpritePatternTable
	C$sampradv.c$246$1_0$555	= .
	.globl	C$sampradv.c$246$1_0$555
;./sampradv.c:246: VDP_SetSpriteAttributeTable(VRAM_SPRITE_ATTRIBUTE);
	ld	hl, #0x1b00
	C$sampradv.c$247$1_0$555	= .
	.globl	C$sampradv.c$247$1_0$555
;./sampradv.c:247: }
	C$sampradv.c$247$1_0$555	= .
	.globl	C$sampradv.c$247$1_0$555
	XG$InitVDP$0$0	= .
	.globl	XG$InitVDP$0$0
	jp	_VDP_SetSpriteAttributeTable
	G$PrintTileAt$0$0	= .
	.globl	G$PrintTileAt$0$0
	C$sampradv.c$250$1_0$557	= .
	.globl	C$sampradv.c$250$1_0$557
;./sampradv.c:250: void PrintTileAt(u8 x, u8 y, u8 tile){
;	---------------------------------
; Function PrintTileAt
; ---------------------------------
_PrintTileAt::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	c, a
	C$sampradv.c$251$1_0$557	= .
	.globl	C$sampradv.c$251$1_0$557
;./sampradv.c:251: u16 pos=VRAM_LAYOUT_TABLE+y*32+x;
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #0x1800
	add	hl, de
	ld	b, #0x00
	add	hl, bc
	ex	de, hl
	C$sampradv.c$252$1_0$557	= .
	.globl	C$sampradv.c$252$1_0$557
;./sampradv.c:252: VDP_Poke_16K(tile,pos);
	ld	a, 4 (ix)
	call	_VDP_Poke_16K
	C$sampradv.c$253$1_0$557	= .
	.globl	C$sampradv.c$253$1_0$557
;./sampradv.c:253: }
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
	G$GetTileAtSpritePosition$0$0	= .
	.globl	G$GetTileAtSpritePosition$0$0
	C$sampradv.c$256$1_0$559	= .
	.globl	C$sampradv.c$256$1_0$559
;./sampradv.c:256: u8 GetTileAtSpritePosition(u8 x, u8 y){
;	---------------------------------
; Function GetTileAtSpritePosition
; ---------------------------------
_GetTileAtSpritePosition::
	ld	e, a
	ld	c, l
	C$sampradv.c$257$1_0$559	= .
	.globl	C$sampradv.c$257$1_0$559
;./sampradv.c:257: return VDP_Peek_16K(VRAM_LAYOUT_TABLE+y/8*32+x/8);
	ld	b, #0x00
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, b
;	spillPairReg hl
;	spillPairReg hl
	bit	7, b
	jr	Z, 00103$
	ld	hl, #0x0007
	add	hl, bc
00103$:
	sra	h
	rr	l
	sra	h
	rr	l
	sra	h
	rr	l
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	c, l
	ld	a, h
	add	a, #0x18
	ld	b, a
	ld	d, #0x00
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	bit	7, d
	jr	Z, 00104$
	ld	hl, #0x0007
	add	hl, de
00104$:
	sra	h
	rr	l
	sra	h
	rr	l
	sra	h
	rr	l
	add	hl, bc
	C$sampradv.c$258$1_0$559	= .
	.globl	C$sampradv.c$258$1_0$559
;./sampradv.c:258: }
	C$sampradv.c$258$1_0$559	= .
	.globl	C$sampradv.c$258$1_0$559
	XG$GetTileAtSpritePosition$0$0	= .
	.globl	XG$GetTileAtSpritePosition$0$0
	jp	_VDP_Peek_16K
	G$WriteDynamicCharacter$0$0	= .
	.globl	G$WriteDynamicCharacter$0$0
	C$sampradv.c$261$1_0$561	= .
	.globl	C$sampradv.c$261$1_0$561
;./sampradv.c:261: bool WriteDynamicCharacter(u8 spriteOffset,u8 characterArrayPosition){
;	---------------------------------
; Function WriteDynamicCharacter
; ---------------------------------
_WriteDynamicCharacter::
	push	ix
	ld	ix,#0
	add	ix,sp
	dec	sp
	ld	c, a
	ld	-1 (ix), l
	C$sampradv.c$262$1_0$561	= .
	.globl	C$sampradv.c$262$1_0$561
;./sampradv.c:262: if(GetTileAtSpritePosition(g_SamSprite.location.x+spriteOffset,g_SamSprite.location.y)==DYNAMIC_TILE)
	ld	hl, #(_g_SamSprite + 2)
	ld	e, (hl)
	ld	a, (#_g_SamSprite + 0)
	add	a, c
	ld	b, a
	push	bc
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_GetTileAtSpritePosition
	pop	bc
	sub	a, #0xa1
	jr	NZ, 00107$
	C$sampradv.c$264$2_0$562	= .
	.globl	C$sampradv.c$264$2_0$562
;./sampradv.c:264: u16 vdpLayoutPosition=VRAM_LAYOUT_TABLE+g_SamSprite.location.y/8*32+(g_SamSprite.location.x+spriteOffset)/8+32;
	ld	hl, (#(_g_SamSprite + 2) + 0)
	srl	h
	rr	l
	srl	h
	rr	l
	srl	h
	rr	l
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ex	de,hl
	ld	hl, (#_g_SamSprite + 0)
	ld	b, #0x00
	add	hl, bc
	srl	h
	rr	l
	srl	h
	rr	l
	srl	h
	rr	l
	ld	bc, #0x1820
	add	hl, bc
	add	hl, de
	C$sampradv.c$265$2_0$562	= .
	.globl	C$sampradv.c$265$2_0$562
;./sampradv.c:265: if(VDP_Peek_16K(vdpLayoutPosition)==DYNAMIC_TILE)
;	spillPairReg hl
;	spillPairReg hl
	ld	e, l
	ld	d, h
;	spillPairReg hl
;	spillPairReg hl
	call	_VDP_Peek_16K
	sub	a, #0xa1
	jr	NZ, 00107$
	C$sampradv.c$267$3_0$563	= .
	.globl	C$sampradv.c$267$3_0$563
;./sampradv.c:267: if(g_SamSprite.location.y!=165)
	ld	hl, (#(_g_SamSprite + 2) + 0)
	ld	a, l
	sub	a, #0xa5
	or	a, h
	jr	Z, 00102$
	C$sampradv.c$270$4_0$564	= .
	.globl	C$sampradv.c$270$4_0$564
;./sampradv.c:270: VDP_Poke_16K(g_AssMsxDynamicMenuText[characterArrayPosition]-ASCII_CODES_OFFSET,vdpLayoutPosition);
	ld	bc, #_g_AssMsxDynamicMenuText+0
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, bc
	ld	a, (hl)
	add	a, #0xe1
	call	_VDP_Poke_16K
	jr	00103$
00102$:
	C$sampradv.c$274$4_0$565	= .
	.globl	C$sampradv.c$274$4_0$565
;./sampradv.c:274: VDP_Poke_16K(g_FaustoDynamicMenuText[characterArrayPosition]-ASCII_CODES_OFFSET,vdpLayoutPosition);
	ld	bc, #_g_FaustoDynamicMenuText+0
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, bc
	ld	a, (hl)
	add	a, #0xe1
	call	_VDP_Poke_16K
00103$:
	C$sampradv.c$277$3_0$563	= .
	.globl	C$sampradv.c$277$3_0$563
;./sampradv.c:277: return TRUE;
	ld	a, #0x01
	jr	00108$
00107$:
	C$sampradv.c$280$1_0$561	= .
	.globl	C$sampradv.c$280$1_0$561
;./sampradv.c:280: return FALSE;
	xor	a, a
00108$:
	C$sampradv.c$281$1_0$561	= .
	.globl	C$sampradv.c$281$1_0$561
;./sampradv.c:281: }
	inc	sp
	pop	ix
	C$sampradv.c$281$1_0$561	= .
	.globl	C$sampradv.c$281$1_0$561
	XG$WriteDynamicCharacter$0$0	= .
	.globl	XG$WriteDynamicCharacter$0$0
	ret
	G$ChangeSelectedMenuItem$0$0	= .
	.globl	G$ChangeSelectedMenuItem$0$0
	C$sampradv.c$284$1_0$567	= .
	.globl	C$sampradv.c$284$1_0$567
;./sampradv.c:284: void ChangeSelectedMenuItem(u8 direction){
;	---------------------------------
; Function ChangeSelectedMenuItem
; ---------------------------------
_ChangeSelectedMenuItem::
	C$sampradv.c$285$1_0$567	= .
	.globl	C$sampradv.c$285$1_0$567
;./sampradv.c:285: switch(direction){
	ld	c, a
	dec	a
	jr	Z, 00101$
	ld	a,c
	cp	a,#0x03
	jr	Z, 00108$
	cp	a,#0x05
	jp	Z,00115$
	sub	a, #0x07
	jp	Z,00122$
	ret
	C$sampradv.c$286$2_0$568	= .
	.globl	C$sampradv.c$286$2_0$568
;./sampradv.c:286: case CONTROLLER_DIRECTION_UP:
00101$:
	C$sampradv.c$287$2_0$568	= .
	.globl	C$sampradv.c$287$2_0$568
;./sampradv.c:287: if(g_Maze.type!=MAZE_TYPE_NORMAL && g_Maze.type!=MAZE_TYPE_XLARGE)
	ld	hl, #_g_Maze+1460
	ld	a, (hl)
	cp	a, #0x01
	ret	Z
	cp	a, #0x03
	ret	Z
	C$sampradv.c$289$3_0$569	= .
	.globl	C$sampradv.c$289$3_0$569
;./sampradv.c:289: if(g_Maze.type==MAZE_TYPE_LARGE){
	sub	a, #0x02
	jr	NZ, 00103$
	C$sampradv.c$290$4_0$570	= .
	.globl	C$sampradv.c$290$4_0$570
;./sampradv.c:290: g_Maze.type=MAZE_TYPE_NORMAL;
	ld	(hl), #0x01
	C$sampradv.c$291$4_0$570	= .
	.globl	C$sampradv.c$291$4_0$570
;./sampradv.c:291: PrintTileAt(6,14,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	C$sampradv.c$292$4_0$570	= .
	.globl	C$sampradv.c$292$4_0$570
;./sampradv.c:292: PrintTileAt(6,17,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	ret
00103$:
	C$sampradv.c$295$4_0$571	= .
	.globl	C$sampradv.c$295$4_0$571
;./sampradv.c:295: g_Maze.type=MAZE_TYPE_XLARGE;
	ld	(hl), #0x03
	C$sampradv.c$296$4_0$571	= .
	.globl	C$sampradv.c$296$4_0$571
;./sampradv.c:296: PrintTileAt(16,14,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x10
	call	_PrintTileAt
	C$sampradv.c$297$4_0$571	= .
	.globl	C$sampradv.c$297$4_0$571
;./sampradv.c:297: PrintTileAt(16,17,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x10
	call	_PrintTileAt
	C$sampradv.c$300$2_0$568	= .
	.globl	C$sampradv.c$300$2_0$568
;./sampradv.c:300: break;
	ret
	C$sampradv.c$301$2_0$568	= .
	.globl	C$sampradv.c$301$2_0$568
;./sampradv.c:301: case CONTROLLER_DIRECTION_RIGHT:
00108$:
	C$sampradv.c$302$2_0$568	= .
	.globl	C$sampradv.c$302$2_0$568
;./sampradv.c:302: if(g_Maze.type!=MAZE_TYPE_XLARGE && g_Maze.type!=MAZE_TYPE_BIGGEST)
	ld	hl, #_g_Maze+1460
	ld	a, (hl)
	cp	a, #0x03
	ret	Z
	cp	a, #0x04
	ret	Z
	C$sampradv.c$304$3_0$572	= .
	.globl	C$sampradv.c$304$3_0$572
;./sampradv.c:304: if(g_Maze.type==MAZE_TYPE_NORMAL){
	dec	a
	jr	NZ, 00110$
	C$sampradv.c$305$4_0$573	= .
	.globl	C$sampradv.c$305$4_0$573
;./sampradv.c:305: g_Maze.type=MAZE_TYPE_XLARGE;
	ld	(hl), #0x03
	C$sampradv.c$306$4_0$573	= .
	.globl	C$sampradv.c$306$4_0$573
;./sampradv.c:306: PrintTileAt(16,14,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x10
	call	_PrintTileAt
	C$sampradv.c$307$4_0$573	= .
	.globl	C$sampradv.c$307$4_0$573
;./sampradv.c:307: PrintTileAt(6,14,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	ret
00110$:
	C$sampradv.c$310$4_0$574	= .
	.globl	C$sampradv.c$310$4_0$574
;./sampradv.c:310: g_Maze.type=MAZE_TYPE_BIGGEST;
	ld	(hl), #0x04
	C$sampradv.c$311$4_0$574	= .
	.globl	C$sampradv.c$311$4_0$574
;./sampradv.c:311: PrintTileAt(16,17,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x10
	call	_PrintTileAt
	C$sampradv.c$312$4_0$574	= .
	.globl	C$sampradv.c$312$4_0$574
;./sampradv.c:312: PrintTileAt(6,17,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	C$sampradv.c$315$2_0$568	= .
	.globl	C$sampradv.c$315$2_0$568
;./sampradv.c:315: break;
	ret
	C$sampradv.c$316$2_0$568	= .
	.globl	C$sampradv.c$316$2_0$568
;./sampradv.c:316: case CONTROLLER_DIRECTION_DOWN:
00115$:
	C$sampradv.c$317$2_0$568	= .
	.globl	C$sampradv.c$317$2_0$568
;./sampradv.c:317: if(g_Maze.type!=MAZE_TYPE_LARGE && g_Maze.type!=MAZE_TYPE_BIGGEST){
	ld	hl, #_g_Maze+1460
	ld	a, (hl)
	cp	a, #0x02
	ret	Z
	cp	a, #0x04
	ret	Z
	C$sampradv.c$318$3_0$575	= .
	.globl	C$sampradv.c$318$3_0$575
;./sampradv.c:318: if(g_Maze.type==MAZE_TYPE_NORMAL){
	dec	a
	jr	NZ, 00117$
	C$sampradv.c$319$4_0$576	= .
	.globl	C$sampradv.c$319$4_0$576
;./sampradv.c:319: g_Maze.type=MAZE_TYPE_LARGE;
	ld	(hl), #0x02
	C$sampradv.c$320$4_0$576	= .
	.globl	C$sampradv.c$320$4_0$576
;./sampradv.c:320: PrintTileAt(6,17,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	C$sampradv.c$321$4_0$576	= .
	.globl	C$sampradv.c$321$4_0$576
;./sampradv.c:321: PrintTileAt(6,14,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	ret
00117$:
	C$sampradv.c$324$4_0$577	= .
	.globl	C$sampradv.c$324$4_0$577
;./sampradv.c:324: g_Maze.type=MAZE_TYPE_BIGGEST;
	ld	(hl), #0x04
	C$sampradv.c$325$4_0$577	= .
	.globl	C$sampradv.c$325$4_0$577
;./sampradv.c:325: PrintTileAt(16,17,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x10
	call	_PrintTileAt
	C$sampradv.c$326$4_0$577	= .
	.globl	C$sampradv.c$326$4_0$577
;./sampradv.c:326: PrintTileAt(16,14,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x10
	call	_PrintTileAt
	C$sampradv.c$329$2_0$568	= .
	.globl	C$sampradv.c$329$2_0$568
;./sampradv.c:329: break;
	ret
	C$sampradv.c$330$2_0$568	= .
	.globl	C$sampradv.c$330$2_0$568
;./sampradv.c:330: case CONTROLLER_DIRECTION_LEFT:
00122$:
	C$sampradv.c$331$2_0$568	= .
	.globl	C$sampradv.c$331$2_0$568
;./sampradv.c:331: if(g_Maze.type!=MAZE_TYPE_NORMAL && g_Maze.type!=MAZE_TYPE_LARGE){
	ld	hl, #_g_Maze+1460
	ld	a, (hl)
	cp	a, #0x01
	ret	Z
	cp	a, #0x02
	ret	Z
	C$sampradv.c$332$3_0$578	= .
	.globl	C$sampradv.c$332$3_0$578
;./sampradv.c:332: if(g_Maze.type==MAZE_TYPE_XLARGE)
	sub	a, #0x03
	jr	NZ, 00124$
	C$sampradv.c$334$4_0$579	= .
	.globl	C$sampradv.c$334$4_0$579
;./sampradv.c:334: g_Maze.type=MAZE_TYPE_NORMAL;
	ld	(hl), #0x01
	C$sampradv.c$335$4_0$579	= .
	.globl	C$sampradv.c$335$4_0$579
;./sampradv.c:335: PrintTileAt(6,14,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	C$sampradv.c$336$4_0$579	= .
	.globl	C$sampradv.c$336$4_0$579
;./sampradv.c:336: PrintTileAt(16,14,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x10
	call	_PrintTileAt
	ret
00124$:
	C$sampradv.c$339$4_0$580	= .
	.globl	C$sampradv.c$339$4_0$580
;./sampradv.c:339: g_Maze.type=MAZE_TYPE_LARGE;
	ld	(hl), #0x02
	C$sampradv.c$340$4_0$580	= .
	.globl	C$sampradv.c$340$4_0$580
;./sampradv.c:340: PrintTileAt(6,17,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	C$sampradv.c$341$4_0$580	= .
	.globl	C$sampradv.c$341$4_0$580
;./sampradv.c:341: PrintTileAt(16,17,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x10
	call	_PrintTileAt
	C$sampradv.c$345$1_0$567	= .
	.globl	C$sampradv.c$345$1_0$567
;./sampradv.c:345: }
	C$sampradv.c$346$1_0$567	= .
	.globl	C$sampradv.c$346$1_0$567
;./sampradv.c:346: }
	C$sampradv.c$346$1_0$567	= .
	.globl	C$sampradv.c$346$1_0$567
	XG$ChangeSelectedMenuItem$0$0	= .
	.globl	XG$ChangeSelectedMenuItem$0$0
	ret
	G$MusicOn$0$0	= .
	.globl	G$MusicOn$0$0
	C$sampradv.c$349$1_0$582	= .
	.globl	C$sampradv.c$349$1_0$582
;./sampradv.c:349: void MusicOn(u8 id){
;	---------------------------------
; Function MusicOn
; ---------------------------------
_MusicOn::
	ld	c, a
	C$sampradv.c$350$1_0$582	= .
	.globl	C$sampradv.c$350$1_0$582
;./sampradv.c:350: PT3_Init();                // Inizializza il Player PT3
	push	bc
	call	_PT3_Init
	pop	bc
;./sampradv.c:351: PT3_SetNoteTable(PT3_NT2); // Setta la tabella delle note
	ld	hl, #_PT3_NT2+0
	ld	(_PT3_NoteTable), hl
	C$sampradv.c$352$1_0$582	= .
	.globl	C$sampradv.c$352$1_0$582
;./sampradv.c:352: PT3_SetLoop(TRUE);
	push	bc
	ld	a, #0x01
	call	_PT3_SetLoop
	pop	bc
	C$sampradv.c$353$1_0$582	= .
	.globl	C$sampradv.c$353$1_0$582
;./sampradv.c:353: switch(id){
	ld	a, c
	or	a, a
	jr	Z, 00102$
	ld	a, c
	dec	a
	jr	Z, 00101$
	ld	a, c
	sub	a, #0x02
	jr	Z, 00104$
	ld	a, c
	sub	a, #0x03
	jr	Z, 00103$
	ret
	C$sampradv.c$354$2_0$583	= .
	.globl	C$sampradv.c$354$2_0$583
;./sampradv.c:354: case MUSIC_MAZE:
00101$:
	C$sampradv.c$355$2_0$583	= .
	.globl	C$sampradv.c$355$2_0$583
;./sampradv.c:355: PT3_InitSong(g_MazeMusic);
	C$sampradv.c$356$2_0$583	= .
	.globl	C$sampradv.c$356$2_0$583
;./sampradv.c:356: break;
	ld	hl, #_g_MazeMusic
	jp	_PT3_InitSong
	C$sampradv.c$357$2_0$583	= .
	.globl	C$sampradv.c$357$2_0$583
;./sampradv.c:357: case MUSIC_MENU:
00102$:
	C$sampradv.c$358$2_0$583	= .
	.globl	C$sampradv.c$358$2_0$583
;./sampradv.c:358: PT3_InitSong(g_MenuMusic);
	C$sampradv.c$359$2_0$583	= .
	.globl	C$sampradv.c$359$2_0$583
;./sampradv.c:359: break;
	ld	hl, #_g_MenuMusic
	jp	_PT3_InitSong
	C$sampradv.c$360$2_0$583	= .
	.globl	C$sampradv.c$360$2_0$583
;./sampradv.c:360: case MUSIC_WIN:
00103$:
	C$sampradv.c$361$2_0$583	= .
	.globl	C$sampradv.c$361$2_0$583
;./sampradv.c:361: PT3_InitSong(g_WinMusic);
	C$sampradv.c$362$2_0$583	= .
	.globl	C$sampradv.c$362$2_0$583
;./sampradv.c:362: break;
	ld	hl, #_g_WinMusic
	jp	_PT3_InitSong
	C$sampradv.c$363$2_0$583	= .
	.globl	C$sampradv.c$363$2_0$583
;./sampradv.c:363: case MUSIC_CHALLENGE:
00104$:
	C$sampradv.c$364$2_0$583	= .
	.globl	C$sampradv.c$364$2_0$583
;./sampradv.c:364: PT3_InitSong(g_ChallengeMusic);
	ld	hl, #_g_ChallengeMusic
	C$sampradv.c$366$1_0$582	= .
	.globl	C$sampradv.c$366$1_0$582
;./sampradv.c:366: }
	C$sampradv.c$368$1_0$582	= .
	.globl	C$sampradv.c$368$1_0$582
;./sampradv.c:368: }
	C$sampradv.c$368$1_0$582	= .
	.globl	C$sampradv.c$368$1_0$582
	XG$MusicOn$0$0	= .
	.globl	XG$MusicOn$0$0
	jp	_PT3_InitSong
	G$MusicOff$0$0	= .
	.globl	G$MusicOff$0$0
	C$sampradv.c$371$1_0$587	= .
	.globl	C$sampradv.c$371$1_0$587
;./sampradv.c:371: void MusicOff(){
;	---------------------------------
; Function MusicOff
; ---------------------------------
_MusicOff::
	C$sampradv.c$372$1_0$587	= .
	.globl	C$sampradv.c$372$1_0$587
;./sampradv.c:372: StopMusicPlayback();
	C$sampradv.c$373$1_0$587	= .
	.globl	C$sampradv.c$373$1_0$587
;./sampradv.c:373: }
	C$sampradv.c$373$1_0$587	= .
	.globl	C$sampradv.c$373$1_0$587
	XG$MusicOff$0$0	= .
	.globl	XG$MusicOff$0$0
	jp	_StopMusicPlayback
	G$InitNewMaze$0$0	= .
	.globl	G$InitNewMaze$0$0
	C$sampradv.c$376$1_0$589	= .
	.globl	C$sampradv.c$376$1_0$589
;./sampradv.c:376: void InitNewMaze(u8 waitingMessageX, u8 waitingMessageY){
;	---------------------------------
; Function InitNewMaze
; ---------------------------------
_InitNewMaze::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	push	af
	ld	-1 (ix), a
	ld	-2 (ix), l
	C$sampradv.c$378$1_0$589	= .
	.globl	C$sampradv.c$378$1_0$589
;./sampradv.c:378: switch (g_Maze.type)
	ld	hl, #_g_Maze + 1460
	ld	c, (hl)
	C$sampradv.c$382$1_0$589	= .
	.globl	C$sampradv.c$382$1_0$589
;./sampradv.c:382: g_Maze.size.y = 20;
	C$sampradv.c$378$1_0$589	= .
	.globl	C$sampradv.c$378$1_0$589
;./sampradv.c:378: switch (g_Maze.type)
	ld	a, c
	dec	a
	jr	Z, 00101$
	ld	a, c
	sub	a, #0x02
	jr	Z, 00102$
	ld	a, c
	sub	a, #0x03
	jr	Z, 00103$
	ld	a, c
	sub	a, #0x04
	jr	Z, 00104$
	jr	00105$
	C$sampradv.c$380$2_0$590	= .
	.globl	C$sampradv.c$380$2_0$590
;./sampradv.c:380: case MAZE_TYPE_NORMAL:
00101$:
	C$sampradv.c$381$2_0$590	= .
	.globl	C$sampradv.c$381$2_0$590
;./sampradv.c:381: g_Maze.size.x = 20;
	ld	hl, #0x0014
	ld	(_g_Maze), hl
	C$sampradv.c$382$2_0$590	= .
	.globl	C$sampradv.c$382$2_0$590
;./sampradv.c:382: g_Maze.size.y = 20;
	ld	((_g_Maze + 2)), hl
	C$sampradv.c$383$2_0$590	= .
	.globl	C$sampradv.c$383$2_0$590
;./sampradv.c:383: break;
	jr	00105$
	C$sampradv.c$384$2_0$590	= .
	.globl	C$sampradv.c$384$2_0$590
;./sampradv.c:384: case MAZE_TYPE_LARGE:
00102$:
	C$sampradv.c$385$2_0$590	= .
	.globl	C$sampradv.c$385$2_0$590
;./sampradv.c:385: g_Maze.size.x = 24;
	ld	hl, #0x0018
	ld	(_g_Maze), hl
	C$sampradv.c$386$2_0$590	= .
	.globl	C$sampradv.c$386$2_0$590
;./sampradv.c:386: g_Maze.size.y = 24;
	ld	((_g_Maze + 2)), hl
	C$sampradv.c$387$2_0$590	= .
	.globl	C$sampradv.c$387$2_0$590
;./sampradv.c:387: break;
	jr	00105$
	C$sampradv.c$388$2_0$590	= .
	.globl	C$sampradv.c$388$2_0$590
;./sampradv.c:388: case MAZE_TYPE_XLARGE:
00103$:
	C$sampradv.c$389$2_0$590	= .
	.globl	C$sampradv.c$389$2_0$590
;./sampradv.c:389: g_Maze.size.x = 28;
	ld	hl, #0x001c
	ld	(_g_Maze), hl
	C$sampradv.c$390$2_0$590	= .
	.globl	C$sampradv.c$390$2_0$590
;./sampradv.c:390: g_Maze.size.y = 28;
	ld	((_g_Maze + 2)), hl
	C$sampradv.c$391$2_0$590	= .
	.globl	C$sampradv.c$391$2_0$590
;./sampradv.c:391: break;
	jr	00105$
	C$sampradv.c$392$2_0$590	= .
	.globl	C$sampradv.c$392$2_0$590
;./sampradv.c:392: case MAZE_TYPE_BIGGEST:
00104$:
	C$sampradv.c$393$2_0$590	= .
	.globl	C$sampradv.c$393$2_0$590
;./sampradv.c:393: g_Maze.size.x = 38;
	ld	hl, #0x0026
	ld	(_g_Maze), hl
	C$sampradv.c$394$2_0$590	= .
	.globl	C$sampradv.c$394$2_0$590
;./sampradv.c:394: g_Maze.size.y = 38;
	ld	((_g_Maze + 2)), hl
	C$sampradv.c$396$1_0$589	= .
	.globl	C$sampradv.c$396$1_0$589
;./sampradv.c:396: }
00105$:
	C$sampradv.c$398$1_0$589	= .
	.globl	C$sampradv.c$398$1_0$589
;./sampradv.c:398: g_Maze.challengeTimeLeft=0;
	ld	hl, #0x0000
	ld	((_g_Maze + 1468)), hl
	C$sampradv.c$399$1_0$589	= .
	.globl	C$sampradv.c$399$1_0$589
;./sampradv.c:399: g_Maze.exitIsOpen=FALSE; //DEBUG (TRUE);
	ld	hl, #(_g_Maze + 1466)
	ld	(hl), #0x00
;./sampradv.c:401: Print_DrawTextAt(waitingMessageX,waitingMessageY," BUILDING STEP    1/2");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	a, -1 (ix)
	ld	(hl), a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	a, -2 (ix)
	ld	(hl), a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_2
	call	_Print_DrawText
	C$sampradv.c$403$5_0$594	= .
	.globl	C$sampradv.c$403$5_0$594
;./sampradv.c:403: for(u8 y=0;y<g_Maze.size.y;y++){
	ld	c, #0x00
00116$:
	ld	de, (#(_g_Maze + 2) + 0)
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
;	spillPairReg hl
;	spillPairReg hl
	xor	a, a
	ld	h, a
	sbc	hl, de
	jr	NC, 00107$
	C$sampradv.c$404$5_0$594	= .
	.globl	C$sampradv.c$404$5_0$594
;./sampradv.c:404: for(u8 x=0;x<g_Maze.size.x;x++){
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, bc
	add	hl, hl
	ex	de, hl
	ld	hl, #(_g_Maze + 8)
	add	hl, de
	ex	de, hl
	ld	b, #0x00
00113$:
	ld	hl, (#_g_Maze + 0)
	ld	-4 (ix), b
	ld	-3 (ix), #0x00
	ld	a, -4 (ix)
	sub	a, l
	ld	a, -3 (ix)
	sbc	a, h
	jr	NC, 00117$
	C$sampradv.c$405$5_0$594	= .
	.globl	C$sampradv.c$405$5_0$594
;./sampradv.c:405: g_Maze.grid[y][x]=WALL_TILE;
	ld	l, b
	ld	h, #0x00
	add	hl, de
	ld	(hl), #0x80
	C$sampradv.c$404$4_0$593	= .
	.globl	C$sampradv.c$404$4_0$593
;./sampradv.c:404: for(u8 x=0;x<g_Maze.size.x;x++){
	inc	b
	jr	00113$
00117$:
	C$sampradv.c$403$2_0$591	= .
	.globl	C$sampradv.c$403$2_0$591
;./sampradv.c:403: for(u8 y=0;y<g_Maze.size.y;y++){
	inc	c
	jr	00116$
00107$:
	C$sampradv.c$409$1_0$589	= .
	.globl	C$sampradv.c$409$1_0$589
;./sampradv.c:409: Math_SetRandomSeed8(g_SeedValue);
	ld	a, (_g_SeedValue+0)
	call	_Math_SetRandomSeed8
	C$sampradv.c$411$1_0$589	= .
	.globl	C$sampradv.c$411$1_0$589
;./sampradv.c:411: MazeCarve(1, 1); 
	ld	de, #0x0001
	ld	hl, #0x0001
	call	_MazeCarve
	C$sampradv.c$413$1_0$589	= .
	.globl	C$sampradv.c$413$1_0$589
;./sampradv.c:413: SetMazeCoin();
	call	_SetMazeCoin
	C$sampradv.c$415$1_0$589	= .
	.globl	C$sampradv.c$415$1_0$589
;./sampradv.c:415: g_RamVdpBuffer[0]=PATH_TILE;
	ld	hl, #_g_RamVdpBuffer
	ld	(hl), #0xa0
	C$sampradv.c$416$1_0$589	= .
	.globl	C$sampradv.c$416$1_0$589
;./sampradv.c:416: g_RamVdpBuffer[31]=PATH_TILE;
	ld	hl, #(_g_RamVdpBuffer + 31)
	ld	(hl), #0xa0
	C$sampradv.c$418$1_0$589	= .
	.globl	C$sampradv.c$418$1_0$589
;./sampradv.c:418: g_Maze.vdpsize.y=(g_Maze.size.y*3);
	ld	hl, (#(_g_Maze + 2) + 0)
	ld	c, l
	ld	b, h
	add	hl, hl
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	((_g_Maze + 6)), bc
	C$sampradv.c$419$1_0$589	= .
	.globl	C$sampradv.c$419$1_0$589
;./sampradv.c:419: g_Maze.vdpsize.x=(g_Maze.size.x*3);
	ld	hl, (#_g_Maze + 0)
	ld	e, l
	ld	d, h
	add	hl, hl
	add	hl, de
	ex	de, hl
	ld	((_g_Maze + 4)), de
	C$sampradv.c$420$1_0$589	= .
	.globl	C$sampradv.c$420$1_0$589
;./sampradv.c:420: g_Maze.vdplocation.y=g_Maze.vdpsize.y-22; // DEBUG (0); 
	ld	a, c
	add	a, #0xea
	ld	c, a
	ld	a, b
	adc	a, #0xff
	ld	b, a
	ld	((_g_Maze + 1458)), bc
	C$sampradv.c$421$1_0$589	= .
	.globl	C$sampradv.c$421$1_0$589
;./sampradv.c:421: g_Maze.vdplocation.x=g_Maze.vdpsize.x-31; //DEBUG (0); 
	ld	a, e
	add	a, #0xe1
	ld	c, a
	ld	a, d
	adc	a, #0xff
	ld	b, a
	ld	((_g_Maze + 1456)), bc
;./sampradv.c:423: Print_DrawTextAt(waitingMessageX,waitingMessageY," BUILDING STEP    2/2");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	a, -1 (ix)
	ld	(hl), a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	a, -2 (ix)
	ld	(hl), a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_3
	call	_Print_DrawText
	C$sampradv.c$425$1_0$589	= .
	.globl	C$sampradv.c$425$1_0$589
;./sampradv.c:425: Bios_ClearScreen(); 
	call	_Bios_ClearScreen
	C$sampradv.c$428$1_0$589	= .
	.globl	C$sampradv.c$428$1_0$589
;./sampradv.c:428: ClearMazeFooterInfo();
	call	_ClearMazeFooterInfo
	C$sampradv.c$430$1_0$589	= .
	.globl	C$sampradv.c$430$1_0$589
;./sampradv.c:430: MazeRedraw(); 
	call	_MazeRedraw
	C$sampradv.c$433$1_0$589	= .
	.globl	C$sampradv.c$433$1_0$589
;./sampradv.c:433: g_SamSprite.location.x=208; // DEBUG (36));
	ld	hl, #0x00d0
	ld	(_g_SamSprite), hl
	C$sampradv.c$434$1_0$589	= .
	.globl	C$sampradv.c$434$1_0$589
;./sampradv.c:434: g_SamSprite.location.y=123; // DEBUG (30);
	ld	l, #0x7b
	ld	((_g_SamSprite + 2)), hl
	C$sampradv.c$436$1_0$589	= .
	.globl	C$sampradv.c$436$1_0$589
;./sampradv.c:436: g_SamSprite.step=1;
	ld	hl, #(_g_SamSprite + 4)
	ld	(hl), #0x01
	C$sampradv.c$437$1_0$589	= .
	.globl	C$sampradv.c$437$1_0$589
;./sampradv.c:437: g_SamSprite.active=SAM_SPRITE_FRONT_STOPPED;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x00
	C$sampradv.c$438$1_0$589	= .
	.globl	C$sampradv.c$438$1_0$589
;./sampradv.c:438: g_SamSprite.old=SAM_SPRITE_FRONT_STOPPED;
	ld	hl, #(_g_SamSprite + 6)
	ld	(hl), #0x00
	C$sampradv.c$439$1_0$589	= .
	.globl	C$sampradv.c$439$1_0$589
;./sampradv.c:439: SamAllMoveAllowed();
	call	_SamAllMoveAllowed
	C$sampradv.c$440$1_0$589	= .
	.globl	C$sampradv.c$440$1_0$589
;./sampradv.c:440: PutSamSprite();
	call	_PutSamSprite
	C$sampradv.c$441$1_0$589	= .
	.globl	C$sampradv.c$441$1_0$589
;./sampradv.c:441: ShowMazeFooterInfo();
	call	_ShowMazeFooterInfo
	C$sampradv.c$442$1_0$589	= .
	.globl	C$sampradv.c$442$1_0$589
;./sampradv.c:442: GameLoop(); 
	call	_GameLoop
	C$sampradv.c$443$1_0$589	= .
	.globl	C$sampradv.c$443$1_0$589
;./sampradv.c:443: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$443$1_0$589	= .
	.globl	C$sampradv.c$443$1_0$589
	XG$InitNewMaze$0$0	= .
	.globl	XG$InitNewMaze$0$0
	ret
Fsampradv$__str_2$0_0$0 == .
___str_2:
	.ascii " BUILDING STEP    1/2"
	.db 0x00
Fsampradv$__str_3$0_0$0 == .
___str_3:
	.ascii " BUILDING STEP    2/2"
	.db 0x00
	G$ShowMazeFooterInfo$0$0	= .
	.globl	G$ShowMazeFooterInfo$0$0
	C$sampradv.c$446$1_0$607	= .
	.globl	C$sampradv.c$446$1_0$607
;./sampradv.c:446: void ShowMazeFooterInfo(){
;	---------------------------------
; Function ShowMazeFooterInfo
; ---------------------------------
_ShowMazeFooterInfo::
	C$sampradv.c$447$1_0$607	= .
	.globl	C$sampradv.c$447$1_0$607
;./sampradv.c:447: if(g_Maze.challengeTimeLeft>0){
	ld	bc, #_g_Maze + 1468
	ld	l, c
	ld	h, b
	ld	a, (hl)
	inc	hl
	or	a, (hl)
	jr	Z, 00105$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x01
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x16
	C$sampradv.c$449$2_0$608	= .
	.globl	C$sampradv.c$449$2_0$608
;./sampradv.c:449: Print_DrawFormat("CHALLENGE TIME LEFT: %u  ", g_Maze.challengeTimeLeft);	
	ld	l, c
	ld	h, b
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	push	bc
	ld	hl, #___str_4
	push	hl
	call	_Print_DrawFormat
	pop	af
	pop	af
	ret
00105$:
	C$sampradv.c$452$2_0$609	= .
	.globl	C$sampradv.c$452$2_0$609
;./sampradv.c:452: ClearMazeFooterInfo();
	call	_ClearMazeFooterInfo
;./sampradv.c:453: Print_DrawTextAt(20,22,"[ESC] ABORT");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	bc, #_g_PrintData + 5
	ld	a, #0x14
	ld	(bc), a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x16
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	push	bc
	ld	hl, #___str_5
	call	_Print_DrawText
	pop	bc
	C$sampradv.c$454$2_0$609	= .
	.globl	C$sampradv.c$454$2_0$609
;./sampradv.c:454: if(g_Maze.exitIsOpen==TRUE){
	ld	a, (#_g_Maze + 1466)
	dec	a
	jr	NZ, 00102$
;./sampradv.c:455: Print_DrawTextAt(1,22,"     EXIT OPENED");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	a, #0x01
	ld	(bc), a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x16
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_6
	call	_Print_DrawText
	C$sampradv.c$456$3_0$610	= .
	.globl	C$sampradv.c$456$3_0$610
;./sampradv.c:456: ShowBigCoin(1,21);
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	jp	_ShowBigCoin
00102$:
;./sampradv.c:459: Print_DrawTextAt(1,22,"EXIT CLOSED");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	a, #0x01
	ld	(bc), a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x16
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_7
	C$sampradv.c$459$1_0$607	= .
	.globl	C$sampradv.c$459$1_0$607
;./sampradv.c:459: Print_DrawTextAt(1,22,"EXIT CLOSED");
	C$sampradv.c$463$1_0$607	= .
	.globl	C$sampradv.c$463$1_0$607
;./sampradv.c:463: }
	C$sampradv.c$463$1_0$607	= .
	.globl	C$sampradv.c$463$1_0$607
	XG$ShowMazeFooterInfo$0$0	= .
	.globl	XG$ShowMazeFooterInfo$0$0
	jp	_Print_DrawText
Fsampradv$__str_4$0_0$0 == .
___str_4:
	.ascii "CHALLENGE TIME LEFT: %u  "
	.db 0x00
Fsampradv$__str_5$0_0$0 == .
___str_5:
	.ascii "[ESC] ABORT"
	.db 0x00
Fsampradv$__str_6$0_0$0 == .
___str_6:
	.ascii "     EXIT OPENED"
	.db 0x00
Fsampradv$__str_7$0_0$0 == .
___str_7:
	.ascii "EXIT CLOSED"
	.db 0x00
	G$ShowBigCoin$0$0	= .
	.globl	G$ShowBigCoin$0$0
	C$sampradv.c$466$1_0$634	= .
	.globl	C$sampradv.c$466$1_0$634
;./sampradv.c:466: void ShowBigCoin(u8 x, u8 y){
;	---------------------------------
; Function ShowBigCoin
; ---------------------------------
_ShowBigCoin::
	ld	d, a
	ld	b, l
	C$sampradv.c$467$1_0$634	= .
	.globl	C$sampradv.c$467$1_0$634
;./sampradv.c:467: PrintTileAt(x,y,BIGCOIN1_TALE);
	push	bc
	push	de
	ld	a, #0x70
	push	af
	inc	sp
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, d
	call	_PrintTileAt
	pop	de
	pop	bc
	C$sampradv.c$468$1_0$634	= .
	.globl	C$sampradv.c$468$1_0$634
;./sampradv.c:468: PrintTileAt(x+1,y,BIGCOIN2_TALE);
	ld	c, d
	ld	e, c
	inc	e
	push	bc
	push	de
	ld	a, #0x71
	push	af
	inc	sp
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PrintTileAt
	pop	de
	pop	bc
	C$sampradv.c$469$1_0$634	= .
	.globl	C$sampradv.c$469$1_0$634
;./sampradv.c:469: PrintTileAt(x+2,y,BIGCOIN3_TALE);
	inc	c
	inc	c
	push	bc
	push	de
	ld	a, #0x72
	push	af
	inc	sp
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	de
	pop	bc
	C$sampradv.c$470$1_0$634	= .
	.globl	C$sampradv.c$470$1_0$634
;./sampradv.c:470: PrintTileAt(x,y+1,BIGCOIN4_TALE);
	ld	h, b
;	spillPairReg hl
;	spillPairReg hl
	inc	h
	push	hl
	push	bc
	push	de
	ld	a, #0x73
	push	af
	inc	sp
	ld	l, h
;	spillPairReg hl
;	spillPairReg hl
	ld	a, d
	call	_PrintTileAt
	pop	de
	pop	bc
	pop	hl
	C$sampradv.c$471$1_0$634	= .
	.globl	C$sampradv.c$471$1_0$634
;./sampradv.c:471: PrintTileAt(x+1,y+1,BIGCOIN5_TALE);
	push	hl
	push	bc
	push	de
	ld	a, #0x74
	push	af
	inc	sp
	ld	l, h
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PrintTileAt
	pop	de
	pop	bc
	pop	hl
	C$sampradv.c$472$1_0$634	= .
	.globl	C$sampradv.c$472$1_0$634
;./sampradv.c:472: PrintTileAt(x+2,y+1,BIGCOIN6_TALE);
	push	bc
	push	de
	ld	a, #0x75
	push	af
	inc	sp
	ld	l, h
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	de
	pop	bc
	C$sampradv.c$473$1_0$634	= .
	.globl	C$sampradv.c$473$1_0$634
;./sampradv.c:473: PrintTileAt(x,y+2,BIGCOIN7_TALE);
	inc	b
	inc	b
	push	bc
	push	de
	ld	a, #0x76
	push	af
	inc	sp
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, d
	call	_PrintTileAt
	pop	de
	pop	bc
	C$sampradv.c$474$1_0$634	= .
	.globl	C$sampradv.c$474$1_0$634
;./sampradv.c:474: PrintTileAt(x+1,y+2,BIGCOIN8_TALE);
	push	bc
	ld	a, #0x77
	push	af
	inc	sp
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PrintTileAt
	pop	bc
	C$sampradv.c$475$1_0$634	= .
	.globl	C$sampradv.c$475$1_0$634
;./sampradv.c:475: PrintTileAt(x+2,y+2,BIGCOIN9_TALE);
	ld	a, #0x78
	push	af
	inc	sp
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	C$sampradv.c$476$1_0$634	= .
	.globl	C$sampradv.c$476$1_0$634
;./sampradv.c:476: }
	C$sampradv.c$476$1_0$634	= .
	.globl	C$sampradv.c$476$1_0$634
	XG$ShowBigCoin$0$0	= .
	.globl	XG$ShowBigCoin$0$0
	ret
	G$MazeCarve$0$0	= .
	.globl	G$MazeCarve$0$0
	C$sampradv.c$478$1_0$636	= .
	.globl	C$sampradv.c$478$1_0$636
;./sampradv.c:478: void MazeCarve(u16 posX, u16 posY){
;	---------------------------------
; Function MazeCarve
; ---------------------------------
_MazeCarve::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	iy, #-39
	add	iy, sp
	ld	sp, iy
	ld	-3 (ix), l
	ld	-2 (ix), h
	ld	-5 (ix), e
	ld	-4 (ix), d
	C$sampradv.c$486$1_0$636	= .
	.globl	C$sampradv.c$486$1_0$636
;./sampradv.c:486: dirs[0][0]=1;
	ld	-37 (ix), #0x01
	ld	-36 (ix), #0
	C$sampradv.c$487$1_0$636	= .
	.globl	C$sampradv.c$487$1_0$636
;./sampradv.c:487: dirs[0][1]=0;
	xor	a, a
	ld	-35 (ix), a
	ld	-34 (ix), a
	C$sampradv.c$489$1_0$636	= .
	.globl	C$sampradv.c$489$1_0$636
;./sampradv.c:489: dirs[1][0]=(int)-1;
	ld	-33 (ix), #0xff
	ld	-32 (ix), #0xff
	C$sampradv.c$490$1_0$636	= .
	.globl	C$sampradv.c$490$1_0$636
;./sampradv.c:490: dirs[1][1]=0;
	xor	a, a
	ld	-31 (ix), a
	ld	-30 (ix), a
	C$sampradv.c$492$1_0$636	= .
	.globl	C$sampradv.c$492$1_0$636
;./sampradv.c:492: dirs[2][0]=0;
	xor	a, a
	ld	-29 (ix), a
	ld	-28 (ix), a
	C$sampradv.c$493$1_0$636	= .
	.globl	C$sampradv.c$493$1_0$636
;./sampradv.c:493: dirs[2][1]=1;
	ld	-27 (ix), #0x01
	ld	-26 (ix), #0
	C$sampradv.c$495$1_0$636	= .
	.globl	C$sampradv.c$495$1_0$636
;./sampradv.c:495: dirs[3][0]=0;
	xor	a, a
	ld	-25 (ix), a
	ld	-24 (ix), a
	C$sampradv.c$496$1_0$636	= .
	.globl	C$sampradv.c$496$1_0$636
;./sampradv.c:496: dirs[3][1]=(int)-1;
	ld	-23 (ix), #0xff
	ld	-22 (ix), #0xff
	C$sampradv.c$499$1_0$636	= .
	.globl	C$sampradv.c$499$1_0$636
;./sampradv.c:499: order[0]=0;
	xor	a, a
	ld	-21 (ix), a
	ld	-20 (ix), a
	C$sampradv.c$500$1_0$636	= .
	.globl	C$sampradv.c$500$1_0$636
;./sampradv.c:500: order[1]=1;
	ld	-19 (ix), #0x01
	ld	-18 (ix), #0
	C$sampradv.c$501$1_0$636	= .
	.globl	C$sampradv.c$501$1_0$636
;./sampradv.c:501: order[2]=2;
	ld	-17 (ix), #0x02
	ld	-16 (ix), #0
	C$sampradv.c$502$1_0$636	= .
	.globl	C$sampradv.c$502$1_0$636
;./sampradv.c:502: order[3]=3;
	ld	-15 (ix), #0x03
	ld	-14 (ix), #0
	C$sampradv.c$505$2_0$636	= .
	.globl	C$sampradv.c$505$2_0$636
;./sampradv.c:505: for (u8 i = 0; i < 4; i++) {
	ld	-1 (ix), #0x00
00111$:
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	NC, 00101$
;./sampradv.c:506: u8 r = Math_GetRandomRange8(0,3);
	call	_Math_GetRandom8
	ld	-6 (ix), a
	ld	-7 (ix), a
	ld	-6 (ix), #0x00
	ld	de, #0x0003
	ld	l, -7 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	call	__modsint
	C$sampradv.c$507$3_0$638	= .
	.globl	C$sampradv.c$507$3_0$638
;./sampradv.c:507: u8 s = order[i];
	ld	l, -1 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	ld	c, l
	ld	b, h
	ld	hl, #18
	add	hl, sp
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	a, (bc)
	ld	-8 (ix), a
	C$sampradv.c$508$3_0$638	= .
	.globl	C$sampradv.c$508$3_0$638
;./sampradv.c:508: order[i] = order[r];
	ld	d, #0x00
	ex	de, hl
	add	hl, hl
	ex	de, hl
	push	de
	ld	hl, #20
	add	hl, sp
	add	hl, de
	pop	de
	ex	de, hl
	ld	a, (de)
	ld	-7 (ix), a
	inc	de
	ld	a, (de)
	ld	-6 (ix), a
	dec	de
	ld	a, -7 (ix)
	ld	(bc), a
	inc	bc
	ld	a, -6 (ix)
	ld	(bc), a
	C$sampradv.c$509$3_0$638	= .
	.globl	C$sampradv.c$509$3_0$638
;./sampradv.c:509: order[r] = s;
	ld	a, -8 (ix)
	ld	b, #0x00
	ld	(de), a
	inc	de
	ld	a, b
	ld	(de), a
	C$sampradv.c$505$2_0$637	= .
	.globl	C$sampradv.c$505$2_0$637
;./sampradv.c:505: for (u8 i = 0; i < 4; i++) {
	inc	-1 (ix)
	jr	00111$
00101$:
	C$sampradv.c$513$3_0$640	= .
	.globl	C$sampradv.c$513$3_0$640
;./sampradv.c:513: for (u8 i = 0; i < 4; i++) {
	ld	-1 (ix), #0x00
00114$:
	ld	a, -1 (ix)
	sub	a, #0x04
	jp	NC, 00116$
	C$sampradv.c$514$3_0$640	= .
	.globl	C$sampradv.c$514$3_0$640
;./sampradv.c:514: u16 nx = posX + dirs[order[i]][0] * 2;
	ld	a, -1 (ix)
	ld	-7 (ix), a
	ld	-6 (ix), #0x00
	sla	-7 (ix)
	rl	-6 (ix)
	ld	e, -7 (ix)
	ld	d, -6 (ix)
	ld	hl, #18
	add	hl, sp
	add	hl, de
	ld	-13 (ix), l
	ld	-12 (ix), h
	ld	a, (hl)
	ld	-7 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-6 (ix), a
	ld	a, -7 (ix)
	ld	-9 (ix), a
	ld	a, -6 (ix)
	ld	-8 (ix), a
	ld	b, #0x02
00166$:
	sla	-9 (ix)
	rl	-8 (ix)
	djnz	00166$
	ld	e, -9 (ix)
	ld	d, -8 (ix)
	ld	hl, #2
	add	hl, sp
	add	hl, de
	ld	-7 (ix), l
	ld	-6 (ix), h
	ld	a, (hl)
	ld	-9 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-8 (ix), a
	sla	-9 (ix)
	rl	-8 (ix)
	ld	a, -3 (ix)
	ld	-39 (ix), a
	ld	a, -2 (ix)
	ld	-38 (ix), a
	ld	a, -9 (ix)
	ld	-11 (ix), a
	ld	a, -8 (ix)
	ld	-10 (ix), a
	ld	a, -39 (ix)
	add	a, -11 (ix)
	ld	-9 (ix), a
	ld	a, -38 (ix)
	adc	a, -10 (ix)
	ld	-8 (ix), a
	ld	a, -9 (ix)
	ld	-11 (ix), a
	ld	a, -8 (ix)
	ld	-10 (ix), a
	C$sampradv.c$515$3_0$640	= .
	.globl	C$sampradv.c$515$3_0$640
;./sampradv.c:515: u16 ny = posY + dirs[order[i]][1] * 2;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	inc	hl
	inc	hl
	ld	a, (hl)
	ld	-7 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-6 (ix), a
	sla	-7 (ix)
	rl	-6 (ix)
	ld	a, -5 (ix)
	ld	-9 (ix), a
	ld	a, -4 (ix)
	ld	-8 (ix), a
	ld	a, -7 (ix)
	ld	-39 (ix), a
	ld	a, -6 (ix)
	ld	-38 (ix), a
	ld	a, -39 (ix)
	add	a, -9 (ix)
	ld	-7 (ix), a
	ld	a, -38 (ix)
	adc	a, -8 (ix)
	ld	-6 (ix), a
	C$sampradv.c$517$3_0$640	= .
	.globl	C$sampradv.c$517$3_0$640
;./sampradv.c:517: if (nx > 0 && nx < g_Maze.size.x - 1 && ny > 0 && ny < g_Maze.size.y - 1 && g_Maze.grid[ny][nx] == WALL_TILE) {
	ld	a, -10 (ix)
	or	a, -11 (ix)
	jp	Z, 00115$
	ld	bc, (#_g_Maze + 0)
	dec	bc
	ld	l, -11 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, -10 (ix)
;	spillPairReg hl
;	spillPairReg hl
	xor	a, a
	sbc	hl, bc
	jp	NC, 00115$
	ld	a, -6 (ix)
	or	a, -7 (ix)
	jr	Z, 00115$
	ld	bc, (#_g_Maze + 2)
	dec	bc
	ld	l, -7 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	xor	a, a
	sbc	hl, bc
	jr	NC, 00115$
	ld	c, -7 (ix)
	ld	b, -6 (ix)
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, bc
	add	hl, hl
	ld	de, #(_g_Maze + 8)
	add	hl, de
	ld	e, -11 (ix)
	ld	d, -10 (ix)
	add	hl, de
	ld	a, (hl)
	sub	a, #0x80
	jr	NZ, 00115$
	C$sampradv.c$519$4_0$641	= .
	.globl	C$sampradv.c$519$4_0$641
;./sampradv.c:519: g_Maze.grid[ny][nx] = PATH_TILE;
	ld	(hl), #0xa0
	C$sampradv.c$520$4_0$641	= .
	.globl	C$sampradv.c$520$4_0$641
;./sampradv.c:520: g_Maze.grid[posY + dirs[order[i]][1]][posX + dirs[order[i]][0]] = PATH_TILE;
	ld	l, -13 (ix)
	ld	h, -12 (ix)
	ld	a, (hl)
	inc	hl
	ld	h, (hl)
;	spillPairReg hl
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	ld	c, l
	ld	b, h
	ld	hl, #2
	add	hl, sp
	add	hl, bc
;	spillPairReg hl
;	spillPairReg hl
	ld	c,l
	ld	b,h
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	add	hl, de
	ld	e, l
	ld	d, h
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, de
	add	hl, hl
	ex	de, hl
	ld	hl, #(_g_Maze + 8)
	add	hl, de
	ex	de, hl
	ld	l, -3 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (bc)
	add	a, l
	ld	l, a
	ld	h, #0x00
	add	hl, de
	ld	(hl), #0xa0
	C$sampradv.c$523$4_0$641	= .
	.globl	C$sampradv.c$523$4_0$641
;./sampradv.c:523: MazeCarve(nx, ny);
	ld	e, -7 (ix)
	ld	d, -6 (ix)
	ld	l, -11 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, -10 (ix)
;	spillPairReg hl
;	spillPairReg hl
	call	_MazeCarve
00115$:
	C$sampradv.c$513$2_0$639	= .
	.globl	C$sampradv.c$513$2_0$639
;./sampradv.c:513: for (u8 i = 0; i < 4; i++) {
	inc	-1 (ix)
	jp	00114$
00116$:
	C$sampradv.c$526$2_0$636	= .
	.globl	C$sampradv.c$526$2_0$636
;./sampradv.c:526: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$526$2_0$636	= .
	.globl	C$sampradv.c$526$2_0$636
	XG$MazeCarve$0$0	= .
	.globl	XG$MazeCarve$0$0
	ret
	G$MazeRedraw$0$0	= .
	.globl	G$MazeRedraw$0$0
	C$sampradv.c$529$2_0$645	= .
	.globl	C$sampradv.c$529$2_0$645
;./sampradv.c:529: void MazeRedraw(){
;	---------------------------------
; Function MazeRedraw
; ---------------------------------
_MazeRedraw::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	hl, #-14
	add	hl, sp
	ld	sp, hl
	C$sampradv.c$530$2_0$645	= .
	.globl	C$sampradv.c$530$2_0$645
;./sampradv.c:530: u8 row=0;
	ld	-14 (ix), #0x00
	C$sampradv.c$532$1_0$645	= .
	.globl	C$sampradv.c$532$1_0$645
;./sampradv.c:532: u16 ystart=g_Maze.vdplocation.y/3;
	ld	hl, (#_g_Maze + 1458)
	push	hl
	ld	de, #0x0003
	call	__divuint
	ld	c, e
	ld	b, d
	pop	hl
	C$sampradv.c$533$1_0$645	= .
	.globl	C$sampradv.c$533$1_0$645
;./sampradv.c:533: u16 yend=(g_Maze.vdplocation.y+21)/3;
	ld	de, #0x0015
	add	hl, de
	push	bc
	ld	de, #0x0003
	call	__divuint
	pop	bc
	ld	-13 (ix), e
	ld	-12 (ix), d
	C$sampradv.c$534$1_0$645	= .
	.globl	C$sampradv.c$534$1_0$645
;./sampradv.c:534: u16 xstart=g_Maze.vdplocation.x/3;
	ld	hl, (#_g_Maze + 1456)
	push	hl
	push	bc
	ld	de, #0x0003
	call	__divuint
	pop	bc
	pop	hl
	ld	-11 (ix), e
	C$sampradv.c$535$1_0$645	= .
	.globl	C$sampradv.c$535$1_0$645
;./sampradv.c:535: u16 xend=(g_Maze.vdplocation.x+30)/3;
	ld	de, #0x001e
	add	hl, de
	push	bc
	ld	de, #0x0003
	call	__divuint
	pop	bc
	ld	-10 (ix), e
	ld	-9 (ix), d
	C$sampradv.c$538$1_0$645	= .
	.globl	C$sampradv.c$538$1_0$645
;./sampradv.c:538: g_GameSamWalkingSpeed=6;	// Reset walking sprite delay time
	ld	hl, #_g_GameSamWalkingSpeed
	ld	(hl), #0x06
	C$sampradv.c$541$8_0$652	= .
	.globl	C$sampradv.c$541$8_0$652
;./sampradv.c:541: for (u16 y=ystart;y<yend;y++)
	ld	-3 (ix), c
	ld	-2 (ix), b
00129$:
	ld	a, -3 (ix)
	sub	a, -13 (ix)
	ld	a, -2 (ix)
	sbc	a, -12 (ix)
	jp	NC, 00117$
	C$sampradv.c$544$4_0$647	= .
	.globl	C$sampradv.c$544$4_0$647
;./sampradv.c:544: u8 coinColumn=100;
	ld	-8 (ix), #0x64
	C$sampradv.c$545$3_0$647	= .
	.globl	C$sampradv.c$545$3_0$647
;./sampradv.c:545: col=1;
	ld	-4 (ix), #0x01
	C$sampradv.c$546$5_0$648	= .
	.globl	C$sampradv.c$546$5_0$648
;./sampradv.c:546: for(u8 x=xstart;x<xend;x++){
	ld	a, -11 (ix)
	ld	-1 (ix), a
	ld	c, -3 (ix)
	ld	b, -2 (ix)
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, bc
	add	hl, hl
	ex	de, hl
	ld	hl, #(_g_Maze + 8)
	add	hl, de
	ex	de, hl
00123$:
	ld	a, -1 (ix)
	ld	b, #0x00
	sub	a, -10 (ix)
	ld	a, b
	sbc	a, -9 (ix)
	jr	NC, 00110$
	C$sampradv.c$547$7_0$651	= .
	.globl	C$sampradv.c$547$7_0$651
;./sampradv.c:547: for(u8 s=0;s<3;s++){
	ld	a, -1 (ix)
	add	a, e
	ld	-7 (ix), a
	ld	a, #0x00
	adc	a, d
	ld	-6 (ix), a
	ld	c, -4 (ix)
	ld	b, #0x00
00120$:
	ld	a, b
	sub	a, #0x03
	jr	NC, 00146$
	C$sampradv.c$549$7_0$651	= .
	.globl	C$sampradv.c$549$7_0$651
;./sampradv.c:549: g_RamVdpBuffer[col]=g_Maze.grid[y][x];
	ld	a, c
	add	a, #<(_g_RamVdpBuffer)
	ld	-5 (ix), a
	ld	a, #0x00
	adc	a, #>(_g_RamVdpBuffer)
	ld	-4 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	(hl), a
	C$sampradv.c$550$7_0$651	= .
	.globl	C$sampradv.c$550$7_0$651
;./sampradv.c:550: if(g_Maze.grid[y][x]==COIN_TILE){
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	sub	a, #0xf9
	jr	NZ, 00108$
	C$sampradv.c$551$8_0$652	= .
	.globl	C$sampradv.c$551$8_0$652
;./sampradv.c:551: if(g_Maze.exitIsOpen==TRUE){
	ld	a, (#_g_Maze + 1466)
	dec	a
	jr	NZ, 00105$
	C$sampradv.c$552$9_0$653	= .
	.globl	C$sampradv.c$552$9_0$653
;./sampradv.c:552: g_RamVdpBuffer[col]=PATH_TILE;
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	(hl), #0xa0
	jr	00108$
00105$:
	C$sampradv.c$555$9_0$654	= .
	.globl	C$sampradv.c$555$9_0$654
;./sampradv.c:555: if(s==1){
	ld	a, b
	dec	a
	jr	NZ, 00102$
	C$sampradv.c$556$10_0$655	= .
	.globl	C$sampradv.c$556$10_0$655
;./sampradv.c:556: coinColumn=col;
	ld	-8 (ix), c
	jr	00108$
00102$:
	C$sampradv.c$560$10_0$656	= .
	.globl	C$sampradv.c$560$10_0$656
;./sampradv.c:560: g_RamVdpBuffer[col]=PATH_TILE;
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	(hl), #0xa0
00108$:
	C$sampradv.c$565$7_0$651	= .
	.globl	C$sampradv.c$565$7_0$651
;./sampradv.c:565: col++;
	inc	c
	C$sampradv.c$547$6_0$650	= .
	.globl	C$sampradv.c$547$6_0$650
;./sampradv.c:547: for(u8 s=0;s<3;s++){
	inc	b
	jr	00120$
00146$:
	ld	-4 (ix), c
	C$sampradv.c$546$4_0$648	= .
	.globl	C$sampradv.c$546$4_0$648
;./sampradv.c:546: for(u8 x=xstart;x<xend;x++){
	inc	-1 (ix)
	jr	00123$
00110$:
	C$sampradv.c$569$5_0$658	= .
	.globl	C$sampradv.c$569$5_0$658
;./sampradv.c:569: for(u8 j=0;j<3;j++){
	ld	a, -8 (ix)
	sub	a, #0x64
	ld	a, #0x01
	jr	Z, 00209$
	xor	a, a
00209$:
	ld	-4 (ix), a
	ld	a, -14 (ix)
	ld	-1 (ix), a
	ld	c, #0x00
00126$:
	ld	a, c
	sub	a, #0x03
	jr	NC, 00147$
	C$sampradv.c$570$5_0$658	= .
	.globl	C$sampradv.c$570$5_0$658
;./sampradv.c:570: if(coinColumn!=100){
	bit	0, -4 (ix)
	jr	NZ, 00115$
	C$sampradv.c$571$6_0$659	= .
	.globl	C$sampradv.c$571$6_0$659
;./sampradv.c:571: if(j!=1){
	ld	a, c
	dec	a
	jr	Z, 00112$
	C$sampradv.c$572$7_0$660	= .
	.globl	C$sampradv.c$572$7_0$660
;./sampradv.c:572: g_RamVdpBuffer[coinColumn]=PATH_TILE;
	ld	a, #<(_g_RamVdpBuffer)
	add	a, -8 (ix)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #>(_g_RamVdpBuffer)
	adc	a, #0x00
	ld	h, a
	ld	(hl), #0xa0
	jr	00115$
00112$:
	C$sampradv.c$575$7_0$661	= .
	.globl	C$sampradv.c$575$7_0$661
;./sampradv.c:575: g_RamVdpBuffer[coinColumn]=COIN_TILE;
	ld	a, #<(_g_RamVdpBuffer)
	add	a, -8 (ix)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #>(_g_RamVdpBuffer)
	adc	a, #0x00
	ld	h, a
	ld	(hl), #0xf9
00115$:
;./sampradv.c:578: Mem_FastCopy_16b(&g_RamVdpBuffer[0],&g_RamVdpBufferVdpBuffer[row][0],32);
	ld	l, -1 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_g_RamVdpBufferVdpBuffer
	add	hl, de
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/memory.h:118: inline void Mem_FastCopy_16b(const void* src, void* dest, u16 size) { Mem_FastCopy(src, dest, size * 2); }
	push	bc
	ex	de, hl
	ld	hl, #0x0040
	push	hl
	ld	hl, #_g_RamVdpBuffer
	call	_Mem_FastCopy
	pop	bc
	C$sampradv.c$579$5_0$658	= .
	.globl	C$sampradv.c$579$5_0$658
;./sampradv.c:579: row++;
	inc	-1 (ix)
	C$sampradv.c$569$4_0$657	= .
	.globl	C$sampradv.c$569$4_0$657
;./sampradv.c:569: for(u8 j=0;j<3;j++){
	inc	c
	jr	00126$
00147$:
	ld	a, -1 (ix)
	ld	-14 (ix), a
	C$sampradv.c$541$2_0$646	= .
	.globl	C$sampradv.c$541$2_0$646
;./sampradv.c:541: for (u16 y=ystart;y<yend;y++)
	inc	-3 (ix)
	jp	NZ,00129$
	inc	-2 (ix)
	jp	00129$
00117$:
	C$sampradv.c$584$1_0$645	= .
	.globl	C$sampradv.c$584$1_0$645
;./sampradv.c:584: VDP_WriteVRAM_16K((u8 *)g_RamVdpBufferVdpBuffer,VRAM_LAYOUT_TABLE,672);
	ld	hl, #0x02a0
	push	hl
	ld	de, #0x1800
	ld	hl, #_g_RamVdpBufferVdpBuffer
	call	_VDP_WriteVRAM_16K
	C$sampradv.c$586$1_0$645	= .
	.globl	C$sampradv.c$586$1_0$645
;./sampradv.c:586: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$586$1_0$645	= .
	.globl	C$sampradv.c$586$1_0$645
	XG$MazeRedraw$0$0	= .
	.globl	XG$MazeRedraw$0$0
	ret
	G$SetMazeCoin$0$0	= .
	.globl	G$SetMazeCoin$0$0
	C$sampradv.c$589$1_0$665	= .
	.globl	C$sampradv.c$589$1_0$665
;./sampradv.c:589: void SetMazeCoin(){
;	---------------------------------
; Function SetMazeCoin
; ---------------------------------
_SetMazeCoin::
	C$sampradv.c$590$1_0$665	= .
	.globl	C$sampradv.c$590$1_0$665
;./sampradv.c:590: g_Maze.coin.x=Math_GetRandomRange8(1,g_Maze.size.x-1);
	ld	a, (#_g_Maze + 0)
	ld	e, a
	dec	e
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	push	de
	call	_Math_GetRandom8
	pop	de
	ld	d, #0x00
	dec	de
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	call	__modsint
	inc	e
	C$sampradv.c$590$3_0$668	= .
	.globl	C$sampradv.c$590$3_0$668
;./sampradv.c:590: g_Maze.coin.x=Math_GetRandomRange8(1,g_Maze.size.x-1);
	ld	d, #0x00
	ld	((_g_Maze + 1461)), de
	C$sampradv.c$591$1_0$665	= .
	.globl	C$sampradv.c$591$1_0$665
;./sampradv.c:591: g_Maze.coin.y=Math_GetRandomRange8(1,g_Maze.size.y-1);
	ld	a, (#_g_Maze + 2)
	ld	e, a
	dec	e
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	push	de
	call	_Math_GetRandom8
	pop	de
	ld	d, #0x00
	dec	de
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	call	__modsint
	inc	e
	C$sampradv.c$591$3_0$671	= .
	.globl	C$sampradv.c$591$3_0$671
;./sampradv.c:591: g_Maze.coin.y=Math_GetRandomRange8(1,g_Maze.size.y-1);
	ld	d, #0x00
	ld	((_g_Maze + 1463)), de
	C$sampradv.c$592$1_0$665	= .
	.globl	C$sampradv.c$592$1_0$665
;./sampradv.c:592: if(g_Maze.grid[g_Maze.coin.y][g_Maze.coin.x]==WALL_TILE){
	ld	bc, (#(_g_Maze + 1463) + 0)
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, de
	add	hl, hl
	ex	de, hl
	ld	iy, #(_g_Maze + 8)
	add	iy, de
	ld	de, (#(_g_Maze + 1461) + 0)
	add	iy, de
	ld	a, 0 (iy)
	sub	a, #0x80
	jr	Z, _SetMazeCoin
	C$sampradv.c$593$2_0$666	= .
	.globl	C$sampradv.c$593$2_0$666
;./sampradv.c:593: SetMazeCoin();
	C$sampradv.c$594$2_0$666	= .
	.globl	C$sampradv.c$594$2_0$666
;./sampradv.c:594: return;
	jr	00102$
00102$:
	C$sampradv.c$597$1_0$665	= .
	.globl	C$sampradv.c$597$1_0$665
;./sampradv.c:597: g_Maze.grid[g_Maze.coin.y][g_Maze.coin.x]=COIN_TILE;
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, bc
	add	hl, hl
	ld	bc, #(_g_Maze + 8)
	add	hl, bc
	add	hl, de
	ld	(hl), #0xf9
	C$sampradv.c$599$1_0$665	= .
	.globl	C$sampradv.c$599$1_0$665
;./sampradv.c:599: }
	C$sampradv.c$599$1_0$665	= .
	.globl	C$sampradv.c$599$1_0$665
	XG$SetMazeCoin$0$0	= .
	.globl	XG$SetMazeCoin$0$0
	ret
	G$MazeCompleted$0$0	= .
	.globl	G$MazeCompleted$0$0
	C$sampradv.c$602$1_0$673	= .
	.globl	C$sampradv.c$602$1_0$673
;./sampradv.c:602: void MazeCompleted(){
;	---------------------------------
; Function MazeCompleted
; ---------------------------------
_MazeCompleted::
	C$sampradv.c$603$1_0$673	= .
	.globl	C$sampradv.c$603$1_0$673
;./sampradv.c:603: MusicOff();
	call	_MusicOff
	C$sampradv.c$604$1_0$673	= .
	.globl	C$sampradv.c$604$1_0$673
;./sampradv.c:604: MusicOn(MUSIC_WIN);
	ld	a, #0x03
	call	_MusicOn
	C$sampradv.c$605$1_0$673	= .
	.globl	C$sampradv.c$605$1_0$673
;./sampradv.c:605: g_SamSprite.location.y=208; 
	ld	hl, #0x00d0
	ld	((_g_SamSprite + 2)), hl
	C$sampradv.c$606$1_0$673	= .
	.globl	C$sampradv.c$606$1_0$673
;./sampradv.c:606: PutSamSprite();
	call	_PutSamSprite
	C$sampradv.c$607$1_0$673	= .
	.globl	C$sampradv.c$607$1_0$673
;./sampradv.c:607: VDP_WriteVRAM_16K((u8 *)g_SamWin1,VRAM_LAYOUT_TABLE,768);
	ld	hl, #0x0300
	push	hl
	ld	de, #0x1800
	ld	hl, #_g_SamWin1
	call	_VDP_WriteVRAM_16K
;./sampradv.c:609: Print_DrawTextAt(17,4,"COMPLETED!!!");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x11
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x04
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_8
	call	_Print_DrawText
;./sampradv.c:610: Print_DrawTextAt(15,20,"[FIRE] CONTINUE");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x0f
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x14
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_9
	call	_Print_DrawText
;./sampradv.c:611: Print_DrawTextAt(15,22,"[ESC] EXIT");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x0f
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x16
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_10
	C$sampradv.c$611$3_0$673	= .
	.globl	C$sampradv.c$611$3_0$673
;./sampradv.c:611: Print_DrawTextAt(15,22,"[ESC] EXIT");
	C$sampradv.c$612$3_0$673	= .
	.globl	C$sampradv.c$612$3_0$673
;./sampradv.c:612: }
	C$sampradv.c$612$3_0$673	= .
	.globl	C$sampradv.c$612$3_0$673
	XG$MazeCompleted$0$0	= .
	.globl	XG$MazeCompleted$0$0
	jp	_Print_DrawText
Fsampradv$__str_8$0_0$0 == .
___str_8:
	.ascii "COMPLETED!!!"
	.db 0x00
Fsampradv$__str_9$0_0$0 == .
___str_9:
	.ascii "[FIRE] CONTINUE"
	.db 0x00
Fsampradv$__str_10$0_0$0 == .
___str_10:
	.ascii "[ESC] EXIT"
	.db 0x00
	G$OpenChallengeBox$0$0	= .
	.globl	G$OpenChallengeBox$0$0
	C$sampradv.c$615$3_0$692	= .
	.globl	C$sampradv.c$615$3_0$692
;./sampradv.c:615: void OpenChallengeBox(){
;	---------------------------------
; Function OpenChallengeBox
; ---------------------------------
_OpenChallengeBox::
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1051: inline void VDP_SetSpriteFlag(u8 flag) { VDP_RegWriteBakMask(1, (u8)~(R01_ST|R01_MAG), flag); }
	xor	a, a
	push	af
	inc	sp
	ld	l, #0xfc
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
	xor	a, a
	push	af
	inc	sp
	ld	l, #0xfc
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
	C$sampradv.c$618$1_0$692	= .
	.globl	C$sampradv.c$618$1_0$692
;./sampradv.c:618: ClearMazeFooterInfo();
	call	_ClearMazeFooterInfo
	C$sampradv.c$619$3_0$692	= .
	.globl	C$sampradv.c$619$3_0$692
;./sampradv.c:619: for(u8 x=3;x<27;x++){
	ld	c, #0x03
00113$:
	ld	a, c
	sub	a, #0x1b
	jr	NC, 00101$
	C$sampradv.c$620$3_0$694	= .
	.globl	C$sampradv.c$620$3_0$694
;./sampradv.c:620: PrintTileAt(x,6,WHITE_BLOCK_TILE);
	push	bc
	ld	a, #0xe0
	push	af
	inc	sp
	ld	l, #0x06
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	bc
	C$sampradv.c$621$3_0$694	= .
	.globl	C$sampradv.c$621$3_0$694
;./sampradv.c:621: PrintTileAt(x,16,WHITE_BLOCK_TILE);
	push	bc
	ld	a, #0xe0
	push	af
	inc	sp
	ld	l, #0x10
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	bc
	C$sampradv.c$619$2_0$693	= .
	.globl	C$sampradv.c$619$2_0$693
;./sampradv.c:619: for(u8 x=3;x<27;x++){
	inc	c
	jr	00113$
00101$:
;./sampradv.c:624: for(u8 y=7;y<16;y++)
	ld	c, #0x07
00116$:
	C$print.h$226$3_0$692	= .
	.globl	C$print.h$226$3_0$692
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	C$print.h$227$3_0$692	= .
	.globl	C$print.h$227$3_0$692
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	C$sampradv.c$624$2_0$695	= .
	.globl	C$sampradv.c$624$2_0$695
;./sampradv.c:624: for(u8 y=7;y<16;y++)
	ld	a, c
	sub	a, #0x10
	jr	NC, 00102$
	C$sampradv.c$626$3_0$696	= .
	.globl	C$sampradv.c$626$3_0$696
;./sampradv.c:626: PrintTileAt(3,y,WHITE_BLOCK_TILE);
	push	bc
	ld	a, #0xe0
	push	af
	inc	sp
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x03
	call	_PrintTileAt
	pop	bc
	C$sampradv.c$627$3_0$696	= .
	.globl	C$sampradv.c$627$3_0$696
;./sampradv.c:627: PrintTileAt(26,y,WHITE_BLOCK_TILE);
	push	bc
	ld	a, #0xe0
	push	af
	inc	sp
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x1a
	call	_PrintTileAt
	pop	bc
;./sampradv.c:628: Print_DrawTextAt(4,y,"                      ");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x04
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), c
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	push	bc
	ld	hl, #___str_11
	call	_Print_DrawText
	pop	bc
	C$sampradv.c$624$2_0$695	= .
	.globl	C$sampradv.c$624$2_0$695
;./sampradv.c:624: for(u8 y=7;y<16;y++)
	inc	c
	jr	00116$
00102$:
	C$sampradv.c$633$1_0$692	= .
	.globl	C$sampradv.c$633$1_0$692
;./sampradv.c:633: g_Maze.challengeTimeLeft=10;
	ld	hl, #0x000a
	ld	((_g_Maze + 1468)), hl
	C$sampradv.c$634$1_0$692	= .
	.globl	C$sampradv.c$634$1_0$692
;./sampradv.c:634: ShowMazeFooterInfo();
	call	_ShowMazeFooterInfo
;./sampradv.c:635: for(u16 y=0;y<1000;y++)
	ld	bc, #0x0000
00119$:
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0xe8
	ld	a, d
	sbc	a, #0x03
	jr	NC, 00103$
;./sampradv.c:637: Print_DrawTextAt(12,11,"START!!!");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x0c
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x0b
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	push	bc
	ld	hl, #___str_12
	call	_Print_DrawText
	pop	bc
	C$sampradv.c$635$2_0$697	= .
	.globl	C$sampradv.c$635$2_0$697
;./sampradv.c:635: for(u16 y=0;y<1000;y++)
	inc	bc
	jr	00119$
00103$:
;./sampradv.c:639: Print_DrawTextAt(12,11,"        ");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x0c
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x0b
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_13
	C$sampradv.c$639$3_0$692	= .
	.globl	C$sampradv.c$639$3_0$692
;./sampradv.c:639: Print_DrawTextAt(12,11,"        ");
	C$sampradv.c$640$3_0$692	= .
	.globl	C$sampradv.c$640$3_0$692
;./sampradv.c:640: }
	C$sampradv.c$640$3_0$692	= .
	.globl	C$sampradv.c$640$3_0$692
	XG$OpenChallengeBox$0$0	= .
	.globl	XG$OpenChallengeBox$0$0
	jp	_Print_DrawText
Fsampradv$__str_11$0_0$0 == .
___str_11:
	.ascii "                      "
	.db 0x00
Fsampradv$__str_12$0_0$0 == .
___str_12:
	.ascii "START!!!"
	.db 0x00
Fsampradv$__str_13$0_0$0 == .
___str_13:
	.ascii "        "
	.db 0x00
	G$PutChallengeSprites$0$0	= .
	.globl	G$PutChallengeSprites$0$0
	C$sampradv.c$643$3_0$724	= .
	.globl	C$sampradv.c$643$3_0$724
;./sampradv.c:643: void PutChallengeSprites(){
;	---------------------------------
; Function PutChallengeSprites
; ---------------------------------
_PutChallengeSprites::
	C$sampradv.c$645$2_0$724	= .
	.globl	C$sampradv.c$645$2_0$724
;./sampradv.c:645: for(u8 i=0;i<10;i++)
	ld	c, #0x00
00107$:
	ld	a, c
	sub	a, #0x0a
	ret	NC
	C$sampradv.c$647$4_0$725	= .
	.globl	C$sampradv.c$647$4_0$725
;./sampradv.c:647: u8 color=0xA;
	ld	b, #0x0a
	C$sampradv.c$648$3_0$725	= .
	.globl	C$sampradv.c$648$3_0$725
;./sampradv.c:648: if (i!=0){
	ld	a, c
	or	a, a
	jr	Z, 00102$
	C$sampradv.c$649$4_0$726	= .
	.globl	C$sampradv.c$649$4_0$726
;./sampradv.c:649: color=0xF;
	ld	b, #0x0f
00102$:
	C$sampradv.c$651$3_0$725	= .
	.globl	C$sampradv.c$651$3_0$725
;./sampradv.c:651: if(g_EnemiesSprites[i].active==255)
	ld	e, c
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, hl
	ld	de, #_g_EnemiesSprites
	add	hl, de
;	spillPairReg hl
;	spillPairReg hl
	ld	e, l
	ld	d, h
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	ld	a, (hl)
	inc	a
	ret	Z
	C$sampradv.c$655$3_0$725	= .
	.globl	C$sampradv.c$655$3_0$725
;./sampradv.c:655: VDP_SetSpriteSM1(i,g_EnemiesSprites[i].location.x,g_EnemiesSprites[i].location.y,i,color);
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	a, (hl)
	push	af
	ld	a, (de)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	pop	af
	push	bc
	push	bc
	inc	sp
	ld	h, c
;	spillPairReg hl
;	spillPairReg hl
	push	hl
	inc	sp
	push	af
	inc	sp
	ld	a, c
	call	_VDP_SetSpriteSM1
	pop	bc
	C$sampradv.c$645$2_0$724	= .
	.globl	C$sampradv.c$645$2_0$724
;./sampradv.c:645: for(u8 i=0;i<10;i++)
	inc	c
	C$sampradv.c$657$2_0$724	= .
	.globl	C$sampradv.c$657$2_0$724
;./sampradv.c:657: }
	C$sampradv.c$657$2_0$724	= .
	.globl	C$sampradv.c$657$2_0$724
	XG$PutChallengeSprites$0$0	= .
	.globl	XG$PutChallengeSprites$0$0
	jr	00107$
	G$InitChallengeSprites$0$0	= .
	.globl	G$InitChallengeSprites$0$0
	C$sampradv.c$660$2_0$728	= .
	.globl	C$sampradv.c$660$2_0$728
;./sampradv.c:660: void InitChallengeSprites(){
;	---------------------------------
; Function InitChallengeSprites
; ---------------------------------
_InitChallengeSprites::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	C$sampradv.c$661$1_0$728	= .
	.globl	C$sampradv.c$661$1_0$728
;./sampradv.c:661: g_EnemiesSprites[0].active=0;
	ld	bc, #_g_EnemiesSprites+0
	ld	hl, #(_g_EnemiesSprites + 5)
	ld	(hl), #0x00
	C$sampradv.c$662$1_0$728	= .
	.globl	C$sampradv.c$662$1_0$728
;./sampradv.c:662: g_EnemiesSprites[0].location.x=125;
	ld	l, c
	ld	h, b
	ld	(hl), #0x7d
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$663$1_0$728	= .
	.globl	C$sampradv.c$663$1_0$728
;./sampradv.c:663: g_EnemiesSprites[0].location.y=80;
	ld	hl, #0x0050
	ld	((_g_EnemiesSprites + 2)), hl
	C$sampradv.c$664$1_0$728	= .
	.globl	C$sampradv.c$664$1_0$728
;./sampradv.c:664: g_EnemiesSprites[0].direction=0;
	ld	hl, #(_g_EnemiesSprites + 11)
	ld	(hl), #0x00
	C$sampradv.c$665$1_0$728	= .
	.globl	C$sampradv.c$665$1_0$728
;./sampradv.c:665: VDP_LoadSpritePattern(g_Coin,0,1); 
	push	bc
	ld	hl, #0x100
	push	hl
	ld	hl, #_g_Coin
	call	_VDP_LoadSpritePattern
	pop	bc
	C$sampradv.c$666$1_0$728	= .
	.globl	C$sampradv.c$666$1_0$728
;./sampradv.c:666: switch(g_Maze.challengeType)
	ld	hl, #_g_Maze+1467
	ld	e, (hl)
	C$sampradv.c$683$1_0$728	= .
	.globl	C$sampradv.c$683$1_0$728
;./sampradv.c:683: g_EnemiesSprites[5].active=255;
	C$sampradv.c$666$1_0$728	= .
	.globl	C$sampradv.c$666$1_0$728
;./sampradv.c:666: switch(g_Maze.challengeType)
	ld	a, e
	dec	a
	jr	Z, 00127$
	ld	a,e
	cp	a,#0x02
	jp	Z,00131$
	sub	a, #0x03
	jp	Z,00133$
	jp	00108$
	C$sampradv.c$669$1_0$728	= .
	.globl	C$sampradv.c$669$1_0$728
;./sampradv.c:669: for(u8 i=1;i<3;i++){
00127$:
	ld	-1 (ix), #0x01
00110$:
	ld	a, -1 (ix)
	sub	a, #0x03
	jr	NC, 00102$
	C$sampradv.c$670$4_0$731	= .
	.globl	C$sampradv.c$670$4_0$731
;./sampradv.c:670: VDP_LoadSpritePattern(g_Skull,i,1); 
	push	bc
	ld	h, #0x01
	ld	l, -1 (ix)
	push	hl
	ld	hl, #_g_Skull
	call	_VDP_LoadSpritePattern
	pop	bc
	C$sampradv.c$671$4_0$731	= .
	.globl	C$sampradv.c$671$4_0$731
;./sampradv.c:671: g_EnemiesSprites[i].active=0;
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ex	de, hl
	ld	hl, #0x0005
	add	hl, de
	ld	(hl), #0x00
	C$sampradv.c$672$4_0$731	= .
	.globl	C$sampradv.c$672$4_0$731
;./sampradv.c:672: g_EnemiesSprites[i].location.x=0;
	ld	l, e
	ld	h, d
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	C$sampradv.c$673$4_0$731	= .
	.globl	C$sampradv.c$673$4_0$731
;./sampradv.c:673: g_EnemiesSprites[i].location.y=208;
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$674$4_0$731	= .
	.globl	C$sampradv.c$674$4_0$731
;./sampradv.c:674: g_EnemiesSprites[i].direction=0;
	ld	hl, #0x000b
	add	hl, de
	ld	(hl), #0x00
	C$sampradv.c$669$3_0$730	= .
	.globl	C$sampradv.c$669$3_0$730
;./sampradv.c:669: for(u8 i=1;i<3;i++){
	inc	-1 (ix)
	jr	00110$
00102$:
	C$sampradv.c$676$4_0$733	= .
	.globl	C$sampradv.c$676$4_0$733
;./sampradv.c:676: for(u8 i=3;i<5;i++){
	ld	-1 (ix), #0x03
00113$:
	ld	a, -1 (ix)
	sub	a, #0x05
	jr	NC, 00103$
	C$sampradv.c$677$4_0$733	= .
	.globl	C$sampradv.c$677$4_0$733
;./sampradv.c:677: VDP_LoadSpritePattern(g_Bullet,i,1); 
	push	bc
	ld	h, #0x01
	ld	l, -1 (ix)
	push	hl
	ld	hl, #_g_Bullet
	call	_VDP_LoadSpritePattern
	pop	bc
	C$sampradv.c$678$4_0$733	= .
	.globl	C$sampradv.c$678$4_0$733
;./sampradv.c:678: g_EnemiesSprites[i].active=0;
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ex	de, hl
	ld	hl, #0x0005
	add	hl, de
	ld	(hl), #0x00
	C$sampradv.c$679$4_0$733	= .
	.globl	C$sampradv.c$679$4_0$733
;./sampradv.c:679: g_EnemiesSprites[i].location.x=0;
	ld	l, e
	ld	h, d
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	C$sampradv.c$680$4_0$733	= .
	.globl	C$sampradv.c$680$4_0$733
;./sampradv.c:680: g_EnemiesSprites[i].location.y=208;
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$681$4_0$733	= .
	.globl	C$sampradv.c$681$4_0$733
;./sampradv.c:681: g_EnemiesSprites[i].direction=0;
	ld	hl, #0x000b
	add	hl, de
	ld	(hl), #0x00
	C$sampradv.c$676$3_0$732	= .
	.globl	C$sampradv.c$676$3_0$732
;./sampradv.c:676: for(u8 i=3;i<5;i++){
	inc	-1 (ix)
	jr	00113$
00103$:
	C$sampradv.c$683$2_0$729	= .
	.globl	C$sampradv.c$683$2_0$729
;./sampradv.c:683: g_EnemiesSprites[5].active=255;
	ld	hl, #(_g_EnemiesSprites + 65)
	ld	(hl), #0xff
	C$sampradv.c$684$2_0$729	= .
	.globl	C$sampradv.c$684$2_0$729
;./sampradv.c:684: break;
	jp	00108$
	C$sampradv.c$686$1_0$728	= .
	.globl	C$sampradv.c$686$1_0$728
;./sampradv.c:686: for(u8 i=1;i<5;i++){
00131$:
	ld	e, #0x01
00116$:
	ld	a, e
	sub	a, #0x05
	jr	NC, 00105$
	C$sampradv.c$687$4_0$735	= .
	.globl	C$sampradv.c$687$4_0$735
;./sampradv.c:687: VDP_LoadSpritePattern(g_Skull,i,1); 
	push	bc
	push	de
	ld	d, #0x01
	push	de
	ld	hl, #_g_Skull
	call	_VDP_LoadSpritePattern
	pop	de
	pop	bc
	C$sampradv.c$688$4_0$735	= .
	.globl	C$sampradv.c$688$4_0$735
;./sampradv.c:688: g_EnemiesSprites[i].active=0;
	push	de
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, hl
	pop	de
	add	hl, bc
	ex	(sp), hl
	ld	a, -2 (ix)
	add	a, #0x05
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -1 (ix)
	adc	a, #0x00
	ld	h, a
	ld	(hl), #0x00
	C$sampradv.c$689$4_0$735	= .
	.globl	C$sampradv.c$689$4_0$735
;./sampradv.c:689: g_EnemiesSprites[i].location.x=0;
	pop	hl
	push	hl
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	C$sampradv.c$690$4_0$735	= .
	.globl	C$sampradv.c$690$4_0$735
;./sampradv.c:690: g_EnemiesSprites[i].location.y=208;
	pop	hl
	push	hl
	inc	hl
	inc	hl
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$691$4_0$735	= .
	.globl	C$sampradv.c$691$4_0$735
;./sampradv.c:691: g_EnemiesSprites[i].direction=0;
	ld	a, -2 (ix)
	add	a, #0x0b
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -1 (ix)
	adc	a, #0x00
	ld	h, a
	ld	(hl), #0x00
	C$sampradv.c$692$4_0$735	= .
	.globl	C$sampradv.c$692$4_0$735
;./sampradv.c:692: g_EnemiesSprites[i].moveDownAllowed=TRUE; // Flag redraw all
	ld	a, -2 (ix)
	add	a, #0x07
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -1 (ix)
	adc	a, #0x00
	ld	h, a
	ld	(hl), #0x01
	C$sampradv.c$686$3_0$734	= .
	.globl	C$sampradv.c$686$3_0$734
;./sampradv.c:686: for(u8 i=1;i<5;i++){
	inc	e
	jr	00116$
00105$:
	C$sampradv.c$694$2_0$729	= .
	.globl	C$sampradv.c$694$2_0$729
;./sampradv.c:694: g_EnemiesSprites[5].active=255;
	ld	hl, #(_g_EnemiesSprites + 65)
	ld	(hl), #0xff
	C$sampradv.c$695$2_0$729	= .
	.globl	C$sampradv.c$695$2_0$729
;./sampradv.c:695: break;
	jr	00108$
	C$sampradv.c$697$1_0$728	= .
	.globl	C$sampradv.c$697$1_0$728
;./sampradv.c:697: for(u8 i=1;i<5;i++){
00133$:
	ld	-1 (ix), #0x01
00119$:
	ld	a, -1 (ix)
	sub	a, #0x05
	jr	NC, 00107$
	C$sampradv.c$698$4_0$737	= .
	.globl	C$sampradv.c$698$4_0$737
;./sampradv.c:698: VDP_LoadSpritePattern(g_Skull,i,1); 
	push	bc
	ld	h, #0x01
	ld	l, -1 (ix)
	push	hl
	ld	hl, #_g_Skull
	call	_VDP_LoadSpritePattern
	pop	bc
	C$sampradv.c$699$4_0$737	= .
	.globl	C$sampradv.c$699$4_0$737
;./sampradv.c:699: g_EnemiesSprites[i].active=0;
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ex	de, hl
	ld	hl, #0x0005
	add	hl, de
	ld	(hl), #0x00
	C$sampradv.c$700$4_0$737	= .
	.globl	C$sampradv.c$700$4_0$737
;./sampradv.c:700: g_EnemiesSprites[i].location.x=0;
	ld	l, e
	ld	h, d
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	C$sampradv.c$701$4_0$737	= .
	.globl	C$sampradv.c$701$4_0$737
;./sampradv.c:701: g_EnemiesSprites[i].location.y=208;
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$702$4_0$737	= .
	.globl	C$sampradv.c$702$4_0$737
;./sampradv.c:702: g_EnemiesSprites[i].direction=0;
	ld	hl, #0x000b
	add	hl, de
	ld	(hl), #0x00
	C$sampradv.c$697$3_0$736	= .
	.globl	C$sampradv.c$697$3_0$736
;./sampradv.c:697: for(u8 i=1;i<5;i++){
	inc	-1 (ix)
	jr	00119$
00107$:
	C$sampradv.c$704$2_0$729	= .
	.globl	C$sampradv.c$704$2_0$729
;./sampradv.c:704: g_EnemiesSprites[5].active=255;
	ld	hl, #(_g_EnemiesSprites + 65)
	ld	(hl), #0xff
	C$sampradv.c$706$1_0$728	= .
	.globl	C$sampradv.c$706$1_0$728
;./sampradv.c:706: }
00108$:
	C$sampradv.c$707$1_0$728	= .
	.globl	C$sampradv.c$707$1_0$728
;./sampradv.c:707: PutChallengeSprites();
	call	_PutChallengeSprites
	C$sampradv.c$709$1_0$728	= .
	.globl	C$sampradv.c$709$1_0$728
;./sampradv.c:709: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$709$1_0$728	= .
	.globl	C$sampradv.c$709$1_0$728
	XG$InitChallengeSprites$0$0	= .
	.globl	XG$InitChallengeSprites$0$0
	ret
	G$HideChallengeSprites$0$0	= .
	.globl	G$HideChallengeSprites$0$0
	C$sampradv.c$712$1_0$738	= .
	.globl	C$sampradv.c$712$1_0$738
;./sampradv.c:712: void HideChallengeSprites(){
;	---------------------------------
; Function HideChallengeSprites
; ---------------------------------
_HideChallengeSprites::
	C$sampradv.c$713$1_0$738	= .
	.globl	C$sampradv.c$713$1_0$738
;./sampradv.c:713: ClearMazeFooterInfo();
	call	_ClearMazeFooterInfo
	C$sampradv.c$714$3_0$740	= .
	.globl	C$sampradv.c$714$3_0$740
;./sampradv.c:714: for(u8 i=0;i<10;i++){
	ld	de, #_g_EnemiesSprites+0
	ld	c, #0x00
00103$:
	ld	a, c
	sub	a, #0x0a
	jp	NC,_PutChallengeSprites
	C$sampradv.c$715$3_0$740	= .
	.globl	C$sampradv.c$715$3_0$740
;./sampradv.c:715: g_EnemiesSprites[i].location.y=208;
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, hl
	add	hl, de
	inc	hl
	inc	hl
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$714$2_0$739	= .
	.globl	C$sampradv.c$714$2_0$739
;./sampradv.c:714: for(u8 i=0;i<10;i++){
	inc	c
	C$sampradv.c$717$1_0$738	= .
	.globl	C$sampradv.c$717$1_0$738
;./sampradv.c:717: PutChallengeSprites();
	C$sampradv.c$718$1_0$738	= .
	.globl	C$sampradv.c$718$1_0$738
;./sampradv.c:718: }
	C$sampradv.c$718$1_0$738	= .
	.globl	C$sampradv.c$718$1_0$738
	XG$HideChallengeSprites$0$0	= .
	.globl	XG$HideChallengeSprites$0$0
	jr	00103$
	G$TimerReset$0$0	= .
	.globl	G$TimerReset$0$0
	C$sampradv.c$721$1_0$741	= .
	.globl	C$sampradv.c$721$1_0$741
;./sampradv.c:721: void TimerReset(){
;	---------------------------------
; Function TimerReset
; ---------------------------------
_TimerReset::
	C$sampradv.c$722$1_0$741	= .
	.globl	C$sampradv.c$722$1_0$741
;./sampradv.c:722: g_Timer.vBlank=0;
	ld	hl, #_g_Timer
	ld	(hl), #0x00
	C$sampradv.c$723$1_0$741	= .
	.globl	C$sampradv.c$723$1_0$741
;./sampradv.c:723: g_Timer.seconds=0;
	ld	hl, #(_g_Timer + 1)
	ld	(hl), #0x00
	C$sampradv.c$724$1_0$741	= .
	.globl	C$sampradv.c$724$1_0$741
;./sampradv.c:724: g_Timer.minutes=0;
	ld	hl, #(_g_Timer + 2)
	ld	(hl), #0x00
	C$sampradv.c$725$1_0$741	= .
	.globl	C$sampradv.c$725$1_0$741
;./sampradv.c:725: g_Timer.houres=0;
	ld	hl, #(_g_Timer + 3)
	ld	(hl), #0x00
	C$sampradv.c$726$1_0$741	= .
	.globl	C$sampradv.c$726$1_0$741
;./sampradv.c:726: }
	C$sampradv.c$726$1_0$741	= .
	.globl	C$sampradv.c$726$1_0$741
	XG$TimerReset$0$0	= .
	.globl	XG$TimerReset$0$0
	ret
	G$ShowSamFace$0$0	= .
	.globl	G$ShowSamFace$0$0
	C$sampradv.c$729$1_0$743	= .
	.globl	C$sampradv.c$729$1_0$743
;./sampradv.c:729: void ShowSamFace(u8 x, u8 y, u8 happy){
;	---------------------------------
; Function ShowSamFace
; ---------------------------------
_ShowSamFace::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	dec	sp
	ld	c, a
	ld	b, l
	C$sampradv.c$731$5_0$747	= .
	.globl	C$sampradv.c$731$5_0$747
;./sampradv.c:731: for(u8 y1=0;y1<6;y1++){
	ld	e, #0x00
00109$:
	ld	a, e
	sub	a, #0x06
	jr	NC, 00102$
	C$sampradv.c$732$5_0$747	= .
	.globl	C$sampradv.c$732$5_0$747
;./sampradv.c:732: for(u8 x1=0;x1<8;x1++){
	ld	a, b
	add	a, e
	ld	-3 (ix), a
	ld	d, #0x00
00106$:
	ld	a, d
	sub	a, #0x08
	jr	NC, 00110$
	C$sampradv.c$733$5_0$747	= .
	.globl	C$sampradv.c$733$5_0$747
;./sampradv.c:733: PrintTileAt(x1+x,y1+y,g_MenuScreen[y1*32+x1]);
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	-2 (ix), d
	ld	-1 (ix), #0x00
	ld	a, l
	add	a, -2 (ix)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, h
	adc	a, -1 (ix)
	ld	h, a
;	spillPairReg hl
;	spillPairReg hl
	push	de
	ld	de, #_g_MenuScreen
	add	hl, de
	pop	de
	ld	l, (hl)
;	spillPairReg hl
	ld	a, d
	add	a, c
	ld	h, a
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	push	de
	ld	a, l
	push	af
	inc	sp
	ld	l, -3 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, h
	call	_PrintTileAt
	pop	de
	pop	bc
	C$sampradv.c$732$4_0$746	= .
	.globl	C$sampradv.c$732$4_0$746
;./sampradv.c:732: for(u8 x1=0;x1<8;x1++){
	inc	d
	jr	00106$
00110$:
	C$sampradv.c$731$2_0$744	= .
	.globl	C$sampradv.c$731$2_0$744
;./sampradv.c:731: for(u8 y1=0;y1<6;y1++){
	inc	e
	jr	00109$
00102$:
	C$sampradv.c$736$1_0$743	= .
	.globl	C$sampradv.c$736$1_0$743
;./sampradv.c:736: if(happy==FALSE){
	ld	a, 4 (ix)
	or	a, a
	jr	NZ, 00111$
	C$sampradv.c$737$2_0$748	= .
	.globl	C$sampradv.c$737$2_0$748
;./sampradv.c:737: PrintTileAt(x+2,y+2,SAM_EYE_TILE);
	ld	e, b
	inc	e
	inc	e
	ld	d, c
	inc	d
	inc	d
	push	bc
	push	de
	ld	a, #0xf0
	push	af
	inc	sp
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, d
	call	_PrintTileAt
	pop	de
	pop	bc
	C$sampradv.c$738$2_0$748	= .
	.globl	C$sampradv.c$738$2_0$748
;./sampradv.c:738: PrintTileAt(x+4,y+2,SAM_EYE_TILE);
	ld	d, c
	inc	d
	inc	d
	inc	d
	inc	d
	push	bc
	ld	a, #0xf0
	push	af
	inc	sp
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, d
	call	_PrintTileAt
	pop	bc
	C$sampradv.c$739$2_0$748	= .
	.globl	C$sampradv.c$739$2_0$748
;./sampradv.c:739: PrintTileAt(x+3,y+4,SAM_EYE_UPPER_TILE);
	inc	b
	inc	b
	inc	b
	inc	b
	inc	c
	inc	c
	inc	c
	ld	a, #0xf2
	push	af
	inc	sp
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
00111$:
	C$sampradv.c$742$1_0$743	= .
	.globl	C$sampradv.c$742$1_0$743
;./sampradv.c:742: }
	ld	sp, ix
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
	G$StartNewChallenge$0$0	= .
	.globl	G$StartNewChallenge$0$0
	C$sampradv.c$745$1_0$749	= .
	.globl	C$sampradv.c$745$1_0$749
;./sampradv.c:745: bool StartNewChallenge(){
;	---------------------------------
; Function StartNewChallenge
; ---------------------------------
_StartNewChallenge::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	C$sampradv.c$746$1_0$749	= .
	.globl	C$sampradv.c$746$1_0$749
;./sampradv.c:746: g_Maze.challengeType++;
	ld	hl, #_g_Maze + 1467
	inc	(hl)
	ld	a, (hl)
	C$sampradv.c$747$1_0$749	= .
	.globl	C$sampradv.c$747$1_0$749
;./sampradv.c:747: if(g_Maze.challengeType==4){
	sub	a, #0x04
	jr	NZ, 00102$
	C$sampradv.c$748$2_0$750	= .
	.globl	C$sampradv.c$748$2_0$750
;./sampradv.c:748: g_Maze.challengeType=1;
	ld	(hl), #0x01
00102$:
	C$sampradv.c$753$1_0$749	= .
	.globl	C$sampradv.c$753$1_0$749
;./sampradv.c:753: InitChallengeSprites();
	call	_InitChallengeSprites
	C$sampradv.c$754$1_0$749	= .
	.globl	C$sampradv.c$754$1_0$749
;./sampradv.c:754: TimerReset();
	call	_TimerReset
00159$:
	C$sampradv.c$756$3_0$752	= .
	.globl	C$sampradv.c$756$3_0$752
;./sampradv.c:756: g_Maze.challengeTimeLeft=10-g_Timer.seconds;
	ld	a, (#_g_Timer + 1)
	ld	c, a
	ld	b, #0x00
	ld	a, #0x0a
	sub	a, c
	ld	c, a
	sbc	a, a
	sub	a, b
	ld	-2 (ix), c
	ld	-1 (ix), a
	ld	hl, #(_g_Maze + 1468)
	ld	a, -2 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -1 (ix)
	ld	(hl), a
	C$sampradv.c$757$3_0$752	= .
	.globl	C$sampradv.c$757$3_0$752
;./sampradv.c:757: if(g_Maze.challengeTimeLeft==0){
	ld	a, -1 (ix)
	or	a, -2 (ix)
	jr	NZ, 00105$
	C$sampradv.c$758$4_0$753	= .
	.globl	C$sampradv.c$758$4_0$753
;./sampradv.c:758: HideChallengeSprites();
	call	_HideChallengeSprites
	C$sampradv.c$759$4_0$753	= .
	.globl	C$sampradv.c$759$4_0$753
;./sampradv.c:759: ShowSamFace(5,8,TRUE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, #0x08
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x05
	call	_ShowSamFace
	C$sampradv.c$760$4_0$753	= .
	.globl	C$sampradv.c$760$4_0$753
;./sampradv.c:760: ShowBigCoin(19,9);
	ld	l, #0x09
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x13
	call	_ShowBigCoin
	C$sampradv.c$761$4_0$753	= .
	.globl	C$sampradv.c$761$4_0$753
;./sampradv.c:761: MusicOff();
	call	_MusicOff
	C$sampradv.c$762$4_0$753	= .
	.globl	C$sampradv.c$762$4_0$753
;./sampradv.c:762: PlayCoinSound();
	call	_PlayCoinSound
;./sampradv.c:763: for(u16 s=0;s<700;s++)
	ld	bc, #___str_14+0
	ld	de, #0x0000
00157$:
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	ld	a, l
	sub	a, #0xbc
	ld	a, h
	sbc	a, #0x02
	jr	NC, 00103$
;./sampradv.c:765: Print_DrawTextAt(16,14,"EXIT OPEN");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x10
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x0e
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	push	bc
	push	de
	ld	hl, #___str_14
	call	_Print_DrawText
	pop	de
	pop	bc
	C$sampradv.c$763$5_0$754	= .
	.globl	C$sampradv.c$763$5_0$754
;./sampradv.c:763: for(u16 s=0;s<700;s++)
	inc	de
	jr	00157$
00103$:
	C$sampradv.c$767$4_0$753	= .
	.globl	C$sampradv.c$767$4_0$753
;./sampradv.c:767: CloseChallengeBox();
	call	_CloseChallengeBox
	C$sampradv.c$768$4_0$753	= .
	.globl	C$sampradv.c$768$4_0$753
;./sampradv.c:768: ShowMazeFooterInfo();
	call	_ShowMazeFooterInfo
	C$sampradv.c$769$4_0$753	= .
	.globl	C$sampradv.c$769$4_0$753
;./sampradv.c:769: return TRUE;
	ld	a, #0x01
	jp	00164$
00105$:
	C$sampradv.c$771$3_0$752	= .
	.globl	C$sampradv.c$771$3_0$752
;./sampradv.c:771: ShowMazeFooterInfo();
	call	_ShowMazeFooterInfo
	C$sampradv.c$772$3_0$752	= .
	.globl	C$sampradv.c$772$3_0$752
;./sampradv.c:772: if(g_Timer.vBlank%15){
	ld	a, (#_g_Timer + 0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	de, #0x000f
	call	__modsint
	ld	a, d
	or	a, e
	jp	Z, 00159$
	C$sampradv.c$773$4_0$756	= .
	.globl	C$sampradv.c$773$4_0$756
;./sampradv.c:773: u8 controllerDirection=GetControllerDirection();
	call	_GetControllerDirection
	C$sampradv.c$774$4_0$756	= .
	.globl	C$sampradv.c$774$4_0$756
;./sampradv.c:774: if(controllerDirection!=CONTROLLER_DIRECTION_NONE){
	ld	c, a
	or	a, a
	jp	Z, 00140$
	C$sampradv.c$775$5_0$757	= .
	.globl	C$sampradv.c$775$5_0$757
;./sampradv.c:775: switch(controllerDirection){
	ld	a, #0x08
	sub	a, c
	jp	C, 00140$
	C$sampradv.c$785$1_0$749	= .
	.globl	C$sampradv.c$785$1_0$749
;./sampradv.c:785: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.y,CONTROLLER_DIRECTION_UP)==TRUE){
	C$sampradv.c$775$5_0$757	= .
	.globl	C$sampradv.c$775$5_0$757
;./sampradv.c:775: switch(controllerDirection){
	ld	b, #0x00
	ld	hl, #00295$
	add	hl, bc
	add	hl, bc
	add	hl, bc
	jp	(hl)
00295$:
	jp	00140$
	jp	00106$
	jp	00109$
	jp	00114$
	jp	00117$
	jp	00122$
	jp	00125$
	jp	00130$
	jp	00133$
	C$sampradv.c$776$6_0$758	= .
	.globl	C$sampradv.c$776$6_0$758
;./sampradv.c:776: case CONTROLLER_DIRECTION_UP:
00106$:
	C$sampradv.c$777$6_0$758	= .
	.globl	C$sampradv.c$777$6_0$758
;./sampradv.c:777: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.y,CONTROLLER_DIRECTION_UP)==TRUE)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#(_g_EnemiesSprites + 2) + 0)
	ld	l, #0x01
	call	_IsChallengeSpriteInsideBox
	dec	a
	jp	NZ,00140$
	C$sampradv.c$779$7_0$759	= .
	.globl	C$sampradv.c$779$7_0$759
;./sampradv.c:779: g_EnemiesSprites[0].location.y--;
	ld	bc, (#(_g_EnemiesSprites + 2) + 0)
	dec	bc
	ld	((_g_EnemiesSprites + 2)), bc
	C$sampradv.c$782$6_0$758	= .
	.globl	C$sampradv.c$782$6_0$758
;./sampradv.c:782: break;
	jp	00140$
	C$sampradv.c$784$6_0$758	= .
	.globl	C$sampradv.c$784$6_0$758
;./sampradv.c:784: case CONTROLLER_DIRECTION_UP_RIGHT:
00109$:
	C$sampradv.c$785$6_0$758	= .
	.globl	C$sampradv.c$785$6_0$758
;./sampradv.c:785: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.y,CONTROLLER_DIRECTION_UP)==TRUE){
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#(_g_EnemiesSprites + 2) + 0)
	ld	l, #0x01
	call	_IsChallengeSpriteInsideBox
	dec	a
	jr	NZ, 00111$
	C$sampradv.c$786$7_0$760	= .
	.globl	C$sampradv.c$786$7_0$760
;./sampradv.c:786: g_EnemiesSprites[0].location.y--;
	ld	bc, (#(_g_EnemiesSprites + 2) + 0)
	dec	bc
	ld	((_g_EnemiesSprites + 2)), bc
00111$:
	C$sampradv.c$788$6_0$758	= .
	.globl	C$sampradv.c$788$6_0$758
;./sampradv.c:788: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.x,CONTROLLER_DIRECTION_RIGHT)==TRUE){
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#_g_EnemiesSprites + 0)
	ld	l, #0x03
	call	_IsChallengeSpriteInsideBox
	dec	a
	jp	NZ,00140$
	C$sampradv.c$789$7_0$761	= .
	.globl	C$sampradv.c$789$7_0$761
;./sampradv.c:789: g_EnemiesSprites[0].location.x++;
	ld	bc, (#_g_EnemiesSprites + 0)
	inc	bc
	ld	(_g_EnemiesSprites), bc
	C$sampradv.c$792$6_0$758	= .
	.globl	C$sampradv.c$792$6_0$758
;./sampradv.c:792: break;
	jp	00140$
	C$sampradv.c$794$6_0$758	= .
	.globl	C$sampradv.c$794$6_0$758
;./sampradv.c:794: case CONTROLLER_DIRECTION_RIGHT:
00114$:
	C$sampradv.c$795$6_0$758	= .
	.globl	C$sampradv.c$795$6_0$758
;./sampradv.c:795: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.x,CONTROLLER_DIRECTION_RIGHT)==TRUE)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#_g_EnemiesSprites + 0)
	ld	l, #0x03
	call	_IsChallengeSpriteInsideBox
	dec	a
	jp	NZ,00140$
	C$sampradv.c$797$7_0$762	= .
	.globl	C$sampradv.c$797$7_0$762
;./sampradv.c:797: g_EnemiesSprites[0].location.x++;
	ld	bc, (#_g_EnemiesSprites + 0)
	inc	bc
	ld	(_g_EnemiesSprites), bc
	C$sampradv.c$800$6_0$758	= .
	.globl	C$sampradv.c$800$6_0$758
;./sampradv.c:800: break;
	jp	00140$
	C$sampradv.c$802$6_0$758	= .
	.globl	C$sampradv.c$802$6_0$758
;./sampradv.c:802: case CONTROLLER_DIRECTION_RIGHT_DOWN:
00117$:
	C$sampradv.c$803$6_0$758	= .
	.globl	C$sampradv.c$803$6_0$758
;./sampradv.c:803: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.y,CONTROLLER_DIRECTION_DOWN)==TRUE){
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#(_g_EnemiesSprites + 2) + 0)
	ld	l, #0x05
	call	_IsChallengeSpriteInsideBox
	dec	a
	jr	NZ, 00119$
	C$sampradv.c$804$7_0$763	= .
	.globl	C$sampradv.c$804$7_0$763
;./sampradv.c:804: g_EnemiesSprites[0].location.y++;
	ld	bc, (#(_g_EnemiesSprites + 2) + 0)
	inc	bc
	ld	((_g_EnemiesSprites + 2)), bc
00119$:
	C$sampradv.c$806$6_0$758	= .
	.globl	C$sampradv.c$806$6_0$758
;./sampradv.c:806: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.x,CONTROLLER_DIRECTION_RIGHT)==TRUE){
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#_g_EnemiesSprites + 0)
	ld	l, #0x03
	call	_IsChallengeSpriteInsideBox
	dec	a
	jp	NZ,00140$
	C$sampradv.c$807$7_0$764	= .
	.globl	C$sampradv.c$807$7_0$764
;./sampradv.c:807: g_EnemiesSprites[0].location.x++;
	ld	bc, (#_g_EnemiesSprites + 0)
	inc	bc
	ld	(_g_EnemiesSprites), bc
	C$sampradv.c$810$6_0$758	= .
	.globl	C$sampradv.c$810$6_0$758
;./sampradv.c:810: break;
	jp	00140$
	C$sampradv.c$812$6_0$758	= .
	.globl	C$sampradv.c$812$6_0$758
;./sampradv.c:812: case CONTROLLER_DIRECTION_DOWN:
00122$:
	C$sampradv.c$813$6_0$758	= .
	.globl	C$sampradv.c$813$6_0$758
;./sampradv.c:813: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.y,CONTROLLER_DIRECTION_DOWN)==TRUE)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#(_g_EnemiesSprites + 2) + 0)
	ld	l, #0x05
	call	_IsChallengeSpriteInsideBox
	dec	a
	jr	NZ, 00140$
	C$sampradv.c$815$7_0$765	= .
	.globl	C$sampradv.c$815$7_0$765
;./sampradv.c:815: g_EnemiesSprites[0].location.y++;
	ld	bc, (#(_g_EnemiesSprites + 2) + 0)
	inc	bc
	ld	((_g_EnemiesSprites + 2)), bc
	C$sampradv.c$818$6_0$758	= .
	.globl	C$sampradv.c$818$6_0$758
;./sampradv.c:818: break;
	jr	00140$
	C$sampradv.c$820$6_0$758	= .
	.globl	C$sampradv.c$820$6_0$758
;./sampradv.c:820: case CONTROLLER_DIRECTION_DOWN_LEFT:
00125$:
	C$sampradv.c$821$6_0$758	= .
	.globl	C$sampradv.c$821$6_0$758
;./sampradv.c:821: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.y,CONTROLLER_DIRECTION_DOWN)==TRUE){
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#(_g_EnemiesSprites + 2) + 0)
	ld	l, #0x05
	call	_IsChallengeSpriteInsideBox
	dec	a
	jr	NZ, 00127$
	C$sampradv.c$822$7_0$766	= .
	.globl	C$sampradv.c$822$7_0$766
;./sampradv.c:822: g_EnemiesSprites[0].location.y++;
	ld	bc, (#(_g_EnemiesSprites + 2) + 0)
	inc	bc
	ld	((_g_EnemiesSprites + 2)), bc
00127$:
	C$sampradv.c$824$6_0$758	= .
	.globl	C$sampradv.c$824$6_0$758
;./sampradv.c:824: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.x,CONTROLLER_DIRECTION_LEFT)==TRUE){
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#_g_EnemiesSprites + 0)
	ld	l, #0x07
	call	_IsChallengeSpriteInsideBox
	dec	a
	jr	NZ, 00140$
	C$sampradv.c$825$7_0$767	= .
	.globl	C$sampradv.c$825$7_0$767
;./sampradv.c:825: g_EnemiesSprites[0].location.x--;
	ld	bc, (#_g_EnemiesSprites + 0)
	dec	bc
	ld	(_g_EnemiesSprites), bc
	C$sampradv.c$828$6_0$758	= .
	.globl	C$sampradv.c$828$6_0$758
;./sampradv.c:828: break;
	jr	00140$
	C$sampradv.c$830$6_0$758	= .
	.globl	C$sampradv.c$830$6_0$758
;./sampradv.c:830: case CONTROLLER_DIRECTION_LEFT:
00130$:
	C$sampradv.c$831$6_0$758	= .
	.globl	C$sampradv.c$831$6_0$758
;./sampradv.c:831: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.x,CONTROLLER_DIRECTION_LEFT)==TRUE)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#_g_EnemiesSprites + 0)
	ld	l, #0x07
	call	_IsChallengeSpriteInsideBox
	dec	a
	jr	NZ, 00140$
	C$sampradv.c$833$7_0$768	= .
	.globl	C$sampradv.c$833$7_0$768
;./sampradv.c:833: g_EnemiesSprites[0].location.x--;
	ld	bc, (#_g_EnemiesSprites + 0)
	dec	bc
	ld	(_g_EnemiesSprites), bc
	C$sampradv.c$836$6_0$758	= .
	.globl	C$sampradv.c$836$6_0$758
;./sampradv.c:836: break;
	jr	00140$
	C$sampradv.c$838$6_0$758	= .
	.globl	C$sampradv.c$838$6_0$758
;./sampradv.c:838: case CONTROLLER_DIRECTION_LEFT_UP:
00133$:
	C$sampradv.c$839$6_0$758	= .
	.globl	C$sampradv.c$839$6_0$758
;./sampradv.c:839: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.y,CONTROLLER_DIRECTION_UP)==TRUE){
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#(_g_EnemiesSprites + 2) + 0)
	ld	l, #0x01
	call	_IsChallengeSpriteInsideBox
	dec	a
	jr	NZ, 00135$
	C$sampradv.c$840$7_0$769	= .
	.globl	C$sampradv.c$840$7_0$769
;./sampradv.c:840: g_EnemiesSprites[0].location.y--;
	ld	bc, (#(_g_EnemiesSprites + 2) + 0)
	dec	bc
	ld	((_g_EnemiesSprites + 2)), bc
00135$:
	C$sampradv.c$842$6_0$758	= .
	.globl	C$sampradv.c$842$6_0$758
;./sampradv.c:842: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[0].location.x,CONTROLLER_DIRECTION_LEFT)==TRUE){
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (#_g_EnemiesSprites + 0)
	ld	l, #0x07
	call	_IsChallengeSpriteInsideBox
	dec	a
	jr	NZ, 00140$
	C$sampradv.c$843$7_0$770	= .
	.globl	C$sampradv.c$843$7_0$770
;./sampradv.c:843: g_EnemiesSprites[0].location.x--;
	ld	bc, (#_g_EnemiesSprites + 0)
	dec	bc
	ld	(_g_EnemiesSprites), bc
	C$sampradv.c$846$4_0$756	= .
	.globl	C$sampradv.c$846$4_0$756
;./sampradv.c:846: }
00140$:
	C$sampradv.c$850$4_0$756	= .
	.globl	C$sampradv.c$850$4_0$756
;./sampradv.c:850: if(MoveChallengeEnemiesSprite(1)==TRUE || MoveChallengeEnemiesSprite(2)==TRUE || MoveChallengeEnemiesSprite(3)==TRUE || MoveChallengeEnemiesSprite(4)==TRUE){
	ld	a, #0x01
	call	_MoveChallengeEnemiesSprite
	dec	a
	jr	Z, 00148$
	ld	a, #0x02
	call	_MoveChallengeEnemiesSprite
	dec	a
	jr	Z, 00148$
	ld	a, #0x03
	call	_MoveChallengeEnemiesSprite
	dec	a
	jr	Z, 00148$
	ld	a, #0x04
	call	_MoveChallengeEnemiesSprite
	dec	a
	jp	NZ,00159$
	C$sampradv.c$851$2_0$751	= .
	.globl	C$sampradv.c$851$2_0$751
;./sampradv.c:851: break;
00148$:
	C$sampradv.c$859$1_0$749	= .
	.globl	C$sampradv.c$859$1_0$749
;./sampradv.c:859: HideChallengeSprites();
	call	_HideChallengeSprites
	C$sampradv.c$860$1_0$749	= .
	.globl	C$sampradv.c$860$1_0$749
;./sampradv.c:860: ClearMazeFooterInfo();
	call	_ClearMazeFooterInfo
	C$sampradv.c$861$1_0$749	= .
	.globl	C$sampradv.c$861$1_0$749
;./sampradv.c:861: ShowSamFace(5,8,FALSE);
	xor	a, a
	push	af
	inc	sp
	ld	l, #0x08
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x05
	call	_ShowSamFace
	C$sampradv.c$862$1_0$749	= .
	.globl	C$sampradv.c$862$1_0$749
;./sampradv.c:862: MusicOff();
	call	_MusicOff
;./sampradv.c:864: for(u16 s=0;s<300;s++)
	ld	hl, #0x0000
	ex	(sp), hl
00162$:
	pop	bc
	push	bc
	ld	a, c
	sub	a, #0x2c
	ld	a, b
	sbc	a, #0x01
	jr	NC, 00149$
	C$sampradv.c$866$3_0$773	= .
	.globl	C$sampradv.c$866$3_0$773
;./sampradv.c:866: PlayLostCoin();
	call	_PlayLostCoin
;./sampradv.c:867: Print_DrawTextAt(17,10,"COIN");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x11
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x0a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_15
	call	_Print_DrawText
;./sampradv.c:868: Print_DrawTextAt(17,13,"LOST");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x11
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x0d
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_16
	call	_Print_DrawText
	C$sampradv.c$864$2_0$772	= .
	.globl	C$sampradv.c$864$2_0$772
;./sampradv.c:864: for(u16 s=0;s<300;s++)
	inc	-2 (ix)
	jr	NZ, 00162$
	inc	-1 (ix)
	jr	00162$
00149$:
	C$sampradv.c$870$1_0$749	= .
	.globl	C$sampradv.c$870$1_0$749
;./sampradv.c:870: CloseChallengeBox();
	call	_CloseChallengeBox
	C$sampradv.c$871$1_0$749	= .
	.globl	C$sampradv.c$871$1_0$749
;./sampradv.c:871: ShowMazeFooterInfo();
	call	_ShowMazeFooterInfo
	C$sampradv.c$873$1_0$749	= .
	.globl	C$sampradv.c$873$1_0$749
;./sampradv.c:873: return FALSE;
	xor	a, a
00164$:
	C$sampradv.c$874$1_0$749	= .
	.globl	C$sampradv.c$874$1_0$749
;./sampradv.c:874: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$874$1_0$749	= .
	.globl	C$sampradv.c$874$1_0$749
	XG$StartNewChallenge$0$0	= .
	.globl	XG$StartNewChallenge$0$0
	ret
Fsampradv$__str_14$0_0$0 == .
___str_14:
	.ascii "EXIT OPEN"
	.db 0x00
Fsampradv$__str_15$0_0$0 == .
___str_15:
	.ascii "COIN"
	.db 0x00
Fsampradv$__str_16$0_0$0 == .
___str_16:
	.ascii "LOST"
	.db 0x00
	G$PlayLostCoin$0$0	= .
	.globl	G$PlayLostCoin$0$0
	C$sampradv.c$878$1_0$792	= .
	.globl	C$sampradv.c$878$1_0$792
;./sampradv.c:878: void PlayLostCoin(){
;	---------------------------------
; Function PlayLostCoin
; ---------------------------------
_PlayLostCoin::
	C$sampradv.c$879$1_0$792	= .
	.globl	C$sampradv.c$879$1_0$792
;./sampradv.c:879: PlayBankSFX(9, 0);
	ld	l, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x09
	C$sampradv.c$880$1_0$792	= .
	.globl	C$sampradv.c$880$1_0$792
;./sampradv.c:880: }
	C$sampradv.c$880$1_0$792	= .
	.globl	C$sampradv.c$880$1_0$792
	XG$PlayLostCoin$0$0	= .
	.globl	XG$PlayLostCoin$0$0
	jp	_PlayBankSFX
	G$IsChallengeSpriteInsideBox$0$0	= .
	.globl	G$IsChallengeSpriteInsideBox$0$0
	C$sampradv.c$883$1_0$794	= .
	.globl	C$sampradv.c$883$1_0$794
;./sampradv.c:883: bool IsChallengeSpriteInsideBox(u8 value, u8 direction){
;	---------------------------------
; Function IsChallengeSpriteInsideBox
; ---------------------------------
_IsChallengeSpriteInsideBox::
	ld	c, a
	C$sampradv.c$884$1_0$794	= .
	.globl	C$sampradv.c$884$1_0$794
;./sampradv.c:884: if(direction==CONTROLLER_DIRECTION_UP){	
	ld	a, l
	dec	a
	jr	NZ, 00105$
	C$sampradv.c$885$2_0$795	= .
	.globl	C$sampradv.c$885$2_0$795
;./sampradv.c:885: if(value>55)
	ld	a, #0x37
	sub	a, c
	jr	NC, 00102$
	C$sampradv.c$887$3_0$796	= .
	.globl	C$sampradv.c$887$3_0$796
;./sampradv.c:887: return TRUE;
	ld	a, #0x01
	ret
00102$:
	C$sampradv.c$891$3_0$797	= .
	.globl	C$sampradv.c$891$3_0$797
;./sampradv.c:891: return FALSE;
	xor	a, a
	ret
00105$:
	C$sampradv.c$894$1_0$794	= .
	.globl	C$sampradv.c$894$1_0$794
;./sampradv.c:894: if(direction==CONTROLLER_DIRECTION_RIGHT){	
	ld	a, l
	sub	a, #0x03
	jr	NZ, 00110$
	C$sampradv.c$895$2_0$798	= .
	.globl	C$sampradv.c$895$2_0$798
;./sampradv.c:895: if(value<200)
	ld	a, c
	sub	a, #0xc8
	jr	NC, 00107$
	C$sampradv.c$897$3_0$799	= .
	.globl	C$sampradv.c$897$3_0$799
;./sampradv.c:897: return TRUE;
	ld	a, #0x01
	ret
00107$:
	C$sampradv.c$901$3_0$800	= .
	.globl	C$sampradv.c$901$3_0$800
;./sampradv.c:901: return FALSE;
	xor	a, a
	ret
00110$:
	C$sampradv.c$904$1_0$794	= .
	.globl	C$sampradv.c$904$1_0$794
;./sampradv.c:904: if(direction==CONTROLLER_DIRECTION_DOWN){	
	ld	a, l
	sub	a, #0x05
	jr	NZ, 00115$
	C$sampradv.c$905$2_0$801	= .
	.globl	C$sampradv.c$905$2_0$801
;./sampradv.c:905: if(value<119)
	ld	a, c
	sub	a, #0x77
	jr	NC, 00112$
	C$sampradv.c$907$3_0$802	= .
	.globl	C$sampradv.c$907$3_0$802
;./sampradv.c:907: return TRUE;
	ld	a, #0x01
	ret
00112$:
	C$sampradv.c$911$3_0$803	= .
	.globl	C$sampradv.c$911$3_0$803
;./sampradv.c:911: return FALSE;
	xor	a, a
	ret
00115$:
	C$sampradv.c$914$1_0$794	= .
	.globl	C$sampradv.c$914$1_0$794
;./sampradv.c:914: if(direction==CONTROLLER_DIRECTION_LEFT){	
	ld	a, l
	sub	a, #0x07
	jr	NZ, 00120$
	C$sampradv.c$915$2_0$804	= .
	.globl	C$sampradv.c$915$2_0$804
;./sampradv.c:915: if(value>32)
	ld	a, #0x20
	sub	a, c
	jr	NC, 00117$
	C$sampradv.c$917$3_0$805	= .
	.globl	C$sampradv.c$917$3_0$805
;./sampradv.c:917: return TRUE;
	ld	a, #0x01
	ret
00117$:
	C$sampradv.c$921$3_0$806	= .
	.globl	C$sampradv.c$921$3_0$806
;./sampradv.c:921: return FALSE;
	xor	a, a
	ret
00120$:
	C$sampradv.c$924$1_0$794	= .
	.globl	C$sampradv.c$924$1_0$794
;./sampradv.c:924: return FALSE;
	xor	a, a
	C$sampradv.c$925$1_0$794	= .
	.globl	C$sampradv.c$925$1_0$794
;./sampradv.c:925: }
	C$sampradv.c$925$1_0$794	= .
	.globl	C$sampradv.c$925$1_0$794
	XG$IsChallengeSpriteInsideBox$0$0	= .
	.globl	XG$IsChallengeSpriteInsideBox$0$0
	ret
	G$MoveChallengeEnemiesSprite$0$0	= .
	.globl	G$MoveChallengeEnemiesSprite$0$0
	C$sampradv.c$928$1_0$808	= .
	.globl	C$sampradv.c$928$1_0$808
;./sampradv.c:928: bool MoveChallengeEnemiesSprite(u8 spriteId){
;	---------------------------------
; Function MoveChallengeEnemiesSprite
; ---------------------------------
_MoveChallengeEnemiesSprite::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	hl, #-16
	add	hl, sp
	ld	sp, hl
	ld	-1 (ix), a
	C$sampradv.c$930$1_0$808	= .
	.globl	C$sampradv.c$930$1_0$808
;./sampradv.c:930: switch(g_Maze.challengeType)
	ld	a, (#(_g_Maze + 1467) + 0)
	ld	-6 (ix), a
	C$sampradv.c$933$1_0$808	= .
	.globl	C$sampradv.c$933$1_0$808
;./sampradv.c:933: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	c, -1 (ix)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, hl
	ld	-3 (ix), l
	ld	-2 (ix), h
	C$sampradv.c$936$1_0$808	= .
	.globl	C$sampradv.c$936$1_0$808
;./sampradv.c:936: switch(spriteId){
	ld	a, -1 (ix)
	dec	a
	ld	a, #0x01
	jr	Z, 00503$
	xor	a, a
00503$:
	ld	-5 (ix), a
	ld	a, -1 (ix)
	sub	a, #0x02
	ld	a, #0x01
	jr	Z, 00505$
	xor	a, a
00505$:
	ld	-4 (ix), a
	C$sampradv.c$930$1_0$808	= .
	.globl	C$sampradv.c$930$1_0$808
;./sampradv.c:930: switch(g_Maze.challengeType)
	ld	a, -6 (ix)
	dec	a
	jr	Z, 00101$
	ld	a, -6 (ix)
	sub	a, #0x02
	jp	Z,00134$
	ld	a, -6 (ix)
	sub	a, #0x03
	jp	Z,00169$
	jp	00209$
	C$sampradv.c$932$2_0$809	= .
	.globl	C$sampradv.c$932$2_0$809
;./sampradv.c:932: case CHALLENGE_TYPE_TANK:
00101$:
	C$sampradv.c$933$2_0$809	= .
	.globl	C$sampradv.c$933$2_0$809
;./sampradv.c:933: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	a, #<(_g_EnemiesSprites)
	add	a, -3 (ix)
	ld	-16 (ix), a
	ld	a, #>(_g_EnemiesSprites)
	adc	a, -2 (ix)
	ld	-15 (ix), a
	C$sampradv.c$939$1_0$808	= .
	.globl	C$sampradv.c$939$1_0$808
;./sampradv.c:939: g_EnemiesSprites[spriteId].location.y=56;
	ld	a, -16 (ix)
	add	a, #0x02
	ld	-14 (ix), a
	ld	a, -15 (ix)
	adc	a, #0x00
	ld	-13 (ix), a
	C$sampradv.c$933$2_0$809	= .
	.globl	C$sampradv.c$933$2_0$809
;./sampradv.c:933: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	a, (hl)
	ld	-3 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-2 (ix), a
	C$sampradv.c$940$1_0$808	= .
	.globl	C$sampradv.c$940$1_0$808
;./sampradv.c:940: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_DOWN;
	ld	a, -16 (ix)
	add	a, #0x0b
	ld	-12 (ix), a
	ld	a, -15 (ix)
	adc	a, #0x00
	ld	-11 (ix), a
	C$sampradv.c$935$1_0$808	= .
	.globl	C$sampradv.c$935$1_0$808
;./sampradv.c:935: g_EnemiesSprites[spriteId].moveDownAllowed=FALSE; // Bullet not running
	ld	a, -16 (ix)
	add	a, #0x07
	ld	-10 (ix), a
	ld	a, -15 (ix)
	adc	a, #0x00
	ld	-9 (ix), a
	C$sampradv.c$933$2_0$809	= .
	.globl	C$sampradv.c$933$2_0$809
;./sampradv.c:933: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	a, -3 (ix)
	sub	a, #0xd0
	or	a, -2 (ix)
	jr	NZ, 00106$
	C$sampradv.c$935$3_0$810	= .
	.globl	C$sampradv.c$935$3_0$810
;./sampradv.c:935: g_EnemiesSprites[spriteId].moveDownAllowed=FALSE; // Bullet not running
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	ld	(hl), #0x00
	C$sampradv.c$936$3_0$810	= .
	.globl	C$sampradv.c$936$3_0$810
;./sampradv.c:936: switch(spriteId){
	ld	a, -5 (ix)
	or	a, a
	jr	NZ, 00102$
	ld	a, -4 (ix)
	or	a, a
	jr	NZ, 00103$
	jr	00106$
	C$sampradv.c$937$4_0$811	= .
	.globl	C$sampradv.c$937$4_0$811
;./sampradv.c:937: case 1:
00102$:
	C$sampradv.c$938$4_0$811	= .
	.globl	C$sampradv.c$938$4_0$811
;./sampradv.c:938: g_EnemiesSprites[spriteId].location.x=33;
	pop	hl
	push	hl
	ld	(hl), #0x21
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$939$4_0$811	= .
	.globl	C$sampradv.c$939$4_0$811
;./sampradv.c:939: g_EnemiesSprites[spriteId].location.y=56;
	pop	bc
	pop	hl
	push	hl
	push	bc
	ld	(hl), #0x38
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$940$4_0$811	= .
	.globl	C$sampradv.c$940$4_0$811
;./sampradv.c:940: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_DOWN;
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	(hl), #0x05
	C$sampradv.c$941$4_0$811	= .
	.globl	C$sampradv.c$941$4_0$811
;./sampradv.c:941: break;
	jr	00106$
	C$sampradv.c$942$4_0$811	= .
	.globl	C$sampradv.c$942$4_0$811
;./sampradv.c:942: case 2:	
00103$:
	C$sampradv.c$943$4_0$811	= .
	.globl	C$sampradv.c$943$4_0$811
;./sampradv.c:943: g_EnemiesSprites[spriteId].location.x=199;
	pop	hl
	push	hl
	ld	(hl), #0xc7
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$944$4_0$811	= .
	.globl	C$sampradv.c$944$4_0$811
;./sampradv.c:944: g_EnemiesSprites[spriteId].location.y=118;
	pop	bc
	pop	hl
	push	hl
	push	bc
	ld	(hl), #0x76
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$945$4_0$811	= .
	.globl	C$sampradv.c$945$4_0$811
;./sampradv.c:945: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_UP;
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	(hl), #0x01
	C$sampradv.c$947$2_0$809	= .
	.globl	C$sampradv.c$947$2_0$809
;./sampradv.c:947: }
00106$:
	C$sampradv.c$952$2_0$809	= .
	.globl	C$sampradv.c$952$2_0$809
;./sampradv.c:952: if(g_EnemiesSprites[spriteId].moveDownAllowed==FALSE){
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	ld	a, (hl)
	ld	-2 (ix), a
	C$sampradv.c$955$1_0$808	= .
	.globl	C$sampradv.c$955$1_0$808
;./sampradv.c:955: g_EnemiesSprites[spriteId+2].location.y=g_EnemiesSprites[spriteId].location.y;
	ld	c, -1 (ix)
	inc	c
	inc	c
	C$sampradv.c$956$1_0$808	= .
	.globl	C$sampradv.c$956$1_0$808
;./sampradv.c:956: if(spriteId%2){
	ld	a, -1 (ix)
	and	a, #0x01
	ld	-8 (ix), a
	ld	-7 (ix), #0x00
	C$sampradv.c$955$1_0$808	= .
	.globl	C$sampradv.c$955$1_0$808
;./sampradv.c:955: g_EnemiesSprites[spriteId+2].location.y=g_EnemiesSprites[spriteId].location.y;
	ld	a, c
	rlca
	sbc	a, a
	ld	b, a
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, hl
	ld	de, #_g_EnemiesSprites
	add	hl, de
	ld	-6 (ix), l
	ld	-5 (ix), h
	ld	a, -6 (ix)
	add	a, #0x02
	ld	-4 (ix), a
	ld	a, -5 (ix)
	adc	a, #0x00
	ld	-3 (ix), a
	C$sampradv.c$952$2_0$809	= .
	.globl	C$sampradv.c$952$2_0$809
;./sampradv.c:952: if(g_EnemiesSprites[spriteId].moveDownAllowed==FALSE){
	ld	a, -2 (ix)
	or	a, a
	jp	NZ, 00122$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	call	_Math_GetRandom8
	ld	-2 (ix), a
	and	a, #0x01
	ld	-2 (ix), a
	inc	a
	C$sampradv.c$953$5_0$866	= .
	.globl	C$sampradv.c$953$5_0$866
;./sampradv.c:953: if(Math_GetRandomRange8(1,3)==1){
	dec	a
	jp	NZ,00123$
	C$sampradv.c$954$4_0$813	= .
	.globl	C$sampradv.c$954$4_0$813
;./sampradv.c:954: g_EnemiesSprites[spriteId].moveDownAllowed=TRUE;
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	ld	(hl), #0x01
	C$sampradv.c$955$4_0$813	= .
	.globl	C$sampradv.c$955$4_0$813
;./sampradv.c:955: g_EnemiesSprites[spriteId+2].location.y=g_EnemiesSprites[spriteId].location.y;
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$sampradv.c$957$1_0$808	= .
	.globl	C$sampradv.c$957$1_0$808
;./sampradv.c:957: g_EnemiesSprites[spriteId+2].location.x=g_EnemiesSprites[spriteId].location.x-3;
	pop	hl
	push	hl
	ld	a, (hl)
	ld	-3 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-2 (ix), a
	C$sampradv.c$956$4_0$813	= .
	.globl	C$sampradv.c$956$4_0$813
;./sampradv.c:956: if(spriteId%2){
	ld	a, -7 (ix)
	or	a, -8 (ix)
	jr	Z, 00108$
	C$sampradv.c$957$5_0$814	= .
	.globl	C$sampradv.c$957$5_0$814
;./sampradv.c:957: g_EnemiesSprites[spriteId+2].location.x=g_EnemiesSprites[spriteId].location.x-3;
	ld	a, -3 (ix)
	add	a, #0xfd
	ld	-8 (ix), a
	ld	a, -2 (ix)
	adc	a, #0xff
	ld	-7 (ix), a
	ld	a, -8 (ix)
	ld	-3 (ix), a
	ld	a, -7 (ix)
	ld	-2 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	jp	00123$
00108$:
	C$sampradv.c$960$5_0$815	= .
	.globl	C$sampradv.c$960$5_0$815
;./sampradv.c:960: g_EnemiesSprites[spriteId+2].location.x=g_EnemiesSprites[spriteId].location.x+13;
	ld	a, -3 (ix)
	add	a, #0x0d
	ld	-8 (ix), a
	ld	a, -2 (ix)
	adc	a, #0x00
	ld	-7 (ix), a
	ld	a, -8 (ix)
	ld	-3 (ix), a
	ld	a, -7 (ix)
	ld	-2 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	jp	00123$
00122$:
	C$sampradv.c$966$1_0$808	= .
	.globl	C$sampradv.c$966$1_0$808
;./sampradv.c:966: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId+2].location.x,CONTROLLER_DIRECTION_RIGHT)==FALSE){
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, (hl)
	ld	-2 (ix), a
	C$sampradv.c$965$3_0$816	= .
	.globl	C$sampradv.c$965$3_0$816
;./sampradv.c:965: if(spriteId%2){
	ld	a, -7 (ix)
	or	a, -8 (ix)
	jr	Z, 00119$
	C$sampradv.c$966$4_0$817	= .
	.globl	C$sampradv.c$966$4_0$817
;./sampradv.c:966: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId+2].location.x,CONTROLLER_DIRECTION_RIGHT)==FALSE){
	ld	l, #0x03
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00113$
	C$sampradv.c$967$5_0$818	= .
	.globl	C$sampradv.c$967$5_0$818
;./sampradv.c:967: g_EnemiesSprites[spriteId+2].location.y=208;
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$968$5_0$818	= .
	.globl	C$sampradv.c$968$5_0$818
;./sampradv.c:968: g_EnemiesSprites[spriteId].moveDownAllowed=FALSE;
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	ld	(hl), #0x00
	jr	00123$
00113$:
	C$sampradv.c$971$5_0$819	= .
	.globl	C$sampradv.c$971$5_0$819
;./sampradv.c:971: g_EnemiesSprites[spriteId+2].location.x=g_EnemiesSprites[spriteId+2].location.x+3;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	inc	bc
	inc	bc
	inc	bc
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	jr	00123$
00119$:
	C$sampradv.c$976$4_0$820	= .
	.globl	C$sampradv.c$976$4_0$820
;./sampradv.c:976: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId+2].location.x,CONTROLLER_DIRECTION_LEFT)==FALSE){
	ld	l, #0x07
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00116$
	C$sampradv.c$977$5_0$821	= .
	.globl	C$sampradv.c$977$5_0$821
;./sampradv.c:977: g_EnemiesSprites[spriteId+2].location.y=208;
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$978$5_0$821	= .
	.globl	C$sampradv.c$978$5_0$821
;./sampradv.c:978: g_EnemiesSprites[spriteId].moveDownAllowed=FALSE;
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	ld	(hl), #0x00
	jr	00123$
00116$:
	C$sampradv.c$981$5_0$822	= .
	.globl	C$sampradv.c$981$5_0$822
;./sampradv.c:981: g_EnemiesSprites[spriteId+2].location.x=g_EnemiesSprites[spriteId+2].location.x-3;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	ld	a, c
	add	a, #0xfd
	ld	c, a
	ld	a, b
	adc	a, #0xff
	ld	b, a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
00123$:
	C$sampradv.c$986$2_0$809	= .
	.globl	C$sampradv.c$986$2_0$809
;./sampradv.c:986: PutChallengeSprites();
	call	_PutChallengeSprites
	C$sampradv.c$988$2_0$809	= .
	.globl	C$sampradv.c$988$2_0$809
;./sampradv.c:988: if(g_EnemiesSprites[spriteId].direction==CONTROLLER_DIRECTION_UP){
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	a, (hl)
	dec	a
	jr	NZ, 00128$
	C$sampradv.c$989$3_0$823	= .
	.globl	C$sampradv.c$989$3_0$823
;./sampradv.c:989: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_UP)==FALSE){
	ld	l, -14 (ix)
	ld	h, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x01
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00125$
	C$sampradv.c$990$4_0$824	= .
	.globl	C$sampradv.c$990$4_0$824
;./sampradv.c:990: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_DOWN;
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	(hl), #0x05
	C$sampradv.c$991$4_0$824	= .
	.globl	C$sampradv.c$991$4_0$824
;./sampradv.c:991: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	inc	bc
	pop	de
	pop	hl
	push	hl
	push	de
	ld	(hl), c
	inc	hl
	ld	(hl), b
	jr	00128$
00125$:
	C$sampradv.c$994$4_0$825	= .
	.globl	C$sampradv.c$994$4_0$825
;./sampradv.c:994: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	bc
	pop	de
	pop	hl
	push	hl
	push	de
	ld	(hl), c
	inc	hl
	ld	(hl), b
00128$:
	C$sampradv.c$997$2_0$809	= .
	.globl	C$sampradv.c$997$2_0$809
;./sampradv.c:997: if(g_EnemiesSprites[spriteId].direction==CONTROLLER_DIRECTION_DOWN){
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	a, (hl)
	sub	a, #0x05
	jp	NZ,00209$
	C$sampradv.c$998$3_0$826	= .
	.globl	C$sampradv.c$998$3_0$826
;./sampradv.c:998: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_DOWN)==FALSE){
	ld	l, -14 (ix)
	ld	h, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x05
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00130$
	C$sampradv.c$999$4_0$827	= .
	.globl	C$sampradv.c$999$4_0$827
;./sampradv.c:999: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_UP;
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	(hl), #0x01
	C$sampradv.c$1000$4_0$827	= .
	.globl	C$sampradv.c$1000$4_0$827
;./sampradv.c:1000: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	bc
	pop	de
	pop	hl
	push	hl
	push	de
	ld	(hl), c
	inc	hl
	ld	(hl), b
	jp	00209$
00130$:
	C$sampradv.c$1003$4_0$828	= .
	.globl	C$sampradv.c$1003$4_0$828
;./sampradv.c:1003: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	inc	bc
	pop	de
	pop	hl
	push	hl
	push	de
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$sampradv.c$1006$2_0$809	= .
	.globl	C$sampradv.c$1006$2_0$809
;./sampradv.c:1006: break;
	jp	00209$
	C$sampradv.c$1008$2_0$809	= .
	.globl	C$sampradv.c$1008$2_0$809
;./sampradv.c:1008: case CHALLENGE_TYPE_BOMBS:
00134$:
	C$sampradv.c$1009$2_0$809	= .
	.globl	C$sampradv.c$1009$2_0$809
;./sampradv.c:1009: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	a, -3 (ix)
	add	a, #<(_g_EnemiesSprites)
	ld	-7 (ix), a
	ld	a, -2 (ix)
	adc	a, #>(_g_EnemiesSprites)
	ld	-6 (ix), a
	C$sampradv.c$1054$1_0$808	= .
	.globl	C$sampradv.c$1054$1_0$808
;./sampradv.c:1054: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_UP)==FALSE || IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.x,CONTROLLER_DIRECTION_LEFT)==FALSE){
	ld	a, -7 (ix)
	add	a, #0x02
	ld	-9 (ix), a
	ld	a, -6 (ix)
	adc	a, #0x00
	ld	-8 (ix), a
	C$sampradv.c$1009$2_0$809	= .
	.globl	C$sampradv.c$1009$2_0$809
;./sampradv.c:1009: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-3 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-2 (ix), a
	C$sampradv.c$1016$1_0$808	= .
	.globl	C$sampradv.c$1016$1_0$808
;./sampradv.c:1016: g_EnemiesSprites[1].step=0;	// Explosion Speed;
	C$sampradv.c$1017$1_0$808	= .
	.globl	C$sampradv.c$1017$1_0$808
;./sampradv.c:1017: g_EnemiesSprites[1].old=100; // Explosion time
	C$sampradv.c$1009$2_0$809	= .
	.globl	C$sampradv.c$1009$2_0$809
;./sampradv.c:1009: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	a, -3 (ix)
	sub	a, #0xd0
	or	a, -2 (ix)
	jp	NZ,00143$
	C$sampradv.c$1011$3_0$829	= .
	.globl	C$sampradv.c$1011$3_0$829
;./sampradv.c:1011: if(g_EnemiesSprites[1].moveDownAllowed==FALSE||g_EnemiesSprites[2].moveDownAllowed==FALSE||g_EnemiesSprites[3].moveDownAllowed==FALSE||g_EnemiesSprites[4].moveDownAllowed==FALSE){
	ld	a, (#_g_EnemiesSprites + 19)
	ld	-2 (ix), a
	or	a, a
	jr	Z, 00135$
	ld	a, (#_g_EnemiesSprites + 31)
	ld	-2 (ix), a
	or	a, a
	jr	Z, 00135$
	ld	a, (#_g_EnemiesSprites + 43)
	ld	-2 (ix), a
	or	a, a
	jr	Z, 00135$
	ld	a, (#_g_EnemiesSprites + 55)
	or	a, a
	jr	NZ, 00136$
00135$:
	C$sampradv.c$1012$4_0$830	= .
	.globl	C$sampradv.c$1012$4_0$830
;./sampradv.c:1012: PutChallengeSprites();
	call	_PutChallengeSprites
	C$sampradv.c$1013$4_0$830	= .
	.globl	C$sampradv.c$1013$4_0$830
;./sampradv.c:1013: return FALSE;
	xor	a, a
	jp	00212$
00136$:
	C$sampradv.c$1016$3_0$829	= .
	.globl	C$sampradv.c$1016$3_0$829
;./sampradv.c:1016: g_EnemiesSprites[1].step=0;	// Explosion Speed;
	ld	hl, #(_g_EnemiesSprites + 16)
	ld	(hl), #0x00
	C$sampradv.c$1017$3_0$829	= .
	.globl	C$sampradv.c$1017$3_0$829
;./sampradv.c:1017: g_EnemiesSprites[1].old=100; // Explosion time
	ld	hl, #(_g_EnemiesSprites + 18)
	ld	(hl), #0x64
	C$sampradv.c$1018$3_0$829	= .
	.globl	C$sampradv.c$1018$3_0$829
;./sampradv.c:1018: if(spriteId==1){
	ld	a, -5 (ix)
	or	a, a
	jr	Z, 00143$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	call	_Math_GetRandom8
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	de, #0x008c
	call	__modsint
	ld	a, e
	add	a, #0x2d
	C$sampradv.c$1020$6_0$869	= .
	.globl	C$sampradv.c$1020$6_0$869
;./sampradv.c:1020: g_EnemiesSprites[1].location.x=Math_GetRandomRange8(45,185);
	ld	c, a
	ld	b, #0x00
	ld	((_g_EnemiesSprites + 12)), bc
	C$sampradv.c$1021$4_0$831	= .
	.globl	C$sampradv.c$1021$4_0$831
;./sampradv.c:1021: g_EnemiesSprites[1].location.y=90;
	ld	hl, #0x005a
	ld	((_g_EnemiesSprites + 14)), hl
	C$sampradv.c$1022$4_0$831	= .
	.globl	C$sampradv.c$1022$4_0$831
;./sampradv.c:1022: g_EnemiesSprites[1].direction=CONTROLLER_DIRECTION_LEFT_UP;
	ld	hl, #(_g_EnemiesSprites + 23)
	ld	(hl), #0x08
	C$sampradv.c$1024$4_0$831	= .
	.globl	C$sampradv.c$1024$4_0$831
;./sampradv.c:1024: g_EnemiesSprites[2].location.x=g_EnemiesSprites[1].location.x+8;
	ld	e, c
	ld	d, b
	ld	hl, #0x0008
	add	hl, de
	ex	de, hl
	ld	((_g_EnemiesSprites + 24)), de
	C$sampradv.c$1025$4_0$831	= .
	.globl	C$sampradv.c$1025$4_0$831
;./sampradv.c:1025: g_EnemiesSprites[2].location.y=g_EnemiesSprites[1].location.y;
	ld	hl, #(_g_EnemiesSprites + 14)
	ld	a, (hl)
	ld	-3 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-2 (ix), a
	ld	hl, #(_g_EnemiesSprites + 26)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1026$4_0$831	= .
	.globl	C$sampradv.c$1026$4_0$831
;./sampradv.c:1026: g_EnemiesSprites[2].direction=CONTROLLER_DIRECTION_UP_RIGHT;
	ld	hl, #(_g_EnemiesSprites + 35)
	ld	(hl), #0x02
	C$sampradv.c$1028$4_0$831	= .
	.globl	C$sampradv.c$1028$4_0$831
;./sampradv.c:1028: g_EnemiesSprites[3].location.x=g_EnemiesSprites[1].location.x;
	ld	((_g_EnemiesSprites + 36)), bc
	C$sampradv.c$1029$4_0$831	= .
	.globl	C$sampradv.c$1029$4_0$831
;./sampradv.c:1029: g_EnemiesSprites[3].location.y=g_EnemiesSprites[1].location.y+8;
	ld	hl, (#(_g_EnemiesSprites + 14) + 0)
	ld	bc, #0x0008
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	((_g_EnemiesSprites + 38)), bc
	C$sampradv.c$1030$4_0$831	= .
	.globl	C$sampradv.c$1030$4_0$831
;./sampradv.c:1030: g_EnemiesSprites[3].direction=CONTROLLER_DIRECTION_DOWN_LEFT;
	ld	hl, #(_g_EnemiesSprites + 47)
	ld	(hl), #0x06
	C$sampradv.c$1032$4_0$831	= .
	.globl	C$sampradv.c$1032$4_0$831
;./sampradv.c:1032: g_EnemiesSprites[4].location.x=g_EnemiesSprites[1].location.x+8;
	ld	((_g_EnemiesSprites + 48)), de
	C$sampradv.c$1033$4_0$831	= .
	.globl	C$sampradv.c$1033$4_0$831
;./sampradv.c:1033: g_EnemiesSprites[4].location.y=g_EnemiesSprites[1].location.y+8;
	ld	hl, (#(_g_EnemiesSprites + 14) + 0)
	ld	bc, #0x0008
	add	hl, bc
	ex	de, hl
	ld	((_g_EnemiesSprites + 50)), de
	C$sampradv.c$1034$4_0$831	= .
	.globl	C$sampradv.c$1034$4_0$831
;./sampradv.c:1034: g_EnemiesSprites[4].direction=CONTROLLER_DIRECTION_RIGHT_DOWN;
	ld	hl, #(_g_EnemiesSprites + 59)
	ld	(hl), #0x04
00143$:
	C$sampradv.c$1042$2_0$809	= .
	.globl	C$sampradv.c$1042$2_0$809
;./sampradv.c:1042: PutChallengeSprites();
	call	_PutChallengeSprites
	C$sampradv.c$1043$2_0$809	= .
	.globl	C$sampradv.c$1043$2_0$809
;./sampradv.c:1043: if(g_EnemiesSprites[1].old>0){
	ld	a, (#(_g_EnemiesSprites + 18) + 0)
	or	a, a
	jr	Z, 00145$
	C$sampradv.c$1044$3_0$832	= .
	.globl	C$sampradv.c$1044$3_0$832
;./sampradv.c:1044: g_EnemiesSprites[1].old--;
	dec	a
	ld	(#(_g_EnemiesSprites + 18)),a
	C$sampradv.c$1045$3_0$832	= .
	.globl	C$sampradv.c$1045$3_0$832
;./sampradv.c:1045: return FALSE;
	xor	a, a
	jp	00212$
00145$:
	C$sampradv.c$1049$2_0$809	= .
	.globl	C$sampradv.c$1049$2_0$809
;./sampradv.c:1049: if(g_EnemiesSprites[1].step==0){
	ld	a, (#(_g_EnemiesSprites + 16) + 0)
	ld	-2 (ix), a
	or	a, a
	jp	NZ, 00209$
	C$sampradv.c$1050$3_0$833	= .
	.globl	C$sampradv.c$1050$3_0$833
;./sampradv.c:1050: g_EnemiesSprites[1].step=0;
	ld	hl, #(_g_EnemiesSprites + 16)
	ld	(hl), #0x00
	C$sampradv.c$1051$3_0$833	= .
	.globl	C$sampradv.c$1051$3_0$833
;./sampradv.c:1051: g_EnemiesSprites[spriteId].moveDownAllowed=FALSE;
	ld	a, -7 (ix)
	add	a, #0x07
	ld	-5 (ix), a
	ld	a, -6 (ix)
	adc	a, #0x00
	ld	-4 (ix), a
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	(hl), #0x00
	C$sampradv.c$1052$3_0$833	= .
	.globl	C$sampradv.c$1052$3_0$833
;./sampradv.c:1052: switch(g_EnemiesSprites[spriteId].direction){
	ld	a, -7 (ix)
	ld	-3 (ix), a
	ld	a, -6 (ix)
	ld	-2 (ix), a
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	de, #0x000b
	add	hl, de
	ld	a, (hl)
	cp	a, #0x02
	jp	Z,00151$
	cp	a, #0x04
	jp	Z,00161$
	cp	a, #0x06
	jp	Z,00156$
	sub	a, #0x08
	jp	NZ,00209$
	C$sampradv.c$1054$4_0$834	= .
	.globl	C$sampradv.c$1054$4_0$834
;./sampradv.c:1054: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_UP)==FALSE || IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.x,CONTROLLER_DIRECTION_LEFT)==FALSE){
	ld	l, -9 (ix)
	ld	h, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x01
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	Z, 00147$
	ld	l, -7 (ix)
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x07
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00148$
00147$:
	C$sampradv.c$1055$5_0$835	= .
	.globl	C$sampradv.c$1055$5_0$835
;./sampradv.c:1055: g_EnemiesSprites[spriteId].location.y=208;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1056$5_0$835	= .
	.globl	C$sampradv.c$1056$5_0$835
;./sampradv.c:1056: g_EnemiesSprites[spriteId].moveDownAllowed=TRUE;
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	(hl), #0x01
	jp	00209$
00148$:
	C$sampradv.c$1059$5_0$836	= .
	.globl	C$sampradv.c$1059$5_0$836
;./sampradv.c:1059: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	bc
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$sampradv.c$1060$5_0$836	= .
	.globl	C$sampradv.c$1060$5_0$836
;./sampradv.c:1060: g_EnemiesSprites[spriteId].location.x--;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	a, -5 (ix)
	add	a, #0xff
	ld	-3 (ix), a
	ld	a, -4 (ix)
	adc	a, #0xff
	ld	-2 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1062$4_0$834	= .
	.globl	C$sampradv.c$1062$4_0$834
;./sampradv.c:1062: break;
	jp	00209$
	C$sampradv.c$1064$4_0$834	= .
	.globl	C$sampradv.c$1064$4_0$834
;./sampradv.c:1064: case CONTROLLER_DIRECTION_UP_RIGHT:
00151$:
	C$sampradv.c$1065$4_0$834	= .
	.globl	C$sampradv.c$1065$4_0$834
;./sampradv.c:1065: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_UP)==FALSE || IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.x,CONTROLLER_DIRECTION_RIGHT)==FALSE){
	ld	l, -9 (ix)
	ld	h, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x01
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	Z, 00152$
	ld	l, -7 (ix)
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x03
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00153$
00152$:
	C$sampradv.c$1066$5_0$837	= .
	.globl	C$sampradv.c$1066$5_0$837
;./sampradv.c:1066: g_EnemiesSprites[spriteId].location.y=208;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1067$5_0$837	= .
	.globl	C$sampradv.c$1067$5_0$837
;./sampradv.c:1067: g_EnemiesSprites[spriteId].moveDownAllowed=TRUE;
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	(hl), #0x01
	jp	00209$
00153$:
	C$sampradv.c$1070$5_0$838	= .
	.globl	C$sampradv.c$1070$5_0$838
;./sampradv.c:1070: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	bc
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$sampradv.c$1071$5_0$838	= .
	.globl	C$sampradv.c$1071$5_0$838
;./sampradv.c:1071: g_EnemiesSprites[spriteId].location.x++;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	a, -5 (ix)
	add	a, #0x01
	ld	-3 (ix), a
	ld	a, -4 (ix)
	adc	a, #0x00
	ld	-2 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1073$4_0$834	= .
	.globl	C$sampradv.c$1073$4_0$834
;./sampradv.c:1073: break;
	jp	00209$
	C$sampradv.c$1075$4_0$834	= .
	.globl	C$sampradv.c$1075$4_0$834
;./sampradv.c:1075: case CONTROLLER_DIRECTION_DOWN_LEFT:
00156$:
	C$sampradv.c$1076$4_0$834	= .
	.globl	C$sampradv.c$1076$4_0$834
;./sampradv.c:1076: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_DOWN)==FALSE || IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.x,CONTROLLER_DIRECTION_LEFT)==FALSE){
	ld	l, -9 (ix)
	ld	h, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x05
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	Z, 00157$
	ld	l, -7 (ix)
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x07
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00158$
00157$:
	C$sampradv.c$1077$5_0$839	= .
	.globl	C$sampradv.c$1077$5_0$839
;./sampradv.c:1077: g_EnemiesSprites[spriteId].location.y=208;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1078$5_0$839	= .
	.globl	C$sampradv.c$1078$5_0$839
;./sampradv.c:1078: g_EnemiesSprites[spriteId].moveDownAllowed=TRUE;
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	(hl), #0x01
	jp	00209$
00158$:
	C$sampradv.c$1081$5_0$840	= .
	.globl	C$sampradv.c$1081$5_0$840
;./sampradv.c:1081: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	a, -5 (ix)
	add	a, #0x01
	ld	-3 (ix), a
	ld	a, -4 (ix)
	adc	a, #0x00
	ld	-2 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1082$5_0$840	= .
	.globl	C$sampradv.c$1082$5_0$840
;./sampradv.c:1082: g_EnemiesSprites[spriteId].location.x--;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	a, -5 (ix)
	add	a, #0xff
	ld	-3 (ix), a
	ld	a, -4 (ix)
	adc	a, #0xff
	ld	-2 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1084$4_0$834	= .
	.globl	C$sampradv.c$1084$4_0$834
;./sampradv.c:1084: break;
	jp	00209$
	C$sampradv.c$1086$4_0$834	= .
	.globl	C$sampradv.c$1086$4_0$834
;./sampradv.c:1086: case CONTROLLER_DIRECTION_RIGHT_DOWN:
00161$:
	C$sampradv.c$1087$4_0$834	= .
	.globl	C$sampradv.c$1087$4_0$834
;./sampradv.c:1087: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_DOWN)==FALSE || IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.x,CONTROLLER_DIRECTION_RIGHT)==FALSE){
	ld	l, -9 (ix)
	ld	h, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x05
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	Z, 00162$
	ld	l, -7 (ix)
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x03
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00163$
00162$:
	C$sampradv.c$1088$5_0$841	= .
	.globl	C$sampradv.c$1088$5_0$841
;./sampradv.c:1088: g_EnemiesSprites[spriteId].location.y=208;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), #0xd0
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1089$5_0$841	= .
	.globl	C$sampradv.c$1089$5_0$841
;./sampradv.c:1089: g_EnemiesSprites[spriteId].moveDownAllowed=TRUE;
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	(hl), #0x01
	jp	00209$
00163$:
	C$sampradv.c$1092$5_0$842	= .
	.globl	C$sampradv.c$1092$5_0$842
;./sampradv.c:1092: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	inc	bc
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$sampradv.c$1093$5_0$842	= .
	.globl	C$sampradv.c$1093$5_0$842
;./sampradv.c:1093: g_EnemiesSprites[spriteId].location.x++;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	a, -5 (ix)
	add	a, #0x01
	ld	-3 (ix), a
	ld	a, -4 (ix)
	adc	a, #0x00
	ld	-2 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1100$2_0$809	= .
	.globl	C$sampradv.c$1100$2_0$809
;./sampradv.c:1100: break;
	jp	00209$
	C$sampradv.c$1102$2_0$809	= .
	.globl	C$sampradv.c$1102$2_0$809
;./sampradv.c:1102: case CHALLENGE_TYPE_SKULLS:
00169$:
	C$sampradv.c$1103$2_0$809	= .
	.globl	C$sampradv.c$1103$2_0$809
;./sampradv.c:1103: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	a, #<(_g_EnemiesSprites)
	add	a, -3 (ix)
	ld	-9 (ix), a
	ld	a, #>(_g_EnemiesSprites)
	adc	a, -2 (ix)
	ld	-8 (ix), a
	C$sampradv.c$1133$1_0$808	= .
	.globl	C$sampradv.c$1133$1_0$808
;./sampradv.c:1133: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_UP)==FALSE){
	ld	a, -9 (ix)
	add	a, #0x02
	ld	-7 (ix), a
	ld	a, -8 (ix)
	adc	a, #0x00
	ld	-6 (ix), a
	C$sampradv.c$1103$2_0$809	= .
	.globl	C$sampradv.c$1103$2_0$809
;./sampradv.c:1103: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	C$sampradv.c$1109$1_0$808	= .
	.globl	C$sampradv.c$1109$1_0$808
;./sampradv.c:1109: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_DOWN_LEFT;
	ld	a, -9 (ix)
	add	a, #0x0b
	ld	-3 (ix), a
	ld	a, -8 (ix)
	adc	a, #0x00
	ld	-2 (ix), a
	C$sampradv.c$1103$2_0$809	= .
	.globl	C$sampradv.c$1103$2_0$809
;./sampradv.c:1103: if(g_EnemiesSprites[spriteId].location.y==208)
	ld	a, c
	sub	a, #0xd0
	or	a, b
	jp	NZ,00176$
	C$sampradv.c$1105$3_0$843	= .
	.globl	C$sampradv.c$1105$3_0$843
;./sampradv.c:1105: switch(spriteId){
	ld	a, -5 (ix)
	or	a, a
	jr	NZ, 00170$
	ld	a, -4 (ix)
	or	a, a
	jr	NZ, 00171$
	ld	a, -1 (ix)
	sub	a, #0x03
	jr	Z, 00172$
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	Z, 00173$
	jp	00176$
	C$sampradv.c$1106$4_0$844	= .
	.globl	C$sampradv.c$1106$4_0$844
;./sampradv.c:1106: case 1:
00170$:
	C$sampradv.c$1107$4_0$844	= .
	.globl	C$sampradv.c$1107$4_0$844
;./sampradv.c:1107: g_EnemiesSprites[spriteId].location.x=60;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), #0x3c
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1108$4_0$844	= .
	.globl	C$sampradv.c$1108$4_0$844
;./sampradv.c:1108: g_EnemiesSprites[spriteId].location.y=80;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), #0x50
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1109$4_0$844	= .
	.globl	C$sampradv.c$1109$4_0$844
;./sampradv.c:1109: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_DOWN_LEFT;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x06
	C$sampradv.c$1110$4_0$844	= .
	.globl	C$sampradv.c$1110$4_0$844
;./sampradv.c:1110: break;
	jr	00176$
	C$sampradv.c$1111$4_0$844	= .
	.globl	C$sampradv.c$1111$4_0$844
;./sampradv.c:1111: case 2:	
00171$:
	C$sampradv.c$1112$4_0$844	= .
	.globl	C$sampradv.c$1112$4_0$844
;./sampradv.c:1112: g_EnemiesSprites[spriteId].location.x=80;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), #0x50
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1113$4_0$844	= .
	.globl	C$sampradv.c$1113$4_0$844
;./sampradv.c:1113: g_EnemiesSprites[spriteId].location.y=92;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), #0x5c
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1114$4_0$844	= .
	.globl	C$sampradv.c$1114$4_0$844
;./sampradv.c:1114: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_LEFT_UP;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x08
	C$sampradv.c$1115$4_0$844	= .
	.globl	C$sampradv.c$1115$4_0$844
;./sampradv.c:1115: break;
	jr	00176$
	C$sampradv.c$1116$4_0$844	= .
	.globl	C$sampradv.c$1116$4_0$844
;./sampradv.c:1116: case 3:							
00172$:
	C$sampradv.c$1117$4_0$844	= .
	.globl	C$sampradv.c$1117$4_0$844
;./sampradv.c:1117: g_EnemiesSprites[spriteId].location.x=150;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), #0x96
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1118$4_0$844	= .
	.globl	C$sampradv.c$1118$4_0$844
;./sampradv.c:1118: g_EnemiesSprites[spriteId].location.y=100;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), #0x64
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1119$4_0$844	= .
	.globl	C$sampradv.c$1119$4_0$844
;./sampradv.c:1119: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_RIGHT_DOWN;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x04
	C$sampradv.c$1120$4_0$844	= .
	.globl	C$sampradv.c$1120$4_0$844
;./sampradv.c:1120: break;
	jr	00176$
	C$sampradv.c$1121$4_0$844	= .
	.globl	C$sampradv.c$1121$4_0$844
;./sampradv.c:1121: case 4:	
00173$:
	C$sampradv.c$1122$4_0$844	= .
	.globl	C$sampradv.c$1122$4_0$844
;./sampradv.c:1122: g_EnemiesSprites[spriteId].location.x=190;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), #0xbe
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1123$4_0$844	= .
	.globl	C$sampradv.c$1123$4_0$844
;./sampradv.c:1123: g_EnemiesSprites[spriteId].location.y=110;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), #0x6e
	inc	hl
	ld	(hl), #0x00
	C$sampradv.c$1124$4_0$844	= .
	.globl	C$sampradv.c$1124$4_0$844
;./sampradv.c:1124: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_UP_RIGHT;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x02
	C$sampradv.c$1126$2_0$809	= .
	.globl	C$sampradv.c$1126$2_0$809
;./sampradv.c:1126: }
00176$:
	C$sampradv.c$1132$2_0$809	= .
	.globl	C$sampradv.c$1132$2_0$809
;./sampradv.c:1132: if(g_EnemiesSprites[spriteId].direction==CONTROLLER_DIRECTION_UP_RIGHT){
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	a, (hl)
	sub	a, #0x02
	jp	NZ,00184$
	C$sampradv.c$1133$3_0$845	= .
	.globl	C$sampradv.c$1133$3_0$845
;./sampradv.c:1133: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_UP)==FALSE){
	ld	l, -7 (ix)
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x01
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00181$
	C$sampradv.c$1134$4_0$846	= .
	.globl	C$sampradv.c$1134$4_0$846
;./sampradv.c:1134: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_RIGHT_DOWN;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x04
	C$sampradv.c$1135$4_0$846	= .
	.globl	C$sampradv.c$1135$4_0$846
;./sampradv.c:1135: g_EnemiesSprites[spriteId].location.x++;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0x01
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0x00
	ld	-4 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	C$sampradv.c$1136$4_0$846	= .
	.globl	C$sampradv.c$1136$4_0$846
;./sampradv.c:1136: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0x01
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0x00
	ld	-4 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	jp	00184$
00181$:
	C$sampradv.c$1139$4_0$847	= .
	.globl	C$sampradv.c$1139$4_0$847
;./sampradv.c:1139: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.x,CONTROLLER_DIRECTION_RIGHT)==FALSE){
	ld	l, -9 (ix)
	ld	h, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x03
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00178$
	C$sampradv.c$1140$5_0$848	= .
	.globl	C$sampradv.c$1140$5_0$848
;./sampradv.c:1140: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_LEFT_UP;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x08
	C$sampradv.c$1141$5_0$848	= .
	.globl	C$sampradv.c$1141$5_0$848
;./sampradv.c:1141: g_EnemiesSprites[spriteId].location.x--;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0xff
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0xff
	ld	-4 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	C$sampradv.c$1142$5_0$848	= .
	.globl	C$sampradv.c$1142$5_0$848
;./sampradv.c:1142: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0xff
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0xff
	ld	-4 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	jr	00184$
00178$:
	C$sampradv.c$1145$5_0$849	= .
	.globl	C$sampradv.c$1145$5_0$849
;./sampradv.c:1145: g_EnemiesSprites[spriteId].location.x++;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0x01
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0x00
	ld	-4 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	C$sampradv.c$1146$5_0$849	= .
	.globl	C$sampradv.c$1146$5_0$849
;./sampradv.c:1146: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0xff
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0xff
	ld	-4 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
00184$:
	C$sampradv.c$1153$2_0$809	= .
	.globl	C$sampradv.c$1153$2_0$809
;./sampradv.c:1153: if(g_EnemiesSprites[spriteId].direction==CONTROLLER_DIRECTION_RIGHT_DOWN){
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	a, (hl)
	sub	a, #0x04
	jp	NZ,00192$
	C$sampradv.c$1154$3_0$850	= .
	.globl	C$sampradv.c$1154$3_0$850
;./sampradv.c:1154: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.x,CONTROLLER_DIRECTION_RIGHT)==FALSE){
	ld	l, -9 (ix)
	ld	h, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x03
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00189$
	C$sampradv.c$1155$4_0$851	= .
	.globl	C$sampradv.c$1155$4_0$851
;./sampradv.c:1155: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_DOWN_LEFT;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x06
	C$sampradv.c$1156$4_0$851	= .
	.globl	C$sampradv.c$1156$4_0$851
;./sampradv.c:1156: g_EnemiesSprites[spriteId].location.x--;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0xff
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0xff
	ld	-4 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	C$sampradv.c$1157$4_0$851	= .
	.globl	C$sampradv.c$1157$4_0$851
;./sampradv.c:1157: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0x01
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0x00
	ld	-4 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	jp	00192$
00189$:
	C$sampradv.c$1160$4_0$852	= .
	.globl	C$sampradv.c$1160$4_0$852
;./sampradv.c:1160: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_DOWN)==FALSE){
	ld	l, -7 (ix)
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x05
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00186$
	C$sampradv.c$1161$5_0$853	= .
	.globl	C$sampradv.c$1161$5_0$853
;./sampradv.c:1161: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_UP_RIGHT;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x02
	C$sampradv.c$1162$5_0$853	= .
	.globl	C$sampradv.c$1162$5_0$853
;./sampradv.c:1162: g_EnemiesSprites[spriteId].location.x++;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0x01
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0x00
	ld	-4 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	C$sampradv.c$1163$5_0$853	= .
	.globl	C$sampradv.c$1163$5_0$853
;./sampradv.c:1163: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0xff
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0xff
	ld	-4 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	jr	00192$
00186$:
	C$sampradv.c$1166$5_0$854	= .
	.globl	C$sampradv.c$1166$5_0$854
;./sampradv.c:1166: g_EnemiesSprites[spriteId].location.x++;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0x01
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0x00
	ld	-4 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
	C$sampradv.c$1167$5_0$854	= .
	.globl	C$sampradv.c$1167$5_0$854
;./sampradv.c:1167: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-11 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-10 (ix), a
	ld	a, -11 (ix)
	add	a, #0x01
	ld	-5 (ix), a
	ld	a, -10 (ix)
	adc	a, #0x00
	ld	-4 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -4 (ix)
	ld	(hl), a
00192$:
	C$sampradv.c$1172$2_0$809	= .
	.globl	C$sampradv.c$1172$2_0$809
;./sampradv.c:1172: if(g_EnemiesSprites[spriteId].direction==CONTROLLER_DIRECTION_DOWN_LEFT){
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	a, (hl)
	sub	a, #0x06
	jp	NZ,00200$
	C$sampradv.c$1173$3_0$855	= .
	.globl	C$sampradv.c$1173$3_0$855
;./sampradv.c:1173: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_DOWN)==FALSE){
	ld	l, -7 (ix)
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x05
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00197$
	C$sampradv.c$1174$4_0$856	= .
	.globl	C$sampradv.c$1174$4_0$856
;./sampradv.c:1174: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_LEFT_UP;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x08
	C$sampradv.c$1175$4_0$856	= .
	.globl	C$sampradv.c$1175$4_0$856
;./sampradv.c:1175: g_EnemiesSprites[spriteId].location.x--;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	bc
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$sampradv.c$1176$4_0$856	= .
	.globl	C$sampradv.c$1176$4_0$856
;./sampradv.c:1176: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	bc
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	jr	00200$
00197$:
	C$sampradv.c$1179$4_0$857	= .
	.globl	C$sampradv.c$1179$4_0$857
;./sampradv.c:1179: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.x,CONTROLLER_DIRECTION_LEFT)==FALSE){
	ld	l, -9 (ix)
	ld	h, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x07
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00194$
	C$sampradv.c$1180$5_0$858	= .
	.globl	C$sampradv.c$1180$5_0$858
;./sampradv.c:1180: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_RIGHT_DOWN;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x04
	C$sampradv.c$1181$5_0$858	= .
	.globl	C$sampradv.c$1181$5_0$858
;./sampradv.c:1181: g_EnemiesSprites[spriteId].location.x++;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	inc	bc
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$sampradv.c$1182$5_0$858	= .
	.globl	C$sampradv.c$1182$5_0$858
;./sampradv.c:1182: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	inc	bc
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	jr	00200$
00194$:
	C$sampradv.c$1185$5_0$859	= .
	.globl	C$sampradv.c$1185$5_0$859
;./sampradv.c:1185: g_EnemiesSprites[spriteId].location.x--;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	bc
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$sampradv.c$1186$5_0$859	= .
	.globl	C$sampradv.c$1186$5_0$859
;./sampradv.c:1186: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	inc	bc
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
00200$:
	C$sampradv.c$1191$2_0$809	= .
	.globl	C$sampradv.c$1191$2_0$809
;./sampradv.c:1191: if(g_EnemiesSprites[spriteId].direction==CONTROLLER_DIRECTION_LEFT_UP){
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	a, (hl)
	sub	a, #0x08
	jp	NZ,00209$
	C$sampradv.c$1192$3_0$860	= .
	.globl	C$sampradv.c$1192$3_0$860
;./sampradv.c:1192: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.y,CONTROLLER_DIRECTION_UP)==FALSE){
	ld	l, -7 (ix)
	ld	h, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x01
	call	_IsChallengeSpriteInsideBox
	or	a, a
	jr	NZ, 00205$
	C$sampradv.c$1193$4_0$861	= .
	.globl	C$sampradv.c$1193$4_0$861
;./sampradv.c:1193: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_DOWN_LEFT;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x06
	C$sampradv.c$1194$4_0$861	= .
	.globl	C$sampradv.c$1194$4_0$861
;./sampradv.c:1194: g_EnemiesSprites[spriteId].location.x--;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	ld	a, c
	add	a, #0xff
	ld	-3 (ix), a
	ld	a, b
	adc	a, #0xff
	ld	-2 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1195$4_0$861	= .
	.globl	C$sampradv.c$1195$4_0$861
;./sampradv.c:1195: g_EnemiesSprites[spriteId].location.y++;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	a, -5 (ix)
	add	a, #0x01
	ld	-3 (ix), a
	ld	a, -4 (ix)
	adc	a, #0x00
	ld	-2 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	jp	00209$
00205$:
	C$sampradv.c$1198$4_0$862	= .
	.globl	C$sampradv.c$1198$4_0$862
;./sampradv.c:1198: if(IsChallengeSpriteInsideBox(g_EnemiesSprites[spriteId].location.x,CONTROLLER_DIRECTION_LEFT)==FALSE){
	ld	l, -9 (ix)
	ld	h, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0x07
	call	_IsChallengeSpriteInsideBox
	ld	-4 (ix), a
	or	a, a
	jr	NZ, 00202$
	C$sampradv.c$1199$5_0$863	= .
	.globl	C$sampradv.c$1199$5_0$863
;./sampradv.c:1199: g_EnemiesSprites[spriteId].direction=CONTROLLER_DIRECTION_UP_RIGHT;
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	ld	(hl), #0x02
	C$sampradv.c$1200$5_0$863	= .
	.globl	C$sampradv.c$1200$5_0$863
;./sampradv.c:1200: g_EnemiesSprites[spriteId].location.x++;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	a, -5 (ix)
	add	a, #0x01
	ld	-3 (ix), a
	ld	a, -4 (ix)
	adc	a, #0x00
	ld	-2 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1201$5_0$863	= .
	.globl	C$sampradv.c$1201$5_0$863
;./sampradv.c:1201: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	a, -5 (ix)
	add	a, #0xff
	ld	-3 (ix), a
	ld	a, -4 (ix)
	adc	a, #0xff
	ld	-2 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	jr	00209$
00202$:
	C$sampradv.c$1204$5_0$864	= .
	.globl	C$sampradv.c$1204$5_0$864
;./sampradv.c:1204: g_EnemiesSprites[spriteId].location.x--;
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	ld	a, c
	add	a, #0xff
	ld	-3 (ix), a
	ld	a, b
	adc	a, #0xff
	ld	-2 (ix), a
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1205$5_0$864	= .
	.globl	C$sampradv.c$1205$5_0$864
;./sampradv.c:1205: g_EnemiesSprites[spriteId].location.y--;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	a, -5 (ix)
	add	a, #0xff
	ld	-3 (ix), a
	ld	a, -4 (ix)
	adc	a, #0xff
	ld	-2 (ix), a
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$sampradv.c$1211$1_0$808	= .
	.globl	C$sampradv.c$1211$1_0$808
;./sampradv.c:1211: }
00209$:
	C$sampradv.c$1212$1_0$808	= .
	.globl	C$sampradv.c$1212$1_0$808
;./sampradv.c:1212: PutChallengeSprites();
	call	_PutChallengeSprites
	C$sampradv.c$1213$1_0$808	= .
	.globl	C$sampradv.c$1213$1_0$808
;./sampradv.c:1213: return CheckChallengeSpritesCollision(0,spriteId);
	ld	l, -1 (ix)
;	spillPairReg hl
;	spillPairReg hl
	xor	a, a
	call	_CheckChallengeSpritesCollision
00212$:
	C$sampradv.c$1214$1_0$808	= .
	.globl	C$sampradv.c$1214$1_0$808
;./sampradv.c:1214: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$1214$1_0$808	= .
	.globl	C$sampradv.c$1214$1_0$808
	XG$MoveChallengeEnemiesSprite$0$0	= .
	.globl	XG$MoveChallengeEnemiesSprite$0$0
	ret
	G$CheckChallengeSpritesCollision$0$0	= .
	.globl	G$CheckChallengeSpritesCollision$0$0
	C$sampradv.c$1217$1_0$872	= .
	.globl	C$sampradv.c$1217$1_0$872
;./sampradv.c:1217: bool CheckChallengeSpritesCollision(u8 s1, u8 s2){
;	---------------------------------
; Function CheckChallengeSpritesCollision
; ---------------------------------
_CheckChallengeSpritesCollision::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	iy, #-8
	add	iy, sp
	ld	sp, iy
	ld	e, a
	ld	c, l
	C$sampradv.c$1218$1_0$872	= .
	.globl	C$sampradv.c$1218$1_0$872
;./sampradv.c:1218: if(g_EnemiesSprites[s1].location.x>=g_EnemiesSprites[s2].location.x && g_EnemiesSprites[s1].location.x<=g_EnemiesSprites[s2].location.x+8)
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, hl
	ex	de, hl
	ld	hl, #_g_EnemiesSprites
	add	hl, de
	ex	de, hl
	ld	a, (de)
	ld	-8 (ix), a
	inc	de
	ld	a, (de)
	ld	-7 (ix), a
	dec	de
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, hl
	ld	bc, #_g_EnemiesSprites
	add	hl, bc
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	hl
	ld	-6 (ix), c
	ld	-5 (ix), b
	ld	a, -8 (ix)
	ld	-4 (ix), a
	ld	a, -7 (ix)
	ld	-3 (ix), a
	C$sampradv.c$1220$1_0$872	= .
	.globl	C$sampradv.c$1220$1_0$872
;./sampradv.c:1220: if(g_EnemiesSprites[s1].location.y>=g_EnemiesSprites[s2].location.y && g_EnemiesSprites[s1].location.y<=g_EnemiesSprites[s2].location.y+8)
	inc	de
	inc	de
	ld	-2 (ix), e
	ld	-1 (ix), d
	inc	hl
	inc	hl
	push	hl
	pop	iy
	C$sampradv.c$1218$1_0$872	= .
	.globl	C$sampradv.c$1218$1_0$872
;./sampradv.c:1218: if(g_EnemiesSprites[s1].location.x>=g_EnemiesSprites[s2].location.x && g_EnemiesSprites[s1].location.x<=g_EnemiesSprites[s2].location.x+8)
	ld	a, -8 (ix)
	sub	a, c
	ld	a, -7 (ix)
	sbc	a, b
	jr	C, 00105$
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	de, #0x0008
	add	hl, de
	ld	a, l
	sub	a, -4 (ix)
	ld	a, h
	sbc	a, -3 (ix)
	jr	C, 00105$
	C$sampradv.c$1220$2_0$873	= .
	.globl	C$sampradv.c$1220$2_0$873
;./sampradv.c:1220: if(g_EnemiesSprites[s1].location.y>=g_EnemiesSprites[s2].location.y && g_EnemiesSprites[s1].location.y<=g_EnemiesSprites[s2].location.y+8)
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	l, 0 (iy)
;	spillPairReg hl
	ld	h, 1 (iy)
;	spillPairReg hl
	ld	a, e
	sub	a, l
	ld	a, d
	sbc	a, h
	jr	C, 00105$
	push	de
	ld	de, #0x0008
	add	hl, de
	pop	de
	xor	a, a
	sbc	hl, de
	jr	C, 00105$
	C$sampradv.c$1222$3_0$874	= .
	.globl	C$sampradv.c$1222$3_0$874
;./sampradv.c:1222: return TRUE;
	ld	a, #0x01
	jr	00113$
00105$:
	C$sampradv.c$1225$1_0$872	= .
	.globl	C$sampradv.c$1225$1_0$872
;./sampradv.c:1225: if(g_EnemiesSprites[s2].location.x>=g_EnemiesSprites[s1].location.x && g_EnemiesSprites[s2].location.x<=g_EnemiesSprites[s1].location.x+8)
	ld	a, c
	sub	a, -8 (ix)
	ld	a, b
	sbc	a, -7 (ix)
	jr	C, 00111$
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	ld	de, #0x0008
	add	hl, de
	ld	a, l
	sub	a, -6 (ix)
	ld	a, h
	sbc	a, -5 (ix)
	jr	C, 00111$
	C$sampradv.c$1227$2_0$875	= .
	.globl	C$sampradv.c$1227$2_0$875
;./sampradv.c:1227: if(g_EnemiesSprites[s2].location.y>=g_EnemiesSprites[s1].location.y && g_EnemiesSprites[s2].location.y<=g_EnemiesSprites[s1].location.y+8)
	ld	c, 0 (iy)
	ld	b, 1 (iy)
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	a, c
	sub	a, e
	ld	a, b
	sbc	a, d
	jr	C, 00111$
	ld	hl, #0x0008
	add	hl, de
	xor	a, a
	sbc	hl, bc
	jr	C, 00111$
	C$sampradv.c$1229$3_0$876	= .
	.globl	C$sampradv.c$1229$3_0$876
;./sampradv.c:1229: return TRUE;
	ld	a, #0x01
	jr	00113$
00111$:
	C$sampradv.c$1232$1_0$872	= .
	.globl	C$sampradv.c$1232$1_0$872
;./sampradv.c:1232: return FALSE;
	xor	a, a
00113$:
	C$sampradv.c$1233$1_0$872	= .
	.globl	C$sampradv.c$1233$1_0$872
;./sampradv.c:1233: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$1233$1_0$872	= .
	.globl	C$sampradv.c$1233$1_0$872
	XG$CheckChallengeSpritesCollision$0$0	= .
	.globl	XG$CheckChallengeSpritesCollision$0$0
	ret
	G$ClearMazeFooterInfo$0$0	= .
	.globl	G$ClearMazeFooterInfo$0$0
	C$sampradv.c$1236$1_0$878	= .
	.globl	C$sampradv.c$1236$1_0$878
;./sampradv.c:1236: void ClearMazeFooterInfo(){
;	---------------------------------
; Function ClearMazeFooterInfo
; ---------------------------------
_ClearMazeFooterInfo::
	C$sampradv.c$1237$2_0$878	= .
	.globl	C$sampradv.c$1237$2_0$878
;./sampradv.c:1237: for(u16 i=672;i<768;i++){
	ld	hl, #0x02a0
00103$:
	ld	e, l
	C$sampradv.c$1238$3_0$879	= .
	.globl	C$sampradv.c$1238$3_0$879
;./sampradv.c:1238: VDP_Poke_16K(PATH_TILE,VRAM_LAYOUT_TABLE+i);
	ld	a, h
	cp	a,#0x03
	ret	NC
	add	a, #0x18
	ld	d, a
	push	hl
	ld	a, #0xa0
	call	_VDP_Poke_16K
	pop	hl
	C$sampradv.c$1237$2_0$878	= .
	.globl	C$sampradv.c$1237$2_0$878
;./sampradv.c:1237: for(u16 i=672;i<768;i++){
	inc	hl
	C$sampradv.c$1240$2_0$878	= .
	.globl	C$sampradv.c$1240$2_0$878
;./sampradv.c:1240: }
	C$sampradv.c$1240$2_0$878	= .
	.globl	C$sampradv.c$1240$2_0$878
	XG$ClearMazeFooterInfo$0$0	= .
	.globl	XG$ClearMazeFooterInfo$0$0
	jr	00103$
	G$CloseChallengeBox$0$0	= .
	.globl	G$CloseChallengeBox$0$0
	C$sampradv.c$1243$2_0$880	= .
	.globl	C$sampradv.c$1243$2_0$880
;./sampradv.c:1243: void CloseChallengeBox(){
;	---------------------------------
; Function CloseChallengeBox
; ---------------------------------
_CloseChallengeBox::
	C$sampradv.c$1244$1_0$880	= .
	.globl	C$sampradv.c$1244$1_0$880
;./sampradv.c:1244: InitScreen();
	call	_InitScreen
	C$sampradv.c$1245$1_0$880	= .
	.globl	C$sampradv.c$1245$1_0$880
;./sampradv.c:1245: MazeRedraw();
	C$sampradv.c$1246$1_0$880	= .
	.globl	C$sampradv.c$1246$1_0$880
;./sampradv.c:1246: }
	C$sampradv.c$1246$1_0$880	= .
	.globl	C$sampradv.c$1246$1_0$880
	XG$CloseChallengeBox$0$0	= .
	.globl	XG$CloseChallengeBox$0$0
	jp	_MazeRedraw
	G$CoinTouched$0$0	= .
	.globl	G$CoinTouched$0$0
	C$sampradv.c$1249$1_0$881	= .
	.globl	C$sampradv.c$1249$1_0$881
;./sampradv.c:1249: void CoinTouched(){
;	---------------------------------
; Function CoinTouched
; ---------------------------------
_CoinTouched::
	C$sampradv.c$1250$1_0$881	= .
	.globl	C$sampradv.c$1250$1_0$881
;./sampradv.c:1250: PlayCoinSound();
	call	_PlayCoinSound
	C$sampradv.c$1251$1_0$881	= .
	.globl	C$sampradv.c$1251$1_0$881
;./sampradv.c:1251: g_Maze.grid[g_Maze.coin.y][g_Maze.coin.x]=PATH_TILE;
	ld	bc, #_g_Maze + 8
	ld	hl, (#_g_Maze + 1463)
	ld	e, l
	ld	d, h
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, de
	add	hl, hl
	add	hl, bc
	ex	de, hl
	ld	hl, (#_g_Maze + 1461)
	add	hl, de
	ld	(hl), #0xa0
	C$sampradv.c$1252$1_0$881	= .
	.globl	C$sampradv.c$1252$1_0$881
;./sampradv.c:1252: for(u16 i=0;i<672;i++){
	ld	bc, #0x0000
00111$:
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0xa0
	ld	a, d
	sbc	a, #0x02
	jr	NC, 00103$
	C$sampradv.c$1253$3_0$883	= .
	.globl	C$sampradv.c$1253$3_0$883
;./sampradv.c:1253: if(VDP_Peek_16K(VRAM_LAYOUT_TABLE+i)==COIN_TILE){
	ld	hl, #0x1800
	add	hl, de
;	spillPairReg hl
;	spillPairReg hl
	ld	e, l
	ld	d, h
;	spillPairReg hl
;	spillPairReg hl
	call	_VDP_Peek_16K
	sub	a, #0xf9
	jr	NZ, 00112$
	C$sampradv.c$1254$4_0$884	= .
	.globl	C$sampradv.c$1254$4_0$884
;./sampradv.c:1254: VDP_Poke_16K(PATH_TILE,VRAM_LAYOUT_TABLE+i);
	ld	a, #0xa0
	call	_VDP_Poke_16K
	C$sampradv.c$1255$4_0$884	= .
	.globl	C$sampradv.c$1255$4_0$884
;./sampradv.c:1255: break;
	jr	00103$
00112$:
	C$sampradv.c$1252$2_0$882	= .
	.globl	C$sampradv.c$1252$2_0$882
;./sampradv.c:1252: for(u16 i=0;i<672;i++){
	inc	bc
	jr	00111$
00103$:
	C$sampradv.c$1258$1_0$881	= .
	.globl	C$sampradv.c$1258$1_0$881
;./sampradv.c:1258: if(g_Maze.classicMode==FALSE){
	C$sampradv.c$1264$1_0$881	= .
	.globl	C$sampradv.c$1264$1_0$881
;./sampradv.c:1264: g_Maze.exitIsOpen=StartNewChallenge();
	C$sampradv.c$1269$1_0$881	= .
	.globl	C$sampradv.c$1269$1_0$881
;./sampradv.c:1269: g_Maze.grid[0][1]=FINISH_TILE;
	C$sampradv.c$1258$1_0$881	= .
	.globl	C$sampradv.c$1258$1_0$881
;./sampradv.c:1258: if(g_Maze.classicMode==FALSE){
	ld	a, (#_g_Maze + 1465)
	or	a, a
	jr	NZ, 00108$
	C$sampradv.c$1259$2_0$885	= .
	.globl	C$sampradv.c$1259$2_0$885
;./sampradv.c:1259: u16 samLocationY=g_SamSprite.location.y;
	ld	bc, (#(_g_SamSprite + 2) + 0)
	C$sampradv.c$1260$2_0$885	= .
	.globl	C$sampradv.c$1260$2_0$885
;./sampradv.c:1260: g_SamSprite.location.y=208;
	ld	hl, #0x00d0
	ld	((_g_SamSprite + 2)), hl
	C$sampradv.c$1261$2_0$885	= .
	.globl	C$sampradv.c$1261$2_0$885
;./sampradv.c:1261: PutSamSprite();
	push	bc
	call	_PutSamSprite
	ld	a, #0x02
	call	_MusicOn
	call	_OpenChallengeBox
	call	_StartNewChallenge
	pop	bc
	ld	(#(_g_Maze + 1466)),a
	C$sampradv.c$1265$2_0$885	= .
	.globl	C$sampradv.c$1265$2_0$885
;./sampradv.c:1265: if(g_Maze.exitIsOpen==FALSE){
	or	a, a
	jr	NZ, 00105$
	C$sampradv.c$1266$3_0$886	= .
	.globl	C$sampradv.c$1266$3_0$886
;./sampradv.c:1266: SetMazeCoin();
	push	bc
	call	_SetMazeCoin
	pop	bc
	jr	00106$
00105$:
	C$sampradv.c$1269$3_0$887	= .
	.globl	C$sampradv.c$1269$3_0$887
;./sampradv.c:1269: g_Maze.grid[0][1]=FINISH_TILE;
	ld	hl, #(_g_Maze + 9)
	ld	(hl), #0xf1
00106$:
	C$sampradv.c$1271$2_0$885	= .
	.globl	C$sampradv.c$1271$2_0$885
;./sampradv.c:1271: g_SamSprite.location.y=samLocationY;
	ld	((_g_SamSprite + 2)), bc
	C$sampradv.c$1272$2_0$885	= .
	.globl	C$sampradv.c$1272$2_0$885
;./sampradv.c:1272: PutSamSprite();
	call	_PutSamSprite
	C$sampradv.c$1273$2_0$885	= .
	.globl	C$sampradv.c$1273$2_0$885
;./sampradv.c:1273: MusicOn(MUSIC_MAZE);
	ld	a, #0x01
	call	_MusicOn
	jr	00109$
00108$:
	C$sampradv.c$1276$2_0$888	= .
	.globl	C$sampradv.c$1276$2_0$888
;./sampradv.c:1276: g_Maze.exitIsOpen=TRUE;
	ld	hl, #(_g_Maze + 1466)
	ld	(hl), #0x01
	C$sampradv.c$1277$2_0$888	= .
	.globl	C$sampradv.c$1277$2_0$888
;./sampradv.c:1277: g_Maze.grid[0][1]=FINISH_TILE;
	ld	hl, #(_g_Maze + 9)
	ld	(hl), #0xf1
00109$:
	C$sampradv.c$1280$1_0$881	= .
	.globl	C$sampradv.c$1280$1_0$881
;./sampradv.c:1280: MazeRedraw();
	call	_MazeRedraw
	C$sampradv.c$1281$1_0$881	= .
	.globl	C$sampradv.c$1281$1_0$881
;./sampradv.c:1281: g_Maze.challengeTimeLeft=0;
	ld	hl, #0x0000
	ld	((_g_Maze + 1468)), hl
	C$sampradv.c$1282$1_0$881	= .
	.globl	C$sampradv.c$1282$1_0$881
;./sampradv.c:1282: ShowMazeFooterInfo();
	C$sampradv.c$1284$1_0$881	= .
	.globl	C$sampradv.c$1284$1_0$881
;./sampradv.c:1284: }
	C$sampradv.c$1284$1_0$881	= .
	.globl	C$sampradv.c$1284$1_0$881
	XG$CoinTouched$0$0	= .
	.globl	XG$CoinTouched$0$0
	jp	_ShowMazeFooterInfo
	G$GameSamSpriteStopped$0$0	= .
	.globl	G$GameSamSpriteStopped$0$0
	C$sampradv.c$1287$1_0$889	= .
	.globl	C$sampradv.c$1287$1_0$889
;./sampradv.c:1287: void GameSamSpriteStopped(){
;	---------------------------------
; Function GameSamSpriteStopped
; ---------------------------------
_GameSamSpriteStopped::
	C$sampradv.c$1288$1_0$889	= .
	.globl	C$sampradv.c$1288$1_0$889
;./sampradv.c:1288: if(g_SamSprite.old>=SAM_SPRITE_RIGHT_STOPPED)
	ld	bc, #_g_SamSprite + 6
	ld	a, (bc)
	ld	e, a
	C$sampradv.c$1290$1_0$889	= .
	.globl	C$sampradv.c$1290$1_0$889
;./sampradv.c:1290: g_SamSprite.active=SAM_SPRITE_RIGHT_STOPPED;
	ld	hl, #_g_SamSprite + 5
	C$sampradv.c$1288$1_0$889	= .
	.globl	C$sampradv.c$1288$1_0$889
;./sampradv.c:1288: if(g_SamSprite.old>=SAM_SPRITE_RIGHT_STOPPED)
	ld	a, e
	sub	a, #0x09
	jr	C, 00102$
	C$sampradv.c$1290$2_0$890	= .
	.globl	C$sampradv.c$1290$2_0$890
;./sampradv.c:1290: g_SamSprite.active=SAM_SPRITE_RIGHT_STOPPED;
	ld	(hl), #0x09
00102$:
	C$sampradv.c$1292$1_0$889	= .
	.globl	C$sampradv.c$1292$1_0$889
;./sampradv.c:1292: if(g_SamSprite.old<=SAM_SPRITE_FRONT_WALKING_2)
	ld	a, (bc)
	ld	e, a
	ld	a, #0x02
	sub	a, e
	jr	C, 00104$
	C$sampradv.c$1294$2_0$891	= .
	.globl	C$sampradv.c$1294$2_0$891
;./sampradv.c:1294: g_SamSprite.active=SAM_SPRITE_FRONT_STOPPED;
	ld	(hl), #0x00
00104$:
	C$sampradv.c$1296$1_0$889	= .
	.globl	C$sampradv.c$1296$1_0$889
;./sampradv.c:1296: if(g_SamSprite.old>=SAM_SPRITE_REAR_STOPPED & g_SamSprite.old<=SAM_SPRITE_REAR_WALKING_2)
	ld	a, (bc)
	ld	d, a
	sub	a, #0x03
	ld	a, #0x00
	rla
	xor	a, #0x01
	ld	e, a
	ld	a, #0x05
	sub	a, d
	ld	a, #0x00
	rla
	xor	a, #0x01
	and	a, e
	bit	0,a
	jr	Z, 00106$
	C$sampradv.c$1298$2_0$892	= .
	.globl	C$sampradv.c$1298$2_0$892
;./sampradv.c:1298: g_SamSprite.active=SAM_SPRITE_REAR_STOPPED;
	ld	(hl), #0x03
00106$:
	C$sampradv.c$1300$1_0$889	= .
	.globl	C$sampradv.c$1300$1_0$889
;./sampradv.c:1300: if(g_SamSprite.old>=SAM_SPRITE_LEFT_STOPPED & g_SamSprite.old<=SAM_SPRITE_LEFT_WALKING_2)
	ld	a, (bc)
	ld	d, a
	sub	a, #0x06
	ld	a, #0x00
	rla
	xor	a, #0x01
	ld	e, a
	ld	a, #0x08
	sub	a, d
	ld	a, #0x00
	rla
	xor	a, #0x01
	and	a, e
	bit	0,a
	jr	Z, 00108$
	C$sampradv.c$1302$2_0$893	= .
	.globl	C$sampradv.c$1302$2_0$893
;./sampradv.c:1302: g_SamSprite.active=SAM_SPRITE_LEFT_STOPPED;
	ld	(hl), #0x06
00108$:
	C$sampradv.c$1304$1_0$889	= .
	.globl	C$sampradv.c$1304$1_0$889
;./sampradv.c:1304: PutSamSprite();
	push	hl
	push	bc
	call	_PutSamSprite
	pop	bc
	pop	hl
	C$sampradv.c$1305$1_0$889	= .
	.globl	C$sampradv.c$1305$1_0$889
;./sampradv.c:1305: g_SamSprite.old=g_SamSprite.active;
	ld	a, (hl)
	ld	(bc), a
	C$sampradv.c$1306$1_0$889	= .
	.globl	C$sampradv.c$1306$1_0$889
;./sampradv.c:1306: }
	C$sampradv.c$1306$1_0$889	= .
	.globl	C$sampradv.c$1306$1_0$889
	XG$GameSamSpriteStopped$0$0	= .
	.globl	XG$GameSamSpriteStopped$0$0
	ret
	G$GameSamSpriteMoveRight$0$0	= .
	.globl	G$GameSamSpriteMoveRight$0$0
	C$sampradv.c$1309$1_0$894	= .
	.globl	C$sampradv.c$1309$1_0$894
;./sampradv.c:1309: void GameSamSpriteMoveRight(){
;	---------------------------------
; Function GameSamSpriteMoveRight
; ---------------------------------
_GameSamSpriteMoveRight::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	C$sampradv.c$1310$2_0$894	= .
	.globl	C$sampradv.c$1310$2_0$894
;./sampradv.c:1310: bool flag=TRUE;
	ld	-1 (ix), #0x01
	C$sampradv.c$1311$1_0$894	= .
	.globl	C$sampradv.c$1311$1_0$894
;./sampradv.c:1311: if(g_SamSprite.moveRightAllowed==FALSE){
	C$sampradv.c$1312$2_0$894	= .
	.globl	C$sampradv.c$1312$2_0$894
;./sampradv.c:1312: g_SamSprite.active=SAM_SPRITE_RIGHT_STOPPED;
	C$sampradv.c$1313$2_0$894	= .
	.globl	C$sampradv.c$1313$2_0$894
;./sampradv.c:1313: g_SamSprite.old=g_SamSprite.active;
	C$sampradv.c$1311$1_0$894	= .
	.globl	C$sampradv.c$1311$1_0$894
;./sampradv.c:1311: if(g_SamSprite.moveRightAllowed==FALSE){
	ld	a, (#(_g_SamSprite + 10) + 0)
	or	a, a
	jr	NZ, 00102$
	C$sampradv.c$1312$2_0$895	= .
	.globl	C$sampradv.c$1312$2_0$895
;./sampradv.c:1312: g_SamSprite.active=SAM_SPRITE_RIGHT_STOPPED;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x09
	C$sampradv.c$1313$2_0$895	= .
	.globl	C$sampradv.c$1313$2_0$895
;./sampradv.c:1313: g_SamSprite.old=g_SamSprite.active;
	ld	a, (#(_g_SamSprite + 5) + 0)
	ld	(#(_g_SamSprite + 6)),a
	C$sampradv.c$1314$2_0$895	= .
	.globl	C$sampradv.c$1314$2_0$895
;./sampradv.c:1314: PutSamSprite();
	call	_PutSamSprite
	C$sampradv.c$1315$2_0$895	= .
	.globl	C$sampradv.c$1315$2_0$895
;./sampradv.c:1315: return;
	jp	00132$
00102$:
	C$sampradv.c$1317$1_0$894	= .
	.globl	C$sampradv.c$1317$1_0$894
;./sampradv.c:1317: SamAllMoveAllowed();
	call	_SamAllMoveAllowed
	C$sampradv.c$1318$2_0$896	= .
	.globl	C$sampradv.c$1318$2_0$896
;./sampradv.c:1318: for (u16 i=g_SamSprite.location.y+15;i>g_SamSprite.location.y-1;i--)
	ld	hl, (#(_g_SamSprite + 2) + 0)
	ld	bc, #0x000f
	add	hl, bc
	ex	de, hl
00128$:
	ld	hl, (#(_g_SamSprite + 2) + 0)
	dec	hl
	ld	c, e
	ld	b, d
	xor	a, a
	sbc	hl, bc
	jr	NC, 00107$
	C$sampradv.c$1320$3_0$897	= .
	.globl	C$sampradv.c$1320$3_0$897
;./sampradv.c:1320: u8 tile=GetTileAtSpritePosition(g_SamSprite.location.x+15,i);
	ld	b, e
	ld	a, (#_g_SamSprite + 0)
	add	a, #0x0f
	ld	c, a
	push	de
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_GetTileAtSpritePosition
	pop	de
	C$sampradv.c$1321$3_0$897	= .
	.globl	C$sampradv.c$1321$3_0$897
;./sampradv.c:1321: if(tile==COIN_TILE)
	cp	a, #0xf9
	jr	NZ, 00104$
	C$sampradv.c$1323$4_0$898	= .
	.globl	C$sampradv.c$1323$4_0$898
;./sampradv.c:1323: CoinTouched();
	call	_CoinTouched
	C$sampradv.c$1324$4_0$898	= .
	.globl	C$sampradv.c$1324$4_0$898
;./sampradv.c:1324: return;
	jp	00132$
00104$:
	C$sampradv.c$1326$3_0$897	= .
	.globl	C$sampradv.c$1326$3_0$897
;./sampradv.c:1326: if(tile!=PATH_TILE)
	sub	a, #0xa0
	jr	Z, 00129$
	C$sampradv.c$1328$4_0$899	= .
	.globl	C$sampradv.c$1328$4_0$899
;./sampradv.c:1328: flag=FALSE;
	ld	-1 (ix), #0x00
00129$:
	C$sampradv.c$1318$2_0$896	= .
	.globl	C$sampradv.c$1318$2_0$896
;./sampradv.c:1318: for (u16 i=g_SamSprite.location.y+15;i>g_SamSprite.location.y-1;i--)
	dec	de
	jr	00128$
00107$:
	C$sampradv.c$1331$1_0$894	= .
	.globl	C$sampradv.c$1331$1_0$894
;./sampradv.c:1331: if(flag==TRUE)
	ld	a, -1 (ix)
	dec	a
	jr	NZ, 00122$
	C$sampradv.c$1333$2_0$900	= .
	.globl	C$sampradv.c$1333$2_0$900
;./sampradv.c:1333: if(g_GameSamWalkingSpeed>=6)
	ld	a, (_g_GameSamWalkingSpeed+0)
	sub	a, #0x06
	jr	C, 00112$
	C$sampradv.c$1335$3_0$901	= .
	.globl	C$sampradv.c$1335$3_0$901
;./sampradv.c:1335: g_GameSamWalkingSpeed=0;
	ld	hl, #_g_GameSamWalkingSpeed
	ld	(hl), #0x00
	C$sampradv.c$1336$3_0$901	= .
	.globl	C$sampradv.c$1336$3_0$901
;./sampradv.c:1336: if(g_SamSprite.active==SAM_SPRITE_RIGHT_WALKING_1)
	ld	a, (#(_g_SamSprite + 5) + 0)
	sub	a, #0x0a
	jr	NZ, 00109$
	C$sampradv.c$1338$4_0$902	= .
	.globl	C$sampradv.c$1338$4_0$902
;./sampradv.c:1338: g_SamSprite.active=SAM_SPRITE_RIGHT_WALKING_2;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x0b
	jr	00112$
00109$:
	C$sampradv.c$1342$4_0$903	= .
	.globl	C$sampradv.c$1342$4_0$903
;./sampradv.c:1342: g_SamSprite.active=SAM_SPRITE_RIGHT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x0a
00112$:
	C$sampradv.c$1345$2_0$900	= .
	.globl	C$sampradv.c$1345$2_0$900
;./sampradv.c:1345: g_GameSamWalkingSpeed++;
	ld	hl, #_g_GameSamWalkingSpeed
	inc	(hl)
	C$sampradv.c$1346$2_0$900	= .
	.globl	C$sampradv.c$1346$2_0$900
;./sampradv.c:1346: if(g_SamSprite.location.x>185)
	ld	bc, (#_g_SamSprite + 0)
	C$sampradv.c$1354$2_0$894	= .
	.globl	C$sampradv.c$1354$2_0$894
;./sampradv.c:1354: g_SamSprite.location.x=g_SamSprite.location.x+g_SamSprite.step;
	C$sampradv.c$1346$2_0$900	= .
	.globl	C$sampradv.c$1346$2_0$900
;./sampradv.c:1346: if(g_SamSprite.location.x>185)
	ld	a, #0xb9
	cp	a, c
	ld	a, #0x00
	sbc	a, b
	jr	NC, 00119$
	C$sampradv.c$1348$3_0$904	= .
	.globl	C$sampradv.c$1348$3_0$904
;./sampradv.c:1348: if(g_Maze.vdplocation.x<g_Maze.vdpsize.x-32){
	ld	de, (#(_g_Maze + 1456) + 0)
	ld	hl, (#_g_Maze + 4)
	ld	a, l
	add	a, #0xe0
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, h
	adc	a, #0xff
	ld	h, a
;	spillPairReg hl
;	spillPairReg hl
	inc	sp
	inc	sp
	push	de
	ld	a, -2 (ix)
	sub	a, l
	ld	a, -1 (ix)
	sbc	a, h
	jr	NC, 00116$
	C$sampradv.c$1349$4_0$905	= .
	.globl	C$sampradv.c$1349$4_0$905
;./sampradv.c:1349: g_Maze.vdplocation.x++;
	inc	de
	ld	((_g_Maze + 1456)), de
	C$sampradv.c$1350$4_0$905	= .
	.globl	C$sampradv.c$1350$4_0$905
;./sampradv.c:1350: MazeRedraw();
	call	_MazeRedraw
	jr	00123$
00116$:
	C$sampradv.c$1353$4_0$906	= .
	.globl	C$sampradv.c$1353$4_0$906
;./sampradv.c:1353: if(g_SamSprite.location.x>32){
	ld	a, #0x20
	cp	a, c
	ld	a, #0x00
	sbc	a, b
	jr	NC, 00123$
	C$sampradv.c$1354$5_0$907	= .
	.globl	C$sampradv.c$1354$5_0$907
;./sampradv.c:1354: g_SamSprite.location.x=g_SamSprite.location.x+g_SamSprite.step;
	ld	a, (#(_g_SamSprite + 4) + 0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, bc
	ex	de, hl
	ld	(_g_SamSprite), de
	jr	00123$
00119$:
	C$sampradv.c$1365$3_0$908	= .
	.globl	C$sampradv.c$1365$3_0$908
;./sampradv.c:1365: g_SamSprite.location.x=g_SamSprite.location.x+g_SamSprite.step;
	ld	a, (#(_g_SamSprite + 4) + 0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, bc
	ex	de, hl
	ld	(_g_SamSprite), de
	jr	00123$
00122$:
	C$sampradv.c$1370$2_0$909	= .
	.globl	C$sampradv.c$1370$2_0$909
;./sampradv.c:1370: g_SamSprite.active=SAM_SPRITE_RIGHT_STOPPED;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x09
00123$:
	C$sampradv.c$1372$1_0$894	= .
	.globl	C$sampradv.c$1372$1_0$894
;./sampradv.c:1372: g_SamSprite.old=g_SamSprite.active;
	ld	a, (#(_g_SamSprite + 5) + 0)
	ld	(#(_g_SamSprite + 6)),a
	C$sampradv.c$1373$1_0$894	= .
	.globl	C$sampradv.c$1373$1_0$894
;./sampradv.c:1373: PutSamSprite();
	call	_PutSamSprite
00130$:
	C$sampradv.c$1375$3_0$911	= .
	.globl	C$sampradv.c$1375$3_0$911
;./sampradv.c:1375: if(GetTileAtSpritePosition(g_SamSprite.location.x+15,g_SamSprite.location.y)==PATH_TILE){
	ld	hl, #(_g_SamSprite + 2)
	ld	c, (hl)
	ld	a, (#_g_SamSprite + 0)
	add	a, #0x0f
	ld	b, a
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_GetTileAtSpritePosition
	sub	a, #0xa0
	jr	Z, 00132$
	C$sampradv.c$1378$3_0$911	= .
	.globl	C$sampradv.c$1378$3_0$911
;./sampradv.c:1378: g_SamSprite.moveRightAllowed=FALSE;
	ld	hl, #(_g_SamSprite + 10)
	ld	(hl), #0x00
	C$sampradv.c$1379$3_0$911	= .
	.globl	C$sampradv.c$1379$3_0$911
;./sampradv.c:1379: g_SamSprite.location.x--;
	ld	bc, (#_g_SamSprite + 0)
	dec	bc
	ld	(_g_SamSprite), bc
	C$sampradv.c$1380$3_0$911	= .
	.globl	C$sampradv.c$1380$3_0$911
;./sampradv.c:1380: PutSamSprite();
	call	_PutSamSprite
	jr	00130$
00132$:
	C$sampradv.c$1382$2_0$894	= .
	.globl	C$sampradv.c$1382$2_0$894
;./sampradv.c:1382: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$1382$2_0$894	= .
	.globl	C$sampradv.c$1382$2_0$894
	XG$GameSamSpriteMoveRight$0$0	= .
	.globl	XG$GameSamSpriteMoveRight$0$0
	ret
	G$GameSamSpriteMoveLeft$0$0	= .
	.globl	G$GameSamSpriteMoveLeft$0$0
	C$sampradv.c$1385$2_0$913	= .
	.globl	C$sampradv.c$1385$2_0$913
;./sampradv.c:1385: void GameSamSpriteMoveLeft(){
;	---------------------------------
; Function GameSamSpriteMoveLeft
; ---------------------------------
_GameSamSpriteMoveLeft::
	push	ix
	ld	ix,#0
	add	ix,sp
	dec	sp
	C$sampradv.c$1386$2_0$913	= .
	.globl	C$sampradv.c$1386$2_0$913
;./sampradv.c:1386: bool flag=TRUE;	
	ld	-1 (ix), #0x01
	C$sampradv.c$1387$1_0$913	= .
	.globl	C$sampradv.c$1387$1_0$913
;./sampradv.c:1387: if(g_SamSprite.moveLeftAllowed==FALSE){
	C$sampradv.c$1388$2_0$913	= .
	.globl	C$sampradv.c$1388$2_0$913
;./sampradv.c:1388: g_SamSprite.active=SAM_SPRITE_LEFT_STOPPED;
	C$sampradv.c$1389$2_0$913	= .
	.globl	C$sampradv.c$1389$2_0$913
;./sampradv.c:1389: g_SamSprite.old=g_SamSprite.active;
	C$sampradv.c$1387$1_0$913	= .
	.globl	C$sampradv.c$1387$1_0$913
;./sampradv.c:1387: if(g_SamSprite.moveLeftAllowed==FALSE){
	ld	a, (#(_g_SamSprite + 9) + 0)
	or	a, a
	jr	NZ, 00102$
	C$sampradv.c$1388$2_0$914	= .
	.globl	C$sampradv.c$1388$2_0$914
;./sampradv.c:1388: g_SamSprite.active=SAM_SPRITE_LEFT_STOPPED;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x06
	C$sampradv.c$1389$2_0$914	= .
	.globl	C$sampradv.c$1389$2_0$914
;./sampradv.c:1389: g_SamSprite.old=g_SamSprite.active;
	ld	a, (#(_g_SamSprite + 5) + 0)
	ld	(#(_g_SamSprite + 6)),a
	C$sampradv.c$1390$2_0$914	= .
	.globl	C$sampradv.c$1390$2_0$914
;./sampradv.c:1390: PutSamSprite();
	call	_PutSamSprite
	C$sampradv.c$1391$2_0$914	= .
	.globl	C$sampradv.c$1391$2_0$914
;./sampradv.c:1391: return;
	jp	00132$
00102$:
	C$sampradv.c$1393$1_0$913	= .
	.globl	C$sampradv.c$1393$1_0$913
;./sampradv.c:1393: SamAllMoveAllowed();
	call	_SamAllMoveAllowed
	C$sampradv.c$1395$2_0$915	= .
	.globl	C$sampradv.c$1395$2_0$915
;./sampradv.c:1395: for (u16 i=g_SamSprite.location.y+15;i>g_SamSprite.location.y-1;i--)
	ld	hl, (#(_g_SamSprite + 2) + 0)
	ld	bc, #0x000f
	add	hl, bc
	ex	de, hl
00128$:
	ld	hl, (#(_g_SamSprite + 2) + 0)
	dec	hl
	ld	c, e
	ld	b, d
	xor	a, a
	sbc	hl, bc
	jr	NC, 00107$
	C$sampradv.c$1397$3_0$916	= .
	.globl	C$sampradv.c$1397$3_0$916
;./sampradv.c:1397: u8 tale=GetTileAtSpritePosition(g_SamSprite.location.x-4,i);
	ld	b, e
	ld	a, (#_g_SamSprite + 0)
	add	a, #0xfc
	ld	c, a
	push	de
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_GetTileAtSpritePosition
	pop	de
	C$sampradv.c$1398$3_0$916	= .
	.globl	C$sampradv.c$1398$3_0$916
;./sampradv.c:1398: if(tale==COIN_TILE){
	cp	a, #0xf9
	jr	NZ, 00104$
	C$sampradv.c$1399$4_0$917	= .
	.globl	C$sampradv.c$1399$4_0$917
;./sampradv.c:1399: CoinTouched();
	call	_CoinTouched
	C$sampradv.c$1400$4_0$917	= .
	.globl	C$sampradv.c$1400$4_0$917
;./sampradv.c:1400: return;
	jp	00132$
00104$:
	C$sampradv.c$1402$3_0$916	= .
	.globl	C$sampradv.c$1402$3_0$916
;./sampradv.c:1402: if(tale!=PATH_TILE)
	sub	a, #0xa0
	jr	Z, 00129$
	C$sampradv.c$1405$4_0$918	= .
	.globl	C$sampradv.c$1405$4_0$918
;./sampradv.c:1405: flag=FALSE;
	ld	-1 (ix), #0x00
00129$:
	C$sampradv.c$1395$2_0$915	= .
	.globl	C$sampradv.c$1395$2_0$915
;./sampradv.c:1395: for (u16 i=g_SamSprite.location.y+15;i>g_SamSprite.location.y-1;i--)
	dec	de
	jr	00128$
00107$:
	C$sampradv.c$1411$1_0$913	= .
	.globl	C$sampradv.c$1411$1_0$913
;./sampradv.c:1411: if(flag==TRUE)
	ld	a, -1 (ix)
	dec	a
	jr	NZ, 00122$
	C$sampradv.c$1413$2_0$919	= .
	.globl	C$sampradv.c$1413$2_0$919
;./sampradv.c:1413: if(g_GameSamWalkingSpeed>=6)
	ld	a, (_g_GameSamWalkingSpeed+0)
	sub	a, #0x06
	jr	C, 00112$
	C$sampradv.c$1415$3_0$920	= .
	.globl	C$sampradv.c$1415$3_0$920
;./sampradv.c:1415: g_GameSamWalkingSpeed=0;
	ld	hl, #_g_GameSamWalkingSpeed
	ld	(hl), #0x00
	C$sampradv.c$1416$3_0$920	= .
	.globl	C$sampradv.c$1416$3_0$920
;./sampradv.c:1416: if(g_SamSprite.active==SAM_SPRITE_LEFT_WALKING_1)
	ld	a, (#(_g_SamSprite + 5) + 0)
	sub	a, #0x07
	jr	NZ, 00109$
	C$sampradv.c$1418$4_0$921	= .
	.globl	C$sampradv.c$1418$4_0$921
;./sampradv.c:1418: g_SamSprite.active=SAM_SPRITE_LEFT_WALKING_2;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x08
	jr	00112$
00109$:
	C$sampradv.c$1422$4_0$922	= .
	.globl	C$sampradv.c$1422$4_0$922
;./sampradv.c:1422: g_SamSprite.active=SAM_SPRITE_LEFT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x07
00112$:
	C$sampradv.c$1425$2_0$919	= .
	.globl	C$sampradv.c$1425$2_0$919
;./sampradv.c:1425: g_GameSamWalkingSpeed++;
	ld	hl, #_g_GameSamWalkingSpeed
	inc	(hl)
	C$sampradv.c$1426$2_0$919	= .
	.globl	C$sampradv.c$1426$2_0$919
;./sampradv.c:1426: if(g_SamSprite.location.x<80)
	ld	bc, (#_g_SamSprite + 0)
	C$sampradv.c$1434$2_0$913	= .
	.globl	C$sampradv.c$1434$2_0$913
;./sampradv.c:1434: g_SamSprite.location.x=g_SamSprite.location.x-g_SamSprite.step;
	ld	de, #_g_SamSprite + 4
	C$sampradv.c$1426$2_0$919	= .
	.globl	C$sampradv.c$1426$2_0$919
;./sampradv.c:1426: if(g_SamSprite.location.x<80)
	ld	a, c
	sub	a, #0x50
	ld	a, b
	sbc	a, #0x00
	jr	NC, 00119$
	C$sampradv.c$1428$3_0$923	= .
	.globl	C$sampradv.c$1428$3_0$923
;./sampradv.c:1428: if(g_Maze.vdplocation.x>0){
	ld	hl, (#(_g_Maze + 1456) + 0)
	ld	a, h
	or	a, l
	jr	Z, 00116$
	C$sampradv.c$1429$4_0$924	= .
	.globl	C$sampradv.c$1429$4_0$924
;./sampradv.c:1429: g_Maze.vdplocation.x--;
	ld	c, l
	ld	b, h
	dec	bc
	ld	((_g_Maze + 1456)), bc
	C$sampradv.c$1430$4_0$924	= .
	.globl	C$sampradv.c$1430$4_0$924
;./sampradv.c:1430: MazeRedraw();
	call	_MazeRedraw
	jr	00123$
00116$:
	C$sampradv.c$1433$4_0$925	= .
	.globl	C$sampradv.c$1433$4_0$925
;./sampradv.c:1433: if(g_SamSprite.location.x>32){
	ld	a, #0x20
	cp	a, c
	ld	a, #0x00
	sbc	a, b
	jr	NC, 00123$
	C$sampradv.c$1434$5_0$926	= .
	.globl	C$sampradv.c$1434$5_0$926
;./sampradv.c:1434: g_SamSprite.location.x=g_SamSprite.location.x-g_SamSprite.step;
	ld	a, (de)
	ld	e, a
	ld	d, #0x00
	ld	a, c
	sub	a, e
	ld	c, a
	ld	a, b
	sbc	a, d
	ld	b, a
	ld	(_g_SamSprite), bc
	jr	00123$
00119$:
	C$sampradv.c$1444$3_0$927	= .
	.globl	C$sampradv.c$1444$3_0$927
;./sampradv.c:1444: g_SamSprite.location.x=g_SamSprite.location.x-g_SamSprite.step;
	ld	a, (de)
	ld	d, #0x00
	ld	e, a
	ld	a, c
	sub	a, e
	ld	c, a
	ld	a, b
	sbc	a, d
	ld	b, a
	ld	(_g_SamSprite), bc
	jr	00123$
00122$:
	C$sampradv.c$1449$2_0$928	= .
	.globl	C$sampradv.c$1449$2_0$928
;./sampradv.c:1449: g_SamSprite.active=SAM_SPRITE_LEFT_STOPPED;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x06
00123$:
	C$sampradv.c$1452$1_0$913	= .
	.globl	C$sampradv.c$1452$1_0$913
;./sampradv.c:1452: g_SamSprite.old=g_SamSprite.active;
	ld	a, (#(_g_SamSprite + 5) + 0)
	ld	(#(_g_SamSprite + 6)),a
	C$sampradv.c$1453$1_0$913	= .
	.globl	C$sampradv.c$1453$1_0$913
;./sampradv.c:1453: PutSamSprite();
	call	_PutSamSprite
00130$:
	C$sampradv.c$1455$3_0$930	= .
	.globl	C$sampradv.c$1455$3_0$930
;./sampradv.c:1455: if(GetTileAtSpritePosition(g_SamSprite.location.x-4,g_SamSprite.location.y)==PATH_TILE){
	ld	hl, #(_g_SamSprite + 2)
	ld	c, (hl)
	ld	a, (#_g_SamSprite + 0)
	add	a, #0xfc
	ld	b, a
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_GetTileAtSpritePosition
	sub	a, #0xa0
	jr	Z, 00132$
	C$sampradv.c$1458$3_0$930	= .
	.globl	C$sampradv.c$1458$3_0$930
;./sampradv.c:1458: g_SamSprite.moveLeftAllowed=FALSE;
	ld	hl, #(_g_SamSprite + 9)
	ld	(hl), #0x00
	C$sampradv.c$1459$3_0$930	= .
	.globl	C$sampradv.c$1459$3_0$930
;./sampradv.c:1459: g_SamSprite.location.x++;
	ld	bc, (#_g_SamSprite + 0)
	inc	bc
	ld	(_g_SamSprite), bc
	C$sampradv.c$1460$3_0$930	= .
	.globl	C$sampradv.c$1460$3_0$930
;./sampradv.c:1460: PutSamSprite();
	call	_PutSamSprite
	jr	00130$
00132$:
	C$sampradv.c$1462$2_0$913	= .
	.globl	C$sampradv.c$1462$2_0$913
;./sampradv.c:1462: }
	inc	sp
	pop	ix
	C$sampradv.c$1462$2_0$913	= .
	.globl	C$sampradv.c$1462$2_0$913
	XG$GameSamSpriteMoveLeft$0$0	= .
	.globl	XG$GameSamSpriteMoveLeft$0$0
	ret
	G$GameSamSpriteMoveUp$0$0	= .
	.globl	G$GameSamSpriteMoveUp$0$0
	C$sampradv.c$1465$2_0$932	= .
	.globl	C$sampradv.c$1465$2_0$932
;./sampradv.c:1465: bool GameSamSpriteMoveUp(){
;	---------------------------------
; Function GameSamSpriteMoveUp
; ---------------------------------
_GameSamSpriteMoveUp::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	push	af
	C$sampradv.c$1466$2_0$932	= .
	.globl	C$sampradv.c$1466$2_0$932
;./sampradv.c:1466: bool flag=TRUE;
	ld	e, #0x01
	C$sampradv.c$1470$2_0$933	= .
	.globl	C$sampradv.c$1470$2_0$933
;./sampradv.c:1470: for (u16 i=g_SamSprite.location.x+10;i>g_SamSprite.location.x+2;i--)
	ld	bc, #_g_SamSprite+0
	ld	l, c
	ld	h, b
	ld	d, (hl)
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), d
	ld	-3 (ix), a
	ld	a, -4 (ix)
	add	a, #0x0a
	ld	d, a
	ld	a, -3 (ix)
	adc	a, #0x00
	ld	-2 (ix), d
	ld	-1 (ix), a
00138$:
	pop	hl
	push	hl
	inc	hl
	inc	hl
	ld	a, -2 (ix)
	ld	-4 (ix), a
	ld	a, -1 (ix)
	ld	-3 (ix), a
	C$sampradv.c$1483$1_0$932	= .
	.globl	C$sampradv.c$1483$1_0$932
;./sampradv.c:1483: if(g_Maze.vdplocation.x<3 && g_Maze.vdplocation.y<3 & g_Maze.exitIsOpen==TRUE){
	C$sampradv.c$1470$2_0$933	= .
	.globl	C$sampradv.c$1470$2_0$933
;./sampradv.c:1470: for (u16 i=g_SamSprite.location.x+10;i>g_SamSprite.location.x+2;i--)
	ld	a, l
	sub	a, -4 (ix)
	ld	a, h
	sbc	a, -3 (ix)
	jp	NC, 00117$
	C$sampradv.c$1473$3_0$934	= .
	.globl	C$sampradv.c$1473$3_0$934
;./sampradv.c:1473: u8 tile=GetTileAtSpritePosition(i,g_SamSprite.location.y-4);
	ld	a, (#(_g_SamSprite + 2) + 0)
	add	a, #0xfc
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	d, -2 (ix)
	push	bc
	push	de
	ld	a, d
	call	_GetTileAtSpritePosition
	pop	de
	pop	bc
	C$sampradv.c$1474$3_0$934	= .
	.globl	C$sampradv.c$1474$3_0$934
;./sampradv.c:1474: if(tile==COIN_TILE)
	ld	d, a
	sub	a, #0xf9
	jr	NZ, 00102$
	C$sampradv.c$1476$4_0$935	= .
	.globl	C$sampradv.c$1476$4_0$935
;./sampradv.c:1476: CoinTouched();
	call	_CoinTouched
	C$sampradv.c$1477$4_0$935	= .
	.globl	C$sampradv.c$1477$4_0$935
;./sampradv.c:1477: return;
	jp	00142$
00102$:
	C$sampradv.c$1470$1_0$932	= .
	.globl	C$sampradv.c$1470$1_0$932
;./sampradv.c:1470: for (u16 i=g_SamSprite.location.x+10;i>g_SamSprite.location.x+2;i--)
	ld	l, c
	ld	h, b
	inc	hl
	ld	a, (hl)
	dec	hl
	ld	l, (hl)
;	spillPairReg hl
	ld	-4 (ix), l
	ld	-3 (ix), a
	C$sampradv.c$1479$3_0$934	= .
	.globl	C$sampradv.c$1479$3_0$934
;./sampradv.c:1479: if(tile!=PATH_TILE)
	C$sampradv.c$1481$4_0$936	= .
	.globl	C$sampradv.c$1481$4_0$936
;./sampradv.c:1481: if(tile==FINISH_TILE){
	ld	a,d
	cp	a,#0xa0
	jr	Z, 00139$
	sub	a, #0xf1
	jr	NZ, 00113$
	C$sampradv.c$1482$5_0$937	= .
	.globl	C$sampradv.c$1482$5_0$937
;./sampradv.c:1482: if(g_SamSprite.location.x>=20 && g_SamSprite.location.x<=36){
	ld	a, -4 (ix)
	sub	a, #0x14
	ld	a, -3 (ix)
	sbc	a, #0x00
	jr	C, 00139$
	ld	a, #0x24
	cp	a, -4 (ix)
	ld	a, #0x00
	sbc	a, -3 (ix)
	jr	C, 00139$
	C$sampradv.c$1483$6_0$938	= .
	.globl	C$sampradv.c$1483$6_0$938
;./sampradv.c:1483: if(g_Maze.vdplocation.x<3 && g_Maze.vdplocation.y<3 & g_Maze.exitIsOpen==TRUE){
	ld	hl, (#_g_Maze + 1456)
	ld	a, l
	sub	a, #0x03
	ld	a, h
	sbc	a, #0x00
	jr	NC, 00139$
	ld	hl, (#(_g_Maze + 1458) + 0)
	ld	a, l
	sub	a, #0x03
	ld	a, h
	sbc	a, #0x00
	ld	a, #0x00
	rla
	ld	d, a
	ld	a, (#_g_Maze + 1466)
	dec	a
	ld	a, #0x01
	jr	Z, 00258$
	xor	a, a
00258$:
	and	a,d
	jr	Z, 00139$
	C$sampradv.c$1484$7_0$939	= .
	.globl	C$sampradv.c$1484$7_0$939
;./sampradv.c:1484: if(g_SamSprite.location.y<5){
	ld	bc, (#(_g_SamSprite + 2) + 0)
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0x05
	ld	a, d
	sbc	a, #0x00
	jr	NC, 00104$
	C$sampradv.c$1485$8_0$940	= .
	.globl	C$sampradv.c$1485$8_0$940
;./sampradv.c:1485: return TRUE;
	ld	a, #0x01
	jp	00142$
00104$:
	C$sampradv.c$1488$8_0$941	= .
	.globl	C$sampradv.c$1488$8_0$941
;./sampradv.c:1488: g_SamSprite.location.y--;
	dec	bc
	ld	((_g_SamSprite + 2)), bc
	C$sampradv.c$1489$8_0$941	= .
	.globl	C$sampradv.c$1489$8_0$941
;./sampradv.c:1489: PutSamSprite();
	call	_PutSamSprite
	C$sampradv.c$1490$8_0$941	= .
	.globl	C$sampradv.c$1490$8_0$941
;./sampradv.c:1490: return FALSE;
	xor	a, a
	jp	00142$
00113$:
	C$sampradv.c$1497$5_0$942	= .
	.globl	C$sampradv.c$1497$5_0$942
;./sampradv.c:1497: flag=FALSE;
	ld	e, #0x00
00139$:
	C$sampradv.c$1470$2_0$933	= .
	.globl	C$sampradv.c$1470$2_0$933
;./sampradv.c:1470: for (u16 i=g_SamSprite.location.x+10;i>g_SamSprite.location.x+2;i--)
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	dec	hl
	ld	-2 (ix), l
	ld	-1 (ix), h
	jp	00138$
00117$:
	C$sampradv.c$1505$1_0$932	= .
	.globl	C$sampradv.c$1505$1_0$932
;./sampradv.c:1505: if(g_SamSprite.moveUpAllowed==FALSE){
	ld	bc, #_g_SamSprite + 8
	ld	a, (bc)
	C$sampradv.c$1506$1_0$932	= .
	.globl	C$sampradv.c$1506$1_0$932
;./sampradv.c:1506: g_SamSprite.active=SAM_SPRITE_REAR_STOPPED;
	C$sampradv.c$1507$1_0$932	= .
	.globl	C$sampradv.c$1507$1_0$932
;./sampradv.c:1507: g_SamSprite.old=g_SamSprite.active;
	C$sampradv.c$1505$1_0$932	= .
	.globl	C$sampradv.c$1505$1_0$932
;./sampradv.c:1505: if(g_SamSprite.moveUpAllowed==FALSE){
	ld	d, a
	or	a, a
	jr	NZ, 00119$
	C$sampradv.c$1506$2_0$943	= .
	.globl	C$sampradv.c$1506$2_0$943
;./sampradv.c:1506: g_SamSprite.active=SAM_SPRITE_REAR_STOPPED;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x03
	C$sampradv.c$1507$2_0$943	= .
	.globl	C$sampradv.c$1507$2_0$943
;./sampradv.c:1507: g_SamSprite.old=g_SamSprite.active;
	ld	a, (#(_g_SamSprite + 5) + 0)
	ld	(#(_g_SamSprite + 6)),a
	C$sampradv.c$1508$2_0$943	= .
	.globl	C$sampradv.c$1508$2_0$943
;./sampradv.c:1508: PutSamSprite();
	call	_PutSamSprite
	C$sampradv.c$1509$2_0$943	= .
	.globl	C$sampradv.c$1509$2_0$943
;./sampradv.c:1509: return FALSE;
	xor	a, a
	jp	00142$
00119$:
	C$sampradv.c$1511$1_0$932	= .
	.globl	C$sampradv.c$1511$1_0$932
;./sampradv.c:1511: SamAllMoveAllowed();
	push	bc
	push	de
	call	_SamAllMoveAllowed
	pop	de
	pop	bc
	C$sampradv.c$1525$1_0$932	= .
	.globl	C$sampradv.c$1525$1_0$932
;./sampradv.c:1525: if(g_SamSprite.location.y<50)
	C$sampradv.c$1513$1_0$932	= .
	.globl	C$sampradv.c$1513$1_0$932
;./sampradv.c:1513: if(flag==TRUE)
	dec	e
	jr	NZ, 00132$
	C$sampradv.c$1516$2_0$944	= .
	.globl	C$sampradv.c$1516$2_0$944
;./sampradv.c:1516: if(g_SamSprite.active==SAM_SPRITE_REAR_WALKING_1)
	ld	a, (#(_g_SamSprite + 5) + 0)
	sub	a, #0x04
	jr	NZ, 00121$
	C$sampradv.c$1518$3_0$945	= .
	.globl	C$sampradv.c$1518$3_0$945
;./sampradv.c:1518: g_SamSprite.active=SAM_SPRITE_REAR_WALKING_2;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x05
	jr	00122$
00121$:
	C$sampradv.c$1522$3_0$946	= .
	.globl	C$sampradv.c$1522$3_0$946
;./sampradv.c:1522: g_SamSprite.active=SAM_SPRITE_REAR_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x04
00122$:
	C$sampradv.c$1525$2_0$944	= .
	.globl	C$sampradv.c$1525$2_0$944
;./sampradv.c:1525: if(g_SamSprite.location.y<50)
	ld	de, (#(_g_SamSprite + 2) + 0)
	C$sampradv.c$1535$1_0$932	= .
	.globl	C$sampradv.c$1535$1_0$932
;./sampradv.c:1535: g_SamSprite.location.y=g_SamSprite.location.y-g_SamSprite.step;
	ld	iy, #_g_SamSprite + 4
	C$sampradv.c$1525$2_0$944	= .
	.globl	C$sampradv.c$1525$2_0$944
;./sampradv.c:1525: if(g_SamSprite.location.y<50)
	ld	a, e
	sub	a, #0x32
	ld	a, d
	sbc	a, #0x00
	jr	NC, 00129$
	C$sampradv.c$1528$3_0$947	= .
	.globl	C$sampradv.c$1528$3_0$947
;./sampradv.c:1528: if(g_Maze.vdplocation.y>0){
	ld	hl, (#(_g_Maze + 1458) + 0)
	ld	a, h
	or	a, l
	jr	Z, 00126$
	C$sampradv.c$1529$4_0$948	= .
	.globl	C$sampradv.c$1529$4_0$948
;./sampradv.c:1529: g_Maze.vdplocation.y--;
	ex	de,hl
	dec	de
	ld	((_g_Maze + 1458)), de
	C$sampradv.c$1530$4_0$948	= .
	.globl	C$sampradv.c$1530$4_0$948
;./sampradv.c:1530: MazeRedraw();
	push	bc
	call	_MazeRedraw
	pop	bc
	jr	00133$
00126$:
	C$sampradv.c$1534$4_0$949	= .
	.globl	C$sampradv.c$1534$4_0$949
;./sampradv.c:1534: if(g_SamSprite.location.y>10){
	ld	a, #0x0a
	cp	a, e
	ld	a, #0x00
	sbc	a, d
	jr	NC, 00133$
	C$sampradv.c$1535$5_0$950	= .
	.globl	C$sampradv.c$1535$5_0$950
;./sampradv.c:1535: g_SamSprite.location.y=g_SamSprite.location.y-g_SamSprite.step;
	ld	l, 0 (iy)
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	sub	a, l
	ld	e, a
	ld	a, d
	sbc	a, h
	ld	d, a
	ld	((_g_SamSprite + 2)), de
	jr	00133$
00129$:
	C$sampradv.c$1547$3_0$951	= .
	.globl	C$sampradv.c$1547$3_0$951
;./sampradv.c:1547: g_SamSprite.location.y=g_SamSprite.location.y-g_SamSprite.step;
	ld	l, 0 (iy)
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	sub	a, l
	ld	e, a
	ld	a, d
	sbc	a, h
	ld	d, a
	ld	((_g_SamSprite + 2)), de
	jr	00133$
00132$:
	C$sampradv.c$1553$2_0$952	= .
	.globl	C$sampradv.c$1553$2_0$952
;./sampradv.c:1553: g_SamSprite.active=SAM_SPRITE_REAR_STOPPED;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x03
00133$:
	C$sampradv.c$1555$1_0$932	= .
	.globl	C$sampradv.c$1555$1_0$932
;./sampradv.c:1555: g_SamSprite.old=g_SamSprite.active;
	ld	a, (#(_g_SamSprite + 5) + 0)
	ld	(#(_g_SamSprite + 6)),a
	C$sampradv.c$1556$1_0$932	= .
	.globl	C$sampradv.c$1556$1_0$932
;./sampradv.c:1556: PutSamSprite();
	push	bc
	call	_PutSamSprite
	pop	bc
00140$:
	C$sampradv.c$1558$3_0$954	= .
	.globl	C$sampradv.c$1558$3_0$954
;./sampradv.c:1558: if(GetTileAtSpritePosition(g_SamSprite.location.x,g_SamSprite.location.y-3)==PATH_TILE){
	ld	a, (#(_g_SamSprite + 2) + 0)
	add	a, #0xfd
	ld	d, a
	ld	hl, #_g_SamSprite
	ld	e, (hl)
	push	bc
	ld	l, d
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_GetTileAtSpritePosition
	pop	bc
	sub	a, #0xa0
	jr	Z, 00136$
	C$sampradv.c$1561$3_0$954	= .
	.globl	C$sampradv.c$1561$3_0$954
;./sampradv.c:1561: g_SamSprite.moveUpAllowed=FALSE;
	xor	a, a
	ld	(bc), a
	C$sampradv.c$1562$3_0$954	= .
	.globl	C$sampradv.c$1562$3_0$954
;./sampradv.c:1562: g_SamSprite.location.y++;
	ld	de, (#(_g_SamSprite + 2) + 0)
	inc	de
	ld	((_g_SamSprite + 2)), de
	C$sampradv.c$1563$3_0$954	= .
	.globl	C$sampradv.c$1563$3_0$954
;./sampradv.c:1563: PutSamSprite();
	push	bc
	call	_PutSamSprite
	pop	bc
	jr	00140$
00136$:
	C$sampradv.c$1565$1_0$932	= .
	.globl	C$sampradv.c$1565$1_0$932
;./sampradv.c:1565: return FALSE;
	xor	a, a
00142$:
	C$sampradv.c$1566$1_0$932	= .
	.globl	C$sampradv.c$1566$1_0$932
;./sampradv.c:1566: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$1566$1_0$932	= .
	.globl	C$sampradv.c$1566$1_0$932
	XG$GameSamSpriteMoveUp$0$0	= .
	.globl	XG$GameSamSpriteMoveUp$0$0
	ret
	G$GameSamSpriteMoveDown$0$0	= .
	.globl	G$GameSamSpriteMoveDown$0$0
	C$sampradv.c$1569$1_0$956	= .
	.globl	C$sampradv.c$1569$1_0$956
;./sampradv.c:1569: void GameSamSpriteMoveDown(){
;	---------------------------------
; Function GameSamSpriteMoveDown
; ---------------------------------
_GameSamSpriteMoveDown::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	C$sampradv.c$1570$2_0$956	= .
	.globl	C$sampradv.c$1570$2_0$956
;./sampradv.c:1570: bool flag=TRUE;
	ld	-1 (ix), #0x01
	C$sampradv.c$1571$1_0$956	= .
	.globl	C$sampradv.c$1571$1_0$956
;./sampradv.c:1571: if(g_SamSprite.moveDownAllowed==FALSE){
	C$sampradv.c$1572$2_0$956	= .
	.globl	C$sampradv.c$1572$2_0$956
;./sampradv.c:1572: g_SamSprite.active=SAM_SPRITE_FRONT_STOPPED;
	C$sampradv.c$1573$2_0$956	= .
	.globl	C$sampradv.c$1573$2_0$956
;./sampradv.c:1573: g_SamSprite.old=g_SamSprite.active;
	C$sampradv.c$1571$1_0$956	= .
	.globl	C$sampradv.c$1571$1_0$956
;./sampradv.c:1571: if(g_SamSprite.moveDownAllowed==FALSE){
	ld	a, (#(_g_SamSprite + 7) + 0)
	or	a, a
	jr	NZ, 00102$
	C$sampradv.c$1572$2_0$957	= .
	.globl	C$sampradv.c$1572$2_0$957
;./sampradv.c:1572: g_SamSprite.active=SAM_SPRITE_FRONT_STOPPED;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x00
	C$sampradv.c$1573$2_0$957	= .
	.globl	C$sampradv.c$1573$2_0$957
;./sampradv.c:1573: g_SamSprite.old=g_SamSprite.active;
	ld	a, (#(_g_SamSprite + 5) + 0)
	ld	(#(_g_SamSprite + 6)),a
	C$sampradv.c$1574$2_0$957	= .
	.globl	C$sampradv.c$1574$2_0$957
;./sampradv.c:1574: PutSamSprite();
	call	_PutSamSprite
	C$sampradv.c$1575$2_0$957	= .
	.globl	C$sampradv.c$1575$2_0$957
;./sampradv.c:1575: return;
	jp	00132$
00102$:
	C$sampradv.c$1577$1_0$956	= .
	.globl	C$sampradv.c$1577$1_0$956
;./sampradv.c:1577: SamAllMoveAllowed();
	call	_SamAllMoveAllowed
	C$sampradv.c$1578$2_0$958	= .
	.globl	C$sampradv.c$1578$2_0$958
;./sampradv.c:1578: for (u16 i=g_SamSprite.location.x+10;i>g_SamSprite.location.x+2;i--)
	ld	hl, (#_g_SamSprite + 0)
	ld	bc, #0x000a
	add	hl, bc
	ex	de, hl
00128$:
	ld	hl, (#_g_SamSprite + 0)
	inc	hl
	inc	hl
	ld	c, e
	ld	b, d
	xor	a, a
	sbc	hl, bc
	jr	NC, 00107$
	C$sampradv.c$1581$3_0$959	= .
	.globl	C$sampradv.c$1581$3_0$959
;./sampradv.c:1581: u8 tile=GetTileAtSpritePosition(i,g_SamSprite.location.y+22);
	ld	a, (#(_g_SamSprite + 2) + 0)
	add	a, #0x16
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	c, e
	push	de
	ld	a, c
	call	_GetTileAtSpritePosition
	pop	de
	C$sampradv.c$1582$3_0$959	= .
	.globl	C$sampradv.c$1582$3_0$959
;./sampradv.c:1582: if(tile==COIN_TILE)
	cp	a, #0xf9
	jr	NZ, 00104$
	C$sampradv.c$1584$4_0$960	= .
	.globl	C$sampradv.c$1584$4_0$960
;./sampradv.c:1584: CoinTouched();
	call	_CoinTouched
	C$sampradv.c$1585$4_0$960	= .
	.globl	C$sampradv.c$1585$4_0$960
;./sampradv.c:1585: return;
	jp	00132$
00104$:
	C$sampradv.c$1587$3_0$959	= .
	.globl	C$sampradv.c$1587$3_0$959
;./sampradv.c:1587: if(tile!=PATH_TILE)
	sub	a, #0xa0
	jr	Z, 00129$
	C$sampradv.c$1590$4_0$961	= .
	.globl	C$sampradv.c$1590$4_0$961
;./sampradv.c:1590: flag=FALSE;
	ld	-1 (ix), #0x00
00129$:
	C$sampradv.c$1578$2_0$958	= .
	.globl	C$sampradv.c$1578$2_0$958
;./sampradv.c:1578: for (u16 i=g_SamSprite.location.x+10;i>g_SamSprite.location.x+2;i--)
	dec	de
	jr	00128$
00107$:
	C$sampradv.c$1595$1_0$956	= .
	.globl	C$sampradv.c$1595$1_0$956
;./sampradv.c:1595: if(flag==TRUE)
	ld	a, -1 (ix)
	dec	a
	jr	NZ, 00122$
	C$sampradv.c$1598$2_0$962	= .
	.globl	C$sampradv.c$1598$2_0$962
;./sampradv.c:1598: if(g_GameSamWalkingSpeed>=6)
	ld	a, (_g_GameSamWalkingSpeed+0)
	sub	a, #0x06
	jr	C, 00112$
	C$sampradv.c$1600$3_0$963	= .
	.globl	C$sampradv.c$1600$3_0$963
;./sampradv.c:1600: g_GameSamWalkingSpeed=0;
	ld	hl, #_g_GameSamWalkingSpeed
	ld	(hl), #0x00
	C$sampradv.c$1601$3_0$963	= .
	.globl	C$sampradv.c$1601$3_0$963
;./sampradv.c:1601: if(g_SamSprite.active==SAM_SPRITE_FRONT_WALKING_1)
	ld	a, (#(_g_SamSprite + 5) + 0)
	dec	a
	jr	NZ, 00109$
	C$sampradv.c$1603$4_0$964	= .
	.globl	C$sampradv.c$1603$4_0$964
;./sampradv.c:1603: g_SamSprite.active=SAM_SPRITE_FRONT_WALKING_2;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x02
	jr	00112$
00109$:
	C$sampradv.c$1607$4_0$965	= .
	.globl	C$sampradv.c$1607$4_0$965
;./sampradv.c:1607: g_SamSprite.active=SAM_SPRITE_FRONT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x01
00112$:
	C$sampradv.c$1610$2_0$962	= .
	.globl	C$sampradv.c$1610$2_0$962
;./sampradv.c:1610: g_GameSamWalkingSpeed++;
	ld	hl, #_g_GameSamWalkingSpeed
	inc	(hl)
	C$sampradv.c$1611$2_0$962	= .
	.globl	C$sampradv.c$1611$2_0$962
;./sampradv.c:1611: if(g_SamSprite.location.y>100)
	ld	bc, (#(_g_SamSprite + 2) + 0)
	C$sampradv.c$1620$2_0$956	= .
	.globl	C$sampradv.c$1620$2_0$956
;./sampradv.c:1620: g_SamSprite.location.y=g_SamSprite.location.y+g_SamSprite.step;
	C$sampradv.c$1611$2_0$962	= .
	.globl	C$sampradv.c$1611$2_0$962
;./sampradv.c:1611: if(g_SamSprite.location.y>100)
	ld	a, #0x64
	cp	a, c
	ld	a, #0x00
	sbc	a, b
	jr	NC, 00119$
	C$sampradv.c$1613$3_0$966	= .
	.globl	C$sampradv.c$1613$3_0$966
;./sampradv.c:1613: if(g_Maze.vdplocation.y<g_Maze.vdpsize.y-22)
	ld	de, (#(_g_Maze + 1458) + 0)
	ld	hl, (#_g_Maze + 6)
	ld	a, l
	add	a, #0xea
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, h
	adc	a, #0xff
	ld	h, a
;	spillPairReg hl
;	spillPairReg hl
	inc	sp
	inc	sp
	push	de
	ld	a, -2 (ix)
	sub	a, l
	ld	a, -1 (ix)
	sbc	a, h
	jr	NC, 00116$
	C$sampradv.c$1615$4_0$967	= .
	.globl	C$sampradv.c$1615$4_0$967
;./sampradv.c:1615: g_Maze.vdplocation.y++;
	inc	de
	ld	((_g_Maze + 1458)), de
	C$sampradv.c$1616$4_0$967	= .
	.globl	C$sampradv.c$1616$4_0$967
;./sampradv.c:1616: MazeRedraw();
	call	_MazeRedraw
	jr	00123$
00116$:
	C$sampradv.c$1619$4_0$968	= .
	.globl	C$sampradv.c$1619$4_0$968
;./sampradv.c:1619: if(g_SamSprite.location.y>10){
	ld	a, #0x0a
	cp	a, c
	ld	a, #0x00
	sbc	a, b
	jr	NC, 00123$
	C$sampradv.c$1620$5_0$969	= .
	.globl	C$sampradv.c$1620$5_0$969
;./sampradv.c:1620: g_SamSprite.location.y=g_SamSprite.location.y+g_SamSprite.step;
	ld	a, (#(_g_SamSprite + 4) + 0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, bc
	ex	de, hl
	ld	((_g_SamSprite + 2)), de
	jr	00123$
00119$:
	C$sampradv.c$1632$3_0$970	= .
	.globl	C$sampradv.c$1632$3_0$970
;./sampradv.c:1632: g_SamSprite.location.y=g_SamSprite.location.y+g_SamSprite.step;
	ld	a, (#(_g_SamSprite + 4) + 0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, bc
	ex	de, hl
	ld	((_g_SamSprite + 2)), de
	jr	00123$
00122$:
	C$sampradv.c$1637$2_0$971	= .
	.globl	C$sampradv.c$1637$2_0$971
;./sampradv.c:1637: g_SamSprite.active=SAM_SPRITE_FRONT_STOPPED;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x00
00123$:
	C$sampradv.c$1639$1_0$956	= .
	.globl	C$sampradv.c$1639$1_0$956
;./sampradv.c:1639: g_SamSprite.old=g_SamSprite.active;
	ld	a, (#(_g_SamSprite + 5) + 0)
	ld	(#(_g_SamSprite + 6)),a
	C$sampradv.c$1640$1_0$956	= .
	.globl	C$sampradv.c$1640$1_0$956
;./sampradv.c:1640: PutSamSprite();
	call	_PutSamSprite
00130$:
	C$sampradv.c$1642$3_0$973	= .
	.globl	C$sampradv.c$1642$3_0$973
;./sampradv.c:1642: if(GetTileAtSpritePosition(g_SamSprite.location.x,g_SamSprite.location.y+22)==PATH_TILE){
	ld	a, (#(_g_SamSprite + 2) + 0)
	add	a, #0x16
	ld	c, a
	ld	hl, #_g_SamSprite
	ld	b, (hl)
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_GetTileAtSpritePosition
	sub	a, #0xa0
	jr	Z, 00132$
	C$sampradv.c$1645$3_0$973	= .
	.globl	C$sampradv.c$1645$3_0$973
;./sampradv.c:1645: g_SamSprite.moveDownAllowed=FALSE;
	ld	hl, #(_g_SamSprite + 7)
	ld	(hl), #0x00
	C$sampradv.c$1646$3_0$973	= .
	.globl	C$sampradv.c$1646$3_0$973
;./sampradv.c:1646: g_SamSprite.location.y--;
	ld	bc, (#(_g_SamSprite + 2) + 0)
	dec	bc
	ld	((_g_SamSprite + 2)), bc
	C$sampradv.c$1647$3_0$973	= .
	.globl	C$sampradv.c$1647$3_0$973
;./sampradv.c:1647: PutSamSprite();
	call	_PutSamSprite
	jr	00130$
00132$:
	C$sampradv.c$1649$2_0$956	= .
	.globl	C$sampradv.c$1649$2_0$956
;./sampradv.c:1649: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$1649$2_0$956	= .
	.globl	C$sampradv.c$1649$2_0$956
	XG$GameSamSpriteMoveDown$0$0	= .
	.globl	XG$GameSamSpriteMoveDown$0$0
	ret
	G$SamAllMoveAllowed$0$0	= .
	.globl	G$SamAllMoveAllowed$0$0
	C$sampradv.c$1652$2_0$975	= .
	.globl	C$sampradv.c$1652$2_0$975
;./sampradv.c:1652: void SamAllMoveAllowed(){
;	---------------------------------
; Function SamAllMoveAllowed
; ---------------------------------
_SamAllMoveAllowed::
	C$sampradv.c$1653$1_0$975	= .
	.globl	C$sampradv.c$1653$1_0$975
;./sampradv.c:1653: g_SamSprite.moveDownAllowed=TRUE;
	ld	hl, #(_g_SamSprite + 7)
	ld	(hl), #0x01
	C$sampradv.c$1654$1_0$975	= .
	.globl	C$sampradv.c$1654$1_0$975
;./sampradv.c:1654: g_SamSprite.moveUpAllowed=TRUE;
	ld	hl, #(_g_SamSprite + 8)
	ld	(hl), #0x01
	C$sampradv.c$1655$1_0$975	= .
	.globl	C$sampradv.c$1655$1_0$975
;./sampradv.c:1655: g_SamSprite.moveLeftAllowed=TRUE;
	ld	hl, #(_g_SamSprite + 9)
	ld	(hl), #0x01
	C$sampradv.c$1656$1_0$975	= .
	.globl	C$sampradv.c$1656$1_0$975
;./sampradv.c:1656: g_SamSprite.moveRightAllowed=TRUE;
	ld	hl, #(_g_SamSprite + 10)
	ld	(hl), #0x01
	C$sampradv.c$1657$1_0$975	= .
	.globl	C$sampradv.c$1657$1_0$975
;./sampradv.c:1657: }
	C$sampradv.c$1657$1_0$975	= .
	.globl	C$sampradv.c$1657$1_0$975
	XG$SamAllMoveAllowed$0$0	= .
	.globl	XG$SamAllMoveAllowed$0$0
	ret
	G$GameLoop$0$0	= .
	.globl	G$GameLoop$0$0
	C$sampradv.c$1659$1_0$976	= .
	.globl	C$sampradv.c$1659$1_0$976
;./sampradv.c:1659: void GameLoop(){
;	---------------------------------
; Function GameLoop
; ---------------------------------
_GameLoop::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	push	af
	C$sampradv.c$1662$1_0$976	= .
	.globl	C$sampradv.c$1662$1_0$976
;./sampradv.c:1662: MusicOn(MUSIC_MAZE); 
	ld	a, #0x01
	call	_MusicOn
00148$:
	C$sampradv.c$1668$3_0$978	= .
	.globl	C$sampradv.c$1668$3_0$978
;./sampradv.c:1668: u8 inputControllerDirection=GetControllerDirection();
	call	_GetControllerDirection
	C$sampradv.c$1672$3_0$978	= .
	.globl	C$sampradv.c$1672$3_0$978
;./sampradv.c:1672: if(inputControllerDirection==CONTROLLER_DIRECTION_NONE){
	ld	-1 (ix), a
	or	a, a
	jr	NZ, 00102$
	C$sampradv.c$1673$4_0$979	= .
	.globl	C$sampradv.c$1673$4_0$979
;./sampradv.c:1673: GameSamSpriteStopped();
	call	_GameSamSpriteStopped
00102$:
	C$sampradv.c$1675$3_0$978	= .
	.globl	C$sampradv.c$1675$3_0$978
;./sampradv.c:1675: if(inputControllerDirection==CONTROLLER_DIRECTION_RIGHT){
	ld	a, -1 (ix)
	sub	a, #0x03
	jr	NZ, 00104$
	C$sampradv.c$1676$4_0$980	= .
	.globl	C$sampradv.c$1676$4_0$980
;./sampradv.c:1676: GameSamSpriteMoveRight();
	call	_GameSamSpriteMoveRight
00104$:
	C$sampradv.c$1678$3_0$978	= .
	.globl	C$sampradv.c$1678$3_0$978
;./sampradv.c:1678: if(inputControllerDirection==CONTROLLER_DIRECTION_UP) /* MOVE UP */
	ld	a, -1 (ix)
	dec	a
	jp	NZ,00123$
	C$sampradv.c$1681$4_0$981	= .
	.globl	C$sampradv.c$1681$4_0$981
;./sampradv.c:1681: if(GameSamSpriteMoveUp()==TRUE){
	call	_GameSamSpriteMoveUp
	dec	a
	jp	NZ,00123$
	C$sampradv.c$1682$6_0$982	= .
	.globl	C$sampradv.c$1682$6_0$982
;./sampradv.c:1682: u8 finishStateScreenStatus=3;
	ld	-2 (ix), #0x03
	C$sampradv.c$1683$5_0$982	= .
	.globl	C$sampradv.c$1683$5_0$982
;./sampradv.c:1683: MazeCompleted();
	call	_MazeCompleted
	C$sampradv.c$1685$6_0$983	= .
	.globl	C$sampradv.c$1685$6_0$983
;./sampradv.c:1685: u16 winImageMovingTimer=0;
	ld	bc, #0x0000
	C$sampradv.c$1736$11_1$989	= .
	.globl	C$sampradv.c$1736$11_1$989
;./sampradv.c:1736: }
00146$:
	C$sampradv.c$1689$7_1$985	= .
	.globl	C$sampradv.c$1689$7_1$985
;./sampradv.c:1689: if(winImageMovingTimer>400)
	ld	e, c
	ld	d, b
	ld	a, #0x90
	cp	a, e
	ld	a, #0x01
	sbc	a, d
	jr	NC, 00111$
	C$sampradv.c$1691$8_1$986	= .
	.globl	C$sampradv.c$1691$8_1$986
;./sampradv.c:1691: winImageMovingTimer=0; /* Reset SAP.PR movement time */
	ld	bc, #0x0000
	C$sampradv.c$1692$8_1$986	= .
	.globl	C$sampradv.c$1692$8_1$986
;./sampradv.c:1692: if(finishStateScreenStatus%2==0)
	bit	0, -2 (ix)
	jr	NZ, 00108$
	C$sampradv.c$1694$9_1$987	= .
	.globl	C$sampradv.c$1694$9_1$987
;./sampradv.c:1694: finishStateScreenStatus=3; 
	ld	-2 (ix), #0x03
	C$sampradv.c$1695$1_0$976	= .
	.globl	C$sampradv.c$1695$1_0$976
;./sampradv.c:1695: for(u8 i=0;i<24;i++)
	ld	l, #0x00
;	spillPairReg hl
;	spillPairReg hl
00138$:
	ld	a, l
	sub	a, #0x18
	jr	NC, 00111$
	C$sampradv.c$1697$11_1$989	= .
	.globl	C$sampradv.c$1697$11_1$989
;./sampradv.c:1697: VDP_WriteVRAM_16K((u8 *)g_SamWin2+i*32,VRAM_LAYOUT_TABLE+i*32,15);
	ld	e, l
	ld	d, #0x00
	ex	de, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ex	de, hl
	ld	iy, #0x1800
	add	iy, de
	ld	a, #<(_g_SamWin2)
	add	a, e
	ld	e, a
	ld	a, #>(_g_SamWin2)
	adc	a, d
	ld	-4 (ix), e
	ld	-3 (ix), a
	push	hl
	push	bc
	ld	de, #0x000f
	push	de
	push	iy
	pop	de
	ld	l, -4 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, -3 (ix)
;	spillPairReg hl
;	spillPairReg hl
	call	_VDP_WriteVRAM_16K
	pop	bc
	pop	hl
	C$sampradv.c$1695$10_1$988	= .
	.globl	C$sampradv.c$1695$10_1$988
;./sampradv.c:1695: for(u8 i=0;i<24;i++)
	inc	l
	jr	00138$
00108$:
	C$sampradv.c$1702$9_1$990	= .
	.globl	C$sampradv.c$1702$9_1$990
;./sampradv.c:1702: finishStateScreenStatus=2;
	ld	-2 (ix), #0x02
	C$sampradv.c$1703$1_0$976	= .
	.globl	C$sampradv.c$1703$1_0$976
;./sampradv.c:1703: for(u8 i=0;i<24;i++)
	ld	-1 (ix), #0x00
00141$:
	ld	a, -1 (ix)
	sub	a, #0x18
	jr	NC, 00111$
	C$sampradv.c$1705$11_1$992	= .
	.globl	C$sampradv.c$1705$11_1$992
;./sampradv.c:1705: VDP_WriteVRAM_16K((u8 *)g_SamWin1+i*32,VRAM_LAYOUT_TABLE+i*32,15);
	ld	l, -1 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	e, l
	ld	a, h
	add	a, #0x18
	ld	d, a
	ld	a, #<(_g_SamWin1)
	add	a, l
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #>(_g_SamWin1)
	adc	a, h
	ld	h, a
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	ld	bc, #0x000f
	push	bc
	call	_VDP_WriteVRAM_16K
	pop	bc
	C$sampradv.c$1703$10_1$991	= .
	.globl	C$sampradv.c$1703$10_1$991
;./sampradv.c:1703: for(u8 i=0;i<24;i++)
	inc	-1 (ix)
	jr	00141$
00111$:
	C$sampradv.c$1710$7_1$985	= .
	.globl	C$sampradv.c$1710$7_1$985
;./sampradv.c:1710: winImageMovingTimer++; 
	inc	bc
	C$sampradv.c$1712$7_1$985	= .
	.globl	C$sampradv.c$1712$7_1$985
;./sampradv.c:1712: if(CheckControllerTriggerButtonPressed()==TRUE)
	push	bc
	call	_CheckControllerTriggerButtonPressed
	pop	bc
	dec	a
	jr	NZ, 00114$
	C$sampradv.c$1714$8_1$993	= .
	.globl	C$sampradv.c$1714$8_1$993
;./sampradv.c:1714: MusicOff();
	call	_MusicOff
	C$sampradv.c$1715$10_1$995	= .
	.globl	C$sampradv.c$1715$10_1$995
;./sampradv.c:1715: for(u8 i=0;i<24;i++)
	ld	c, #0x00
00144$:
	ld	a, c
	sub	a, #0x18
	jr	NC, 00112$
	C$sampradv.c$1717$10_1$995	= .
	.globl	C$sampradv.c$1717$10_1$995
;./sampradv.c:1717: VDP_WriteVRAM_16K((u8 *)g_SamWin1+i*32,VRAM_LAYOUT_TABLE+i*32,15);
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	e, l
	ld	a, h
	add	a, #0x18
	ld	d, a
	push	de
	ld	de, #_g_SamWin1
	add	hl, de
	pop	de
	push	bc
	ld	bc, #0x000f
	push	bc
	call	_VDP_WriteVRAM_16K
	pop	bc
	C$sampradv.c$1715$9_1$994	= .
	.globl	C$sampradv.c$1715$9_1$994
;./sampradv.c:1715: for(u8 i=0;i<24;i++)
	inc	c
	jr	00144$
00112$:
;./sampradv.c:1719: Print_DrawTextAt(14,20,"                ");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x0e
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x14
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_17
	call	_Print_DrawText
;./sampradv.c:1720: Print_DrawTextAt(14,22,"                ");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x0e
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x16
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_17
	call	_Print_DrawText
	C$sampradv.c$1721$8_1$993	= .
	.globl	C$sampradv.c$1721$8_1$993
;./sampradv.c:1721: InitNewMaze(11,20);
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x0b
	call	_InitNewMaze
	C$sampradv.c$1722$8_1$993	= .
	.globl	C$sampradv.c$1722$8_1$993
;./sampradv.c:1722: return;
	jr	00150$
00114$:
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:383: inline u8 Bios_GetKeyboardMatrix(u8 line) { return ((u8(*)(u8))R_SNSMAT)(line); }
	push	bc
	ld	a, #0x07
	call	0x0141
	pop	bc
	C$sampradv.c$1724$9_1$1014	= .
	.globl	C$sampradv.c$1724$9_1$1014
;./sampradv.c:1724: if(Bios_GetKeyboardMatrix(7)==KEYBOARD_KEY_ESC)	
	sub	a, #0xfb
	jp	NZ,00146$
	C$sampradv.c$1726$8_1$996	= .
	.globl	C$sampradv.c$1726$8_1$996
;./sampradv.c:1726: MusicOff();
	call	_MusicOff
	C$sampradv.c$1731$5_1$983	= .
	.globl	C$sampradv.c$1731$5_1$983
;./sampradv.c:1731: if(finishStateScreenStatus==1)
	jr	00130$
	C$sampradv.c$1733$3_0$978	= .
	.globl	C$sampradv.c$1733$3_0$978
;./sampradv.c:1733: break; 
00123$:
	C$sampradv.c$1740$3_0$978	= .
	.globl	C$sampradv.c$1740$3_0$978
;./sampradv.c:1740: if(inputControllerDirection==CONTROLLER_DIRECTION_DOWN) 
	ld	a, -1 (ix)
	sub	a, #0x05
	jr	NZ, 00125$
	C$sampradv.c$1742$4_0$998	= .
	.globl	C$sampradv.c$1742$4_0$998
;./sampradv.c:1742: GameSamSpriteMoveDown();
	call	_GameSamSpriteMoveDown
00125$:
	C$sampradv.c$1744$3_0$978	= .
	.globl	C$sampradv.c$1744$3_0$978
;./sampradv.c:1744: if(inputControllerDirection==CONTROLLER_DIRECTION_LEFT) 
	ld	a, -1 (ix)
	sub	a, #0x07
	jr	NZ, 00127$
	C$sampradv.c$1746$4_0$999	= .
	.globl	C$sampradv.c$1746$4_0$999
;./sampradv.c:1746: GameSamSpriteMoveLeft();
	call	_GameSamSpriteMoveLeft
00127$:
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:383: inline u8 Bios_GetKeyboardMatrix(u8 line) { return ((u8(*)(u8))R_SNSMAT)(line); }
	ld	a, #0x07
	call	0x0141
	C$sampradv.c$1748$5_0$1017	= .
	.globl	C$sampradv.c$1748$5_0$1017
;./sampradv.c:1748: if(Bios_GetKeyboardMatrix(7)==KEYBOARD_KEY_ESC)
	sub	a, #0xfb
	jp	NZ,00148$
	C$sampradv.c$1750$2_0$977	= .
	.globl	C$sampradv.c$1750$2_0$977
;./sampradv.c:1750: break;
00130$:
	C$sampradv.c$1754$1_0$976	= .
	.globl	C$sampradv.c$1754$1_0$976
;./sampradv.c:1754: MusicOff();   
	call	_MusicOff
	C$sampradv.c$1755$1_0$976	= .
	.globl	C$sampradv.c$1755$1_0$976
;./sampradv.c:1755: g_SamSprite.location.y=208; 
	ld	hl, #0x00d0
	ld	((_g_SamSprite + 2)), hl
	C$sampradv.c$1756$1_0$976	= .
	.globl	C$sampradv.c$1756$1_0$976
;./sampradv.c:1756: PutSamSprite();   
	call	_PutSamSprite
	C$sampradv.c$1757$1_0$976	= .
	.globl	C$sampradv.c$1757$1_0$976
;./sampradv.c:1757: ShowMenu();
	call	_ShowMenu
00150$:
	C$sampradv.c$1758$1_0$976	= .
	.globl	C$sampradv.c$1758$1_0$976
;./sampradv.c:1758: }
	ld	sp, ix
	pop	ix
	C$sampradv.c$1758$1_0$976	= .
	.globl	C$sampradv.c$1758$1_0$976
	XG$GameLoop$0$0	= .
	.globl	XG$GameLoop$0$0
	ret
Fsampradv$__str_17$0_0$0 == .
___str_17:
	.ascii "                "
	.db 0x00
	G$SamMenuWalking$0$0	= .
	.globl	G$SamMenuWalking$0$0
	C$sampradv.c$1761$1_0$1019	= .
	.globl	C$sampradv.c$1761$1_0$1019
;./sampradv.c:1761: void SamMenuWalking(){
;	---------------------------------
; Function SamMenuWalking
; ---------------------------------
_SamMenuWalking::
	C$sampradv.c$1762$1_0$1019	= .
	.globl	C$sampradv.c$1762$1_0$1019
;./sampradv.c:1762: if(g_spriteSpeedCounter>=g_spriteSpeed)
	ld	hl, #_g_spriteSpeed
	ld	a, (_g_spriteSpeedCounter+0)
	sub	a, (hl)
	jp	C, 00131$
	C$sampradv.c$1764$2_0$1020	= .
	.globl	C$sampradv.c$1764$2_0$1020
;./sampradv.c:1764: g_spriteSpeedCounter=0; 
	ld	hl, #_g_spriteSpeedCounter
	ld	(hl), #0x00
	C$sampradv.c$1765$2_0$1020	= .
	.globl	C$sampradv.c$1765$2_0$1020
;./sampradv.c:1765: switch (g_SamSprite.active)
	ld	hl, #(_g_SamSprite + 5)
	ld	c, (hl)
	C$sampradv.c$1802$1_0$1019	= .
	.globl	C$sampradv.c$1802$1_0$1019
;./sampradv.c:1802: g_SamSprite.location.y++;
	C$sampradv.c$1765$2_0$1020	= .
	.globl	C$sampradv.c$1765$2_0$1020
;./sampradv.c:1765: switch (g_SamSprite.active)
	ld	a, c
	dec	a
	jp	Z,00113$
	ld	a, c
	sub	a, #0x02
	jp	Z,00114$
	ld	a, c
	sub	a, #0x04
	jp	Z,00115$
	ld	a, c
	sub	a, #0x05
	jp	Z,00116$
	ld	a,c
	cp	a,#0x07
	jr	Z, 00101$
	cp	a,#0x08
	jr	Z, 00104$
	cp	a,#0x0a
	jr	Z, 00107$
	sub	a, #0x0b
	jr	Z, 00110$
	jp	00117$
	C$sampradv.c$1767$3_0$1021	= .
	.globl	C$sampradv.c$1767$3_0$1021
;./sampradv.c:1767: case SAM_SPRITE_LEFT_WALKING_1: 
00101$:
	C$sampradv.c$1768$3_0$1021	= .
	.globl	C$sampradv.c$1768$3_0$1021
;./sampradv.c:1768: g_SamSprite.active=SAM_SPRITE_LEFT_WALKING_2;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x08
	C$sampradv.c$1769$3_0$1021	= .
	.globl	C$sampradv.c$1769$3_0$1021
;./sampradv.c:1769: if(WriteDynamicCharacter(10,g_dynamicCharacterArrayPosition)==TRUE)
	ld	a, (_g_dynamicCharacterArrayPosition+0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x0a
	call	_WriteDynamicCharacter
	dec	a
	jr	NZ, 00103$
	C$sampradv.c$1771$4_0$1022	= .
	.globl	C$sampradv.c$1771$4_0$1022
;./sampradv.c:1771: g_dynamicCharacterArrayPosition++;
	ld	hl, #_g_dynamicCharacterArrayPosition
	inc	(hl)
00103$:
	C$sampradv.c$1773$3_0$1021	= .
	.globl	C$sampradv.c$1773$3_0$1021
;./sampradv.c:1773: g_SamSprite.location.x--;
	ld	bc, (#_g_SamSprite + 0)
	dec	bc
	ld	(_g_SamSprite), bc
	C$sampradv.c$1774$3_0$1021	= .
	.globl	C$sampradv.c$1774$3_0$1021
;./sampradv.c:1774: break;
	jp	00117$
	C$sampradv.c$1775$3_0$1021	= .
	.globl	C$sampradv.c$1775$3_0$1021
;./sampradv.c:1775: case SAM_SPRITE_LEFT_WALKING_2:
00104$:
	C$sampradv.c$1776$3_0$1021	= .
	.globl	C$sampradv.c$1776$3_0$1021
;./sampradv.c:1776: g_SamSprite.active=SAM_SPRITE_LEFT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x07
	C$sampradv.c$1777$3_0$1021	= .
	.globl	C$sampradv.c$1777$3_0$1021
;./sampradv.c:1777: if(WriteDynamicCharacter(10,g_dynamicCharacterArrayPosition)==TRUE)
	ld	a, (_g_dynamicCharacterArrayPosition+0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x0a
	call	_WriteDynamicCharacter
	dec	a
	jr	NZ, 00106$
	C$sampradv.c$1779$4_0$1023	= .
	.globl	C$sampradv.c$1779$4_0$1023
;./sampradv.c:1779: g_dynamicCharacterArrayPosition++;
	ld	hl, #_g_dynamicCharacterArrayPosition
	inc	(hl)
00106$:
	C$sampradv.c$1781$3_0$1021	= .
	.globl	C$sampradv.c$1781$3_0$1021
;./sampradv.c:1781: g_SamSprite.location.x--;
	ld	bc, (#_g_SamSprite + 0)
	dec	bc
	ld	(_g_SamSprite), bc
	C$sampradv.c$1782$3_0$1021	= .
	.globl	C$sampradv.c$1782$3_0$1021
;./sampradv.c:1782: break;
	jp	00117$
	C$sampradv.c$1783$3_0$1021	= .
	.globl	C$sampradv.c$1783$3_0$1021
;./sampradv.c:1783: case SAM_SPRITE_RIGHT_WALKING_1:
00107$:
	C$sampradv.c$1784$3_0$1021	= .
	.globl	C$sampradv.c$1784$3_0$1021
;./sampradv.c:1784: g_SamSprite.active=SAM_SPRITE_RIGHT_WALKING_2;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x0b
	C$sampradv.c$1785$3_0$1021	= .
	.globl	C$sampradv.c$1785$3_0$1021
;./sampradv.c:1785: if(WriteDynamicCharacter(0,g_dynamicCharacterArrayPosition)==TRUE)
	ld	a, (_g_dynamicCharacterArrayPosition+0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	xor	a, a
	call	_WriteDynamicCharacter
	dec	a
	jr	NZ, 00109$
	C$sampradv.c$1787$4_0$1024	= .
	.globl	C$sampradv.c$1787$4_0$1024
;./sampradv.c:1787: g_dynamicCharacterArrayPosition++;
	ld	hl, #_g_dynamicCharacterArrayPosition
	inc	(hl)
00109$:
	C$sampradv.c$1789$3_0$1021	= .
	.globl	C$sampradv.c$1789$3_0$1021
;./sampradv.c:1789: g_SamSprite.location.x++;
	ld	bc, (#_g_SamSprite + 0)
	inc	bc
	ld	(_g_SamSprite), bc
	C$sampradv.c$1790$3_0$1021	= .
	.globl	C$sampradv.c$1790$3_0$1021
;./sampradv.c:1790: break;
	jr	00117$
	C$sampradv.c$1791$3_0$1021	= .
	.globl	C$sampradv.c$1791$3_0$1021
;./sampradv.c:1791: case SAM_SPRITE_RIGHT_WALKING_2:
00110$:
	C$sampradv.c$1792$3_0$1021	= .
	.globl	C$sampradv.c$1792$3_0$1021
;./sampradv.c:1792: g_SamSprite.active=SAM_SPRITE_RIGHT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x0a
	C$sampradv.c$1793$3_0$1021	= .
	.globl	C$sampradv.c$1793$3_0$1021
;./sampradv.c:1793: if(WriteDynamicCharacter(0,g_dynamicCharacterArrayPosition)==TRUE)
	ld	a, (_g_dynamicCharacterArrayPosition+0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	xor	a, a
	call	_WriteDynamicCharacter
	dec	a
	jr	NZ, 00112$
	C$sampradv.c$1795$4_0$1025	= .
	.globl	C$sampradv.c$1795$4_0$1025
;./sampradv.c:1795: g_dynamicCharacterArrayPosition++;
	ld	hl, #_g_dynamicCharacterArrayPosition
	inc	(hl)
00112$:
	C$sampradv.c$1797$3_0$1021	= .
	.globl	C$sampradv.c$1797$3_0$1021
;./sampradv.c:1797: g_SamSprite.location.x++;
	ld	bc, (#_g_SamSprite + 0)
	inc	bc
	ld	(_g_SamSprite), bc
	C$sampradv.c$1798$3_0$1021	= .
	.globl	C$sampradv.c$1798$3_0$1021
;./sampradv.c:1798: break;
	jr	00117$
	C$sampradv.c$1799$3_0$1021	= .
	.globl	C$sampradv.c$1799$3_0$1021
;./sampradv.c:1799: case SAM_SPRITE_FRONT_WALKING_1:
00113$:
	C$sampradv.c$1800$3_0$1021	= .
	.globl	C$sampradv.c$1800$3_0$1021
;./sampradv.c:1800: g_dynamicCharacterArrayPosition=0;
	ld	hl, #_g_dynamicCharacterArrayPosition
	ld	(hl), #0x00
	C$sampradv.c$1801$3_0$1021	= .
	.globl	C$sampradv.c$1801$3_0$1021
;./sampradv.c:1801: g_SamSprite.active=SAM_SPRITE_FRONT_WALKING_2;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x02
	C$sampradv.c$1802$3_0$1021	= .
	.globl	C$sampradv.c$1802$3_0$1021
;./sampradv.c:1802: g_SamSprite.location.y++;
	ld	bc, (#(_g_SamSprite + 2) + 0)
	inc	bc
	ld	((_g_SamSprite + 2)), bc
	C$sampradv.c$1803$3_0$1021	= .
	.globl	C$sampradv.c$1803$3_0$1021
;./sampradv.c:1803: break;
	jr	00117$
	C$sampradv.c$1804$3_0$1021	= .
	.globl	C$sampradv.c$1804$3_0$1021
;./sampradv.c:1804: case SAM_SPRITE_FRONT_WALKING_2:
00114$:
	C$sampradv.c$1805$3_0$1021	= .
	.globl	C$sampradv.c$1805$3_0$1021
;./sampradv.c:1805: g_SamSprite.active=SAM_SPRITE_FRONT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x01
	C$sampradv.c$1806$3_0$1021	= .
	.globl	C$sampradv.c$1806$3_0$1021
;./sampradv.c:1806: g_SamSprite.location.y++;
	ld	bc, (#(_g_SamSprite + 2) + 0)
	inc	bc
	ld	((_g_SamSprite + 2)), bc
	C$sampradv.c$1807$3_0$1021	= .
	.globl	C$sampradv.c$1807$3_0$1021
;./sampradv.c:1807: break;
	jr	00117$
	C$sampradv.c$1808$3_0$1021	= .
	.globl	C$sampradv.c$1808$3_0$1021
;./sampradv.c:1808: case SAM_SPRITE_REAR_WALKING_1:
00115$:
	C$sampradv.c$1809$3_0$1021	= .
	.globl	C$sampradv.c$1809$3_0$1021
;./sampradv.c:1809: g_dynamicCharacterArrayPosition=0;
	ld	hl, #_g_dynamicCharacterArrayPosition
	ld	(hl), #0x00
	C$sampradv.c$1810$3_0$1021	= .
	.globl	C$sampradv.c$1810$3_0$1021
;./sampradv.c:1810: g_SamSprite.active=SAM_SPRITE_REAR_WALKING_2;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x05
	C$sampradv.c$1811$3_0$1021	= .
	.globl	C$sampradv.c$1811$3_0$1021
;./sampradv.c:1811: g_SamSprite.location.y--;
	ld	bc, (#(_g_SamSprite + 2) + 0)
	dec	bc
	ld	((_g_SamSprite + 2)), bc
	C$sampradv.c$1812$3_0$1021	= .
	.globl	C$sampradv.c$1812$3_0$1021
;./sampradv.c:1812: break;
	jr	00117$
	C$sampradv.c$1813$3_0$1021	= .
	.globl	C$sampradv.c$1813$3_0$1021
;./sampradv.c:1813: case SAM_SPRITE_REAR_WALKING_2:
00116$:
	C$sampradv.c$1814$3_0$1021	= .
	.globl	C$sampradv.c$1814$3_0$1021
;./sampradv.c:1814: g_SamSprite.active=SAM_SPRITE_REAR_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x04
	C$sampradv.c$1815$3_0$1021	= .
	.globl	C$sampradv.c$1815$3_0$1021
;./sampradv.c:1815: g_SamSprite.location.y--;
	ld	bc, (#(_g_SamSprite + 2) + 0)
	dec	bc
	ld	((_g_SamSprite + 2)), bc
	C$sampradv.c$1817$2_0$1020	= .
	.globl	C$sampradv.c$1817$2_0$1020
;./sampradv.c:1817: }
00117$:
	C$sampradv.c$1818$2_0$1020	= .
	.globl	C$sampradv.c$1818$2_0$1020
;./sampradv.c:1818: if(g_SamSprite.location.x<=12 && g_SamSprite.location.y==165){
	ld	hl, (#_g_SamSprite + 0)
	ld	a, #0x0c
	cp	a, l
	ld	a, #0x00
	sbc	a, h
	jr	C, 00119$
	ld	hl, (#(_g_SamSprite + 2) + 0)
	ld	a, l
	sub	a, #0xa5
	or	a, h
	jr	NZ, 00119$
	C$sampradv.c$1819$3_0$1026	= .
	.globl	C$sampradv.c$1819$3_0$1026
;./sampradv.c:1819: g_SamSprite.location.x=12;
	ld	hl, #0x000c
	ld	(_g_SamSprite), hl
	C$sampradv.c$1820$3_0$1026	= .
	.globl	C$sampradv.c$1820$3_0$1026
;./sampradv.c:1820: g_SamSprite.active=SAM_SPRITE_REAR_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x04
	C$sampradv.c$1821$3_0$1026	= .
	.globl	C$sampradv.c$1821$3_0$1026
;./sampradv.c:1821: g_SamSprite.location.y--;
	ld	bc, (#(_g_SamSprite + 2) + 0)
	dec	bc
	ld	((_g_SamSprite + 2)), bc
00119$:
	C$sampradv.c$1823$2_0$1020	= .
	.globl	C$sampradv.c$1823$2_0$1020
;./sampradv.c:1823: if(g_SamSprite.location.x==12 && g_SamSprite.location.y<=68){
	ld	hl, (#_g_SamSprite + 0)
	ld	a, l
	sub	a, #0x0c
	or	a, h
	jr	NZ, 00122$
	ld	hl, (#(_g_SamSprite + 2) + 0)
	ld	a, #0x44
	cp	a, l
	ld	a, #0x00
	sbc	a, h
	jr	C, 00122$
	C$sampradv.c$1824$3_0$1027	= .
	.globl	C$sampradv.c$1824$3_0$1027
;./sampradv.c:1824: g_SamSprite.location.y=68;
	ld	hl, #0x0044
	ld	((_g_SamSprite + 2)), hl
	C$sampradv.c$1825$3_0$1027	= .
	.globl	C$sampradv.c$1825$3_0$1027
;./sampradv.c:1825: g_SamSprite.active=SAM_SPRITE_RIGHT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x0a
	C$sampradv.c$1826$3_0$1027	= .
	.globl	C$sampradv.c$1826$3_0$1027
;./sampradv.c:1826: g_SamSprite.location.x++;
	ld	bc, (#_g_SamSprite + 0)
	inc	bc
	ld	(_g_SamSprite), bc
00122$:
	C$sampradv.c$1828$2_0$1020	= .
	.globl	C$sampradv.c$1828$2_0$1020
;./sampradv.c:1828: if(g_SamSprite.location.y==68 && g_SamSprite.location.x>=230){
	ld	hl, (#(_g_SamSprite + 2) + 0)
	ld	a, l
	sub	a, #0x44
	or	a, h
	jr	NZ, 00125$
	ld	hl, (#_g_SamSprite + 0)
	ld	de, #0x00e6
	cp	a, a
	sbc	hl, de
	jr	C, 00125$
	C$sampradv.c$1829$3_0$1028	= .
	.globl	C$sampradv.c$1829$3_0$1028
;./sampradv.c:1829: g_SamSprite.location.x=230;
	ld	hl, #0x00e6
	ld	(_g_SamSprite), hl
	C$sampradv.c$1830$3_0$1028	= .
	.globl	C$sampradv.c$1830$3_0$1028
;./sampradv.c:1830: g_SamSprite.active=SAM_SPRITE_FRONT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x01
	C$sampradv.c$1831$3_0$1028	= .
	.globl	C$sampradv.c$1831$3_0$1028
;./sampradv.c:1831: g_SamSprite.location.y++;
	ld	bc, (#(_g_SamSprite + 2) + 0)
	inc	bc
	ld	((_g_SamSprite + 2)), bc
00125$:
	C$sampradv.c$1833$2_0$1020	= .
	.globl	C$sampradv.c$1833$2_0$1020
;./sampradv.c:1833: if(g_SamSprite.location.x==230 && g_SamSprite.location.y>=165){
	ld	hl, (#_g_SamSprite + 0)
	ld	a, l
	sub	a, #0xe6
	or	a, h
	jr	NZ, 00128$
	ld	hl, (#(_g_SamSprite + 2) + 0)
	ld	de, #0x00a5
	cp	a, a
	sbc	hl, de
	jr	C, 00128$
	C$sampradv.c$1834$3_0$1029	= .
	.globl	C$sampradv.c$1834$3_0$1029
;./sampradv.c:1834: g_SamSprite.location.y=165;
	ld	hl, #0x00a5
	ld	((_g_SamSprite + 2)), hl
	C$sampradv.c$1835$3_0$1029	= .
	.globl	C$sampradv.c$1835$3_0$1029
;./sampradv.c:1835: g_SamSprite.active=SAM_SPRITE_LEFT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x07
	C$sampradv.c$1836$3_0$1029	= .
	.globl	C$sampradv.c$1836$3_0$1029
;./sampradv.c:1836: g_SamSprite.location.x--;
	ld	bc, (#_g_SamSprite + 0)
	dec	bc
	ld	(_g_SamSprite), bc
00128$:
	C$sampradv.c$1838$2_0$1020	= .
	.globl	C$sampradv.c$1838$2_0$1020
;./sampradv.c:1838: PutSamSprite();
	call	_PutSamSprite
00131$:
	C$sampradv.c$1840$1_0$1019	= .
	.globl	C$sampradv.c$1840$1_0$1019
;./sampradv.c:1840: g_spriteSpeedCounter++; 
	ld	hl, #_g_spriteSpeedCounter
	inc	(hl)
	C$sampradv.c$1841$1_0$1019	= .
	.globl	C$sampradv.c$1841$1_0$1019
;./sampradv.c:1841: }
	C$sampradv.c$1841$1_0$1019	= .
	.globl	C$sampradv.c$1841$1_0$1019
	XG$SamMenuWalking$0$0	= .
	.globl	XG$SamMenuWalking$0$0
	ret
	G$SamEyesClosing$0$0	= .
	.globl	G$SamEyesClosing$0$0
	C$sampradv.c$1843$1_0$1030	= .
	.globl	C$sampradv.c$1843$1_0$1030
;./sampradv.c:1843: void SamEyesClosing(){
;	---------------------------------
; Function SamEyesClosing
; ---------------------------------
_SamEyesClosing::
	C$sampradv.c$1845$1_0$1030	= .
	.globl	C$sampradv.c$1845$1_0$1030
;./sampradv.c:1845: if(g_samEyeClosingTime==10000) 
	ld	hl, (_g_samEyeClosingTime)
	ld	a, l
	sub	a, #0x10
	jr	NZ, 00102$
	ld	a, h
	sub	a, #0x27
	jr	NZ, 00102$
	C$sampradv.c$1847$2_0$1031	= .
	.globl	C$sampradv.c$1847$2_0$1031
;./sampradv.c:1847: PrintTileAt(4,2,SAM_EYE_TILE);
	ld	a, #0xf0
	push	af
	inc	sp
	ld	l, #0x02
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x04
	call	_PrintTileAt
	C$sampradv.c$1848$2_0$1031	= .
	.globl	C$sampradv.c$1848$2_0$1031
;./sampradv.c:1848: PrintTileAt(2,2,SAM_EYE_TILE);
	ld	a, #0xf0
	push	af
	inc	sp
;	spillPairReg hl
;	spillPairReg hl
	ld	a,#0x02
	ld	l,a
	call	_PrintTileAt
00102$:
	C$sampradv.c$1852$1_0$1030	= .
	.globl	C$sampradv.c$1852$1_0$1030
;./sampradv.c:1852: if(g_samEyeClosingTime==10200)
	ld	hl, (_g_samEyeClosingTime)
	ld	a, l
	sub	a, #0xd8
	jr	NZ, 00104$
	ld	a, h
	sub	a, #0x27
	jr	NZ, 00104$
	C$sampradv.c$1854$2_0$1032	= .
	.globl	C$sampradv.c$1854$2_0$1032
;./sampradv.c:1854: g_samEyeClosingTime=0;
	ld	hl, #0x0000
	ld	(_g_samEyeClosingTime), hl
	C$sampradv.c$1855$2_0$1032	= .
	.globl	C$sampradv.c$1855$2_0$1032
;./sampradv.c:1855: PrintTileAt(4,2,WHITE_BLOCK_TILE);
	ld	a, #0xe0
	push	af
	inc	sp
	ld	l, #0x02
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x04
	call	_PrintTileAt
	C$sampradv.c$1856$2_0$1032	= .
	.globl	C$sampradv.c$1856$2_0$1032
;./sampradv.c:1856: PrintTileAt(2,2,WHITE_BLOCK_TILE);
	ld	a, #0xe0
	push	af
	inc	sp
;	spillPairReg hl
;	spillPairReg hl
	ld	a,#0x02
	ld	l,a
	call	_PrintTileAt
00104$:
	C$sampradv.c$1858$1_0$1030	= .
	.globl	C$sampradv.c$1858$1_0$1030
;./sampradv.c:1858: g_samEyeClosingTime++; 
	ld	hl, (_g_samEyeClosingTime)
	inc	hl
	ld	(_g_samEyeClosingTime), hl
	C$sampradv.c$1859$1_0$1030	= .
	.globl	C$sampradv.c$1859$1_0$1030
;./sampradv.c:1859: }
	C$sampradv.c$1859$1_0$1030	= .
	.globl	C$sampradv.c$1859$1_0$1030
	XG$SamEyesClosing$0$0	= .
	.globl	XG$SamEyesClosing$0$0
	ret
	G$ShowMenu$0$0	= .
	.globl	G$ShowMenu$0$0
	C$sampradv.c$1861$1_0$1033	= .
	.globl	C$sampradv.c$1861$1_0$1033
;./sampradv.c:1861: void ShowMenu(){
;	---------------------------------
; Function ShowMenu
; ---------------------------------
_ShowMenu::
	C$sampradv.c$1863$1_0$1033	= .
	.globl	C$sampradv.c$1863$1_0$1033
;./sampradv.c:1863: g_Maze.challengeType=Math_GetRandomRange8(1,3);
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	call	_Math_GetRandom8
	and	a, #0x01
	inc	a
	C$sampradv.c$1863$3_0$1054	= .
	.globl	C$sampradv.c$1863$3_0$1054
;./sampradv.c:1863: g_Maze.challengeType=Math_GetRandomRange8(1,3);
	ld	(#(_g_Maze + 1467)),a
	C$sampradv.c$1865$1_0$1033	= .
	.globl	C$sampradv.c$1865$1_0$1033
;./sampradv.c:1865: VDP_WriteVRAM_16K(g_MenuScreen,VRAM_LAYOUT_TABLE,768);
	ld	hl, #0x0300
	push	hl
	ld	de, #0x1800
	ld	hl, #_g_MenuScreen
	call	_VDP_WriteVRAM_16K
;./sampradv.c:1867: Print_DrawTextAt(5,14,"   NORMAL    X-LARGE");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x05
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x0e
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_18
	call	_Print_DrawText
;./sampradv.c:1868: Print_DrawTextAt(5,17,"   LARGE     BIGGEST");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x05
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x11
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_19
	call	_Print_DrawText
	C$sampradv.c$1869$1_0$1033	= .
	.globl	C$sampradv.c$1869$1_0$1033
;./sampradv.c:1869: PrintTileAt(6,14,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	C$sampradv.c$1871$1_0$1033	= .
	.globl	C$sampradv.c$1871$1_0$1033
;./sampradv.c:1871: g_Maze.type=MAZE_TYPE_NORMAL;
	ld	hl, #(_g_Maze + 1460)
	ld	(hl), #0x01
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:74: inline u8 Bios_GetMSXVersion() { return g_MSXVER; }
	ld	a, (_g_MSXVER+0)
	C$sampradv.c$1874$3_0$1069	= .
	.globl	C$sampradv.c$1874$3_0$1069
;./sampradv.c:1874: if(Bios_GetMSXVersion()>0){
	or	a, a
	jr	Z, 00102$
	C$sampradv.c$1875$2_0$1034	= .
	.globl	C$sampradv.c$1875$2_0$1034
;./sampradv.c:1875: g_spriteSpeed=250;
	ld	hl, #_g_spriteSpeed
	ld	(hl), #0xfa
00102$:
	C$sampradv.c$1878$1_0$1033	= .
	.globl	C$sampradv.c$1878$1_0$1033
;./sampradv.c:1878: g_SamSprite.active=SAM_SPRITE_LEFT_WALKING_1;
	ld	hl, #(_g_SamSprite + 5)
	ld	(hl), #0x07
	C$sampradv.c$1879$1_0$1033	= .
	.globl	C$sampradv.c$1879$1_0$1033
;./sampradv.c:1879: g_SamSprite.old=SAM_SPRITE_LEFT_WALKING_1;
	ld	hl, #(_g_SamSprite + 6)
	ld	(hl), #0x07
	C$sampradv.c$1880$1_0$1033	= .
	.globl	C$sampradv.c$1880$1_0$1033
;./sampradv.c:1880: g_SamSprite.location.x=230;
	ld	hl, #0x00e6
	ld	(_g_SamSprite), hl
	C$sampradv.c$1881$1_0$1033	= .
	.globl	C$sampradv.c$1881$1_0$1033
;./sampradv.c:1881: g_SamSprite.location.y=165;
	ld	l, #0xa5
	ld	((_g_SamSprite + 2)), hl
	C$sampradv.c$1882$1_0$1033	= .
	.globl	C$sampradv.c$1882$1_0$1033
;./sampradv.c:1882: PutSamSprite();
	call	_PutSamSprite
	C$sampradv.c$1889$1_0$1033	= .
	.globl	C$sampradv.c$1889$1_0$1033
;./sampradv.c:1889: MusicOn(MUSIC_MENU);
	xor	a, a
	call	_MusicOn
	C$sampradv.c$1891$1_0$1033	= .
	.globl	C$sampradv.c$1891$1_0$1033
;./sampradv.c:1891: g_SeedValue=0;
	ld	hl, #_g_SeedValue
	ld	(hl), #0x00
	C$sampradv.c$1892$1_0$1033	= .
	.globl	C$sampradv.c$1892$1_0$1033
;./sampradv.c:1892: g_dynamicCharacterArrayPosition=0;
	ld	hl, #_g_dynamicCharacterArrayPosition
	ld	(hl), #0x00
00134$:
	C$sampradv.c$1895$3_0$1036	= .
	.globl	C$sampradv.c$1895$3_0$1036
;./sampradv.c:1895: g_SeedValue++;
	ld	iy, #_g_SeedValue
	inc	0 (iy)
	C$sampradv.c$1896$3_0$1036	= .
	.globl	C$sampradv.c$1896$3_0$1036
;./sampradv.c:1896: if(g_SeedValue==0xFF){
	ld	a, (_g_SeedValue+0)
	inc	a
	jr	NZ, 00104$
	C$sampradv.c$1897$4_0$1037	= .
	.globl	C$sampradv.c$1897$4_0$1037
;./sampradv.c:1897: g_SeedValue=0;
	ld	0 (iy), #0x00
00104$:
	C$sampradv.c$1900$3_0$1036	= .
	.globl	C$sampradv.c$1900$3_0$1036
;./sampradv.c:1900: SamEyesClosing();
	call	_SamEyesClosing
	C$sampradv.c$1902$3_0$1036	= .
	.globl	C$sampradv.c$1902$3_0$1036
;./sampradv.c:1902: SamMenuWalking();
	call	_SamMenuWalking
	C$sampradv.c$1906$3_1$1038	= .
	.globl	C$sampradv.c$1906$3_1$1038
;./sampradv.c:1906: u8 inputControllerDirection=GetControllerDirection();
	call	_GetControllerDirection
	C$sampradv.c$1907$3_1$1038	= .
	.globl	C$sampradv.c$1907$3_1$1038
;./sampradv.c:1907: if(inputControllerDirection!=0) 
	C$sampradv.c$1909$4_1$1039	= .
	.globl	C$sampradv.c$1909$4_1$1039
;./sampradv.c:1909: ChangeSelectedMenuItem(inputControllerDirection);
	or	a,a
	jr	Z, 00106$
	call	_ChangeSelectedMenuItem
00106$:
	C$sampradv.c$1913$3_1$1038	= .
	.globl	C$sampradv.c$1913$3_1$1038
;./sampradv.c:1913: if(CheckControllerTriggerButtonPressed()){
	call	_CheckControllerTriggerButtonPressed
	or	a, a
	jr	Z, 00134$
	C$sampradv.c$1914$4_1$1040	= .
	.globl	C$sampradv.c$1914$4_1$1040
;./sampradv.c:1914: PlayCoinSound();
	call	_PlayCoinSound
	C$sampradv.c$1919$1_0$1033	= .
	.globl	C$sampradv.c$1919$1_0$1033
;./sampradv.c:1919: for(u16 i=0;i<1000;i++){
	ld	bc, #0x0000
00137$:
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0xe8
	ld	a, d
	sbc	a, #0x03
	jr	NC, 00110$
	inc	bc
	jr	00137$
00110$:
	C$sampradv.c$1923$1_0$1033	= .
	.globl	C$sampradv.c$1923$1_0$1033
;./sampradv.c:1923: g_Maze.classicMode=TRUE;
	ld	hl, #(_g_Maze + 1465)
	ld	(hl), #0x01
;./sampradv.c:1924: Print_DrawTextAt(5,14,"   CLASSIC MODE     ");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x05
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x0e
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_20
	call	_Print_DrawText
;./sampradv.c:1925: Print_DrawTextAt(5,17,"   COIN BATTLE MODE ");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x05
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x11
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_21
	call	_Print_DrawText
	C$sampradv.c$1926$1_0$1033	= .
	.globl	C$sampradv.c$1926$1_0$1033
;./sampradv.c:1926: PrintTileAt(6,14,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	C$sampradv.c$1927$1_0$1033	= .
	.globl	C$sampradv.c$1927$1_0$1033
;./sampradv.c:1927: for(u16 i=0;i<10000;i++){
	ld	bc, #0x0000
00140$:
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0x10
	ld	a, d
	sbc	a, #0x27
	jr	NC, 00142$
	inc	bc
	jr	00140$
00142$:
	C$sampradv.c$1933$3_0$1046	= .
	.globl	C$sampradv.c$1933$3_0$1046
;./sampradv.c:1933: SamEyesClosing();
	call	_SamEyesClosing
	C$sampradv.c$1934$3_0$1046	= .
	.globl	C$sampradv.c$1934$3_0$1046
;./sampradv.c:1934: SamMenuWalking();
	call	_SamMenuWalking
	C$sampradv.c$1937$3_1$1047	= .
	.globl	C$sampradv.c$1937$3_1$1047
;./sampradv.c:1937: u8 inputControllerDirection=GetControllerDirection();
	call	_GetControllerDirection
	C$sampradv.c$1938$3_1$1047	= .
	.globl	C$sampradv.c$1938$3_1$1047
;./sampradv.c:1938: if(inputControllerDirection==CONTROLLER_DIRECTION_DOWN) 
	cp	a, #0x05
	jr	NZ, 00117$
	C$sampradv.c$1940$4_1$1048	= .
	.globl	C$sampradv.c$1940$4_1$1048
;./sampradv.c:1940: if(g_Maze.classicMode==TRUE){
	ld	a, (#(_g_Maze + 1465) + 0)
	dec	a
	jr	NZ, 00118$
	C$sampradv.c$1941$5_1$1049	= .
	.globl	C$sampradv.c$1941$5_1$1049
;./sampradv.c:1941: g_Maze.classicMode=FALSE;
	ld	hl, #(_g_Maze + 1465)
	ld	(hl), #0x00
	C$sampradv.c$1942$5_1$1049	= .
	.globl	C$sampradv.c$1942$5_1$1049
;./sampradv.c:1942: PrintTileAt(6,14,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	C$sampradv.c$1943$5_1$1049	= .
	.globl	C$sampradv.c$1943$5_1$1049
;./sampradv.c:1943: PrintTileAt(6,17,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	jr	00118$
00117$:
	C$sampradv.c$1947$4_1$1050	= .
	.globl	C$sampradv.c$1947$4_1$1050
;./sampradv.c:1947: if(inputControllerDirection==CONTROLLER_DIRECTION_UP){
	dec	a
	jr	NZ, 00118$
	C$sampradv.c$1948$5_1$1051	= .
	.globl	C$sampradv.c$1948$5_1$1051
;./sampradv.c:1948: g_Maze.classicMode=TRUE;
	ld	hl, #(_g_Maze + 1465)
	ld	(hl), #0x01
	C$sampradv.c$1949$5_1$1051	= .
	.globl	C$sampradv.c$1949$5_1$1051
;./sampradv.c:1949: PrintTileAt(6,14,COIN_TILE);
	ld	a, #0xf9
	push	af
	inc	sp
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
	C$sampradv.c$1950$5_1$1051	= .
	.globl	C$sampradv.c$1950$5_1$1051
;./sampradv.c:1950: PrintTileAt(6,17,PATH_TILE);
	ld	a, #0xa0
	push	af
	inc	sp
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x06
	call	_PrintTileAt
00118$:
	C$sampradv.c$1955$3_1$1047	= .
	.globl	C$sampradv.c$1955$3_1$1047
;./sampradv.c:1955: if(CheckControllerTriggerButtonPressed()){
	call	_CheckControllerTriggerButtonPressed
	or	a, a
	jr	Z, 00142$
	C$sampradv.c$1956$4_1$1052	= .
	.globl	C$sampradv.c$1956$4_1$1052
;./sampradv.c:1956: PlayCoinSound();
	call	_PlayCoinSound
	C$sampradv.c$1963$1_0$1033	= .
	.globl	C$sampradv.c$1963$1_0$1033
;./sampradv.c:1963: g_SamSprite.location.y=208; // Hide sprite
	ld	hl, #0x00d0
	ld	((_g_SamSprite + 2)), hl
	C$sampradv.c$1964$1_0$1033	= .
	.globl	C$sampradv.c$1964$1_0$1033
;./sampradv.c:1964: PutSamSprite();   
	call	_PutSamSprite
;./sampradv.c:1965: Print_DrawTextAt(5,14," JUST A MOMENT ...  ");
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:226: g_PrintData.CursorX = x;
	ld	hl, #(_g_PrintData + 5)
	ld	(hl), #0x05
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:227: g_PrintData.CursorY = y;
	ld	hl, #(_g_PrintData + 6)
	ld	(hl), #0x0e
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/print.h:486: Print_DrawText(str);
	ld	hl, #___str_22
	call	_Print_DrawText
	C$sampradv.c$1966$1_0$1033	= .
	.globl	C$sampradv.c$1966$1_0$1033
;./sampradv.c:1966: MusicOff();
	call	_MusicOff
	C$sampradv.c$1971$1_0$1033	= .
	.globl	C$sampradv.c$1971$1_0$1033
;./sampradv.c:1971: InitNewMaze(5,17); /* Start game level */
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x05
	C$sampradv.c$1974$1_0$1033	= .
	.globl	C$sampradv.c$1974$1_0$1033
;./sampradv.c:1974: }
	C$sampradv.c$1974$1_0$1033	= .
	.globl	C$sampradv.c$1974$1_0$1033
	XG$ShowMenu$0$0	= .
	.globl	XG$ShowMenu$0$0
	jp	_InitNewMaze
Fsampradv$__str_18$0_0$0 == .
___str_18:
	.ascii "   NORMAL    X-LARGE"
	.db 0x00
Fsampradv$__str_19$0_0$0 == .
___str_19:
	.ascii "   LARGE     BIGGEST"
	.db 0x00
Fsampradv$__str_20$0_0$0 == .
___str_20:
	.ascii "   CLASSIC MODE     "
	.db 0x00
Fsampradv$__str_21$0_0$0 == .
___str_21:
	.ascii "   COIN BATTLE MODE "
	.db 0x00
Fsampradv$__str_22$0_0$0 == .
___str_22:
	.ascii " JUST A MOMENT ...  "
	.db 0x00
	G$CheckControllerTriggerButtonPressed$0$0	= .
	.globl	G$CheckControllerTriggerButtonPressed$0$0
	C$sampradv.c$1977$1_0$1089	= .
	.globl	C$sampradv.c$1977$1_0$1089
;./sampradv.c:1977: bool CheckControllerTriggerButtonPressed(){
;	---------------------------------
; Function CheckControllerTriggerButtonPressed
; ---------------------------------
_CheckControllerTriggerButtonPressed::
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:371: inline bool Bios_GetJoystickTrigger(u8 trigger) { return ((u8(*)(u8))R_GTTRIG)(trigger); }
	xor	a, a
	call	0x00d8
	C$sampradv.c$1978$3_0$1092	= .
	.globl	C$sampradv.c$1978$3_0$1092
;./sampradv.c:1978: if(Bios_GetJoystickTrigger(0)||Bios_GetJoystickTrigger(1)||Bios_GetJoystickTrigger(2)){
	or	a, a
	jr	NZ, 00101$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:371: inline bool Bios_GetJoystickTrigger(u8 trigger) { return ((u8(*)(u8))R_GTTRIG)(trigger); }
	ld	a, #0x01
	call	0x00d8
	C$sampradv.c$1978$3_0$1095	= .
	.globl	C$sampradv.c$1978$3_0$1095
;./sampradv.c:1978: if(Bios_GetJoystickTrigger(0)||Bios_GetJoystickTrigger(1)||Bios_GetJoystickTrigger(2)){
	or	a, a
	jr	NZ, 00101$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:371: inline bool Bios_GetJoystickTrigger(u8 trigger) { return ((u8(*)(u8))R_GTTRIG)(trigger); }
	ld	a, #0x02
	call	0x00d8
	C$sampradv.c$1978$3_0$1098	= .
	.globl	C$sampradv.c$1978$3_0$1098
;./sampradv.c:1978: if(Bios_GetJoystickTrigger(0)||Bios_GetJoystickTrigger(1)||Bios_GetJoystickTrigger(2)){
	or	a, a
	jr	Z, 00102$
00101$:
	C$sampradv.c$1979$2_0$1090	= .
	.globl	C$sampradv.c$1979$2_0$1090
;./sampradv.c:1979: return TRUE;
	ld	a, #0x01
	ret
00102$:
	C$sampradv.c$1981$1_0$1089	= .
	.globl	C$sampradv.c$1981$1_0$1089
;./sampradv.c:1981: return FALSE;
	xor	a, a
	C$sampradv.c$1982$1_0$1089	= .
	.globl	C$sampradv.c$1982$1_0$1089
;./sampradv.c:1982: }
	C$sampradv.c$1982$1_0$1089	= .
	.globl	C$sampradv.c$1982$1_0$1089
	XG$CheckControllerTriggerButtonPressed$0$0	= .
	.globl	XG$CheckControllerTriggerButtonPressed$0$0
	ret
	G$GetControllerDirection$0$0	= .
	.globl	G$GetControllerDirection$0$0
	C$sampradv.c$1985$1_0$1100	= .
	.globl	C$sampradv.c$1985$1_0$1100
;./sampradv.c:1985: u8 GetControllerDirection(){
;	---------------------------------
; Function GetControllerDirection
; ---------------------------------
_GetControllerDirection::
;./sampradv.c:1986: u8 inputControllerDirection=Bios_GetJoystickDirection(0);
	xor	a, a
	call	0x00d5
	ld	c, a
	C$sampradv.c$1987$1_0$1100	= .
	.globl	C$sampradv.c$1987$1_0$1100
;./sampradv.c:1987: if(inputControllerDirection==0){
	inc	c
	dec	c
	jr	NZ, 00102$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:367: inline u8 Bios_GetJoystickDirection(u8 port) { return ((u8(*)(u8))R_GTSTCK)(port); }
	ld	a, #0x01
	call	0x00d5
	C$sampradv.c$1988$4_0$1107	= .
	.globl	C$sampradv.c$1988$4_0$1107
;./sampradv.c:1988: inputControllerDirection=Bios_GetJoystickDirection(1);
00102$:
	C$sampradv.c$1990$1_0$1100	= .
	.globl	C$sampradv.c$1990$1_0$1100
;./sampradv.c:1990: if(inputControllerDirection==0){
	or	a, a
	ret	NZ
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:367: inline u8 Bios_GetJoystickDirection(u8 port) { return ((u8(*)(u8))R_GTSTCK)(port); }
	ld	a, #0x02
	C$sampradv.c$1991$4_0$1110	= .
	.globl	C$sampradv.c$1991$4_0$1110
;./sampradv.c:1991: inputControllerDirection=Bios_GetJoystickDirection(2);
	C$sampradv.c$1993$1_0$1100	= .
	.globl	C$sampradv.c$1993$1_0$1100
;./sampradv.c:1993: return inputControllerDirection;
	C$sampradv.c$1994$1_0$1100	= .
	.globl	C$sampradv.c$1994$1_0$1100
;./sampradv.c:1994: }
	C$sampradv.c$1994$1_0$1100	= .
	.globl	C$sampradv.c$1994$1_0$1100
	XG$GetControllerDirection$0$0	= .
	.globl	XG$GetControllerDirection$0$0
	jp  0x00d5
	G$InitScreen$0$0	= .
	.globl	G$InitScreen$0$0
	C$sampradv.c$1997$1_0$1112	= .
	.globl	C$sampradv.c$1997$1_0$1112
;./sampradv.c:1997: void InitScreen(){
;	---------------------------------
; Function InitScreen
; ---------------------------------
_InitScreen::
	C$sampradv.c$1998$1_0$1112	= .
	.globl	C$sampradv.c$1998$1_0$1112
;./sampradv.c:1998: VDP_SetMode(VDP_MODE_GRAPHIC1);
	ld	a, #0x02
	call	_VDP_SetMode
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:688: inline void VDP_SetColor(u8 color) { VDP_RegWrite(7, color); }
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x07
	call	_VDP_RegWrite
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1051: inline void VDP_SetSpriteFlag(u8 flag) { VDP_RegWriteBakMask(1, (u8)~(R01_ST|R01_MAG), flag); }
	ld	a, #0x02
	push	af
	inc	sp
	ld	l, #0xfc
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
	C$sampradv.c$2001$1_0$1112	= .
	.globl	C$sampradv.c$2001$1_0$1112
;./sampradv.c:2001: HideCursor();       					
	C$sampradv.c$2002$1_0$1112	= .
	.globl	C$sampradv.c$2002$1_0$1112
;./sampradv.c:2002: }
	C$sampradv.c$2002$1_0$1112	= .
	.globl	C$sampradv.c$2002$1_0$1112
	XG$InitScreen$0$0	= .
	.globl	XG$InitScreen$0$0
	jp	_HideCursor
	G$PlayBankSFX$0$0	= .
	.globl	G$PlayBankSFX$0$0
	C$sampradv.c$2005$1_0$1120	= .
	.globl	C$sampradv.c$2005$1_0$1120
;./sampradv.c:2005: void PlayBankSFX(u8 id, u8 prio)
;	---------------------------------
; Function PlayBankSFX
; ---------------------------------
_PlayBankSFX::
	C$sampradv.c$2007$1_0$1120	= .
	.globl	C$sampradv.c$2007$1_0$1120
;./sampradv.c:2007: ayFX_PlayBank(id, prio); // Riproduzione di un suono ayFX
	ld	c, a
	C$sampradv.c$2008$1_0$1120	= .
	.globl	C$sampradv.c$2008$1_0$1120
;./sampradv.c:2008: }
	C$sampradv.c$2008$1_0$1120	= .
	.globl	C$sampradv.c$2008$1_0$1120
	XG$PlayBankSFX$0$0	= .
	.globl	XG$PlayBankSFX$0$0
	jp	_ayFX_PlayBank
	G$ChannelSFX$0$0	= .
	.globl	G$ChannelSFX$0$0
	C$sampradv.c$2011$1_0$1122	= .
	.globl	C$sampradv.c$2011$1_0$1122
;./sampradv.c:2011: void ChannelSFX(u8 chan)
;	---------------------------------
; Function ChannelSFX
; ---------------------------------
_ChannelSFX::
	ld	c, a
	C$sampradv.c$2013$1_0$1122	= .
	.globl	C$sampradv.c$2013$1_0$1122
;./sampradv.c:2013: ayFX_Mute();           // Arresta la riproduzione dell'audio e disattiva il canale
	push	bc
	call	_ayFX_Mute
	pop	bc
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/ayfx/ayfx_player.h:121: inline void ayFX_SetChannel(u8 chan) { ayFX_Channel = 3 - chan; }
	ld	hl, #_ayFX_Channel
	ld	a, #0x03
	sub	a, c
	ld	(hl), a
	C$sampradv.c$2014$3_0$1122	= .
	.globl	C$sampradv.c$2014$3_0$1122
;./sampradv.c:2014: ayFX_SetChannel(chan); // Impostare il canale da utilizzare per la riproduzione del suono
	C$sampradv.c$2015$3_0$1122	= .
	.globl	C$sampradv.c$2015$3_0$1122
;./sampradv.c:2015: }
	C$sampradv.c$2015$3_0$1122	= .
	.globl	C$sampradv.c$2015$3_0$1122
	XG$ChannelSFX$0$0	= .
	.globl	XG$ChannelSFX$0$0
	ret
	G$InizializeAYFX$0$0	= .
	.globl	G$InizializeAYFX$0$0
	C$sampradv.c$2018$3_0$1126	= .
	.globl	C$sampradv.c$2018$3_0$1126
;./sampradv.c:2018: void InizializeAYFX()
;	---------------------------------
; Function InizializeAYFX
; ---------------------------------
_InizializeAYFX::
	C$sampradv.c$2020$1_0$1126	= .
	.globl	C$sampradv.c$2020$1_0$1126
;./sampradv.c:2020: ayFX_InitBank(g_Game_bank);     // Impostazione del riproduttore ayFX tramite l'array g_ayfx_bank
	ld	hl, #_g_Game_bank
	call	_ayFX_InitBank
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/ayfx/ayfx_player.h:121: inline void ayFX_SetChannel(u8 chan) { ayFX_Channel = 3 - chan; }
	ld	hl, #_ayFX_Channel
	ld	(hl), #0x03
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/ayfx/ayfx_player.h:114: inline void ayFX_SetMode(u8 mode) { ayFX_Mode = mode; }
	ld	hl, #_ayFX_Mode
	ld	(hl), #0x00
	C$sampradv.c$2022$3_0$1126	= .
	.globl	C$sampradv.c$2022$3_0$1126
;./sampradv.c:2022: ayFX_SetMode(AYFX_MODE_FIXED);  // Set channel mode
	C$sampradv.c$2023$3_0$1126	= .
	.globl	C$sampradv.c$2023$3_0$1126
;./sampradv.c:2023: }
	C$sampradv.c$2023$3_0$1126	= .
	.globl	C$sampradv.c$2023$3_0$1126
	XG$InizializeAYFX$0$0	= .
	.globl	XG$InizializeAYFX$0$0
	ret
	G$PausePT3Music$0$0	= .
	.globl	G$PausePT3Music$0$0
	C$sampradv.c$2026$3_0$1133	= .
	.globl	C$sampradv.c$2026$3_0$1133
;./sampradv.c:2026: void PausePT3Music()
;	---------------------------------
; Function PausePT3Music
; ---------------------------------
_PausePT3Music::
	C$sampradv.c$2028$1_0$1133	= .
	.globl	C$sampradv.c$2028$1_0$1133
;./sampradv.c:2028: PT3_Pause();
	call	_PT3_Pause
	C$sampradv.c$2029$1_0$1133	= .
	.globl	C$sampradv.c$2029$1_0$1133
;./sampradv.c:2029: PT3_UpdatePSG();
	C$sampradv.c$2030$1_0$1133	= .
	.globl	C$sampradv.c$2030$1_0$1133
;./sampradv.c:2030: }
	C$sampradv.c$2030$1_0$1133	= .
	.globl	C$sampradv.c$2030$1_0$1133
	XG$PausePT3Music$0$0	= .
	.globl	XG$PausePT3Music$0$0
	jp	_PT3_UpdatePSG
	G$RestorePT3Music$0$0	= .
	.globl	G$RestorePT3Music$0$0
	C$sampradv.c$2033$1_0$1134	= .
	.globl	C$sampradv.c$2033$1_0$1134
;./sampradv.c:2033: void RestorePT3Music()
;	---------------------------------
; Function RestorePT3Music
; ---------------------------------
_RestorePT3Music::
	C$sampradv.c$2035$1_0$1134	= .
	.globl	C$sampradv.c$2035$1_0$1134
;./sampradv.c:2035: PT3_Resume();
	call	_PT3_Resume
	C$sampradv.c$2036$1_0$1134	= .
	.globl	C$sampradv.c$2036$1_0$1134
;./sampradv.c:2036: PT3_UpdatePSG();
	C$sampradv.c$2037$1_0$1134	= .
	.globl	C$sampradv.c$2037$1_0$1134
;./sampradv.c:2037: }
	C$sampradv.c$2037$1_0$1134	= .
	.globl	C$sampradv.c$2037$1_0$1134
	XG$RestorePT3Music$0$0	= .
	.globl	XG$RestorePT3Music$0$0
	jp	_PT3_UpdatePSG
	G$StopMusicPlayback$0$0	= .
	.globl	G$StopMusicPlayback$0$0
	C$sampradv.c$2040$1_0$1135	= .
	.globl	C$sampradv.c$2040$1_0$1135
;./sampradv.c:2040: void StopMusicPlayback()
;	---------------------------------
; Function StopMusicPlayback
; ---------------------------------
_StopMusicPlayback::
	C$sampradv.c$2042$1_0$1135	= .
	.globl	C$sampradv.c$2042$1_0$1135
;./sampradv.c:2042: ayFX_Mute();
	call	_ayFX_Mute
	C$sampradv.c$2043$1_0$1135	= .
	.globl	C$sampradv.c$2043$1_0$1135
;./sampradv.c:2043: ayFX_Update();
	call	_ayFX_Update
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/pt3/pt3_player.h:301: PT3_State |= 1 << (chan + 1);
	ld	a, (_PT3_State+0)
	or	a, #0x08
	ld	(_PT3_State+0), a
	C$sampradv.c$2045$1_0$1135	= .
	.globl	C$sampradv.c$2045$1_0$1135
;./sampradv.c:2045: PT3_Pause();
	call	_PT3_Pause
	C$sampradv.c$2046$1_0$1135	= .
	.globl	C$sampradv.c$2046$1_0$1135
;./sampradv.c:2046: PT3_UpdatePSG();
	C$sampradv.c$2047$1_0$1135	= .
	.globl	C$sampradv.c$2047$1_0$1135
;./sampradv.c:2047: }
	C$sampradv.c$2047$1_0$1135	= .
	.globl	C$sampradv.c$2047$1_0$1135
	XG$StopMusicPlayback$0$0	= .
	.globl	XG$StopMusicPlayback$0$0
	jp	_PT3_UpdatePSG
	G$SetChannel$0$0	= .
	.globl	G$SetChannel$0$0
	C$sampradv.c$2050$1_0$1139	= .
	.globl	C$sampradv.c$2050$1_0$1139
;./sampradv.c:2050: void SetChannel()
;	---------------------------------
; Function SetChannel
; ---------------------------------
_SetChannel::
	C$sampradv.c$2052$1_0$1139	= .
	.globl	C$sampradv.c$2052$1_0$1139
;./sampradv.c:2052: ChannelSFX(PSG_CHANNEL_A);
	xor	a, a
	C$sampradv.c$2054$1_0$1139	= .
	.globl	C$sampradv.c$2054$1_0$1139
;./sampradv.c:2054: }
	C$sampradv.c$2054$1_0$1139	= .
	.globl	C$sampradv.c$2054$1_0$1139
	XG$SetChannel$0$0	= .
	.globl	XG$SetChannel$0$0
	jp	_ChannelSFX
	G$VSyncCallback$0$0	= .
	.globl	G$VSyncCallback$0$0
	C$sampradv.c$2057$1_0$1140	= .
	.globl	C$sampradv.c$2057$1_0$1140
;./sampradv.c:2057: void VSyncCallback()
;	---------------------------------
; Function VSyncCallback
; ---------------------------------
_VSyncCallback::
	C$sampradv.c$2059$1_0$1140	= .
	.globl	C$sampradv.c$2059$1_0$1140
;./sampradv.c:2059: g_VBlank = TRUE;
	ld	hl, #_g_VBlank
	ld	(hl), #0x01
	C$sampradv.c$2061$1_0$1140	= .
	.globl	C$sampradv.c$2061$1_0$1140
;./sampradv.c:2061: g_6thFrameCount++;
	ld	iy, #_g_6thFrameCount
	inc	0 (iy)
	C$sampradv.c$2062$1_0$1140	= .
	.globl	C$sampradv.c$2062$1_0$1140
;./sampradv.c:2062: if (g_6thFrameCount == 6)
	ld	a, (_g_6thFrameCount+0)
	sub	a, #0x06
	jr	NZ, 00102$
	C$sampradv.c$2063$1_0$1140	= .
	.globl	C$sampradv.c$2063$1_0$1140
;./sampradv.c:2063: g_6thFrameCount = 0;
	ld	0 (iy), #0x00
00102$:
	C$sampradv.c$2065$1_0$1140	= .
	.globl	C$sampradv.c$2065$1_0$1140
;./sampradv.c:2065: if (g_6thFrameCount)
	ld	a, (_g_6thFrameCount+0)
	or	a, a
	ret	Z
	C$sampradv.c$2067$2_0$1141	= .
	.globl	C$sampradv.c$2067$2_0$1141
;./sampradv.c:2067: g_Timer.vBlank++;
	ld	bc, #_g_Timer+0
	ld	a, (bc)
	inc	a
	ld	(bc), a
	C$sampradv.c$2068$2_0$1141	= .
	.globl	C$sampradv.c$2068$2_0$1141
;./sampradv.c:2068: if(g_Timer.vBlank==60){
	sub	a, #0x3c
	jr	NZ, 00110$
	C$sampradv.c$2069$3_0$1142	= .
	.globl	C$sampradv.c$2069$3_0$1142
;./sampradv.c:2069: g_Timer.vBlank=0;
	xor	a, a
	ld	(bc), a
	C$sampradv.c$2070$3_0$1142	= .
	.globl	C$sampradv.c$2070$3_0$1142
;./sampradv.c:2070: if (g_Timer.seconds==59){
	ld	bc, #_g_Timer + 1
	ld	a, (bc)
	cp	a, #0x3b
	jr	NZ, 00107$
	C$sampradv.c$2071$4_0$1143	= .
	.globl	C$sampradv.c$2071$4_0$1143
;./sampradv.c:2071: g_Timer.seconds=0;
	xor	a, a
	ld	(bc), a
	C$sampradv.c$2072$4_0$1143	= .
	.globl	C$sampradv.c$2072$4_0$1143
;./sampradv.c:2072: if (g_Timer.minutes==59){
	ld	bc, #_g_Timer + 2
	ld	a, (bc)
	cp	a, #0x3b
	jr	NZ, 00104$
	C$sampradv.c$2073$5_0$1144	= .
	.globl	C$sampradv.c$2073$5_0$1144
;./sampradv.c:2073: g_Timer.minutes=0;
	xor	a, a
	ld	(bc), a
	C$sampradv.c$2074$5_0$1144	= .
	.globl	C$sampradv.c$2074$5_0$1144
;./sampradv.c:2074: g_Timer.houres++;
	ld	bc, #_g_Timer + 3
	ld	a, (bc)
	inc	a
	ld	(bc), a
	jr	00110$
00104$:
	C$sampradv.c$2077$5_0$1145	= .
	.globl	C$sampradv.c$2077$5_0$1145
;./sampradv.c:2077: g_Timer.minutes++;
	inc	a
	ld	(bc), a
	jr	00110$
00107$:
	C$sampradv.c$2081$4_0$1146	= .
	.globl	C$sampradv.c$2081$4_0$1146
;./sampradv.c:2081: g_Timer.seconds++;
	inc	a
	ld	(bc), a
00110$:
	C$sampradv.c$2085$2_0$1141	= .
	.globl	C$sampradv.c$2085$2_0$1141
;./sampradv.c:2085: PT3_Decode();	 // Update data to write to the PSG regiters from the music
	call	_PT3_Decode
	C$sampradv.c$2086$2_0$1141	= .
	.globl	C$sampradv.c$2086$2_0$1141
;./sampradv.c:2086: ayFX_Update();	 // Overwrite PSG registers data for the SFX
	call	_ayFX_Update
	C$sampradv.c$2087$2_0$1141	= .
	.globl	C$sampradv.c$2087$2_0$1141
;./sampradv.c:2087: PT3_UpdatePSG(); // Update PSG registers
	C$sampradv.c$2089$1_0$1140	= .
	.globl	C$sampradv.c$2089$1_0$1140
;./sampradv.c:2089: }
	C$sampradv.c$2089$1_0$1140	= .
	.globl	C$sampradv.c$2089$1_0$1140
	XG$VSyncCallback$0$0	= .
	.globl	XG$VSyncCallback$0$0
	jp	_PT3_UpdatePSG
	G$WaitVBlank$0$0	= .
	.globl	G$WaitVBlank$0$0
	C$sampradv.c$2092$1_0$1147	= .
	.globl	C$sampradv.c$2092$1_0$1147
;./sampradv.c:2092: void WaitVBlank()
;	---------------------------------
; Function WaitVBlank
; ---------------------------------
_WaitVBlank::
	C$sampradv.c$2096$1_0$1147	= .
	.globl	C$sampradv.c$2096$1_0$1147
;./sampradv.c:2096: while (!g_VBlank)
00102$:
	ld	a, (_g_VBlank+0)
	or	a, a
	jr	Z, 00102$
	C$sampradv.c$2099$1_0$1147	= .
	.globl	C$sampradv.c$2099$1_0$1147
;./sampradv.c:2099: g_VBlank = FALSE;
	ld	hl, #_g_VBlank
	ld	(hl), #0x00
	C$sampradv.c$2102$1_0$1147	= .
	.globl	C$sampradv.c$2102$1_0$1147
;./sampradv.c:2102: if (!g_6thFrameCount)
	ld	a, (_g_6thFrameCount+0)
	or	a, a
	jr	Z, 00102$
	C$sampradv.c$2103$1_0$1147	= .
	.globl	C$sampradv.c$2103$1_0$1147
;./sampradv.c:2103: goto wait_loop; // Wait 1 more frame
	C$sampradv.c$2105$1_0$1147	= .
	.globl	C$sampradv.c$2105$1_0$1147
;./sampradv.c:2105: }
	C$sampradv.c$2105$1_0$1147	= .
	.globl	C$sampradv.c$2105$1_0$1147
	XG$WaitVBlank$0$0	= .
	.globl	XG$WaitVBlank$0$0
	ret
	G$main$0$0	= .
	.globl	G$main$0$0
	C$sampradv.c$2108$1_0$1149	= .
	.globl	C$sampradv.c$2108$1_0$1149
;./sampradv.c:2108: void main(){
;	---------------------------------
; Function main
; ---------------------------------
_main::
	C$sampradv.c$2109$1_0$1149	= .
	.globl	C$sampradv.c$2109$1_0$1149
;./sampradv.c:2109: TimerReset();
	call	_TimerReset
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:681: inline void VDP_EnableVBlank(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_IE0, enable ? R01_IE0 : 0); }
	ld	a, #0x20
	push	af
	inc	sp
	ld	l, #0xdf
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
	C$sampradv.c$2111$1_0$1149	= .
	.globl	C$sampradv.c$2111$1_0$1149
;./sampradv.c:2111: Bios_SetHookCallback(H_TIMI, VSyncCallback);
	ld	de, #_VSyncCallback
	ld	hl, #0xfd9f
	call	_Bios_SetHookCallback
	C$sampradv.c$2112$1_0$1149	= .
	.globl	C$sampradv.c$2112$1_0$1149
;./sampradv.c:2112: InizializeAYFX();
	call	_InizializeAYFX
	C$sampradv.c$2113$1_0$1149	= .
	.globl	C$sampradv.c$2113$1_0$1149
;./sampradv.c:2113: SetChannel();
	call	_SetChannel
	C$sampradv.c$2114$1_0$1149	= .
	.globl	C$sampradv.c$2114$1_0$1149
;./sampradv.c:2114: InitVDP();
	call	_InitVDP
	C$sampradv.c$2115$1_0$1149	= .
	.globl	C$sampradv.c$2115$1_0$1149
;./sampradv.c:2115: InitScreen();
	call	_InitScreen
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:64: inline void Bios_SetKeyClick(bool enable) { g_CLIKSW = enable; }
	ld	hl, #_g_CLIKSW
	ld	(hl), #0x00
	C$sampradv.c$2117$1_0$1149	= .
	.globl	C$sampradv.c$2117$1_0$1149
;./sampradv.c:2117: VDP_ClearVRAM();
	call	_VDP_ClearVRAM
	C$sampradv.c$2118$1_0$1149	= .
	.globl	C$sampradv.c$2118$1_0$1149
;./sampradv.c:2118: LoadTiles();
	call	_LoadTiles
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/clock.h:211: inline void RTC_SetMode(u8 mode) { g_RTC_AddrPort = RTC_REG_MODE; g_RTC_DataPort = mode | (RTC_MODE_ALARM_OFF + RTC_MODE_SEC_ON); }
	ld	a, #0x0d
	out	(_g_RTC_AddrPort), a
	ld	a, #0x08
	out	(_g_RTC_DataPort), a
	C$sampradv.c$2120$1_0$1149	= .
	.globl	C$sampradv.c$2120$1_0$1149
;./sampradv.c:2120: ShowMenu();
	C$sampradv.c$2121$1_0$1149	= .
	.globl	C$sampradv.c$2121$1_0$1149
;./sampradv.c:2121: }
	C$sampradv.c$2121$1_0$1149	= .
	.globl	C$sampradv.c$2121$1_0$1149
	XG$main$0$0	= .
	.globl	XG$main$0$0
	jp	_ShowMenu
	.area _CODE
	.area _INITIALIZER
Fsampradv$__xinit_g_SamWin2$0_0$0 == .
__xinit__g_SamWin2:
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xf0	; 240
	.db #0xc0	; 192
	.db #0xf0	; 240
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xf0	; 240
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xd0	; 208
	.db #0xd0	; 208
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
Fsampradv$__xinit_g_VBlank$0_0$0 == .
__xinit__g_VBlank:
	.db #0x00	; 0
Fsampradv$__xinit_g_6thFrameCount$0_0$0 == .
__xinit__g_6thFrameCount:
	.db #0x00	; 0
Fsampradv$__xinit_g_spriteSpeed$0_0$0 == .
__xinit__g_spriteSpeed:
	.db #0xc8	; 200
Fsampradv$__xinit_g_spriteSpeedCounter$0_0$0 == .
__xinit__g_spriteSpeedCounter:
	.db #0x00	; 0
Fsampradv$__xinit_g_dynamicCharacterArrayPosition$0_0$0 == .
__xinit__g_dynamicCharacterArrayPosition:
	.db #0x00	; 0
Fsampradv$__xinit_g_samEyeClosingTime$0_0$0 == .
__xinit__g_samEyeClosingTime:
	.dw #0x0000
	.area _CABS (ABS)
