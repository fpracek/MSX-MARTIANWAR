;--------------------------------------------------------
; File Created by SDCC : free open source ANSI-C Compiler
; Version 4.2.0 #13081 (MINGW64)
;--------------------------------------------------------
	.module martian
	.optsdcc -mz80
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _Math_GetRandom8
	.globl _Math_SetRandomSeed8
	.globl _String_Format
	.globl _VDP_SetSpritePositionY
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
	.globl _Bios_SetCursorPosition
	.globl _Bios_ClearScreen
	.globl _Bios_SetHookCallback
	.globl _g_6thFrameCount
	.globl _g_VBlank
	.globl _g_HumanPositions
	.globl _g_MartianShip
	.globl _g_Timer
	.globl _g_HumanShip
	.globl _g_GameScreenRamBuffer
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
	.globl _g_GameField
	.globl _g_SpaceTile
	.globl _g_MartianShipsTile
	.globl _g_JumpingHumansTile
	.globl _g_RunningHumansLTile
	.globl _g_RunningHumansRTile
	.globl _g_HumanStatic_3_2Tile
	.globl _g_HumanStatic_3_1Tile
	.globl _g_HumanStatic_2_2Tile
	.globl _g_HumanStatic_2_1Tile
	.globl _g_HumanStatic_1_2Tile
	.globl _g_HumanStatic_1_1Tile
	.globl _g_HumansTitle5Tile
	.globl _g_HumansTitle4Tile
	.globl _g_HumansTitle3Tile
	.globl _g_HumansTitle2Tile
	.globl _g_HumansTitle1Tile
	.globl _g_MartiansTitle6Tile
	.globl _g_MartiansTitle5Tile
	.globl _g_MartiansTitle4Tile
	.globl _g_MartiansTitle3Tile
	.globl _g_MartiansTitle2Tile
	.globl _g_MartiansTitle1Tile
	.globl _g_BottomRightBorderTile
	.globl _g_BottomLeftBorderTile
	.globl _g_TopRightBorderTile
	.globl _g_HorizontalBorderTile
	.globl _g_VerticalBorderTile
	.globl _g_TopLeftBorderTile
	.globl _g_MartianShip2Sprites
	.globl _g_MartianShip1Sprites
	.globl _g_HumanShipSprite
	.globl _g_BulletSprite
	.globl _g_Explosion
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
	.globl _TimerReset
	.globl _WaitVBlank
	.globl _VSyncCallback
	.globl _LoadTiles
	.globl _ChangeNumberFontOffset
	.globl _PrintTileAt
	.globl _InitScreen
	.globl _PutHumanOnScreen
	.globl _GameScreenRedraw
	.globl _InitVDP
	.globl _LoadSprites
	.globl _PutSprite
	.globl _RemoveMartianShips
	.globl _GetFirstMartianHideShip
	.globl _GetMartianShipsOnScreen
	.globl _RunningHumanLoop
	.globl _GameLoop
	.globl _CheckControllerTriggerButtonPressed
	.globl _GetControllerDirection
	.globl _PrintTextAt
	.globl _PrintNumberAt
	.globl _LevelSelection
	.globl _InvertAlphabetCharsMode
	.globl _ShowPresentation
	.globl _main
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
_g_PortPrimarySlot	=	0x00a8
_g_PortReadKeyboard	=	0x00a9
_g_PortAccessKeyboard	=	0x00aa
_g_PortControl	=	0x00ab
_g_VDP_DataPort	=	0x0098
_g_VDP_RegPort	=	0x0099
_g_VDP_AddrPort	=	0x0099
_g_VDP_StatPort	=	0x0099
_g_PSG_RegPort	=	0x00a0
_g_PSG_DataPort	=	0x00a1
_g_PSG_StatPort	=	0x00a2
_g_PSG_Ext_RegPort	=	0x0010
_g_PSG_Ext_DataPort	=	0x0011
_g_PSG_Ext_StatPort	=	0x0012
_g_MSXMusic_IndexPort	=	0x007c
_g_MSXMusic_DataPort	=	0x007d
_g_MSXAudio_IndexPort	=	0x00c0
_g_MSXAudio_DataPort	=	0x00c1
_g_MSXAudio_IndexPort2	=	0x00c2
_g_MSXAudio_DataPort2	=	0x00c3
_g_RTC_AddrPort	=	0x00b4
_g_RTC_DataPort	=	0x00b5
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_g_LINL40	=	0xf3ae
_g_LINL32	=	0xf3af
_g_LINLEN	=	0xf3b0
_g_CRTCNT	=	0xf3b1
_g_CLMLST	=	0xf3b2
_g_TXTNAM	=	0xf3b3
_g_TXTCOL	=	0xf3b5
_g_TXTCGP	=	0xf3b7
_g_TXTATR	=	0xf3b9
_g_TXTPAT	=	0xf3bb
_g_T32NAM	=	0xf3bd
_g_T32COL	=	0xf3bf
_g_T32CGP	=	0xf3c1
_g_T32ATR	=	0xf3c3
_g_T32PAT	=	0xf3c5
_g_GRPNAM	=	0xf3c7
_g_GRPCOL	=	0xf3c9
_g_GRPCGP	=	0xf3cb
_g_GRPATR	=	0xf3cd
_g_GRPPAT	=	0xf3cf
_g_MLTNAM	=	0xf3d1
_g_MLTCOL	=	0xf3d3
_g_MLTCGP	=	0xf3d5
_g_MLTATR	=	0xf3d7
_g_MLTPAT	=	0xf3d9
_g_CLIKSW	=	0xf3db
_g_CSRY	=	0xf3dc
_g_CSRX	=	0xf3dd
_g_FORCLR	=	0xf3e9
_g_BAKCLR	=	0xf3ea
_g_BDRCLR	=	0xf3eb
_g_ATRBYT	=	0xf3f2
_g_FNKSTR	=	0xf87f
_g_CLOC	=	0xf92a
_g_CMASK	=	0xf92c
_g_LOGOPR	=	0xfb02
_g_GRPACX	=	0xfcb7
_g_GRPACY	=	0xfcb9
_g_SLTSL	=	0xffff
_g_GameScreenRamBuffer::
	.ds 768
_g_HumanShip::
	.ds 6
_g_Timer::
	.ds 4
_g_MartianShip::
	.ds 32
_g_HumanPositions::
	.ds 15
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
_g_VBlank::
	.ds 1
_g_6thFrameCount::
	.ds 1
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
;./martian.c:180: void TimerReset(){
;	---------------------------------
; Function TimerReset
; ---------------------------------
_TimerReset::
;./martian.c:181: g_Timer.vBlank=0;
	ld	hl, #_g_Timer
	ld	(hl), #0x00
;./martian.c:182: g_Timer.seconds=0;
	ld	hl, #(_g_Timer + 1)
	ld	(hl), #0x00
;./martian.c:183: g_Timer.minutes=0;
	ld	hl, #(_g_Timer + 2)
	ld	(hl), #0x00
;./martian.c:184: g_Timer.houres=0;
	ld	hl, #(_g_Timer + 3)
	ld	(hl), #0x00
;./martian.c:185: }
	ret
_g_RDPRIM	=	0xf380
_g_WRPRIM	=	0xf385
_g_CLPRIM	=	0xf38c
_g_USRTAB	=	0xf39a
_g_CNSDFG	=	0xf3de
_g_RG0SAV	=	0xf3df
_g_RG1SAV	=	0xf3e0
_g_RG2SAV	=	0xf3e1
_g_RG3SAV	=	0xf3e2
_g_RG4SAV	=	0xf3e3
_g_RG5SAV	=	0xf3e4
_g_RG6SAV	=	0xf3e5
_g_RG7SAV	=	0xf3e6
_g_STATFL	=	0xf3e7
_g_TRGFLG	=	0xf3e8
_g_MAXUPD	=	0xf3ec
_g_MINUPD	=	0xf3ef
_g_QUEUES	=	0xf3f3
_g_FRCNEW	=	0xf3f5
_g_SCNCNT	=	0xf3f6
_g_REPCNT	=	0xf3f7
_g_PUTPNT	=	0xf3f8
_g_GETPNT	=	0xf3fa
_g_CS120	=	0xf3fc
_g_CS240	=	0xf401
_g_LOW	=	0xf406
_g_HIGH	=	0xf408
_g_HEADER	=	0xf40a
_g_ASPCT1	=	0xf40b
_g_ASPCT2	=	0xf40d
_g_QUETAB	=	0xf959
_g_QUEBAK	=	0xf971
_g_VOICAQ	=	0xf975
_g_VOICBQ	=	0xf9f5
_g_VOICCQ	=	0xfa75
_g_RS2IQ	=	0xfaf5
_g_DPPAGE	=	0xfaf5
_g_ACPAGE	=	0xfaf6
_g_AVCSAV	=	0xfaf7
_g_EXBRSA	=	0xfaf8
_g_CHRCNT	=	0xfaf9
_g_ROMA	=	0xfafa
_g_MODE	=	0xfafc
_g_NORUSE	=	0xfafd
_g_XSAVE	=	0xfafe
_g_YSAVE	=	0xfb00
_g_RSTMP	=	0xfb03
_g_TOCNT	=	0xfb03
_g_RSFCB	=	0xfb04
_g_RSIQLN	=	0xfb06
_g_MEXBIh	=	0xfb07
_g_OLDSTT	=	0xfb0c
_g_OLDINT	=	0xfb0c
_g_DEVNUM	=	0xfb16
_g_DATCNT	=	0xfb17
_g_ERRORS	=	0xfb1a
_g_FLAGS	=	0xfb1b
_g_ESTBLS	=	0xfb1c
_g_COMMSK	=	0xfb1d
_g_LSTCOM	=	0xfb1e
_g_LSTMOD	=	0xfb1f
_g_PRSCNT	=	0xfb35
_g_SAVSP	=	0xfb36
_g_VOICEN	=	0xfb38
_g_SAVVOL	=	0xfb39
_g_MCLLEN	=	0xfb3b
_g_MCLPTR	=	0xfb3c
_g_QUEUEN	=	0xfb3e
_g_MUSICF	=	0xfb3f
_g_PLYCNT	=	0xfb40
_g_VCBA	=	0xfb41
_g_VCBB	=	0xfb66
_g_VCBC	=	0xfb8b
_g_ENSTOP	=	0xfbb0
_g_BASROM	=	0xfbb1
_g_LINTTB	=	0xfbb2
_g_FSTPOS	=	0xfbca
_g_CODSAV	=	0xfbcc
_g_FNKSWI	=	0xfbcd
_g_FNKFLG	=	0xfbce
_g_ONGSBF	=	0xfbd8
_g_CLIKFL	=	0xfbd9
_g_OLDKEY	=	0xfbda
_g_NEWKEY	=	0xfbe5
_g_KEYBUF	=	0xfbf0
_g_LINWRK	=	0xfc18
_g_PATWRK	=	0xfc40
_g_BOTTOM	=	0xfc48
_g_HIMEM	=	0xfc4a
_g_TRPTBL	=	0xfc4c
_g_RTYCNT	=	0xfc9a
_g_INTFLG	=	0xfc9b
_g_PADY	=	0xfc9c
_g_PADX	=	0xfc9d
_g_JIFFY	=	0xfc9e
_g_INTVAL	=	0xfca0
_g_INTCNT	=	0xfca2
_g_LOWLIM	=	0xfca4
_g_WINWID	=	0xfca5
_g_GRPHED	=	0xfca6
_g_ESCCNT	=	0xfca7
_g_INSFLG	=	0xfca8
_g_CSRSW	=	0xfca9
_g_CSTYLE	=	0xfcaa
_g_CAPST	=	0xfcab
_g_KANAST	=	0xfcac
_g_KANAMD	=	0xfcad
_g_FLBMEM	=	0xfcae
_g_SCRMOD	=	0xfcaf
_g_OLDSCR	=	0xfcb0
_g_CASPRV	=	0xfcb1
_g_BRDATR	=	0xfcb2
_g_GXPOS	=	0xfcb3
_g_GYPOS	=	0xfcb5
_g_DRWFLG	=	0xfcbb
_g_DRWSCL	=	0xfcbc
_g_DRWANG	=	0xfcbd
_g_MNROM	=	0xfcc1
_g_EXPTBL	=	0xfcc1
_g_SLTTBL	=	0xfcc5
_g_SLTATR	=	0xfcc9
_g_SLTWRK	=	0xfd09
_g_PROCNM	=	0xfd89
_g_RG08SAV	=	0xffe7
_g_RG09SAV	=	0xffe8
_g_RG10SAV	=	0xffe9
_g_RG11SAV	=	0xffea
_g_RG12SAV	=	0xffeb
_g_RG13SAV	=	0xffec
_g_RG14SAV	=	0xffed
_g_RG15SAV	=	0xffee
_g_RG16SAV	=	0xffef
_g_RG17SAV	=	0xfff0
_g_RG18SAV	=	0xfff1
_g_RG19SAV	=	0xfff2
_g_RG20SAV	=	0xfff3
_g_RG21SAV	=	0xfff4
_g_RG22SAV	=	0xfff5
_g_RG23SAV	=	0xfff6
_g_MINROM	=	0xfff7
_g_SVFFF8	=	0xfff8
_g_RG25SAV	=	0xfffa
_g_RG26SAV	=	0xfffb
_g_RG27SAV	=	0xfffc
_g_SVFFFD	=	0xfffd
_g_CGTABL	=	0x0004
_g_VDP_DR	=	0x0006
_g_VDP_DW	=	0x0007
_g_BASRVN	=	0x002b
_g_ROMVersion	=	0x002b
_g_MSXVER	=	0x002d
_g_MSXMID	=	0x002e
_g_CHAR_16	=	0x0034
_g_SUBRID	=	0x0000
_g_STRSRC	=	0x0002
_g_KANJTABLE	=	0xf30f
_g_DISKVE	=	0xf323
_g_BREAKV	=	0xf325
_g_RAMAD0	=	0xf341
_g_RAMAD1	=	0xf342
_g_RAMAD2	=	0xf343
_g_RAMAD3	=	0xf344
_g_MASTER	=	0xf348
_g_BDOS	=	0xf37d
_g_Explosion:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x24	; 36
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x08	; 8
	.db #0x80	; 128
	.db #0x20	; 32
_g_BulletSprite:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_HumanShipSprite:
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x1f	; 31
	.db #0x1f	; 31
	.db #0x1f	; 31
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_MartianShip1Sprites:
	.db #0xc1	; 193
	.db #0xc3	; 195
	.db #0xc7	; 199
	.db #0xcd	; 205
	.db #0xd9	; 217
	.db #0xf1	; 241
	.db #0xe1	; 225
	.db #0xc1	; 193
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0xc3	; 195
	.db #0xe3	; 227
	.db #0xb3	; 179
	.db #0x9b	; 155
	.db #0x8f	; 143
	.db #0x87	; 135
	.db #0x83	; 131
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xdf	; 223
	.db #0xdf	; 223
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xfb	; 251
	.db #0xfb	; 251
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xdd	; 221
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xdd	; 221
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xbb	; 187
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xbb	; 187
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_MartianShip2Sprites:
	.db #0xc1	; 193
	.db #0xe1	; 225
	.db #0xf1	; 241
	.db #0xd9	; 217
	.db #0xcd	; 205
	.db #0xc7	; 199
	.db #0xc3	; 195
	.db #0xc1	; 193
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x87	; 135
	.db #0x8f	; 143
	.db #0x9b	; 155
	.db #0xb3	; 179
	.db #0xe3	; 227
	.db #0xc3	; 195
	.db #0x83	; 131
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
	.db #0x01	; 1
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0x01	; 1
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
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xfc	; 252
	.db #0xfc	; 252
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
	.db #0xdf	; 223
	.db #0xdf	; 223
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xfb	; 251
	.db #0xfb	; 251
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_TopLeftBorderTile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x1f	; 31
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
_g_VerticalBorderTile:
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
_g_HorizontalBorderTile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_TopRightBorderTile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xf0	; 240
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
_g_BottomLeftBorderTile:
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x1f	; 31
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_BottomRightBorderTile:
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_MartiansTitle1Tile:
	.db #0x88	; 136
	.db #0xd8	; 216
	.db #0xa9	; 169
	.db #0xa8	; 168
	.db #0x89	; 137
	.db #0x8a	; 138
	.db #0x89	; 137
	.db #0x00	; 0
_g_MartiansTitle2Tile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xcb	; 203
	.db #0x2c	; 44
	.db #0xe8	; 232
	.db #0x28	; 40
	.db #0xe8	; 232
	.db #0x00	; 0
_g_MartiansTitle3Tile:
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x38	; 56	'8'
	.db #0x90	; 144
	.db #0x10	; 16
	.db #0x12	; 18
	.db #0x0c	; 12
	.db #0x00	; 0
_g_MartiansTitle4Tile:
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0xc7	; 199
	.db #0x40	; 64
	.db #0x47	; 71	'G'
	.db #0x48	; 72	'H'
	.db #0xe7	; 231
	.db #0x00	; 0
_g_MartiansTitle5Tile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x2c	; 44
	.db #0xb2	; 178
	.db #0xa2	; 162
	.db #0xa2	; 162
	.db #0xa2	; 162
	.db #0x00	; 0
_g_MartiansTitle6Tile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x80	; 128
	.db #0xf0	; 240
	.db #0x08	; 8
	.db #0xf0	; 240
	.db #0x00	; 0
_g_HumansTitle1Tile:
	.db #0x88	; 136
	.db #0x88	; 136
	.db #0x8a	; 138
	.db #0xfa	; 250
	.db #0x8a	; 138
	.db #0x8a	; 138
	.db #0x89	; 137
	.db #0x00	; 0
_g_HumansTitle2Tile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x4d	; 77	'M'
	.db #0x4a	; 74	'J'
	.db #0x4a	; 74	'J'
	.db #0x4a	; 74	'J'
	.db #0xaa	; 170
	.db #0x00	; 0
_g_HumansTitle3Tile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x1c	; 28
	.db #0x82	; 130
	.db #0x9e	; 158
	.db #0xa2	; 162
	.db #0x9e	; 158
	.db #0x00	; 0
_g_HumansTitle4Tile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xb1	; 177
	.db #0xca	; 202
	.db #0x8b	; 139
	.db #0x88	; 136
	.db #0x8b	; 139
	.db #0x00	; 0
_g_HumansTitle5Tile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0x20	; 32
	.db #0xc0	; 192
	.db #0x00	; 0
_g_HumanStatic_1_1Tile:
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0x3f	; 63
_g_HumanStatic_1_2Tile:
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0xfc	; 252
_g_HumanStatic_2_1Tile:
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
_g_HumanStatic_2_2Tile:
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
_g_HumanStatic_3_1Tile:
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x1f	; 31
	.db #0x1f	; 31
	.db #0x1f	; 31
_g_HumanStatic_3_2Tile:
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0xf8	; 248
_g_RunningHumansRTile:
	.db #0x0e	; 14
	.db #0x0e	; 14
	.db #0x0e	; 14
	.db #0x0e	; 14
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x01	; 1
	.db #0x19	; 25
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x19	; 25
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0x98	; 152
	.db #0x98	; 152
	.db #0x80	; 128
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x98	; 152
	.db #0x98	; 152
	.db #0xe0	; 224
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x19	; 25
	.db #0x19	; 25
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0xe0	; 224
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x0f	; 15
	.db #0x0f	; 15
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
_g_RunningHumansLTile:
	.db #0x70	; 112	'p'
	.db #0x70	; 112	'p'
	.db #0x70	; 112	'p'
	.db #0x70	; 112	'p'
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x80	; 128
	.db #0x98	; 152
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x98	; 152
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x19	; 25
	.db #0x19	; 25
	.db #0x01	; 1
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x60	; 96
	.db #0x60	; 96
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
	.db #0x19	; 25
	.db #0x19	; 25
	.db #0x07	; 7
	.db #0x80	; 128
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0x98	; 152
	.db #0x98	; 152
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x07	; 7
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xf0	; 240
	.db #0xf0	; 240
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x0c	; 12
_g_JumpingHumansTile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x1c	; 28
	.db #0x1c	; 28
	.db #0x1c	; 28
	.db #0x1c	; 28
	.db #0x1c	; 28
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x33	; 51	'3'
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xcc	; 204
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0xc3	; 195
	.db #0xc3	; 195
	.db #0x3f	; 63
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0xc3	; 195
	.db #0xc3	; 195
	.db #0xfc	; 252
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_MartianShipsTile:
	.db #0xc1	; 193
	.db #0xc3	; 195
	.db #0xc7	; 199
	.db #0xcd	; 205
	.db #0xd9	; 217
	.db #0xf1	; 241
	.db #0xe1	; 225
	.db #0xc1	; 193
	.db #0x83	; 131
	.db #0xc3	; 195
	.db #0xe3	; 227
	.db #0xb3	; 179
	.db #0x9b	; 155
	.db #0x8f	; 143
	.db #0x87	; 135
	.db #0x83	; 131
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xdf	; 223
	.db #0xdf	; 223
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xfb	; 251
	.db #0xfb	; 251
	.db #0xdd	; 221
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xdd	; 221
	.db #0xbb	; 187
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xbb	; 187
	.db #0xc1	; 193
	.db #0xe1	; 225
	.db #0xf1	; 241
	.db #0xd9	; 217
	.db #0xcd	; 205
	.db #0xc7	; 199
	.db #0xc3	; 195
	.db #0xc1	; 193
	.db #0x83	; 131
	.db #0x87	; 135
	.db #0x8f	; 143
	.db #0x9b	; 155
	.db #0xb3	; 179
	.db #0xe3	; 227
	.db #0xc3	; 195
	.db #0x83	; 131
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x3f	; 63
	.db #0x3f	; 63
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0xdf	; 223
	.db #0xdf	; 223
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xfb	; 251
	.db #0xfb	; 251
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0xc1	; 193
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x83	; 131
	.db #0x83	; 131
	.db #0x83	; 131
_g_SpaceTile:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
_g_GameField:
	.db #0xa2	; 162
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
	.db #0xa3	; 163
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa6	; 166
	.db #0xa7	; 167
	.db #0xa8	; 168
	.db #0xa9	; 169
	.db #0xaa	; 170
	.db #0xab	; 171
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xac	; 172
	.db #0xad	; 173
	.db #0xae	; 174
	.db #0xaf	; 175
	.db #0xb0	; 176
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa4	; 164
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa0	; 160
	.db #0xa3	; 163
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa1	; 161
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0x26	; 38
	.db #0xa1	; 161
	.db #0xa4	; 164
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
	.db #0xa5	; 165
;./martian.c:188: void WaitVBlank()
;	---------------------------------
; Function WaitVBlank
; ---------------------------------
_WaitVBlank::
;./martian.c:192: while (!g_VBlank)
00102$:
	ld	a, (_g_VBlank+0)
	or	a, a
	jr	Z, 00102$
;./martian.c:195: g_VBlank = FALSE;
	ld	hl, #_g_VBlank
	ld	(hl), #0x00
;./martian.c:198: if (!g_6thFrameCount)
	ld	a, (_g_6thFrameCount+0)
	or	a, a
	jr	Z, 00102$
;./martian.c:199: goto wait_loop; // Wait 1 more frame
;./martian.c:201: }
	ret
;./martian.c:204: void VSyncCallback()
;	---------------------------------
; Function VSyncCallback
; ---------------------------------
_VSyncCallback::
;./martian.c:206: g_VBlank = TRUE;
	ld	hl, #_g_VBlank
	ld	(hl), #0x01
;./martian.c:208: g_6thFrameCount++;
	ld	iy, #_g_6thFrameCount
	inc	0 (iy)
;./martian.c:209: if (g_6thFrameCount == 6)
	ld	a, (_g_6thFrameCount+0)
	sub	a, #0x06
	jr	NZ, 00102$
;./martian.c:210: g_6thFrameCount = 0;
	ld	0 (iy), #0x00
00102$:
;./martian.c:212: if (g_6thFrameCount)
	ld	a, (_g_6thFrameCount+0)
	or	a, a
	ret	Z
;./martian.c:214: g_Timer.vBlank++;
	ld	bc, #_g_Timer+0
	ld	a, (bc)
	inc	a
	ld	(bc), a
;./martian.c:215: if(g_Timer.vBlank==60){
	sub	a, #0x3c
	ret	NZ
;./martian.c:216: g_Timer.vBlank=0;
	xor	a, a
	ld	(bc), a
;./martian.c:217: if (g_Timer.seconds==59){
	ld	bc, #_g_Timer + 1
	ld	a, (bc)
	cp	a, #0x3b
	jr	NZ, 00107$
;./martian.c:218: g_Timer.seconds=0;
	xor	a, a
	ld	(bc), a
;./martian.c:219: if (g_Timer.minutes==59){
	ld	bc, #_g_Timer + 2
	ld	a, (bc)
	cp	a, #0x3b
	jr	NZ, 00104$
;./martian.c:220: g_Timer.minutes=0;
	xor	a, a
	ld	(bc), a
;./martian.c:221: g_Timer.houres++;
	ld	bc, #_g_Timer + 3
	ld	a, (bc)
	inc	a
	ld	(bc), a
	ret
00104$:
;./martian.c:224: g_Timer.minutes++;
	inc	a
	ld	(bc), a
	ret
00107$:
;./martian.c:228: g_Timer.seconds++;
	inc	a
	ld	(bc), a
;./martian.c:236: }
	ret
;./martian.c:239: void LoadTiles(){
;	---------------------------------
; Function LoadTiles
; ---------------------------------
_LoadTiles::
;./martian.c:240: VDP_WriteVRAM_16K(g_VerticalBorderTile,TILE_BORDER_VERTICAL*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0508
	ld	hl, #_g_VerticalBorderTile
	call	_VDP_WriteVRAM_16K
;./martian.c:241: VDP_WriteVRAM_16K(g_HorizontalBorderTile,TILE_BORDER_HORIZONTAL*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0500
	ld	hl, #_g_HorizontalBorderTile
	call	_VDP_WriteVRAM_16K
;./martian.c:242: VDP_WriteVRAM_16K(g_TopLeftBorderTile,TILE_BORDER_TOP_LEFT*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0510
	ld	hl, #_g_TopLeftBorderTile
	call	_VDP_WriteVRAM_16K
;./martian.c:243: VDP_WriteVRAM_16K(g_TopRightBorderTile,TILE_BORDER_TOP_RIGHT*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0518
	ld	hl, #_g_TopRightBorderTile
	call	_VDP_WriteVRAM_16K
;./martian.c:244: VDP_WriteVRAM_16K(g_BottomLeftBorderTile,TILE_BORDER_BOTTOM_LEFT*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0520
	ld	hl, #_g_BottomLeftBorderTile
	call	_VDP_WriteVRAM_16K
;./martian.c:245: VDP_WriteVRAM_16K(g_BottomRightBorderTile,TILE_BORDER_BOTTOM_RIGHT*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0528
	ld	hl, #_g_BottomRightBorderTile
	call	_VDP_WriteVRAM_16K
;./martian.c:246: VDP_WriteVRAM_16K(g_MartiansTitle1Tile,TILE_MARTIANS_TITLE_1*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0530
	ld	hl, #_g_MartiansTitle1Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:247: VDP_WriteVRAM_16K(g_MartiansTitle2Tile,TILE_MARTIANS_TITLE_2*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0538
	ld	hl, #_g_MartiansTitle2Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:248: VDP_WriteVRAM_16K(g_MartiansTitle3Tile,TILE_MARTIANS_TITLE_3*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0540
	ld	hl, #_g_MartiansTitle3Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:249: VDP_WriteVRAM_16K(g_MartiansTitle4Tile,TILE_MARTIANS_TITLE_4*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0548
	ld	hl, #_g_MartiansTitle4Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:250: VDP_WriteVRAM_16K(g_MartiansTitle5Tile,TILE_MARTIANS_TITLE_5*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0550
	ld	hl, #_g_MartiansTitle5Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:251: VDP_WriteVRAM_16K(g_MartiansTitle6Tile,TILE_MARTIANS_TITLE_6*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0558
	ld	hl, #_g_MartiansTitle6Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:252: VDP_WriteVRAM_16K(g_HumansTitle1Tile,TILE_HUMANS_TITLE_1*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0560
	ld	hl, #_g_HumansTitle1Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:253: VDP_WriteVRAM_16K(g_HumansTitle2Tile,TILE_HUMANS_TITLE_2*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0568
	ld	hl, #_g_HumansTitle2Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:254: VDP_WriteVRAM_16K(g_HumansTitle3Tile,TILE_HUMANS_TITLE_3*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0570
	ld	hl, #_g_HumansTitle3Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:255: VDP_WriteVRAM_16K(g_HumansTitle4Tile,TILE_HUMANS_TITLE_4*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0578
	ld	hl, #_g_HumansTitle4Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:256: VDP_WriteVRAM_16K(g_HumansTitle5Tile,TILE_HUMANS_TITLE_5*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0580
	ld	hl, #_g_HumansTitle5Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:257: VDP_WriteVRAM_16K(g_HumanStatic_1_1Tile,TILE_HUMAN_STATIC_1_1*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0588
	ld	hl, #_g_HumanStatic_1_1Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:258: VDP_WriteVRAM_16K(g_HumanStatic_1_2Tile,TILE_HUMAN_STATIC_1_2*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0590
	ld	hl, #_g_HumanStatic_1_2Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:259: VDP_WriteVRAM_16K(g_HumanStatic_2_1Tile,TILE_HUMAN_STATIC_2_1*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0598
	ld	hl, #_g_HumanStatic_2_1Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:260: VDP_WriteVRAM_16K(g_HumanStatic_2_2Tile,TILE_HUMAN_STATIC_2_2*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x05a0
	ld	hl, #_g_HumanStatic_2_2Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:261: VDP_WriteVRAM_16K(g_HumanStatic_3_1Tile,TILE_HUMAN_STATIC_3_1*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x05a8
	ld	hl, #_g_HumanStatic_3_1Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:262: VDP_WriteVRAM_16K(g_HumanStatic_3_2Tile,TILE_HUMAN_STATIC_3_2*8,8);	
	ld	hl, #0x0008
	push	hl
	ld	de, #0x05b0
	ld	hl, #_g_HumanStatic_3_2Tile
	call	_VDP_WriteVRAM_16K
;./martian.c:263: VDP_WriteVRAM_16K(g_JumpingHumansTile,TILE_HUMAN_JUMPING_1_1_1*8,144);
	ld	hl, #0x0090
	push	hl
	ld	de, #0x05b8
	ld	hl, #_g_JumpingHumansTile
	call	_VDP_WriteVRAM_16K
;./martian.c:264: VDP_WriteVRAM_16K(g_RunningHumansRTile,TILE_HUMAN_RUNNING_R_1_1_1*8,144);
	ld	hl, #0x0090
	push	hl
	ld	de, #0x0650
	ld	hl, #_g_RunningHumansRTile
	call	_VDP_WriteVRAM_16K
;./martian.c:265: VDP_WriteVRAM_16K(g_RunningHumansLTile,TILE_HUMAN_RUNNING_L_1_1_1*8,144);
	ld	hl, #0x0090
	push	hl
	ld	de, #0x06e0
	ld	hl, #_g_RunningHumansLTile
	call	_VDP_WriteVRAM_16K
;./martian.c:266: VDP_WriteVRAM_16K(g_MartianShipsTile,TILE_MARTIAN_SHIPS*8,128);
	ld	hl, #0x0080
	push	hl
	ld	de, #0x0780
	ld	hl, #_g_MartianShipsTile
	call	_VDP_WriteVRAM_16K
;./martian.c:267: VDP_WriteVRAM_16K(g_SpaceTile,TILE_SPACE*8,8);
	ld	hl, #0x0008
	push	hl
	ld	de, #0x0130
	ld	hl, #_g_SpaceTile
	call	_VDP_WriteVRAM_16K
;./martian.c:269: }
	ret
;./martian.c:272: void ChangeNumberFontOffset(bool status){
;	---------------------------------
; Function ChangeNumberFontOffset
; ---------------------------------
_ChangeNumberFontOffset::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	dec	sp
	ld	c, a
;./martian.c:273: if(status==TRUE){
	dec	c
	jr	NZ, 00130$
;./martian.c:274: for(u8 i=48;i<58;i++){
	ld	-1 (ix), #0x30
00112$:
	ld	a, -1 (ix)
	sub	a, #0x3a
	jr	NC, 00120$
;./martian.c:275: for(signed char b=6;b>=0;b--){
	ld	c, #0x06
00109$:
;./martian.c:276: VDP_Poke_16K(VDP_Peek_16K(i*8+b),i*8+b+1);
	ld	l, -1 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
;./martian.c:275: for(signed char b=6;b>=0;b--){
	bit	7, c
	jr	NZ, 00101$
;./martian.c:276: VDP_Poke_16K(VDP_Peek_16K(i*8+b),i*8+b+1);
	ld	a, c
	ld	e, a
	rlca
	sbc	a, a
	ld	d, a
	add	hl, de
	ex	(sp), hl
	pop	de
	push	de
	inc	de
	pop	hl
	push	hl
	call	_VDP_Peek_16K
	call	_VDP_Poke_16K
;./martian.c:275: for(signed char b=6;b>=0;b--){
	dec	c
	jp	00109$
00101$:
;./martian.c:278: VDP_Poke_16K(0x00,i*8);
	ex	de, hl
	xor	a, a
	call	_VDP_Poke_16K
;./martian.c:274: for(u8 i=48;i<58;i++){
	inc	-1 (ix)
	jp	00112$
;./martian.c:282: for(u8 i=48;i<58;i++){
00130$:
	ld	c, #0x30
00118$:
	ld	a, c
	sub	a, #0x3a
	jr	NC, 00120$
;./martian.c:283: for(u8 b=1;b<8;b++){
	ld	b, #0x01
00115$:
;./martian.c:284: VDP_Poke_16K(VDP_Peek_16K(i*8+b),i*8+b-1);
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	-2 (ix), l
	ld	-1 (ix), h
;./martian.c:283: for(u8 b=1;b<8;b++){
	ld	a, b
	sub	a, #0x08
	jr	NC, 00103$
;./martian.c:284: VDP_Poke_16K(VDP_Peek_16K(i*8+b),i*8+b-1);
	ld	e, b
	ld	d, #0x00
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	add	hl, de
	ld	e, l
	ld	d, h
	dec	de
	call	_VDP_Peek_16K
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	ld	a, l
	call	_VDP_Poke_16K
	pop	bc
;./martian.c:283: for(u8 b=1;b<8;b++){
	inc	b
	jp	00115$
00103$:
;./martian.c:286: VDP_Poke_16K(0x00,i*8+7);
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	ld	de, #0x0007
	add	hl, de
	ex	de, hl
	xor	a, a
	call	_VDP_Poke_16K
;./martian.c:282: for(u8 i=48;i<58;i++){
	inc	c
	jp	00118$
00120$:
;./martian.c:290: }
	ld	sp, ix
	pop	ix
	ret
;./martian.c:293: void PrintTileAt(u8 x, u8 y, u8 tile){
;	---------------------------------
; Function PrintTileAt
; ---------------------------------
_PrintTileAt::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	c, a
;./martian.c:294: u16 pos=VRAM_LAYOUT_TABLE+y*32+x;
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
;./martian.c:295: VDP_Poke_16K(tile,pos);
	ld	a, 4 (ix)
	call	_VDP_Poke_16K
;./martian.c:296: }
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;./martian.c:299: void InitScreen(){
;	---------------------------------
; Function InitScreen
; ---------------------------------
_InitScreen::
;./martian.c:300: VDP_SetMode(VDP_MODE_GRAPHIC1);
	ld	a, #0x02
	call	_VDP_SetMode
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:715: inline void VDP_SetColor(u8 color) { VDP_RegWrite(7, color); }
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x07
	call	_VDP_RegWrite
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1078: inline void VDP_SetSpriteFlag(u8 flag) { VDP_RegWriteBakMask(1, (u8)~(R01_ST|R01_MAG), flag); }
	ld	a, #0x02
	push	af
	inc	sp
	ld	l, #0xfc
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;./martian.c:303: for(u8 i=0;i<32;i++){
	ld	c, #0x00
00105$:
	ld	a, c
	sub	a, #0x20
	ret	NC
;./martian.c:304: VDP_Poke_16K(GAME_COLOR,VRAM_COLOR_TABLE+i);
	ld	e, c
	xor	a, a
	add	a, #0x20
	ld	d, a
	ld	a, #0xc0
	call	_VDP_Poke_16K
;./martian.c:303: for(u8 i=0;i<32;i++){
	inc	c
;./martian.c:306: }
	jp	00105$
;./martian.c:309: void PutHumanOnScreen(u8 id, u8 shape){
;	---------------------------------
; Function PutHumanOnScreen
; ---------------------------------
_PutHumanOnScreen::
	ld	c, a
	ld	b, l
;./martian.c:310: PrintTileAt(1+2*id,20,shape);
	sla	c
	ld	e, c
	inc	e
	push	bc
	push	de
	push	bc
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:311: PrintTileAt(2+2*id,20,shape+1);
	ld	a, b
	inc	a
	inc	c
	inc	c
	push	bc
	push	de
	push	af
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:312: PrintTileAt(1+2*id,21,shape+2);
	ld	a, b
	inc	a
	inc	a
	push	bc
	push	de
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:313: PrintTileAt(2+2*id,21,shape+3);
	ld	a, b
	inc	a
	inc	a
	inc	a
	push	bc
	push	de
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:314: PrintTileAt(1+2*id,22,shape+4);
	ld	a, b
	inc	a
	inc	a
	inc	a
	inc	a
	push	bc
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PrintTileAt
	pop	bc
;./martian.c:315: PrintTileAt(2+2*id,22,shape+5);
	ld	a, b
	add	a, #0x05
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
;./martian.c:316: }
	ret
;./martian.c:319: void GameScreenRedraw(){
;	---------------------------------
; Function GameScreenRedraw
; ---------------------------------
_GameScreenRedraw::
;./martian.c:320: VDP_WriteVRAM_16K((u8 *)g_GameScreenRamBuffer,VRAM_LAYOUT_TABLE,768);
	ld	hl, #0x0300
	push	hl
	ld	de, #0x1800
	ld	hl, #_g_GameScreenRamBuffer
	call	_VDP_WriteVRAM_16K
;./martian.c:321: }
	ret
;./martian.c:324: void InitVDP(){
;	---------------------------------
; Function InitVDP
; ---------------------------------
_InitVDP::
;./martian.c:325: VDP_SetLayoutTable(VRAM_LAYOUT_TABLE);
	ld	hl, #0x1800
	call	_VDP_SetLayoutTable
;./martian.c:326: VDP_SetColorTable(VRAM_COLOR_TABLE);
	ld	hl, #0x2000
	call	_VDP_SetColorTable
;./martian.c:327: VDP_SetPatternTable(VRAM_PATTERN_TABLE);
	ld	hl, #0x0000
	call	_VDP_SetPatternTable
;./martian.c:328: VDP_SetSpritePatternTable(VRAM_SPRITE_PATTERN);
	ld	hl, #0x3800
	call	_VDP_SetSpritePatternTable
;./martian.c:329: VDP_SetSpriteAttributeTable(VRAM_SPRITE_ATTRIBUTE);
	ld	hl, #0x1b00
;./martian.c:330: }
	jp	_VDP_SetSpriteAttributeTable
;./martian.c:333: void LoadSprites(){
;	---------------------------------
; Function LoadSprites
; ---------------------------------
_LoadSprites::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	hl, #-6
	add	hl, sp
	ld	sp, hl
;./martian.c:334: VDP_LoadSpritePattern(g_HumanShipSprite,0,4);
	ld	hl, #0x400
	push	hl
	ld	hl, #_g_HumanShipSprite
	call	_VDP_LoadSpritePattern
;./martian.c:335: VDP_LoadSpritePattern(g_BulletSprite,4,4);
	ld	hl, #0x404
	push	hl
	ld	hl, #_g_BulletSprite
	call	_VDP_LoadSpritePattern
;./martian.c:336: for(u8 i=0;i<4;i++){
	ld	-1 (ix), #0x00
00106$:
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	NC, 00101$
;./martian.c:337: VDP_LoadSpritePattern(g_MartianShip1Sprites[i],8+(4*i),4);
	ld	a, -1 (ix)
	ld	-2 (ix), a
	sla	-2 (ix)
	sla	-2 (ix)
	ld	a, -2 (ix)
	add	a, #0x08
	ld	-4 (ix), a
	ld	a, -1 (ix)
	ld	-3 (ix), a
	ld	-2 (ix), #0x00
	ld	a, -3 (ix)
	ld	-6 (ix), a
	ld	a, -2 (ix)
	ld	-5 (ix), a
	ld	b, #0x05
00163$:
	sla	-6 (ix)
	rl	-5 (ix)
	djnz	00163$
	ld	a, #<(_g_MartianShip1Sprites)
	add	a, -6 (ix)
	ld	-3 (ix), a
	ld	a, #>(_g_MartianShip1Sprites)
	adc	a, -5 (ix)
	ld	-2 (ix), a
	ld	h, #0x04
	ld	l, -4 (ix)
	push	hl
	ld	l, -3 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, -2 (ix)
;	spillPairReg hl
;	spillPairReg hl
	call	_VDP_LoadSpritePattern
;./martian.c:336: for(u8 i=0;i<4;i++){
	inc	-1 (ix)
	jp	00106$
00101$:
;./martian.c:339: for(u8 i=0;i<4;i++){
	ld	c, #0x00
00109$:
;./martian.c:340: VDP_LoadSpritePattern(g_MartianShip2Sprites[i],24+(4*i),4);
	ld	a,c
	cp	a,#0x04
	jr	NC, 00102$
	add	a, a
	add	a, a
	add	a, #0x18
	ld	b, a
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
	ld	de, #_g_MartianShip2Sprites
	add	hl, de
	push	bc
	ld	a, #0x04
	push	af
	inc	sp
	push	bc
	inc	sp
	call	_VDP_LoadSpritePattern
	pop	bc
;./martian.c:339: for(u8 i=0;i<4;i++){
	inc	c
	jp	00109$
00102$:
;./martian.c:342: for(u8 i=0;i<10;i++){
	ld	-1 (ix), #0x00
00112$:
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	NC, 00103$
;./martian.c:343: VDP_LoadSpritePattern(g_BulletSprite,40+(4*i),4);
	ld	a, -1 (ix)
	add	a, a
	add	a, a
	add	a, #0x28
	ld	h, #0x04
;	spillPairReg hl
;	spillPairReg hl
	push	hl
	inc	sp
	push	af
	inc	sp
	ld	hl, #_g_BulletSprite
	call	_VDP_LoadSpritePattern
;./martian.c:342: for(u8 i=0;i<10;i++){
	inc	-1 (ix)
	jp	00112$
00103$:
;./martian.c:345: for(u8 i=0;i<5;i++){
	ld	c, #0x00
00115$:
;./martian.c:346: VDP_LoadSpritePattern(g_Explosion,80+(4*i),4);
	ld	a,c
	cp	a,#0x05
	jr	NC, 00117$
	add	a, a
	add	a, a
	add	a, #0x50
	push	bc
	ld	h, #0x04
;	spillPairReg hl
;	spillPairReg hl
	push	hl
	inc	sp
	push	af
	inc	sp
	ld	hl, #_g_Explosion
	call	_VDP_LoadSpritePattern
	pop	bc
;./martian.c:345: for(u8 i=0;i<5;i++){
	inc	c
	jp	00115$
00117$:
;./martian.c:349: }
	ld	sp, ix
	pop	ix
	ret
;./martian.c:352: void PutSprite(u8 x, u8 y, u8 id){
;	---------------------------------
; Function PutSprite
; ---------------------------------
_PutSprite::
	push	ix
	ld	ix,#0
	add	ix,sp
	dec	sp
	ld	e, a
	ld	-1 (ix), l
;./martian.c:353: u8 color=0x0c;
	ld	d, #0x0c
;./martian.c:354: if(id==1){
	ld	a, 4 (ix)
	dec	a
	jr	NZ, 00102$
;./martian.c:355: color=0x03;
	ld	d, #0x03
00102$:
;./martian.c:357: if(id>1 && id<10){
	ld	a, #0x01
	sub	a, 4 (ix)
	jr	NC, 00107$
	ld	a, 4 (ix)
	sub	a, #0x0a
	jr	NC, 00107$
;./martian.c:359: VDP_HideSprite(id-4);
	ld	c, 4 (ix)
;./martian.c:358: if(id>5){
	ld	a, #0x05
	sub	a, 4 (ix)
	jr	NC, 00104$
;./martian.c:359: VDP_HideSprite(id-4);
	ld	a, c
	add	a, #0xfc
	ld	c, a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
	push	de
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_VDP_SetSpritePositionY
	pop	de
;./martian.c:359: VDP_HideSprite(id-4);
	jp	00107$
00104$:
;./martian.c:362: VDP_HideSprite(id+4);
	inc	c
	inc	c
	inc	c
	inc	c
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
	push	de
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_VDP_SetSpritePositionY
	pop	de
;./martian.c:362: VDP_HideSprite(id+4);
00107$:
;./martian.c:366: VDP_SetSpriteSM1(id,x,y,4*id,color);
	ld	c, 4 (ix)
	ld	a, c
	add	a, a
	add	a, a
	push	de
	inc	sp
	push	af
	inc	sp
	ld	a, -1 (ix)
	push	af
	inc	sp
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_VDP_SetSpriteSM1
;./martian.c:368: }
	inc	sp
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;./martian.c:371: void RemoveMartianShips(){
;	---------------------------------
; Function RemoveMartianShips
; ---------------------------------
_RemoveMartianShips::
;./martian.c:372: for(u8 i=2;i<10;i++){
	ld	c, #0x02
00104$:
	ld	a, c
	sub	a, #0x0a
	ret	NC
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
	push	bc
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_VDP_SetSpritePositionY
	pop	bc
;./martian.c:372: for(u8 i=2;i<10;i++){
	inc	c
;./martian.c:375: }
	jp	00104$
;./martian.c:378: u8 GetFirstMartianHideShip(){
;	---------------------------------
; Function GetFirstMartianHideShip
; ---------------------------------
_GetFirstMartianHideShip::
;./martian.c:379: for(u8 i=0;i<4;i++){
	ld	bc, #0x0
00105$:
	ld	a, b
	sub	a, #0x04
	jr	NC, 00103$
;./martian.c:380: if(g_MartianShip[i].locationY==208){
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_g_MartianShip
	add	hl, de
	inc	hl
	ld	a, (hl)
	sub	a, #0xd0
	jr	NZ, 00106$
;./martian.c:381: return i;
	ld	a, c
	ret
00106$:
;./martian.c:379: for(u8 i=0;i<4;i++){
	inc	b
	ld	c, b
	jp	00105$
00103$:
;./martian.c:384: return 255;
	ld	a, #0xff
;./martian.c:385: }
	ret
;./martian.c:388: u8 GetMartianShipsOnScreen(){
;	---------------------------------
; Function GetMartianShipsOnScreen
; ---------------------------------
_GetMartianShipsOnScreen::
;./martian.c:390: for(u8 i=0;i<4;i++){
	ld	bc, #0x0
00105$:
	ld	a, b
	sub	a, #0x04
	jr	NC, 00103$
;./martian.c:391: if(g_MartianShip[i].locationY!=208){
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_g_MartianShip
	add	hl, de
	inc	hl
	ld	a, (hl)
	sub	a, #0xd0
	jr	Z, 00106$
;./martian.c:392: c++;
	inc	c
00106$:
;./martian.c:390: for(u8 i=0;i<4;i++){
	inc	b
	jp	00105$
00103$:
;./martian.c:395: return c;
	ld	a, c
;./martian.c:396: }
	ret
;./martian.c:399: void RunningHumanLoop(signed char direction,u8 finalPosition){
;	---------------------------------
; Function RunningHumanLoop
; ---------------------------------
_RunningHumanLoop::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	push	af
	dec	sp
	ld	-3 (ix), a
	ld	-4 (ix), l
;./martian.c:401: u8 shapeCounter=0;
	ld	-2 (ix), #0x00
;./martian.c:402: switch (direction)
	ld	a, -3 (ix)
	inc	a
	jr	Z, 00101$
	ld	a, -3 (ix)
	dec	a
	jp	Z,00110$
	jp	00119$
;./martian.c:404: case -1:
00101$:
;./martian.c:405: shape=TILE_HUMAN_RUNNING_R_1_1_1;
	ld	-5 (ix), #0xca
;./martian.c:406: for(u8 i=29;i>=finalPosition;i--){
	ld	-1 (ix), #0x1d
00126$:
	ld	a, -1 (ix)
	sub	a, -4 (ix)
	jp	C, 00119$
;./martian.c:408: TimerReset();
	call	_TimerReset
00123$:
;./martian.c:410: if(g_Timer.vBlank==3){
	ld	a, (#_g_Timer + 0)
	sub	a, #0x03
	jr	NZ, 00123$
;./martian.c:415: PrintTileAt(i+2,20,TILE_SPACE);
	ld	b, -1 (ix)
;./martian.c:414: if(i<29){
	ld	a, -1 (ix)
	sub	a, #0x1d
	jr	NC, 00106$
;./martian.c:415: PrintTileAt(i+2,20,TILE_SPACE);
	ld	c, b
	inc	c
	inc	c
	push	bc
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	bc
;./martian.c:416: PrintTileAt(i+2,21,TILE_SPACE);
	push	bc
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	bc
;./martian.c:417: PrintTileAt(i+2,22,TILE_SPACE);
	push	bc
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	bc
00106$:
;./martian.c:419: PrintTileAt(i,20,shape);
	push	bc
	ld	a, -5 (ix)
	push	af
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -1 (ix)
	call	_PrintTileAt
	pop	bc
;./martian.c:420: PrintTileAt(i+1,20,shape+1);
	ld	c, -5 (ix)
	ld	a, c
	inc	a
	inc	b
	push	bc
	push	af
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_PrintTileAt
	pop	bc
;./martian.c:421: PrintTileAt(i,21,shape+2);
	ld	a, c
	inc	a
	inc	a
	push	bc
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -1 (ix)
	call	_PrintTileAt
	pop	bc
;./martian.c:422: PrintTileAt(i+1,21,shape+3);
	ld	a, c
	inc	a
	inc	a
	inc	a
	push	bc
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_PrintTileAt
	pop	bc
;./martian.c:423: PrintTileAt(i,22,shape+4);
	ld	a, c
	inc	a
	inc	a
	inc	a
	inc	a
	push	bc
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -1 (ix)
	call	_PrintTileAt
	pop	bc
;./martian.c:424: PrintTileAt(i+1,22,shape+5);
	ld	a, c
	add	a, #0x05
	push	bc
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_PrintTileAt
	pop	bc
;./martian.c:425: shape+=6;
	ld	a, c
	add	a, #0x06
	ld	-5 (ix), a
;./martian.c:426: shapeCounter++;
	inc	-2 (ix)
;./martian.c:427: if(shapeCounter>2){
	ld	a, #0x02
	sub	a, -2 (ix)
	jr	NC, 00127$
;./martian.c:428: shapeCounter=0;
	ld	-2 (ix), #0x00
;./martian.c:429: shape=TILE_HUMAN_RUNNING_R_1_1_1;
	ld	-5 (ix), #0xca
00127$:
;./martian.c:406: for(u8 i=29;i>=finalPosition;i--){
	dec	-1 (ix)
	jp	00126$
;./martian.c:434: case 1:
00110$:
;./martian.c:435: shape=TILE_HUMAN_RUNNING_L_1_1_1;
;./martian.c:436: for(u8 i=1;i<=finalPosition;i++){
	ld	bc, #0x1dc
00131$:
	ld	a, -4 (ix)
	sub	a, b
	jp	C, 00119$
;./martian.c:438: TimerReset();
	push	bc
	call	_TimerReset
	pop	bc
00128$:
;./martian.c:440: if(g_Timer.vBlank==3){
	ld	a, (#_g_Timer + 0)
	sub	a, #0x03
	jr	NZ, 00128$
;./martian.c:445: PrintTileAt(i-1,20,TILE_SPACE);
	ld	e, b
;./martian.c:444: if(i>1){
	ld	a, #0x01
	sub	a, b
	jr	NC, 00115$
;./martian.c:445: PrintTileAt(i-1,20,TILE_SPACE);
	ld	d, e
	dec	d
	push	bc
	push	de
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, d
	call	_PrintTileAt
	pop	de
	push	de
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, d
	call	_PrintTileAt
	pop	de
	push	de
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, d
	call	_PrintTileAt
	pop	de
	pop	bc
00115$:
;./martian.c:449: PrintTileAt(i,20,shape+1);
	ld	d, c
	ld	a, d
	inc	a
	push	bc
	push	de
	push	af
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:450: PrintTileAt(i+1,20,shape);
	inc	e
	push	bc
	push	de
	ld	a, c
	push	af
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:451: PrintTileAt(i,21,shape+3);
	ld	a, d
	inc	a
	inc	a
	inc	a
	push	bc
	push	de
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:452: PrintTileAt(i+1,21,shape+2);
	ld	a, d
	inc	a
	inc	a
	push	bc
	push	de
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:453: PrintTileAt(i,22,shape+5);
	ld	a, d
	add	a, #0x05
	push	bc
	push	de
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, b
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:454: PrintTileAt(i+1,22,shape+4);
	ld	a, d
	inc	a
	inc	a
	inc	a
	inc	a
	push	bc
	push	de
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PrintTileAt
	pop	de
	pop	bc
;./martian.c:455: shape+=6;
	ld	a, d
	add	a, #0x06
	ld	c, a
;./martian.c:456: shapeCounter++;
	inc	-2 (ix)
;./martian.c:457: if(shapeCounter>2){
	ld	a, #0x02
	sub	a, -2 (ix)
	jr	NC, 00132$
;./martian.c:458: shapeCounter=0;
	ld	-2 (ix), #0x00
;./martian.c:459: shape=TILE_HUMAN_RUNNING_L_1_1_1;
	ld	c, #0xdc
00132$:
;./martian.c:436: for(u8 i=1;i<=finalPosition;i++){
	inc	b
	jp	00131$
;./martian.c:463: }
00119$:
;./martian.c:464: TimerReset();
	call	_TimerReset
00133$:
;./martian.c:466: if(g_Timer.vBlank==3){
	ld	a, (#_g_Timer + 0)
	sub	a, #0x03
	jr	NZ, 00133$
;./martian.c:470: PrintTileAt(finalPosition,20,TILE_SPACE);
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -4 (ix)
	call	_PrintTileAt
;./martian.c:471: PrintTileAt(finalPosition,21,TILE_SPACE);
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -4 (ix)
	call	_PrintTileAt
;./martian.c:472: PrintTileAt(finalPosition,22,TILE_SPACE);
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -4 (ix)
	call	_PrintTileAt
;./martian.c:473: PrintTileAt(finalPosition+1,20,TILE_SPACE);
	ld	c, -4 (ix)
	inc	c
	push	bc
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	bc
;./martian.c:474: PrintTileAt(finalPosition+1,21,TILE_SPACE);
	push	bc
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
	pop	bc
;./martian.c:475: PrintTileAt(finalPosition+1,22,TILE_SPACE);
	ld	a, #0x26
	push	af
	inc	sp
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PrintTileAt
;./martian.c:476: }
	ld	sp, ix
	pop	ix
	ret
;./martian.c:479: u8 GameLoop(u8 selectedLevel){
;	---------------------------------
; Function GameLoop
; ---------------------------------
_GameLoop::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	hl, #-81
	add	hl, sp
	ld	sp, hl
	ld	-4 (ix), a
;./martian.c:481: u8 martianShipsMovDelay=1;
	ld	-5 (ix), #0x01
;./martian.c:482: u8 martians=0;
	ld	-29 (ix), #0x00
;./martian.c:483: u8 humans=15;
	ld	-28 (ix), #0x0f
;./martian.c:484: u8 martianBombsFrequency=0;
	ld	-27 (ix), #0x00
;./martian.c:485: u8 bombs=0;
	ld	-1 (ix), #0x00
;./martian.c:487: u8 maxBombs=0;
	ld	-26 (ix), #0x00
;./martian.c:489: u8 bombSpeedTimer=3;
	ld	-3 (ix), #0x03
;./martian.c:491: u8 endGame=0;
	ld	-25 (ix), #0x00
;./martian.c:492: u8 weaponRepairTime=0;
	ld	-24 (ix), #0x00
;./martian.c:493: u8 weaponRepairTimeTimer=0;
	ld	-23 (ix), #0x00
;./martian.c:497: for(u8 i=0;i<10;i++){
	ld	-2 (ix), #0x00
00296$:
	ld	a, -2 (ix)
	sub	a, #0x0a
	jr	NC, 00101$
;./martian.c:498: activeBombs[i][0]=0;
	ld	c, -2 (ix)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	ld	-9 (ix), l
	ld	-8 (ix), h
	ex	de,hl
	ld	hl, #7
	add	hl, sp
	add	hl, de
	ld	-7 (ix), l
	ld	-6 (ix), h
	ld	(hl), #0x00
;./martian.c:499: activeBombs[i][1]=208;
	ld	e, -9 (ix)
	ld	d, -8 (ix)
	ld	hl, #7
	add	hl, sp
	add	hl, de
;	spillPairReg hl
;	spillPairReg hl
	ld	e, l
	ld	d, h
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	ld	(hl), #0xd0
;./martian.c:500: activeBombs[i][2]=0;
	inc	de
	inc	de
	xor	a, a
	ld	(de), a
;./martian.c:497: for(u8 i=0;i<10;i++){
	inc	-2 (ix)
	jp	00296$
00101$:
;./martian.c:503: ChangeNumberFontOffset(TRUE);
	ld	a, #0x01
	call	_ChangeNumberFontOffset
;./martian.c:505: g_HumanShip.bulletActive=FALSE;
	ld	hl, #(_g_HumanShip + 5)
	ld	(hl), #0x00
;./martian.c:509: Mem_Copy(&g_GameField[0],&g_GameScreenRamBuffer[0][0],768);
	ld	de, #_g_GameScreenRamBuffer
	ld	hl, #_g_GameField
	ld	bc, #0x0300
	ldir
;./martian.c:513: GameScreenRedraw();
	call	_GameScreenRedraw
;./martian.c:517: g_HumanShip.location=104;
	ld	hl, #_g_HumanShip
	ld	(hl), #0x68
;./martian.c:518: g_HumanShip.currentDirection=0;
	ld	hl, #(_g_HumanShip + 1)
	ld	(hl), #0x00
;./martian.c:519: g_HumanShip.bulletLocationY=208;
	ld	hl, #(_g_HumanShip + 4)
	ld	(hl), #0xd0
;./martian.c:523: RemoveMartianShips();
	call	_RemoveMartianShips
;./martian.c:527: switch(selectedLevel){
	ld	a, -4 (ix)
	dec	a
	jr	Z, 00102$
	ld	a, -4 (ix)
	sub	a, #0x02
	jr	Z, 00103$
	ld	a, -4 (ix)
	sub	a, #0x03
	jr	Z, 00104$
	jp	00105$
;./martian.c:528: case 1:
00102$:
;./martian.c:529: martianBombsFrequency=10;
	ld	-27 (ix), #0x0a
;./martian.c:530: martians=15;
	ld	-29 (ix), #0x0f
;./martian.c:531: maxBombs=6;
	ld	-26 (ix), #0x06
;./martian.c:532: weaponRepairTime=3;
	ld	-24 (ix), #0x03
;./martian.c:533: break;
	jp	00105$
;./martian.c:534: case 2:
00103$:
;./martian.c:535: martianBombsFrequency=15;
	ld	-27 (ix), #0x0f
;./martian.c:536: martians=18;
	ld	-29 (ix), #0x12
;./martian.c:537: maxBombs=8;
	ld	-26 (ix), #0x08
;./martian.c:538: weaponRepairTime=4;
	ld	-24 (ix), #0x04
;./martian.c:539: break;
	jp	00105$
;./martian.c:540: case 3:
00104$:
;./martian.c:541: martianBombsFrequency=20;
	ld	-27 (ix), #0x14
;./martian.c:542: martians=20;
	ld	-29 (ix), #0x14
;./martian.c:543: maxBombs=10;
	ld	-26 (ix), #0x0a
;./martian.c:544: weaponRepairTime=5;
	ld	-24 (ix), #0x05
;./martian.c:546: }
00105$:
;./martian.c:550: PrintNumberAt(30,1,martians);
	ld	a, -29 (ix)
	push	af
	inc	sp
	ld	l, #0x01
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x1e
	call	_PrintNumberAt
;./martian.c:551: PrintNumberAt(30,2,humans);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	l, #0x02
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x1e
	call	_PrintNumberAt
;./martian.c:553: for(u8 i=0;i<15;i++){
	ld	-7 (ix), #0x06
	ld	-6 (ix), #0x07
	ld	-2 (ix), #0x00
00299$:
	ld	a, -2 (ix)
	sub	a, #0x0f
	jr	NC, 00109$
;./martian.c:554: if(i%2==0){
	bit	0, -2 (ix)
	jr	NZ, 00107$
;./martian.c:555: RunningHumanLoop(-1,1+2*finalPosR);
	ld	a, -6 (ix)
	ld	-8 (ix), a
	sla	-8 (ix)
	ld	l, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	inc	l
	ld	a, #0xff
	call	_RunningHumanLoop
;./martian.c:556: PutHumanOnScreen(finalPosR,TILE_HUMAN_STATIC_1_1);
	ld	l, #0xb1
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -6 (ix)
	call	_PutHumanOnScreen
;./martian.c:557: finalPosR++;
	inc	-6 (ix)
	jp	00108$
00107$:
;./martian.c:560: RunningHumanLoop(1,1+2*finalPosL);
	ld	a, -7 (ix)
	ld	-8 (ix), a
	sla	-8 (ix)
	ld	l, -8 (ix)
;	spillPairReg hl
;	spillPairReg hl
	inc	l
	ld	a, #0x01
	call	_RunningHumanLoop
;./martian.c:561: PutHumanOnScreen(finalPosL,TILE_HUMAN_STATIC_1_1);
	ld	l, #0xb1
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -7 (ix)
	call	_PutHumanOnScreen
;./martian.c:562: finalPosL--;
	dec	-7 (ix)
00108$:
;./martian.c:564: g_HumanPositions[i]=10+16*i;
	ld	a, #<(_g_HumanPositions)
	add	a, -2 (ix)
	ld	c, a
	ld	a, #>(_g_HumanPositions)
	adc	a, #0x00
	ld	b, a
	ld	a, -2 (ix)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	add	a, #0x0a
	ld	(bc), a
;./martian.c:553: for(u8 i=0;i<15;i++){
	inc	-2 (ix)
	jp	00299$
00109$:
;./martian.c:568: PutSprite(g_HumanShip.location,145,SPRITE_HUMAN_SHIP);
	ld	hl, #_g_HumanShip
	ld	c, (hl)
	xor	a, a
	push	af
	inc	sp
	ld	l, #0x91
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PutSprite
;./martian.c:570: for(u8 i=0;i<4;i++){
	ld	c, #0x00
00302$:
	ld	a, c
	sub	a, #0x04
	jr	NC, 00110$
;./martian.c:571: g_MartianShip[i].active=i+2;
	ld	e, c
	ld	d, #0x00
	ex	de, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ex	de, hl
	ld	hl, #_g_MartianShip
	add	hl, de
	ex	de, hl
	ld	hl, #0x0004
	add	hl, de
	ld	b, c
	ld	a, b
	inc	a
	inc	a
	ld	(hl), a
;./martian.c:572: g_MartianShip[i].old=i+6;
	ld	hl, #0x0005
	add	hl, de
	ld	a, b
	add	a, #0x06
	ld	(hl), a
;./martian.c:573: g_MartianShip[i].locationY=208;
	inc	de
	ld	a, #0xd0
	ld	(de), a
;./martian.c:570: for(u8 i=0;i<4;i++){
	inc	c
	jp	00302$
00110$:
;./martian.c:576: for(u8 i=0;i<15;i++){
	ld	c, #0x00
00305$:
	ld	a, c
	sub	a, #0x0f
	jr	NC, 00444$
;./martian.c:577: humanExplosions[i]=0;
	ld	e, c
	ld	d, #0x00
	ld	hl, #37
	add	hl, sp
	add	hl, de
	ld	(hl), #0x00
;./martian.c:576: for(u8 i=0;i<15;i++){
	inc	c
	jp	00305$
00444$:
00346$:
;./martian.c:581: u8 martiansOnScreen=GetMartianShipsOnScreen();
	call	_GetMartianShipsOnScreen
	ld	-8 (ix), a
;./martian.c:583: if(weaponRepairTimeTimer>0){
	ld	a, -23 (ix)
	or	a, a
	jr	Z, 00367$
;./martian.c:584: if(g_Timer.seconds>=weaponRepairTimeTimer){
	ld	a, (#(_g_Timer + 1) + 0)
	sub	a, -23 (ix)
	jr	C, 00367$
;./martian.c:585: weaponRepairTimeTimer=0;
	ld	-23 (ix), #0x00
;./martian.c:588: for(u8 i=0;i<5;i++){
00367$:
	ld	-2 (ix), #0x00
00308$:
	ld	a, -2 (ix)
	sub	a, #0x05
	jr	NC, 00120$
;./martian.c:589: if(humanExplosions[i]>0){
	ld	e, -2 (ix)
	ld	d, #0x00
	ld	hl, #37
	add	hl, sp
	add	hl, de
	ld	-10 (ix), l
	ld	-9 (ix), h
	ld	a, (hl)
	ld	-6 (ix), a
	or	a, a
	jr	Z, 00309$
;./martian.c:590: humanExplosions[i]--;
	dec	-6 (ix)
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	ld	a, -6 (ix)
	ld	(hl), a
;./martian.c:591: if(humanExplosions[i]==0){
	ld	a, -6 (ix)
	or	a, a
	jr	NZ, 00309$
;./martian.c:592: VDP_HideSprite(SPRITE_EXPLOSION+i);
	ld	a, -2 (ix)
	ld	-6 (ix), a
	add	a, #0x14
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
;	spillPairReg hl
;	spillPairReg hl
	ld	l, #0xd5
	call	_VDP_SetSpritePositionY
;./martian.c:592: VDP_HideSprite(SPRITE_EXPLOSION+i);
00309$:
;./martian.c:588: for(u8 i=0;i<5;i++){
	inc	-2 (ix)
	jp	00308$
00120$:
;./martian.c:596: if(bombSpeedTimer>=bombSpeed){
	ld	a, -3 (ix)
	sub	a, #0x03
	jp	C, 00149$
;./martian.c:597: bombSpeedTimer=0;
	ld	-3 (ix), #0x00
;./martian.c:598: for(u8 b=0;b<10;b++){
	ld	a, -28 (ix)
	ld	-2 (ix), a
	ld	-7 (ix), #0x00
00320$:
	ld	a, -7 (ix)
	sub	a, #0x0a
	jp	NC, 00472$
;./martian.c:599: if(activeBombs[b][1]!=208){
	ld	c, -7 (ix)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	ld	-10 (ix), l
	ld	-9 (ix), h
	ex	de,hl
	ld	hl, #7
	add	hl, sp
	add	hl, de
	ld	-12 (ix), l
	ld	-11 (ix), h
	ld	a, -12 (ix)
	add	a, #0x01
	ld	-14 (ix), a
	ld	a, -11 (ix)
	adc	a, #0x00
	ld	-13 (ix), a
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	a, (hl)
	ld	-6 (ix), a
	sub	a, #0xd0
	jp	Z,00321$
;./martian.c:600: PutSprite(activeBombs[b][0],activeBombs[b][1],activeBombs[b][2]);
	ld	e, -12 (ix)
	ld	d, -11 (ix)
	inc	de
	inc	de
	ld	a, (de)
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	c, (hl)
	push	de
	push	af
	inc	sp
	ld	l, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PutSprite
	pop	de
;./martian.c:602: activeBombs[b][1]++;
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	a, (hl)
	inc	a
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	(hl), a
;./martian.c:603: if(activeBombs[b][1]!=208){
	sub	a, #0xd0
	jp	Z,00321$
;./martian.c:604: if(activeBombs[b][1]>170){
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	c, (hl)
	ld	a, #0xaa
	sub	a, c
	jr	NC, 00141$
;./martian.c:605: activeBombs[b][1]=208;
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	(hl), #0xd0
;./martian.c:606: VDP_HideSprite(activeBombs[b][2]);
	ld	a, (de)
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
;	spillPairReg hl
;	spillPairReg hl
	ld	l, #0xd5
	call	_VDP_SetSpritePositionY
;./martian.c:607: bombs--;
	dec	-1 (ix)
	jp	00321$
00141$:
;./martian.c:610: if(activeBombs[b][1]>145){
	ld	a, #0x91
	sub	a, c
	jp	NC, 00321$
;./martian.c:611: if(weaponRepairTimeTimer==0 && activeBombs[b][0]+10>=g_HumanShip.location && activeBombs[b][0]+10<=g_HumanShip.location+16){
	ld	a, -23 (ix)
	or	a, a
	jp	NZ, 00134$
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	c, (hl)
	ld	b, #0x00
	ld	hl, #0x000a
	add	hl, bc
	ex	de, hl
;./martian.c:568: PutSprite(g_HumanShip.location,145,SPRITE_HUMAN_SHIP);
	ld	a, (#_g_HumanShip + 0)
;./martian.c:611: if(weaponRepairTimeTimer==0 && activeBombs[b][0]+10>=g_HumanShip.location && activeBombs[b][0]+10<=g_HumanShip.location+16){
	ld	c, a
	ld	b, #0x00
	ld	a, e
	sub	a, c
	ld	a, d
	sbc	a, b
	jp	PO, 00932$
	xor	a, #0x80
00932$:
	jp	M, 00134$
	ld	hl, #0x0010
	add	hl, bc
	ld	a, l
	sub	a, e
	ld	a, h
	sbc	a, d
	jp	PO, 00933$
	xor	a, #0x80
00933$:
	jp	M, 00134$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	xor	a, a
	call	_VDP_SetSpritePositionY
;./martian.c:613: VDP_HideSprite(activeBombs[b][2]);
	ld	e, -10 (ix)
	ld	d, -9 (ix)
	ld	hl, #7
	add	hl, sp
	add	hl, de
;	spillPairReg hl
;	spillPairReg hl
	ld	e, l
	ld	d, h
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	c, (hl)
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
	push	de
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_VDP_SetSpritePositionY
	pop	de
;./martian.c:614: g_HumanShip.currentDirection=0;
	ld	hl, #(_g_HumanShip + 1)
	ld	(hl), #0x00
;./martian.c:615: activeBombs[b][1]=208;
	inc	de
	ld	a, #0xd0
	ld	(de), a
;./martian.c:616: bombs--;
	dec	-1 (ix)
;./martian.c:617: for(u8 z=0;z<5;z++){
	ld	bc, #0x0
00311$:
	ld	a, b
	sub	a, #0x05
	jp	NC, 00321$
;./martian.c:618: if(humanExplosions[z]==0){
	ld	e, b
	ld	d, #0x00
	ld	hl, #37
	add	hl, sp
	add	hl, de
	ld	a, (hl)
	or	a, a
	jr	NZ, 00312$
;./martian.c:619: humanExplosions[z]=10;
	ld	(hl), #0x0a
;./martian.c:620: PutSprite(g_HumanShip.location+3,145,SPRITE_EXPLOSION+z);
	ld	a, c
	add	a, #0x14
	ld	e, a
	ld	a, (#_g_HumanShip + 0)
	add	a, #0x03
	ld	c, a
	ld	a, e
	push	af
	inc	sp
	ld	l, #0x91
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PutSprite
;./martian.c:621: TimerReset();
	call	_TimerReset
;./martian.c:622: weaponRepairTimeTimer=weaponRepairTime;
	ld	a, -24 (ix)
	ld	-23 (ix), a
;./martian.c:623: break;
	jp	00321$
00312$:
;./martian.c:617: for(u8 z=0;z<5;z++){
	inc	b
	ld	c, b
	jp	00311$
00134$:
;./martian.c:629: for(u8 i=0;i<15;i++){
	ld	-14 (ix), #0x00
	ld	-6 (ix), #0x00
00317$:
	ld	a, -6 (ix)
	sub	a, #0x0f
	jp	NC, 00321$
;./martian.c:630: if(activeBombs[b][0]+10>=g_HumanPositions[i] && activeBombs[b][0]+10<=g_HumanPositions[i]+14){
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	c, (hl)
	ld	b, #0x00
	ld	hl, #0x000a
	add	hl, bc
	ex	de, hl
	ld	a, #<(_g_HumanPositions)
	add	a, -6 (ix)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #>(_g_HumanPositions)
	adc	a, #0x00
	ld	h, a
	ld	c, (hl)
	ld	b, #0x00
	ld	a, e
	sub	a, c
	ld	a, d
	sbc	a, b
	jp	PO, 00934$
	xor	a, #0x80
00934$:
	jp	M, 00318$
	ld	hl, #0x000e
	add	hl, bc
	ld	a, l
	sub	a, e
	ld	a, h
	sbc	a, d
	jp	PO, 00935$
	xor	a, #0x80
00935$:
	jp	M, 00318$
;./martian.c:631: VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+20*32+1+i*2);
	ld	l, -14 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	ld	c, l
	ld	b, h
	ld	hl, #0x1a81
	add	hl, bc
	push	bc
	ex	de, hl
	ld	a, #0x26
	call	_VDP_Poke_16K
	pop	bc
;./martian.c:632: VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+20*32+2+i*2);
	ld	hl, #0x1a82
	add	hl, bc
	push	bc
	ex	de, hl
	ld	a, #0x26
	call	_VDP_Poke_16K
	pop	bc
;./martian.c:633: VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+21*32+1+i*2);
	ld	hl, #0x1aa1
	add	hl, bc
	push	bc
	ex	de, hl
	ld	a, #0x26
	call	_VDP_Poke_16K
	pop	bc
;./martian.c:634: VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+21*32+2+i*2);
	ld	hl, #0x1aa2
	add	hl, bc
	push	bc
	ex	de, hl
	ld	a, #0x26
	call	_VDP_Poke_16K
	pop	bc
;./martian.c:635: VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+22*32+1+i*2);
	ld	hl, #0x1ac1
	add	hl, bc
	push	bc
	ex	de, hl
	ld	a, #0x26
	call	_VDP_Poke_16K
	pop	bc
;./martian.c:636: VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+22*32+2+i*2);
	ld	hl, #0x1ac2
	add	hl, bc
	ex	de, hl
	ld	a, #0x26
	call	_VDP_Poke_16K
;./martian.c:638: activeBombs[b][1]=208;
	ld	e, -10 (ix)
	ld	d, -9 (ix)
	ld	hl, #7
	add	hl, sp
	add	hl, de
;	spillPairReg hl
;	spillPairReg hl
	ld	-13 (ix), l
	ld	-12 (ix), h
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	ld	(hl), #0xd0
;./martian.c:640: for(u8 z=0;z<5;z++){
	ld	-11 (ix), #0x00
	ld	-6 (ix), #0x00
00314$:
	ld	a, -6 (ix)
	sub	a, #0x05
	jr	NC, 00126$
;./martian.c:641: if(humanExplosions[z]==0){
	ld	e, -6 (ix)
	ld	d, #0x00
	ld	hl, #37
	add	hl, sp
	add	hl, de
	ld	-10 (ix), l
	ld	-9 (ix), h
	ld	a, (hl)
	or	a, a
	jr	NZ, 00315$
;./martian.c:642: humanExplosions[z]=10;
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	ld	(hl), #0x0a
;./martian.c:643: PutSprite(i*2*8,168,SPRITE_EXPLOSION+z);
	ld	a, -11 (ix)
	add	a, #0x14
	ld	b, a
	ld	a, -14 (ix)
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	ld	c, a
	push	bc
	inc	sp
	ld	l, #0xa8
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PutSprite
;./martian.c:644: break;
	jp	00126$
00315$:
;./martian.c:640: for(u8 z=0;z<5;z++){
	inc	-6 (ix)
	ld	a, -6 (ix)
	ld	-11 (ix), a
	jp	00314$
00126$:
;./martian.c:648: g_HumanPositions[i]=0;
	ld	a, #<(_g_HumanPositions)
	add	a, -14 (ix)
	ld	c, a
	ld	a, #>(_g_HumanPositions)
	adc	a, #0x00
	ld	b, a
	xor	a, a
	ld	(bc), a
;./martian.c:649: VDP_HideSprite(activeBombs[b][2]);
	ld	l, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, -12 (ix)
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0xd5
	call	_VDP_SetSpritePositionY
;./martian.c:650: bombs--;
	dec	-1 (ix)
;./martian.c:651: humans--;
	dec	-2 (ix)
;./martian.c:652: PrintNumberAt(30,2,humans);
	ld	a, -2 (ix)
	push	af
	inc	sp
	ld	l, #0x02
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x1e
	call	_PrintNumberAt
;./martian.c:653: if(humans==0){
	ld	a, -2 (ix)
	or	a, a
	jr	NZ, 00321$
;./martian.c:655: endGame=1;
	ld	-25 (ix), #0x01
;./martian.c:657: break;
	jp	00321$
00318$:
;./martian.c:629: for(u8 i=0;i<15;i++){
	inc	-6 (ix)
	ld	a, -6 (ix)
	ld	-14 (ix), a
	jp	00317$
00321$:
;./martian.c:598: for(u8 b=0;b<10;b++){
	inc	-7 (ix)
	jp	00320$
00472$:
	ld	a, -2 (ix)
	ld	-28 (ix), a
00149$:
;./martian.c:669: if(endGame!=0){
	ld	a, -25 (ix)
	or	a, a
	jr	Z, 00157$
;./martian.c:670: bool canExit=TRUE;
	ld	-9 (ix), #0x01
;./martian.c:671: for(u8 i=0;i<5;i++){
	ld	-2 (ix), #0x00
00323$:
	ld	a, -2 (ix)
	sub	a, #0x05
	jr	NC, 00152$
;./martian.c:672: if(humanExplosions[i]>0){
	ld	e, -2 (ix)
	ld	d, #0x00
	ld	hl, #37
	add	hl, sp
	add	hl, de
	ld	-7 (ix), l
	ld	-6 (ix), h
	ld	a, (hl)
	or	a, a
	jr	Z, 00324$
;./martian.c:673: canExit=FALSE;
	ld	-9 (ix), #0x00
;./martian.c:674: break;
	jp	00152$
00324$:
;./martian.c:671: for(u8 i=0;i<5;i++){
	inc	-2 (ix)
	jp	00323$
00152$:
;./martian.c:677: if(canExit==TRUE){
	ld	a, -9 (ix)
	dec	a
	jr	NZ, 00157$
;./martian.c:678: for(u8 i=0;i<30;i++){
	ld	-1 (ix), #0x00
00326$:
	ld	a, -1 (ix)
	sub	a, #0x1e
	jr	NC, 00153$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -1 (ix)
	call	_VDP_SetSpritePositionY
;./martian.c:678: for(u8 i=0;i<30;i++){
	inc	-1 (ix)
	jp	00326$
00153$:
;./martian.c:681: ChangeNumberFontOffset(FALSE);
	xor	a, a
	call	_ChangeNumberFontOffset
;./martian.c:682: break;
	jp	00275$
00157$:
;./martian.c:685: bombSpeedTimer++;
	inc	-3 (ix)
;./martian.c:687: if(g_Timer.vBlank%5==0){
	ld	a, (#_g_Timer + 0)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	de, #0x0005
	call	__modsint
	ld	a, d
	or	a, e
	jp	NZ, 00273$
;./martian.c:688: if(martians>martiansOnScreen && martiansOnScreen<4){
	ld	a, -8 (ix)
	sub	a, -29 (ix)
	jp	NC, 00177$
	ld	a, -8 (ix)
	sub	a, #0x04
	jp	NC, 00177$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	call	_Math_GetRandom8
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	de, #0x00ff
	call	__modsint
	ld	a, e
;./martian.c:689: if(Math_GetRandomRange8(0,255)<2){
	sub	a, #0x02
	jp	NC, 00177$
;./martian.c:690: u8 martianShipId=GetFirstMartianHideShip();
	call	_GetFirstMartianHideShip
;./martian.c:691: if(martianShipId!=255){
	ld	-9 (ix), a
	inc	a
	jp	Z,00177$
;./martian.c:692: bool altitudeOk=FALSE;
	ld	-8 (ix), #0x00
;./martian.c:693: while(altitudeOk==FALSE){
00163$:
;./martian.c:703: g_MartianShip[martianShipId].locationY=martianShipAltitudes[Math_GetRandomRange8(0,69)/10];
	ld	l, -9 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	-7 (ix), l
	ld	-6 (ix), h
;./martian.c:693: while(altitudeOk==FALSE){
	ld	a, -8 (ix)
	or	a, a
	jp	NZ, 00165$
;./martian.c:694: altitudeOk=TRUE;
	ld	-8 (ix), #0x01
;./martian.c:696: martianShipAltitudes[0]=8;
	ld	-81 (ix), #0x08
;./martian.c:697: martianShipAltitudes[1]=18;
	ld	-80 (ix), #0x12
;./martian.c:698: martianShipAltitudes[2]=28;
	ld	-79 (ix), #0x1c
;./martian.c:699: martianShipAltitudes[3]=38;
	ld	-78 (ix), #0x26
;./martian.c:700: martianShipAltitudes[4]=48;
	ld	-77 (ix), #0x30
;./martian.c:701: martianShipAltitudes[5]=68;
	ld	-76 (ix), #0x44
;./martian.c:702: martianShipAltitudes[6]=78;
	ld	-75 (ix), #0x4e
;./martian.c:703: g_MartianShip[martianShipId].locationY=martianShipAltitudes[Math_GetRandomRange8(0,69)/10];
	ld	a, #<(_g_MartianShip)
	add	a, -7 (ix)
	ld	c, a
	ld	a, #>(_g_MartianShip)
	adc	a, -6 (ix)
	ld	b, a
	inc	bc
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	push	bc
	call	_Math_GetRandom8
	pop	bc
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	ld	de, #0x0045
	call	__modsint
	pop	bc
;./martian.c:703: g_MartianShip[martianShipId].locationY=martianShipAltitudes[Math_GetRandomRange8(0,69)/10];
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	ld	de, #0x000a
	call	__divsint
	pop	bc
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	a, (hl)
	ld	(bc), a
;./martian.c:705: for (u8 i=0;i<4;i++){
	ld	e, #0x00
00329$:
	ld	a, e
	sub	a, #0x04
	jr	NC, 00163$
;./martian.c:706: if(i!=martianShipId){
	ld	a, -9 (ix)
	sub	a, e
	jr	Z, 00330$
;./martian.c:707: if(g_MartianShip[martianShipId].locationY==g_MartianShip[i].locationY){
	ld	a, (bc)
	ld	-2 (ix), a
	ld	-7 (ix), e
	ld	-6 (ix), #0x00
	ld	l, e
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, #<(_g_MartianShip)
	add	a, l
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #>(_g_MartianShip)
	adc	a, h
	ld	h, a
	inc	hl
	ld	a,-2 (ix)
	sub	a,(hl)
	jr	NZ, 00330$
;./martian.c:708: altitudeOk=FALSE;
	ld	-8 (ix), #0x00
;./martian.c:709: break;
	jp	00163$
00330$:
;./martian.c:705: for (u8 i=0;i<4;i++){
	inc	e
	jp	00329$
00165$:
;./martian.c:716: g_MartianShip[martianShipId].changeShapeTimer=0;
	ld	a, #<(_g_MartianShip)
	add	a, -7 (ix)
	ld	c, a
	ld	a, #>(_g_MartianShip)
	adc	a, -6 (ix)
	ld	b, a
	ld	hl, #0x0006
	add	hl, bc
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
;./martian.c:717: g_MartianShip[martianShipId].directionChanged=FALSE;
	ld	e, c
	ld	d, b
	inc	de
	inc	de
	inc	de
	xor	a, a
	ld	(de), a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	push	bc
	call	_Math_GetRandom8
	pop	bc
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	ld	de, #0x0064
	call	__modsint
	pop	bc
;./martian.c:726: g_MartianShip[martianShipId].currentDirection=-1;
	ld	hl, #0x0002
	add	hl, bc
	ld	-7 (ix), l
	ld	-6 (ix), h
;./martian.c:718: if(Math_GetRandomRange8(0,100)<50){
	ld	a, e
	sub	a, #0x32
	jr	NC, 00170$
;./martian.c:719: if(g_MartianShip[martianShipId].locationY<28){
	ld	e, c
	ld	d, b
	inc	de
	ld	a, (de)
	sub	a, #0x1c
	jr	NC, 00167$
;./martian.c:720: g_MartianShip[martianShipId].locationX=160;
	ld	a, #0xa0
	ld	(bc), a
	jp	00168$
00167$:
;./martian.c:723: g_MartianShip[martianShipId].locationX=232;
	ld	a, #0xe8
	ld	(bc), a
00168$:
;./martian.c:726: g_MartianShip[martianShipId].currentDirection=-1;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), #0xff
	jp	00177$
00170$:
;./martian.c:729: g_MartianShip[martianShipId].locationX=6;
	ld	a, #0x06
	ld	(bc), a
;./martian.c:730: g_MartianShip[martianShipId].currentDirection=1;
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	(hl), #0x01
00177$:
;./martian.c:737: martianShipsMovDelay++;
	ld	a, -5 (ix)
	inc	a
	ld	-22 (ix), a
;./martian.c:738: if(weaponRepairTimeTimer==0){
	ld	a, -23 (ix)
	or	a, a
	jr	NZ, 00194$
;./martian.c:739: switch(GetControllerDirection()){
	call	_GetControllerDirection
	cp	a, #0x03
	jr	Z, 00181$
	cp	a, #0x05
	jr	Z, 00179$
	sub	a, #0x07
	jr	Z, 00180$
	jp	00182$
;./martian.c:740: case CONTROLLER_DIRECTION_DOWN:
00179$:
;./martian.c:741: g_HumanShip.currentDirection=0;
	ld	hl, #(_g_HumanShip + 1)
	ld	(hl), #0x00
;./martian.c:742: break;
	jp	00182$
;./martian.c:743: case CONTROLLER_DIRECTION_LEFT:
00180$:
;./martian.c:744: g_HumanShip.currentDirection=-1;
	ld	hl, #(_g_HumanShip + 1)
	ld	(hl), #0xff
;./martian.c:745: break;
	jp	00182$
;./martian.c:746: case CONTROLLER_DIRECTION_RIGHT:
00181$:
;./martian.c:747: g_HumanShip.currentDirection=1;
	ld	hl, #(_g_HumanShip + 1)
	ld	(hl), #0x01
;./martian.c:749: }
00182$:
;./martian.c:750: if(g_HumanShip.location>232){
	ld	hl, #_g_HumanShip
	ld	c, (hl)
	ld	a, #0xe8
	sub	a, c
	jr	NC, 00186$
;./martian.c:751: g_HumanShip.location=232;
	ld	hl, #_g_HumanShip
	ld	(hl), #0xe8
;./martian.c:752: if(g_HumanShip.currentDirection!=0){
	ld	a, (#(_g_HumanShip + 1) + 0)
	or	a, a
	jr	Z, 00186$
;./martian.c:753: g_HumanShip.currentDirection=-1;
	ld	hl, #(_g_HumanShip + 1)
	ld	(hl), #0xff
00186$:
;./martian.c:756: if(g_HumanShip.location<10){
	ld	a, (#_g_HumanShip + 0)
	sub	a, #0x0a
	jr	NC, 00190$
;./martian.c:757: g_HumanShip.location=10;
	ld	hl, #_g_HumanShip
	ld	(hl), #0x0a
;./martian.c:758: if(g_HumanShip.currentDirection!=0){
	ld	a, (#(_g_HumanShip + 1) + 0)
	or	a, a
	jr	Z, 00190$
;./martian.c:759: g_HumanShip.currentDirection=1;
	ld	hl, #(_g_HumanShip + 1)
	ld	(hl), #0x01
00190$:
;./martian.c:762: g_HumanShip.location=g_HumanShip.location+g_HumanShip.currentDirection;
	ld	hl, #_g_HumanShip
	ld	c, (hl)
	ld	a, (#(_g_HumanShip + 1) + 0)
	add	a, c
	ld	(#_g_HumanShip),a
;./martian.c:763: if(weaponRepairTimeTimer==0){
	ld	a, -23 (ix)
	or	a, a
	jr	NZ, 00194$
;./martian.c:764: PutSprite(g_HumanShip.location,145,SPRITE_HUMAN_SHIP);
	ld	hl, #_g_HumanShip
	ld	c, (hl)
	xor	a, a
	push	af
	inc	sp
	ld	l, #0x91
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PutSprite
00194$:
;./martian.c:769: if(martianShipsMovDelay==1){
	ld	a, -22 (ix)
	dec	a
	jp	NZ,00240$
;./martian.c:772: for(u8 i=0;i<4;i++){
	ld	a, -1 (ix)
	ld	-2 (ix), a
	ld	-1 (ix), #0x00
00338$:
	ld	a, -1 (ix)
	sub	a, #0x04
	jp	NC, 00471$
;./martian.c:776: if(g_MartianShip[i].locationY!=208){
	ld	a, -1 (ix)
	ld	-21 (ix), a
	ld	-20 (ix), #0x00
	ld	a, -21 (ix)
	ld	-6 (ix), a
	ld	a, -20 (ix)
	ld	-5 (ix), a
	ld	b, #0x03
00947$:
	sla	-6 (ix)
	rl	-5 (ix)
	djnz	00947$
	ld	a, -6 (ix)
	add	a, #<(_g_MartianShip)
	ld	-19 (ix), a
	ld	a, -5 (ix)
	adc	a, #>(_g_MartianShip)
	ld	-18 (ix), a
	ld	a, -19 (ix)
	add	a, #0x01
	ld	-17 (ix), a
	ld	a, -18 (ix)
	adc	a, #0x00
	ld	-16 (ix), a
	ld	l, -17 (ix)
	ld	h, -16 (ix)
	ld	a, (hl)
	sub	a, #0xd0
	jp	Z,00339$
;./martian.c:777: g_MartianShip[i].locationX=g_MartianShip[i].locationX+g_MartianShip[i].currentDirection;
	ld	l, -19 (ix)
	ld	h, -18 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	ld	a, -19 (ix)
	add	a, #0x02
	ld	-8 (ix), a
	ld	a, -18 (ix)
	adc	a, #0x00
	ld	-7 (ix), a
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	a, (hl)
	ld	-6 (ix), a
	ld	a, -5 (ix)
	add	a, -6 (ix)
	ld	l, -19 (ix)
	ld	h, -18 (ix)
	ld	(hl), a
;./martian.c:778: if(g_MartianShip[i].currentDirection<0){
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	c, (hl)
;./martian.c:777: g_MartianShip[i].locationX=g_MartianShip[i].locationX+g_MartianShip[i].currentDirection;
	ld	l, -19 (ix)
	ld	h, -18 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
;./martian.c:778: if(g_MartianShip[i].currentDirection<0){
	bit	7, c
	jr	Z, 00205$
;./martian.c:779: if(g_MartianShip[i].locationX<=4){
	ld	a, #0x04
	sub	a, -5 (ix)
	jp	C, 00206$
;./martian.c:780: g_MartianShip[i].locationY=208;
	ld	l, -17 (ix)
	ld	h, -16 (ix)
	ld	(hl), #0xd0
;./martian.c:781: VDP_HideSprite(g_MartianShip[i].active);
	ld	a, -19 (ix)
	ld	-6 (ix), a
	ld	a, -18 (ix)
	ld	-5 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	de, #0x0004
	add	hl, de
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0xd5
	call	_VDP_SetSpritePositionY
;./martian.c:781: VDP_HideSprite(g_MartianShip[i].active);
	jp	00206$
00205$:
;./martian.c:786: if(g_MartianShip[i].locationX>=232){
	ld	a, -5 (ix)
	sub	a, #0xe8
	jr	C, 00202$
;./martian.c:787: g_MartianShip[i].locationY=208;
	ld	l, -17 (ix)
	ld	h, -16 (ix)
	ld	(hl), #0xd0
;./martian.c:788: VDP_HideSprite(g_MartianShip[i].active);
	ld	a, -19 (ix)
	ld	-6 (ix), a
	ld	a, -18 (ix)
	ld	-5 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	de, #0x0004
	add	hl, de
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0xd5
	call	_VDP_SetSpritePositionY
;./martian.c:788: VDP_HideSprite(g_MartianShip[i].active);
	jp	00206$
00202$:
;./martian.c:791: if(g_MartianShip[i].locationY<28){
	ld	l, -17 (ix)
	ld	h, -16 (ix)
	ld	a, (hl)
	sub	a, #0x1c
	jr	NC, 00206$
;./martian.c:792: if(g_MartianShip[i].locationX>=160){
	ld	a, -5 (ix)
	sub	a, #0xa0
	jr	C, 00206$
;./martian.c:793: g_MartianShip[i].locationY=208;
	ld	l, -17 (ix)
	ld	h, -16 (ix)
	ld	(hl), #0xd0
;./martian.c:794: VDP_HideSprite(g_MartianShip[i].active);
	ld	c, -19 (ix)
	ld	b, -18 (ix)
	ld	hl, #4
	add	hl, bc
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0xd5
	call	_VDP_SetSpritePositionY
;./martian.c:794: VDP_HideSprite(g_MartianShip[i].active);
00206$:
;./martian.c:799: g_MartianShip[i].changeShapeTimer++;
	ld	a, -19 (ix)
	ld	-15 (ix), a
	ld	a, -18 (ix)
	ld	-14 (ix), a
	ld	a, -19 (ix)
	add	a, #0x06
	ld	-6 (ix), a
	ld	a, -18 (ix)
	adc	a, #0x00
	ld	-5 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	inc	bc
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), c
	inc	hl
	ld	(hl), b
;./martian.c:800: if(g_MartianShip[i].directionChanged==FALSE){
	ld	c, -19 (ix)
	ld	b, -18 (ix)
	inc	bc
	inc	bc
	inc	bc
	ld	a, (bc)
	or	a, a
	jr	NZ, 00214$
;./martian.c:801: if(g_MartianShip[i].locationX==50 || g_MartianShip[i].locationX==100 || g_MartianShip[i].locationX==150){
	ld	l, -19 (ix)
	ld	h, -18 (ix)
	ld	a, (hl)
	cp	a, #0x32
	jr	Z, 00209$
	cp	a, #0x64
	jr	Z, 00209$
	sub	a, #0x96
	jr	NZ, 00214$
00209$:
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	push	bc
	call	_Math_GetRandom8
	pop	bc
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	ld	de, #0x0063
	call	__modsint
	pop	bc
	ld	a, e
;./martian.c:802: if(Math_GetRandomRange8(0,99)<25){
	sub	a, #0x19
	jr	NC, 00214$
;./martian.c:803: g_MartianShip[i].directionChanged=TRUE;
	ld	a, #0x01
	ld	(bc), a
;./martian.c:804: g_MartianShip[i].currentDirection=g_MartianShip[i].currentDirection*-1;
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	a, (hl)
	neg
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	(hl), a
00214$:
;./martian.c:809: if(g_MartianShip[i].changeShapeTimer>=5){
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	ld	a, c
	sub	a, #0x05
	ld	a, b
	sbc	a, #0x00
	jp	C, 00219$
;./martian.c:810: VDP_HideSprite(g_MartianShip[i].active);
	ld	a, -19 (ix)
	add	a, #0x04
	ld	-13 (ix), a
	ld	a, -18 (ix)
	adc	a, #0x00
	ld	-12 (ix), a
	ld	l, -13 (ix)
	ld	h, -12 (ix)
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
;	spillPairReg hl
;	spillPairReg hl
	ld	a, (hl)
	ld	l, #0xd5
	call	_VDP_SetSpritePositionY
;./martian.c:812: g_MartianShip[i].changeShapeTimer=0;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
;./martian.c:813: if(g_MartianShip[i].active==i+6){
	ld	l, -13 (ix)
	ld	h, -12 (ix)
	ld	c, (hl)
	ld	a, -21 (ix)
	add	a, #0x06
	ld	-11 (ix), a
	ld	a, -20 (ix)
	adc	a, #0x00
	ld	-10 (ix), a
	ld	-9 (ix), c
	ld	-8 (ix), #0x00
;./martian.c:814: g_MartianShip[i].active=i+2;
	ld	a, -1 (ix)
	ld	-7 (ix), a
;./martian.c:815: g_MartianShip[i].old=i+6;
	ld	a, -19 (ix)
	add	a, #0x05
	ld	-6 (ix), a
	ld	a, -18 (ix)
	adc	a, #0x00
	ld	-5 (ix), a
;./martian.c:814: g_MartianShip[i].active=i+2;
	ld	c, -7 (ix)
	inc	c
	inc	c
;./martian.c:815: g_MartianShip[i].old=i+6;
	ld	a, -7 (ix)
	add	a, #0x06
	ld	b, a
;./martian.c:813: if(g_MartianShip[i].active==i+6){
	ld	a, -9 (ix)
	sub	a, -11 (ix)
	jr	NZ, 00216$
	ld	a, -8 (ix)
	sub	a, -10 (ix)
	jr	NZ, 00216$
;./martian.c:814: g_MartianShip[i].active=i+2;
	ld	l, -13 (ix)
	ld	h, -12 (ix)
	ld	(hl), c
;./martian.c:815: g_MartianShip[i].old=i+6;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), b
	jp	00219$
00216$:
;./martian.c:818: g_MartianShip[i].active=i+6;
	ld	l, -13 (ix)
	ld	h, -12 (ix)
	ld	(hl), b
;./martian.c:819: g_MartianShip[i].old=i+2;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), c
00219$:
;./martian.c:823: if(g_MartianShip[i].locationY!=208 && (g_MartianShip[i].active==i+2 || g_MartianShip[i].active==i+6)){
	ld	a, -17 (ix)
	ld	-6 (ix), a
	ld	a, -16 (ix)
	ld	-5 (ix), a
	ld	l, -17 (ix)
	ld	h, -16 (ix)
	ld	c, (hl)
	ld	a, c
	sub	a, #0xd0
	jp	Z,00339$
	ld	e, -19 (ix)
	ld	d, -18 (ix)
	ld	hl, #4
	add	hl, de
	ld	b, (hl)
	ld	l, -21 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, -20 (ix)
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	e, b
	ld	d, #0x00
	cp	a, a
	sbc	hl, de
	jr	Z, 00232$
	ld	a, -21 (ix)
	add	a, #0x06
	ld	-8 (ix), a
	ld	a, -20 (ix)
	adc	a, #0x00
	ld	-7 (ix), a
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	cp	a, a
	sbc	hl, de
	jp	NZ,00339$
00232$:
;./martian.c:824: PutSprite(g_MartianShip[i].locationX,g_MartianShip[i].locationY,g_MartianShip[i].active);
	ld	l, -19 (ix)
	ld	h, -18 (ix)
	ld	e, (hl)
	push	bc
	inc	sp
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, e
	call	_PutSprite
;./martian.c:827: if(bombs<maxBombs){
	ld	a, -2 (ix)
	sub	a, -26 (ix)
	jp	NC, 00339$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	call	_Math_GetRandom8
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	de, #0x0064
	call	__modsint
;./martian.c:828: if(Math_GetRandomRange8(0,100)<martianBombsFrequency){
	ld	a, e
	sub	a, -27 (ix)
	jp	NC, 00339$
;./martian.c:829: signed char bombId=-1;
	ld	-13 (ix), #0xff
;./martian.c:830: for(u8 b=0;b<10;b++){
	ld	-10 (ix), #0x00
	ld	c, -1 (ix)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	hl, #7
	add	hl, sp
	add	hl, bc
	ld	-9 (ix), l
	ld	-8 (ix), h
	ld	-7 (ix), #0x00
00332$:
	ld	a, -7 (ix)
	sub	a, #0x0a
	jr	NC, 00224$
;./martian.c:831: if(activeBombs[i][1]==208){
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	inc	hl
	ld	a, (hl)
	sub	a, #0xd0
	jr	NZ, 00333$
;./martian.c:833: bombId=b;
	ld	a, -10 (ix)
	ld	-13 (ix), a
;./martian.c:834: break;
	jp	00224$
00333$:
;./martian.c:830: for(u8 b=0;b<10;b++){
	inc	-7 (ix)
	ld	a, -7 (ix)
	ld	-10 (ix), a
	jp	00332$
00224$:
;./martian.c:839: for(u8 s=0;s<10;s++){
	ld	-12 (ix), #0x00
	ld	-7 (ix), #0x00
00335$:
	ld	a, -7 (ix)
	sub	a, #0x0a
	jr	NC, 00227$
;./martian.c:840: if(activeBombs[s][1]==208){
	ld	c, -7 (ix)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	ld	-11 (ix), l
	ld	-10 (ix), h
	ex	de,hl
	ld	hl, #7
	add	hl, sp
	add	hl, de
	ld	-9 (ix), l
	ld	-8 (ix), h
	inc	hl
	ld	a, (hl)
	sub	a, #0xd0
	jr	NZ, 00336$
;./martian.c:841: activeBombs[bombId][2]=s+10;
	ld	c, -13 (ix)
	ld	a, c
	rlca
	sbc	a, a
	ld	b, a
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	ld	-8 (ix), l
	ld	-7 (ix), h
	ex	de,hl
	ld	hl, #7
	add	hl, sp
	add	hl, de
	ld	-10 (ix), l
	ld	-9 (ix), h
	ld	a, -10 (ix)
	add	a, #0x02
	ld	-8 (ix), a
	ld	a, -9 (ix)
	adc	a, #0x00
	ld	-7 (ix), a
	ld	a, -12 (ix)
	add	a, #0x0a
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	(hl), a
;./martian.c:842: break;
	jp	00227$
00336$:
;./martian.c:839: for(u8 s=0;s<10;s++){
	inc	-7 (ix)
	ld	a, -7 (ix)
	ld	-12 (ix), a
	jp	00335$
00227$:
;./martian.c:845: activeBombs[bombId][1]=g_MartianShip[i].locationY+8;
	ld	c, -13 (ix)
	ld	a, c
	rlca
	sbc	a, a
	ld	b, a
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	hl, #7
	add	hl, sp
	add	hl, bc
	ld	-10 (ix), l
	ld	-9 (ix), h
	ld	a, -10 (ix)
	add	a, #0x01
	ld	-8 (ix), a
	ld	a, -9 (ix)
	adc	a, #0x00
	ld	-7 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	add	a, #0x08
	ld	-5 (ix), a
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
;./martian.c:846: activeBombs[bombId][0]=g_MartianShip[i].locationX;
	ld	l, -15 (ix)
	ld	h, -14 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	ld	l, -10 (ix)
	ld	h, -9 (ix)
	ld	a, -5 (ix)
	ld	(hl), a
;./martian.c:847: bombs++;
	inc	-2 (ix)
00339$:
;./martian.c:772: for(u8 i=0;i<4;i++){
	inc	-1 (ix)
	jp	00338$
00471$:
	ld	a, -2 (ix)
	ld	-1 (ix), a
00240$:
;./martian.c:856: martianShipsMovDelay++;
	ld	a, -22 (ix)
	inc	a
	ld	-5 (ix), a
;./martian.c:857: if(martianShipsMovDelay>1){
	ld	a, #0x01
	sub	a, -5 (ix)
	jp	NC, 00346$
;./martian.c:858: martianShipsMovDelay=0;
	ld	-5 (ix), #0x00
	jp	00346$
00273$:
;./martian.c:862: if(g_Timer.vBlank%1==0){
	xor	a, a
	ld	c, a
	or	a, c
	jp	NZ, 00346$
;./martian.c:863: if(g_HumanShip.bulletActive==FALSE){
	ld	a, (#(_g_HumanShip + 5) + 0)
	or	a, a
	jr	NZ, 00268$
;./martian.c:864: if(weaponRepairTimeTimer==0 && CheckControllerTriggerButtonPressed()){
	ld	a, -23 (ix)
	or	a, a
	jp	NZ, 00346$
	call	_CheckControllerTriggerButtonPressed
	or	a, a
	jp	Z, 00346$
;./martian.c:865: g_HumanShip.bulletActive=TRUE;
	ld	hl, #(_g_HumanShip + 5)
	ld	(hl), #0x01
;./martian.c:866: g_HumanShip.bulletLocationX=g_HumanShip.location;
	ld	a, (#_g_HumanShip + 0)
	ld	(#(_g_HumanShip + 3)),a
;./martian.c:867: g_HumanShip.bulletLocationY=128;
	ld	hl, #(_g_HumanShip + 4)
	ld	(hl), #0x80
	jp	00346$
00268$:
;./martian.c:872: if((g_HumanShip.bulletLocationX<168 && g_HumanShip.bulletLocationY>5) || (g_HumanShip.bulletLocationX>=168 && g_HumanShip.bulletLocationY>25)){
	ld	a, (#(_g_HumanShip + 3) + 0)
	sub	a, #0xa8
	ld	a, #0x00
	rla
	ld	c, a
	or	a, a
	jr	Z, 00266$
	ld	hl, #(_g_HumanShip + 4)
	ld	b, (hl)
	ld	a, #0x05
	sub	a, b
	jr	C, 00261$
00266$:
	bit	0, c
	jp	NZ, 00262$
	ld	hl, #(_g_HumanShip + 4)
	ld	b, (hl)
	ld	a, #0x19
	sub	a, b
	jp	NC, 00262$
00261$:
;./martian.c:873: g_HumanShip.bulletLocationY--;
	dec	b
	ld	hl, #(_g_HumanShip + 4)
	ld	(hl), b
;./martian.c:874: for(u8 z=0;z<4;z++){
	ld	a, -29 (ix)
	ld	-2 (ix), a
	ld	-7 (ix), #0x00
00344$:
	ld	a, -7 (ix)
	sub	a, #0x04
	jp	NC, 00470$
;./martian.c:875: if(g_MartianShip[z].locationY!=208){
	ld	l, -7 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_g_MartianShip)
	ld	-9 (ix), a
	ld	a, h
	adc	a, #>(_g_MartianShip)
	ld	-8 (ix), a
	ld	c, -9 (ix)
	ld	b, -8 (ix)
	inc	bc
	ld	a, (bc)
	ld	-6 (ix), a
	sub	a, #0xd0
	jp	Z,00345$
;./martian.c:872: if((g_HumanShip.bulletLocationX<168 && g_HumanShip.bulletLocationY>5) || (g_HumanShip.bulletLocationX>=168 && g_HumanShip.bulletLocationY>25)){
	ld	hl, #(_g_HumanShip + 4)
	ld	c, (hl)
;./martian.c:876: if(g_HumanShip.bulletLocationY<=g_MartianShip[z].locationY && g_HumanShip.bulletLocationY>=g_MartianShip[z].locationY && g_HumanShip.bulletLocationX+10>=g_MartianShip[z].locationX && g_HumanShip.bulletLocationX+10<=g_MartianShip[z].locationX+16){
	ld	a, -6 (ix)
	sub	a, c
	jp	C, 00345$
	ld	a, c
	sub	a, -6 (ix)
	jp	C, 00345$
	ld	a, (#(_g_HumanShip + 3) + 0)
	ld	b, #0x00
	add	a, #0x0a
	ld	c, a
	jr	NC, 00964$
	inc	b
00964$:
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	e, (hl)
	ld	d, #0x00
	ld	a, c
	sub	a, e
	ld	a, b
	sbc	a, d
	jp	PO, 00965$
	xor	a, #0x80
00965$:
	jp	M, 00345$
	ld	hl, #0x0010
	add	hl, de
	ld	a, l
	sub	a, c
	ld	a, h
	sbc	a, b
	jp	PO, 00966$
	xor	a, #0x80
00966$:
	jp	M, 00345$
;./martian.c:877: for(u8 j=0;j<5;j++){
	ld	-8 (ix), #0x00
	ld	-6 (ix), #0x00
00341$:
	ld	a, -6 (ix)
	sub	a, #0x05
	jp	NC, 00345$
;./martian.c:878: if(humanExplosions[j]==0){
	ld	e, -6 (ix)
	ld	d, #0x00
	ld	hl, #37
	add	hl, sp
	add	hl, de
	ex	de, hl
	ld	a, (de)
	or	a, a
	jr	NZ, 00342$
;./martian.c:879: g_HumanShip.bulletActive=FALSE;
	ld	hl, #(_g_HumanShip + 5)
	ld	(hl), #0x00
;./martian.c:880: humanExplosions[j]=10;
	ld	a, #0x0a
	ld	(de), a
;./martian.c:881: VDP_HideSprite(g_MartianShip[z].active);
	ld	l, -7 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	bc,#_g_MartianShip
	add	hl,bc
	ex	de, hl
	ld	c, e
	ld	b, d
	ld	hl, #4
	add	hl, bc
	ld	c, (hl)
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
	push	de
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_VDP_SetSpritePositionY
	pop	de
;./martian.c:882: VDP_HideSprite(g_MartianShip[z].old);
	ld	c, e
	ld	b, d
	ld	hl, #5
	add	hl, bc
	ld	c, (hl)
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
	push	de
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_VDP_SetSpritePositionY
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_VDP_SetSpritePositionY
	pop	de
;./martian.c:884: g_MartianShip[z].locationY=208;
	inc	de
	ld	a, #0xd0
	ld	(de), a
;./martian.c:885: martians--;
	dec	-2 (ix)
;./martian.c:886: PrintNumberAt(30,1,martians);
	ld	a, -2 (ix)
	push	af
	inc	sp
	ld	l, #0x01
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x1e
	call	_PrintNumberAt
;./martian.c:887: if(martians==0){
	ld	a, -2 (ix)
	or	a, a
	jr	NZ, 00247$
;./martian.c:888: endGame=2;
	ld	-25 (ix), #0x02
00247$:
;./martian.c:890: PutSprite(g_HumanShip.bulletLocationX,g_HumanShip.bulletLocationY,SPRITE_EXPLOSION+j);
	ld	a, -8 (ix)
	add	a, #0x14
	ld	hl, #(_g_HumanShip + 4)
	ld	b, (hl)
	ld	hl, #(_g_HumanShip + 3)
	ld	c, (hl)
	push	af
	inc	sp
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PutSprite
;./martian.c:891: g_HumanShip.bulletLocationY=208;
	ld	hl, #(_g_HumanShip + 4)
	ld	(hl), #0xd0
;./martian.c:892: break;
	jp	00345$
00342$:
;./martian.c:877: for(u8 j=0;j<5;j++){
	inc	-6 (ix)
	ld	a, -6 (ix)
	ld	-8 (ix), a
	jp	00341$
00345$:
;./martian.c:874: for(u8 z=0;z<4;z++){
	inc	-7 (ix)
	jp	00344$
00470$:
	ld	a, -2 (ix)
	ld	-29 (ix), a
;./martian.c:872: if((g_HumanShip.bulletLocationX<168 && g_HumanShip.bulletLocationY>5) || (g_HumanShip.bulletLocationX>=168 && g_HumanShip.bulletLocationY>25)){
	ld	hl, #(_g_HumanShip + 4)
	ld	b, (hl)
;./martian.c:917: if(g_HumanShip.bulletLocationY!=208){
	ld	a, b
	sub	a, #0xd0
	jp	Z,00346$
;./martian.c:918: PutSprite(g_HumanShip.bulletLocationX,g_HumanShip.bulletLocationY,SPRITE_BULLET);
	ld	hl, #(_g_HumanShip + 3)
	ld	c, (hl)
	ld	a, #0x01
	push	af
	inc	sp
	ld	l, b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	call	_PutSprite
	jp	00346$
00262$:
;./martian.c:922: g_HumanShip.bulletActive=FALSE;
	ld	hl, #(_g_HumanShip + 5)
	ld	(hl), #0x00
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:1240: inline void VDP_HideSprite(u8 index) { VDP_SetSpritePositionY(index, VDP_SPRITE_HIDE); }
	ld	l, #0xd5
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_VDP_SetSpritePositionY
;./martian.c:923: VDP_HideSprite(SPRITE_BULLET);
	jp	00346$
00275$:
;./martian.c:931: return endGame;
	ld	a, -25 (ix)
;./martian.c:933: }
	ld	sp, ix
	pop	ix
	ret
;./martian.c:936: bool CheckControllerTriggerButtonPressed(){
;	---------------------------------
; Function CheckControllerTriggerButtonPressed
; ---------------------------------
_CheckControllerTriggerButtonPressed::
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:371: inline bool Bios_GetJoystickTrigger(u8 trigger) { return ((u8(*)(u8))R_GTTRIG)(trigger); }
	xor	a, a
	call	0x00d8
;./martian.c:937: if(Bios_GetJoystickTrigger(0)||Bios_GetJoystickTrigger(1)||Bios_GetJoystickTrigger(2)||Bios_GetKeyboardMatrix(1)==KEYBOARD_KEY_8){
	or	a, a
	jr	NZ, 00101$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:371: inline bool Bios_GetJoystickTrigger(u8 trigger) { return ((u8(*)(u8))R_GTTRIG)(trigger); }
	ld	a, #0x01
	call	0x00d8
;./martian.c:937: if(Bios_GetJoystickTrigger(0)||Bios_GetJoystickTrigger(1)||Bios_GetJoystickTrigger(2)||Bios_GetKeyboardMatrix(1)==KEYBOARD_KEY_8){
	or	a, a
	jr	NZ, 00101$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:371: inline bool Bios_GetJoystickTrigger(u8 trigger) { return ((u8(*)(u8))R_GTTRIG)(trigger); }
	ld	a, #0x02
	call	0x00d8
;./martian.c:937: if(Bios_GetJoystickTrigger(0)||Bios_GetJoystickTrigger(1)||Bios_GetJoystickTrigger(2)||Bios_GetKeyboardMatrix(1)==KEYBOARD_KEY_8){
	or	a, a
	jr	NZ, 00101$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:383: inline u8 Bios_GetKeyboardMatrix(u8 line) { return ((u8(*)(u8))R_SNSMAT)(line); }
	ld	a, #0x01
	call	0x0141
;./martian.c:937: if(Bios_GetJoystickTrigger(0)||Bios_GetJoystickTrigger(1)||Bios_GetJoystickTrigger(2)||Bios_GetKeyboardMatrix(1)==KEYBOARD_KEY_8){
	sub	a, #0xfe
	jr	NZ, 00102$
00101$:
;./martian.c:938: return TRUE;
	ld	a, #0x01
	ret
00102$:
;./martian.c:940: return FALSE;
	xor	a, a
;./martian.c:941: }
	ret
;./martian.c:944: u8 GetControllerDirection(){
;	---------------------------------
; Function GetControllerDirection
; ---------------------------------
_GetControllerDirection::
;./martian.c:945: u8 inputControllerDirection=Bios_GetJoystickDirection(0);
	xor	a, a
	call	0x00d5
	ld	c, a
;./martian.c:946: if(inputControllerDirection==0){
	or	a, a
	jr	NZ, 00102$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:367: inline u8 Bios_GetJoystickDirection(u8 port) { return ((u8(*)(u8))R_GTSTCK)(port); }
	ld	a, #0x01
	call	0x00d5
;./martian.c:947: inputControllerDirection=Bios_GetJoystickDirection(1);
	ld	c, a
00102$:
;./martian.c:949: if(inputControllerDirection==0){
	ld	a, c
	or	a, a
	jr	NZ, 00104$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:367: inline u8 Bios_GetJoystickDirection(u8 port) { return ((u8(*)(u8))R_GTSTCK)(port); }
	ld	a, #0x02
	call	0x00d5
;./martian.c:950: inputControllerDirection=Bios_GetJoystickDirection(2);
	ld	c, a
00104$:
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:383: inline u8 Bios_GetKeyboardMatrix(u8 line) { return ((u8(*)(u8))R_SNSMAT)(line); }
	push	bc
	xor	a, a
	call	0x0141
	pop	bc
;./martian.c:952: if(Bios_GetKeyboardMatrix(0)==KEYBOARD_KEY_4)	
	sub	a, #0xef
	jr	NZ, 00106$
;./martian.c:954: return CONTROLLER_DIRECTION_LEFT;
	ld	a, #0x07
	ret
00106$:
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:383: inline u8 Bios_GetKeyboardMatrix(u8 line) { return ((u8(*)(u8))R_SNSMAT)(line); }
	push	bc
	xor	a, a
	call	0x0141
	pop	bc
;./martian.c:956: if(Bios_GetKeyboardMatrix(0)==KEYBOARD_KEY_5)	
	sub	a, #0xdf
	jr	NZ, 00108$
;./martian.c:958: return CONTROLLER_DIRECTION_DOWN;
	ld	a, #0x05
	ret
00108$:
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:383: inline u8 Bios_GetKeyboardMatrix(u8 line) { return ((u8(*)(u8))R_SNSMAT)(line); }
	push	bc
	xor	a, a
	call	0x0141
	pop	bc
;./martian.c:960: if(Bios_GetKeyboardMatrix(0)==KEYBOARD_KEY_6)	
	sub	a, #0xbf
	jr	NZ, 00110$
;./martian.c:962: return CONTROLLER_DIRECTION_RIGHT;
	ld	a, #0x03
	ret
00110$:
;./martian.c:964: return inputControllerDirection;
	ld	a, c
;./martian.c:965: }
	ret
;./martian.c:968: void PrintTextAt(u8 x, u8 y, const c8* str){
;	---------------------------------
; Function PrintTextAt
; ---------------------------------
_PrintTextAt::
;./martian.c:969: Bios_SetCursorPosition(x,y);
	call	_Bios_SetCursorPosition
;./martian.c:970: Bios_TextPrintSting(str);
	ld	iy, #2
	add	iy, sp
	ld	c, 0 (iy)
	ld	b, 1 (iy)
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:343: inline void Bios_TextPrintSting(const c8* str) { while(*str) Bios_TextPrintChar(*str++); }
00101$:
	ld	a, (bc)
	or	a, a
	jr	Z, 00106$
	inc	bc
	ld	e, a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:339: inline void Bios_TextPrintChar(c8 chr) { ((void(*)(u8))R_CHPUT)(chr); }
	push	bc
	ld	a, e
	call	0x00a2
	pop	bc
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:343: inline void Bios_TextPrintSting(const c8* str) { while(*str) Bios_TextPrintChar(*str++); }
	jp	00101$
;./martian.c:970: Bios_TextPrintSting(str);
00106$:
;./martian.c:971: }
	pop	hl
	pop	af
	jp	(hl)
;./martian.c:974: void PrintNumberAt(u8 x, u8 y, u8 value){
;	---------------------------------
; Function PrintNumberAt
; ---------------------------------
_PrintNumberAt::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	push	af
	push	af
	ld	c, a
	ld	b, l
;./martian.c:976: String_Format(buffer, "%d\0", value);
	ld	e, 4 (ix)
	ld	d, #0x00
	push	bc
	push	de
	ld	hl, #___str_0
	push	hl
	ld	hl, #6
	add	hl, sp
	push	hl
	call	_String_Format
	ld	hl, #6
	add	hl, sp
	ld	sp, hl
	pop	bc
;./martian.c:977: if(value<10){
	ld	a, 4 (ix)
	sub	a, #0x0a
	jr	NC, 00112$
;./martian.c:978: VDP_Poke_16K(TILE_SPACE,VRAM_LAYOUT_TABLE+y*32+x);
	ld	l, b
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
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, de
	ex	de, hl
	push	hl
	ld	a, #0x26
	call	_VDP_Poke_16K
	pop	de
;./martian.c:979: x++;
	inc	c
;./martian.c:980: VDP_Poke_16K(buffer[0],VRAM_LAYOUT_TABLE+y*32+x);
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	add	hl, de
	ex	de, hl
	ld	c, -6 (ix)
	ld	a, c
	call	_VDP_Poke_16K
	jp	00108$
;./martian.c:983: for(u8 i=0;i<2;i++){
00112$:
	ld	-1 (ix), #0x00
00106$:
	ld	a, -1 (ix)
	sub	a, #0x02
	jr	NC, 00108$
;./martian.c:984: VDP_Poke_16K(buffer[i],VRAM_LAYOUT_TABLE+y*32+x);
	ld	-3 (ix), b
	ld	-2 (ix), #0x00
	ld	l, b
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #0x1800
	add	hl, de
	ld	e, c
	ld	d, #0x00
	add	hl, de
	push	hl
	ld	e, -1 (ix)
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	pop	de
	ld	l, (hl)
;	spillPairReg hl
	push	bc
	ld	a, l
	call	_VDP_Poke_16K
	pop	bc
;./martian.c:985: x++;
	inc	c
;./martian.c:983: for(u8 i=0;i<2;i++){
	inc	-1 (ix)
	jp	00106$
00108$:
;./martian.c:991: }
	ld	sp, ix
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
___str_0:
	.ascii "%d"
	.db 0x00
	.db 0x00
;./martian.c:994: void LevelSelection(){
;	---------------------------------
; Function LevelSelection
; ---------------------------------
_LevelSelection::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	hl, #-8
	add	hl, sp
	ld	sp, hl
;./martian.c:995: u8 selectedLevel=0;
	ld	-3 (ix), #0x00
;./martian.c:996: u8 currentJumpingHuman=0;
	ld	-2 (ix), #0x00
;./martian.c:997: u8 humanJumpingState=0;
	ld	-8 (ix), #0x00
;./martian.c:998: signed char humanJumpingDirection=1;
	ld	-7 (ix), #0x01
;./martian.c:999: u8 humanJumpingCounter=0;
	ld	-1 (ix), #0x00
;./martian.c:1003: Bios_ClearScreen();
	call	_Bios_ClearScreen
;./martian.c:1004: PrintTextAt(10,1,"MARTIAN  WAR\0");
	ld	hl, #___str_1
	push	hl
	ld	l, #0x01
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x0a
	call	_PrintTextAt
;./martian.c:1005: PrintTextAt(10,2,"------------\0");
	ld	hl, #___str_2
	push	hl
	ld	l, #0x02
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x0a
	call	_PrintTextAt
;./martian.c:1007: PrintTextAt(1,5,"WHAT LEVEL OF PLAY\0");
	ld	hl, #___str_3
	push	hl
	ld	l, #0x05
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1008: PrintTextAt(1,6,"WOULD YOU LIKE (1 - 3) ?\0");
	ld	hl, #___str_4
	push	hl
	ld	l, #0x06
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1010: PrintTextAt(1,20,"WANG 2200: Ralf Berger (1981)\0");
	ld	hl, #___str_5
	push	hl
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1011: PrintTextAt(1,21,"  MSX: Fausto Pracek (2024)\0");
	ld	hl, #___str_6
	push	hl
	ld	l, #0x15
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
00154$:
;./martian.c:1014: switch(GetControllerDirection()){
	call	_GetControllerDirection
	cp	a, #0x03
	jr	Z, 00103$
	cp	a, #0x05
	jr	Z, 00101$
	sub	a, #0x07
	jr	Z, 00102$
	jp	00104$
;./martian.c:1015: case CONTROLLER_DIRECTION_DOWN:
00101$:
;./martian.c:1016: selectedLevel=1;
	ld	-3 (ix), #0x01
;./martian.c:1017: break;
	jp	00104$
;./martian.c:1018: case CONTROLLER_DIRECTION_LEFT:
00102$:
;./martian.c:1019: selectedLevel=2;
	ld	-3 (ix), #0x02
;./martian.c:1020: break;
	jp	00104$
;./martian.c:1021: case CONTROLLER_DIRECTION_RIGHT:
00103$:
;./martian.c:1022: selectedLevel=3;
	ld	-3 (ix), #0x03
;./martian.c:1024: }
00104$:
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:383: inline u8 Bios_GetKeyboardMatrix(u8 line) { return ((u8(*)(u8))R_SNSMAT)(line); }
	xor	a, a
	call	0x0141
;./martian.c:1026: switch(Bios_GetKeyboardMatrix(0)){
	cp	a, #0xf7
	jr	Z, 00107$
	cp	a, #0xfb
	jr	Z, 00106$
	sub	a, #0xfd
	jr	NZ, 00108$
;./martian.c:1028: selectedLevel=1;
	ld	-3 (ix), #0x01
;./martian.c:1029: break;
	jp	00108$
;./martian.c:1030: case KEYBOARD_KEY_2:
00106$:
;./martian.c:1031: selectedLevel=2;
	ld	-3 (ix), #0x02
;./martian.c:1032: break;
	jp	00108$
;./martian.c:1033: case KEYBOARD_KEY_3:
00107$:
;./martian.c:1034: selectedLevel=3;
	ld	-3 (ix), #0x03
;./martian.c:1036: }
00108$:
;./martian.c:1037: if(selectedLevel!=0){
	ld	a, -3 (ix)
	or	a, a
	jr	Z, 00154$
;./martian.c:1043: gameLoopResult=GameLoop(selectedLevel);
	ld	a, -3 (ix)
	call	_GameLoop
	ld	c, a
;./martian.c:1044: InvertAlphabetCharsMode();
	push	bc
	call	_InvertAlphabetCharsMode
	pop	bc
;./martian.c:1045: if(gameLoopResult==2){
	ld	a, c
	sub	a, #0x02
	ld	a, #0x01
	jr	Z, 00315$
	xor	a, a
00315$:
	ld	-6 (ix), a
	or	a, a
	jr	Z, 00183$
;./martian.c:1046: PrintTextAt(10,9,"CONGRATULATION!\0");
	ld	hl, #___str_7
	push	hl
	ld	l, #0x09
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x0a
	call	_PrintTextAt
;./martian.c:1047: PrintTextAt(1,11,"You have saved Earth from the\0");
	ld	hl, #___str_8
	push	hl
	ld	l, #0x0b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1048: PrintTextAt(1,12,"martian attack!\0");
	ld	hl, #___str_9
	push	hl
	ld	l, #0x0c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1049: PrintTextAt(2,18,"HIT 'RETURN' TO PLAY AGAIN\0");
	ld	hl, #___str_10
	push	hl
	ld	l, #0x12
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x02
	call	_PrintTextAt
;./martian.c:1052: while(Bios_GetKeyboardMatrix(7)!=KEYBOARD_KEY_ENTER && !CheckControllerTriggerButtonPressed()){
00183$:
00146$:
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:383: inline u8 Bios_GetKeyboardMatrix(u8 line) { return ((u8(*)(u8))R_SNSMAT)(line); }
	ld	a, #0x07
	call	0x0141
;./martian.c:1052: while(Bios_GetKeyboardMatrix(7)!=KEYBOARD_KEY_ENTER && !CheckControllerTriggerButtonPressed()){
	sub	a, #0x7f
	jp	Z,00148$
	call	_CheckControllerTriggerButtonPressed
	or	a, a
	jp	NZ, 00148$
;./martian.c:1053: if(gameLoopResult==2 ){
	ld	a, -6 (ix)
	or	a, a
	jp	Z, 00143$
;./martian.c:1054: if(g_HumanPositions[currentJumpingHuman]!=0){
	ld	a, -2 (ix)
	add	a, #<(_g_HumanPositions)
	ld	c, a
	ld	a, #0x00
	adc	a, #>(_g_HumanPositions)
	ld	b, a
	ld	a, (bc)
	or	a, a
	jp	Z, 00133$
;./martian.c:1056: humanJumpingState+=humanJumpingDirection;
	ld	a, -8 (ix)
	add	a, -7 (ix)
;./martian.c:1058: if(humanJumpingState==4){
	ld	-8 (ix), a
	sub	a, #0x04
	jr	NZ, 00115$
;./martian.c:1059: humanJumpingDirection=-1;
	ld	-7 (ix), #0xff
;./martian.c:1060: humanJumpingState=2;
	ld	-8 (ix), #0x02
00115$:
;./martian.c:1062: if(humanJumpingState==0){
	ld	a, -8 (ix)
	or	a, a
	jr	NZ, 00117$
;./martian.c:1063: humanJumpingCounter++;
	inc	-1 (ix)
;./martian.c:1064: humanJumpingDirection=1;
	ld	-7 (ix), #0x01
;./martian.c:1065: humanJumpingState=0;
	ld	-8 (ix), #0x00
00117$:
;./martian.c:1069: switch(humanJumpingState){
	ld	a, -8 (ix)
	or	a, a
	jr	Z, 00118$
	ld	a, -8 (ix)
	dec	a
	jr	Z, 00119$
	ld	a, -8 (ix)
	sub	a, #0x02
	jr	Z, 00120$
	ld	a, -8 (ix)
	sub	a, #0x03
	jr	Z, 00121$
	jp	00122$
;./martian.c:1070: case 0:
00118$:
;./martian.c:1071: PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_STATIC_1_1);
	ld	l, #0xb1
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	call	_PutHumanOnScreen
;./martian.c:1072: break;
	jp	00122$
;./martian.c:1073: case 1:
00119$:
;./martian.c:1074: PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_JUMPING_1_1_1);
	ld	l, #0xb7
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	call	_PutHumanOnScreen
;./martian.c:1075: break;
	jp	00122$
;./martian.c:1076: case 2:
00120$:
;./martian.c:1077: PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_JUMPING_2_1_1);
	ld	l, #0xbd
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	call	_PutHumanOnScreen
;./martian.c:1078: break;
	jp	00122$
;./martian.c:1079: case 3:
00121$:
;./martian.c:1080: PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_JUMPING_3_1_1);
	ld	l, #0xc3
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	call	_PutHumanOnScreen
;./martian.c:1082: }
00122$:
;./martian.c:1083: TimerReset();
	call	_TimerReset
00156$:
;./martian.c:1085: if(g_Timer.vBlank==3){
	ld	a, (#_g_Timer + 0)
	sub	a, #0x03
	jr	NZ, 00156$
;./martian.c:1089: if(humanJumpingCounter==10){
	ld	a, -1 (ix)
	sub	a, #0x0a
	jp	NZ,00146$
;./martian.c:1090: humanJumpingCounter=0;
	ld	-1 (ix), #0x00
;./martian.c:1091: humanJumpingState=0;
	ld	-8 (ix), #0x00
;./martian.c:1092: humanJumpingDirection=1;
	ld	-7 (ix), #0x01
;./martian.c:1093: PutHumanOnScreen(currentJumpingHuman,TILE_HUMAN_STATIC_1_1);
	ld	l, #0xb1
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	call	_PutHumanOnScreen
;./martian.c:1094: currentJumpingHuman++;
	inc	-2 (ix)
;./martian.c:1095: if(currentJumpingHuman==15){
	ld	a, -2 (ix)
	sub	a, #0x0f
	jp	NZ,00146$
;./martian.c:1096: currentJumpingHuman=0;
	ld	-2 (ix), #0x00
	jp	00146$
00133$:
;./martian.c:1101: currentJumpingHuman++;
	inc	-2 (ix)
;./martian.c:1102: if(currentJumpingHuman==15){
	ld	a, -2 (ix)
	sub	a, #0x0f
	jp	NZ,00146$
;./martian.c:1103: currentJumpingHuman=0;
	ld	-2 (ix), #0x00
	jp	00146$
00143$:
;./martian.c:1113: TimerReset();
	call	_TimerReset
00158$:
;./martian.c:1115: if(g_Timer.vBlank==3){
	ld	a, (#_g_Timer + 0)
	sub	a, #0x03
	jr	NZ, 00158$
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	call	_Math_GetRandom8
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	de, #0x0015
	call	__modsint
	ld	a, e
	inc	a
;./martian.c:1119: y=Math_GetRandomRange8(1,22);
	ld	-5 (ix), a
	ld	-4 (ix), a
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	call	_Math_GetRandom8
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	ld	de, #0x001c
	call	__modsint
	ld	c, e
	inc	c
;./martian.c:1120: x=Math_GetRandomRange8(1,29);
	ld	-3 (ix), c
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/math.h:264: inline u8 Math_GetRandomRange8(u8 min, u8 max) { return min + Math_GetRandom8() % (max - min); }
	push	bc
	call	_Math_GetRandom8
	pop	bc
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	ld	de, #0x0007
	call	__modsint
	pop	bc
;./martian.c:1122: if(y<4){
	ld	a, -5 (ix)
	sub	a, #0x04
	jr	NC, 00141$
;./martian.c:1123: if(x>20){
	ld	a, #0x14
	sub	a, c
	jr	NC, 00141$
;./martian.c:1124: x=20;
	ld	-3 (ix), #0x14
00141$:
;./martian.c:1127: VDP_Poke_16K(TILE_MARTIAN_SHIPS+shape*2,VRAM_LAYOUT_TABLE+y*32+x);
	ld	l, -4 (ix)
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
	ld	-5 (ix), l
	ld	-4 (ix), h
	ld	c, l
	ld	a, h
	add	a, #0x18
	ld	b, a
	ld	l, -3 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
	push	hl
	pop	iy
	add	iy, bc
	ld	a, e
	add	a, a
	ld	c, a
	add	a, #0xf0
	ld	b, a
	push	hl
	push	iy
	pop	de
	ld	a, b
	call	_VDP_Poke_16K
	pop	hl
;./martian.c:1128: VDP_Poke_16K(TILE_MARTIAN_SHIPS+shape*2+1,VRAM_LAYOUT_TABLE+y*32+x+1);
	ld	de, #0x1801
	add	hl, de
	ld	e, -5 (ix)
	ld	d, -4 (ix)
	add	hl, de
	ex	de, hl
	ld	a, c
	add	a, #0xf1
	call	_VDP_Poke_16K
;./martian.c:1129: PrintTextAt(10,9,"SORRY CHUMP!\0");
	ld	hl, #___str_11
	push	hl
	ld	l, #0x09
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x0a
	call	_PrintTextAt
;./martian.c:1130: PrintTextAt(1,11,"The martians have succesfully\0");
	ld	hl, #___str_12
	push	hl
	ld	l, #0x0b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1131: PrintTextAt(1,12,"destroyed the life on Earth!\0");
	ld	hl, #___str_13
	push	hl
	ld	l, #0x0c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1132: PrintTextAt(2,18,"HIT 'RETURN' TO PLAY AGAIN\0");
	ld	hl, #___str_10
	push	hl
	ld	l, #0x12
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x02
	call	_PrintTextAt
	jp	00146$
00148$:
;./martian.c:1140: InvertAlphabetCharsMode();
	call	_InvertAlphabetCharsMode
;./martian.c:1141: LevelSelection();
	call	_LevelSelection
;./martian.c:1142: }
	ld	sp, ix
	pop	ix
	ret
___str_1:
	.ascii "MARTIAN  WAR"
	.db 0x00
	.db 0x00
___str_2:
	.ascii "------------"
	.db 0x00
	.db 0x00
___str_3:
	.ascii "WHAT LEVEL OF PLAY"
	.db 0x00
	.db 0x00
___str_4:
	.ascii "WOULD YOU LIKE (1 - 3) ?"
	.db 0x00
	.db 0x00
___str_5:
	.ascii "WANG 2200: Ralf Berger (1981)"
	.db 0x00
	.db 0x00
___str_6:
	.ascii "  MSX: Fausto Pracek (2024)"
	.db 0x00
	.db 0x00
___str_7:
	.ascii "CONGRATULATION!"
	.db 0x00
	.db 0x00
___str_8:
	.ascii "You have saved Earth from the"
	.db 0x00
	.db 0x00
___str_9:
	.ascii "martian attack!"
	.db 0x00
	.db 0x00
___str_10:
	.ascii "HIT 'RETURN' TO PLAY AGAIN"
	.db 0x00
	.db 0x00
___str_11:
	.ascii "SORRY CHUMP!"
	.db 0x00
	.db 0x00
___str_12:
	.ascii "The martians have succesfully"
	.db 0x00
	.db 0x00
___str_13:
	.ascii "destroyed the life on Earth!"
	.db 0x00
	.db 0x00
;./martian.c:1145: void InvertAlphabetCharsMode() {
;	---------------------------------
; Function InvertAlphabetCharsMode
; ---------------------------------
_InvertAlphabetCharsMode::
;./martian.c:1146: for(u16 z=0x40*8;z<0x80*8;z++){
	ld	bc, #0x0200
00109$:
	ld	a, b
	sub	a, #0x04
	jr	NC, 00102$
;./martian.c:1148: character=VDP_Peek_16K(z);
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, b
;	spillPairReg hl
;	spillPairReg hl
	call	_VDP_Peek_16K
;./martian.c:1149: for (u8 i = 0; i < 8; i++) {
	cpl
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
00106$:
	ld	a, h
	sub	a, #0x08
	jr	NC, 00110$
;./martian.c:1150: VDP_Poke_16K(~character,z);  
	push	hl
	push	bc
	ld	e, c
	ld	d, b
	ld	a, l
	call	_VDP_Poke_16K
	pop	bc
	pop	hl
;./martian.c:1149: for (u8 i = 0; i < 8; i++) {
	inc	h
	jp	00106$
00110$:
;./martian.c:1146: for(u16 z=0x40*8;z<0x80*8;z++){
	inc	bc
	jp	00109$
00102$:
;./martian.c:1153: for(u16 z=0x20*8;z<0x21*8;z++){
	ld	bc, #0x0100
00115$:
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0x08
	ld	a, d
	sbc	a, #0x01
	ret	NC
;./martian.c:1155: character=VDP_Peek_16K(z);
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, b
;	spillPairReg hl
;	spillPairReg hl
	call	_VDP_Peek_16K
;./martian.c:1156: for (u8 i = 0; i < 8; i++) {
	cpl
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, #0x00
;	spillPairReg hl
;	spillPairReg hl
00112$:
	ld	a, h
	sub	a, #0x08
	jr	NC, 00116$
;./martian.c:1157: VDP_Poke_16K(~character,z);  
	push	hl
	push	bc
	ld	e, c
	ld	d, b
	ld	a, l
	call	_VDP_Poke_16K
	pop	bc
	pop	hl
;./martian.c:1156: for (u8 i = 0; i < 8; i++) {
	inc	h
	jp	00112$
00116$:
;./martian.c:1153: for(u16 z=0x20*8;z<0x21*8;z++){
	inc	bc
;./martian.c:1161: }
	jp	00115$
;./martian.c:1164: void ShowPresentation(){
;	---------------------------------
; Function ShowPresentation
; ---------------------------------
_ShowPresentation::
	dec	sp
;./martian.c:1165: u8 seedValue=0;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x00
;./martian.c:1166: Bios_ClearScreen();
	call	_Bios_ClearScreen
;./martian.c:1167: PrintTextAt(10,1,"MARTIAN  WAR\0");
	ld	hl, #___str_14
	push	hl
	ld	l, #0x01
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x0a
	call	_PrintTextAt
;./martian.c:1168: PrintTextAt(10,2,"------------\0");
	ld	hl, #___str_15
	push	hl
	ld	l, #0x02
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x0a
	call	_PrintTextAt
;./martian.c:1171: PrintTextAt(1,4,"There is one weapon remaining\0");
	ld	hl, #___str_16
	push	hl
	ld	l, #0x04
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1172: PrintTextAt(1,5,"on Earth.\0");
	ld	hl, #___str_17
	push	hl
	ld	l, #0x05
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1182: PrintTextAt(1,7,"There will be martian ships\0");
	ld	hl, #___str_18
	push	hl
	ld	l, #0x07
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1183: PrintTextAt(1,8,"flying all over the place and\0");
	ld	hl, #___str_19
	push	hl
	ld	l, #0x08
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1184: PrintTextAt(1,9,"dropping bombs down on you\0");
	ld	hl, #___str_20
	push	hl
	ld	l, #0x09
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1185: PrintTextAt(1,10,"and the human population.\0");
	ld	hl, #___str_21
	push	hl
	ld	l, #0x0a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1187: PrintTextAt(1,11,"Your mission is quite simple.\0");
	ld	hl, #___str_22
	push	hl
	ld	l, #0x0b
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1189: PrintTextAt(1,12,"There are a limited number of\0");
	ld	hl, #___str_23
	push	hl
	ld	l, #0x0c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1190: PrintTextAt(1,13,"martian ships and if you\0");
	ld	hl, #___str_24
	push	hl
	ld	l, #0x0d
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1191: PrintTextAt(1,14,"destroy all of them before\0");
	ld	hl, #___str_25
	push	hl
	ld	l, #0x0e
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1192: PrintTextAt(1,15,"they destroy the whole\0");
	ld	hl, #___str_26
	push	hl
	ld	l, #0x0f
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1193: PrintTextAt(1,16,"population of Earth you win.\0");
	ld	hl, #___str_27
	push	hl
	ld	l, #0x10
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1194: PrintTextAt(1,17,"If your weapon is hit it will\0");
	ld	hl, #___str_28
	push	hl
	ld	l, #0x11
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1195: PrintTextAt(1,18,"have to be repaired and the\0");
	ld	hl, #___str_29
	push	hl
	ld	l, #0x12
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1196: PrintTextAt(1,19,"refore will be unusable for a\0");
	ld	hl, #___str_30
	push	hl
	ld	l, #0x13
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1197: PrintTextAt(1,20,"period of time.\0");
	ld	hl, #___str_31
	push	hl
	ld	l, #0x14
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_PrintTextAt
;./martian.c:1198: PrintTextAt(3,22,"HIT \'RETURN\' TO CONTINUE\0");
	ld	hl, #___str_32
	push	hl
	ld	l, #0x16
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x03
	call	_PrintTextAt
00108$:
;./martian.c:1203: seedValue++;
	ld	iy, #0
	add	iy, sp
	inc	0 (iy)
;./martian.c:1204: if(seedValue==0xFF){
	ld	a, 0 (iy)
	inc	a
	jr	NZ, 00102$
;./martian.c:1205: seedValue=0;
	ld	0 (iy), #0x00
00102$:
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:383: inline u8 Bios_GetKeyboardMatrix(u8 line) { return ((u8(*)(u8))R_SNSMAT)(line); }
	ld	a, #0x07
	call	0x0141
;./martian.c:1207: if(Bios_GetKeyboardMatrix(7)==KEYBOARD_KEY_ENTER||CheckControllerTriggerButtonPressed()){
	sub	a, #0x7f
	jr	Z, 00106$
	call	_CheckControllerTriggerButtonPressed
	or	a, a
	jr	Z, 00108$
;./martian.c:1208: break;
00106$:
;./martian.c:1211: Math_SetRandomSeed8(seedValue);
	ld	hl, #0
	add	hl, sp
	ld	a, (hl)
	call	_Math_SetRandomSeed8
;./martian.c:1212: LevelSelection();
	inc	sp
	jp	_LevelSelection
;./martian.c:1213: }
	inc	sp
	ret
___str_14:
	.ascii "MARTIAN  WAR"
	.db 0x00
	.db 0x00
___str_15:
	.ascii "------------"
	.db 0x00
	.db 0x00
___str_16:
	.ascii "There is one weapon remaining"
	.db 0x00
	.db 0x00
___str_17:
	.ascii "on Earth."
	.db 0x00
	.db 0x00
___str_18:
	.ascii "There will be martian ships"
	.db 0x00
	.db 0x00
___str_19:
	.ascii "flying all over the place and"
	.db 0x00
	.db 0x00
___str_20:
	.ascii "dropping bombs down on you"
	.db 0x00
	.db 0x00
___str_21:
	.ascii "and the human population."
	.db 0x00
	.db 0x00
___str_22:
	.ascii "Your mission is quite simple."
	.db 0x00
	.db 0x00
___str_23:
	.ascii "There are a limited number of"
	.db 0x00
	.db 0x00
___str_24:
	.ascii "martian ships and if you"
	.db 0x00
	.db 0x00
___str_25:
	.ascii "destroy all of them before"
	.db 0x00
	.db 0x00
___str_26:
	.ascii "they destroy the whole"
	.db 0x00
	.db 0x00
___str_27:
	.ascii "population of Earth you win."
	.db 0x00
	.db 0x00
___str_28:
	.ascii "If your weapon is hit it will"
	.db 0x00
	.db 0x00
___str_29:
	.ascii "have to be repaired and the"
	.db 0x00
	.db 0x00
___str_30:
	.ascii "refore will be unusable for a"
	.db 0x00
	.db 0x00
___str_31:
	.ascii "period of time."
	.db 0x00
	.db 0x00
___str_32:
	.ascii "HIT 'RETURN' TO CONTINUE"
	.db 0x00
	.db 0x00
;./martian.c:1216: void main(){
;	---------------------------------
; Function main
; ---------------------------------
_main::
;./martian.c:1217: Bios_SetHookCallback(H_TIMI, VSyncCallback);
	ld	de, #_VSyncCallback
	ld	hl, #0xfd9f
	call	_Bios_SetHookCallback
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/bios.h:64: inline void Bios_SetKeyClick(bool enable) { g_CLIKSW = enable; }
	ld	hl, #_g_CLIKSW
	ld	(hl), #0x00
;./martian.c:1219: InitVDP();
	call	_InitVDP
;./martian.c:1220: InitScreen();
	call	_InitScreen
;./martian.c:1221: LoadTiles();
	call	_LoadTiles
;./martian.c:1222: LoadSprites();
	call	_LoadSprites
;E:/Dropbox/FAUSTO/SVILUPPI/MSX/CODE/C/MSXgl/engine/src/vdp.h:708: inline void VDP_EnableVBlank(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_IE0, enable ? R01_IE0 : 0); }
	ld	a, #0x20
	push	af
	inc	sp
	ld	l, #0xdf
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;./martian.c:1224: ShowPresentation();
;./martian.c:1225: }
	jp	_ShowPresentation
	.area _CODE
	.area _INITIALIZER
__xinit__g_VBlank:
	.db #0x00	; 0
__xinit__g_6thFrameCount:
	.db #0x00	; 0
	.area _CABS (ABS)
