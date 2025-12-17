;--------------------------------------------------------
; File Created by SDCC : free open source ANSI-C Compiler
; Version 4.2.0 #13081 (MINGW64)
;--------------------------------------------------------
	.module input_manager
	.optsdcc -mz80
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _CheckDoubleClickHold
	.globl _CheckDoubleClick
	.globl _CheckHold
	.globl _CheckRelease
	.globl _CheckClick
	.globl _Keyboard_IsKeyPressed
	.globl _Joystick_Read
	.globl _Mem_Copy
	.globl _g_IPM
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
	.globl _g_DefaultConfig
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
	.globl _IPM_Initialize
	.globl _IPM_Update
	.globl _IPM_RegisterEvent
	.globl _IPM_GetStickDirection
	.globl _IPM_GetEventName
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
G$g_IPM$0_0$0==.
_g_IPM::
	.ds 141
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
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
	G$CheckClick$0$0	= .
	.globl	G$CheckClick$0$0
	C$input_manager.c$51$0_0$498	= .
	.globl	C$input_manager.c$51$0_0$498
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:51: u8 CheckClick(u8 dev, u8 input)
;	---------------------------------
; Function CheckClick
; ---------------------------------
_CheckClick::
	ld	c, a
	ld	e, l
	C$input_manager.c$53$1_0$498	= .
	.globl	C$input_manager.c$53$1_0$498
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:53: return (g_IPM.Process[dev].State[input] == IPM_STATE_PRESS);
	ld	hl, #_g_IPM+0
	ld	a, c
	add	a, a
	add	a, a
	add	a, a
	ld	c, a
	ld	b, #0x00
	add	hl, bc
	inc	hl
	inc	hl
	ld	d, #0x00
	add	hl, de
	ld	a, (hl)
	dec	a
	ld	a, #0x01
	ret	Z
	xor	a, a
	C$input_manager.c$54$1_0$498	= .
	.globl	C$input_manager.c$54$1_0$498
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:54: }
	C$input_manager.c$54$1_0$498	= .
	.globl	C$input_manager.c$54$1_0$498
	XG$CheckClick$0$0	= .
	.globl	XG$CheckClick$0$0
	ret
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
G$g_DefaultConfig$0_0$0 == .
_g_DefaultConfig:
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x10	; 16
	.db #0x04	; 4
	.db #0x58	; 88	'X'
	.db #0x78	; 120	'x'
	.db #0x68	; 104	'h'
	.db #0x48	; 72	'H'
	.db #0x08	; 8
	.db #0x34	; 52	'4'
	.db #0x45	; 69	'E'
	.db #0x13	; 19
	.db #0x05	; 5
	.db #0x62	; 98	'b'
	.db #0x16	; 22
	.db #0x06	; 6
	G$CheckRelease$0$0	= .
	.globl	G$CheckRelease$0$0
	C$input_manager.c$58$1_0$500	= .
	.globl	C$input_manager.c$58$1_0$500
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:58: u8 CheckRelease(u8 dev, u8 input)
;	---------------------------------
; Function CheckRelease
; ---------------------------------
_CheckRelease::
	ld	c, a
	ld	e, l
	C$input_manager.c$60$1_0$500	= .
	.globl	C$input_manager.c$60$1_0$500
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:60: return (g_IPM.Process[dev].State[input] == IPM_STATE_RELEASE);
	ld	hl, #_g_IPM+0
	ld	a, c
	add	a, a
	add	a, a
	add	a, a
	ld	c, a
	ld	b, #0x00
	add	hl, bc
	inc	hl
	inc	hl
	ld	d, #0x00
	add	hl, de
	ld	a, (hl)
	sub	a, #0x03
	ld	a, #0x01
	ret	Z
	xor	a, a
	C$input_manager.c$61$1_0$500	= .
	.globl	C$input_manager.c$61$1_0$500
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:61: }
	C$input_manager.c$61$1_0$500	= .
	.globl	C$input_manager.c$61$1_0$500
	XG$CheckRelease$0$0	= .
	.globl	XG$CheckRelease$0$0
	ret
	G$CheckHold$0$0	= .
	.globl	G$CheckHold$0$0
	C$input_manager.c$65$1_0$502	= .
	.globl	C$input_manager.c$65$1_0$502
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:65: u8 CheckHold(u8 dev, u8 input)
;	---------------------------------
; Function CheckHold
; ---------------------------------
_CheckHold::
	ld	c, a
	ld	e, l
	C$input_manager.c$67$1_0$502	= .
	.globl	C$input_manager.c$67$1_0$502
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:67: return (g_IPM.Process[dev].State[input] == (IPM_STATE_ON + IPM_STATE_HOLD));
	ld	hl, #_g_IPM+0
	ld	a, c
	add	a, a
	add	a, a
	add	a, a
	ld	c, a
	ld	b, #0x00
	add	hl, bc
	inc	hl
	inc	hl
	ld	d, #0x00
	add	hl, de
	ld	a, (hl)
	sub	a, #0x12
	ld	a, #0x01
	ret	Z
	xor	a, a
	C$input_manager.c$68$1_0$502	= .
	.globl	C$input_manager.c$68$1_0$502
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:68: }
	C$input_manager.c$68$1_0$502	= .
	.globl	C$input_manager.c$68$1_0$502
	XG$CheckHold$0$0	= .
	.globl	XG$CheckHold$0$0
	ret
	G$CheckDoubleClick$0$0	= .
	.globl	G$CheckDoubleClick$0$0
	C$input_manager.c$72$1_0$504	= .
	.globl	C$input_manager.c$72$1_0$504
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:72: u8 CheckDoubleClick(u8 dev, u8 input)
;	---------------------------------
; Function CheckDoubleClick
; ---------------------------------
_CheckDoubleClick::
	ld	c, a
	ld	e, l
	C$input_manager.c$74$1_0$504	= .
	.globl	C$input_manager.c$74$1_0$504
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:74: return (g_IPM.Process[dev].State[input] == (IPM_STATE_PRESS + IPM_STATE_DOUBLE));
	ld	hl, #_g_IPM+0
	ld	a, c
	add	a, a
	add	a, a
	add	a, a
	ld	c, a
	ld	b, #0x00
	add	hl, bc
	inc	hl
	inc	hl
	ld	d, #0x00
	add	hl, de
	ld	a, (hl)
	sub	a, #0x81
	ld	a, #0x01
	ret	Z
	xor	a, a
	C$input_manager.c$75$1_0$504	= .
	.globl	C$input_manager.c$75$1_0$504
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:75: }
	C$input_manager.c$75$1_0$504	= .
	.globl	C$input_manager.c$75$1_0$504
	XG$CheckDoubleClick$0$0	= .
	.globl	XG$CheckDoubleClick$0$0
	ret
	G$CheckDoubleClickHold$0$0	= .
	.globl	G$CheckDoubleClickHold$0$0
	C$input_manager.c$79$1_0$506	= .
	.globl	C$input_manager.c$79$1_0$506
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:79: u8 CheckDoubleClickHold(u8 dev, u8 input)
;	---------------------------------
; Function CheckDoubleClickHold
; ---------------------------------
_CheckDoubleClickHold::
	ld	c, a
	ld	e, l
	C$input_manager.c$81$1_0$506	= .
	.globl	C$input_manager.c$81$1_0$506
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:81: return (g_IPM.Process[dev].State[input] == (IPM_STATE_ON + IPM_STATE_DOUBLE + IPM_STATE_HOLD));
	ld	hl, #_g_IPM+0
	ld	a, c
	add	a, a
	add	a, a
	add	a, a
	ld	c, a
	ld	b, #0x00
	add	hl, bc
	inc	hl
	inc	hl
	ld	d, #0x00
	add	hl, de
	ld	a, (hl)
	sub	a, #0x92
	ld	a, #0x01
	ret	Z
	xor	a, a
	C$input_manager.c$82$1_0$506	= .
	.globl	C$input_manager.c$82$1_0$506
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:82: }
	C$input_manager.c$82$1_0$506	= .
	.globl	C$input_manager.c$82$1_0$506
	XG$CheckDoubleClickHold$0$0	= .
	.globl	XG$CheckDoubleClickHold$0$0
	ret
	G$IPM_Initialize$0$0	= .
	.globl	G$IPM_Initialize$0$0
	C$input_manager.c$87$1_0$508	= .
	.globl	C$input_manager.c$87$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:87: void IPM_Initialize(IPM_Config* config)
;	---------------------------------
; Function IPM_Initialize
; ---------------------------------
_IPM_Initialize::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	ex	de, hl
	C$input_manager.c$89$3_0$510	= .
	.globl	C$input_manager.c$89$3_0$510
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:89: for(u8 dev = 0; dev < IPM_DEVICE_MAX; ++dev)
	ld	c, #0x00
00109$:
	C$input_manager.c$91$3_0$510	= .
	.globl	C$input_manager.c$91$3_0$510
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:91: IPM_Process* proc = &g_IPM.Process[dev];
	ld	a,c
	cp	a,#0x04
	jr	NC, 00102$
	add	a, a
	add	a, a
	add	a, a
	add	a, #<(_g_IPM)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #0x00
	adc	a, #>(_g_IPM)
	ld	b, a
	C$input_manager.c$92$3_0$510	= .
	.globl	C$input_manager.c$92$3_0$510
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:92: proc->CurrentStatus  = 0xFF;
	ld	a,l
	ld	h, b
	ld	(hl), #0xff
	C$input_manager.c$93$3_0$510	= .
	.globl	C$input_manager.c$93$3_0$510
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:93: proc->PreviousStatus = 0xFF;
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	h, b
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	ld	(hl), #0xff
	C$input_manager.c$95$5_0$512	= .
	.globl	C$input_manager.c$95$5_0$512
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:95: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
	push	iy
	ld	-4 (ix), a
	ld	-3 (ix), b
	pop	iy
	inc	iy
	inc	iy
	add	a, #0x05
	ld	-2 (ix), a
	ld	a, b
	adc	a, #0x00
	ld	-1 (ix), a
	ld	b, #0x00
00106$:
	ld	a, b
	sub	a, #0x03
	jr	NC, 00110$
	C$input_manager.c$97$5_0$512	= .
	.globl	C$input_manager.c$97$5_0$512
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:97: proc->State[in] = 0;
	push	iy
	ld	a, -4 (ix)
	pop	iy
	add	a, b
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	push	iy
	ld	a, -3 (ix)
	pop	iy
	adc	a, #0x00
	ld	h, a
	ld	(hl), #0x00
	C$input_manager.c$98$5_0$512	= .
	.globl	C$input_manager.c$98$5_0$512
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:98: proc->Timer[in] = 0xFF;
	ld	a, -2 (ix)
	add	a, b
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -1 (ix)
	adc	a, #0x00
	ld	h, a
	ld	(hl), #0xff
	C$input_manager.c$95$4_0$511	= .
	.globl	C$input_manager.c$95$4_0$511
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:95: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
	inc	b
	jr	00106$
00110$:
	C$input_manager.c$89$2_0$509	= .
	.globl	C$input_manager.c$89$2_0$509
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:89: for(u8 dev = 0; dev < IPM_DEVICE_MAX; ++dev)
	inc	c
	jr	00109$
00102$:
	C$input_manager.c$102$1_0$508	= .
	.globl	C$input_manager.c$102$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:102: g_IPM.EventsNum = 0;
	ld	hl, #(_g_IPM + 112)
	ld	(hl), #0x00
	C$input_manager.c$103$1_0$508	= .
	.globl	C$input_manager.c$103$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:103: g_IPM.Checker[IPM_EVENT_CLICK]             = CheckClick;
	ld	hl, #_CheckClick
	ld	((_g_IPM + 113)), hl
	C$input_manager.c$104$1_0$508	= .
	.globl	C$input_manager.c$104$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:104: g_IPM.Checker[IPM_EVENT_RELEASE]           = CheckRelease;
	ld	hl, #_CheckRelease
	ld	((_g_IPM + 121)), hl
	C$input_manager.c$105$1_0$508	= .
	.globl	C$input_manager.c$105$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:105: g_IPM.Checker[IPM_EVENT_HOLD]              = CheckHold;
	ld	hl, #_CheckHold
	ld	((_g_IPM + 115)), hl
	C$input_manager.c$106$1_0$508	= .
	.globl	C$input_manager.c$106$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:106: g_IPM.Checker[IPM_EVENT_DOUBLE_CLICK]      = CheckDoubleClick;
	ld	hl, #_CheckDoubleClick
	ld	((_g_IPM + 117)), hl
	C$input_manager.c$107$1_0$508	= .
	.globl	C$input_manager.c$107$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:107: g_IPM.Checker[IPM_EVENT_DOUBLE_CLICK_HOLD] = CheckDoubleClickHold;
	ld	hl, #_CheckDoubleClickHold
	ld	((_g_IPM + 119)), hl
	C$input_manager.c$109$1_0$508	= .
	.globl	C$input_manager.c$109$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:109: if(config == NULL)
	ld	a, d
	or	a, e
	jr	NZ, 00104$
	C$input_manager.c$110$1_0$508	= .
	.globl	C$input_manager.c$110$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:110: config = (IPM_Config*)&g_DefaultConfig;
	ld	de, #_g_DefaultConfig
00104$:
	C$input_manager.c$112$1_0$508	= .
	.globl	C$input_manager.c$112$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:112: Mem_Copy(config, &g_IPM.Config, sizeof(g_IPM.Config));
	ex	de, hl
	ld	de, #0x0012
	push	de
	ld	de, #(_g_IPM + 123)
	call	_Mem_Copy
	C$input_manager.c$113$1_0$508	= .
	.globl	C$input_manager.c$113$1_0$508
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:113: }
	ld	sp, ix
	pop	ix
	C$input_manager.c$113$1_0$508	= .
	.globl	C$input_manager.c$113$1_0$508
	XG$IPM_Initialize$0$0	= .
	.globl	XG$IPM_Initialize$0$0
	ret
	G$IPM_Update$0$0	= .
	.globl	G$IPM_Update$0$0
	C$input_manager.c$117$1_0$513	= .
	.globl	C$input_manager.c$117$1_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:117: void IPM_Update()
;	---------------------------------
; Function IPM_Update
; ---------------------------------
_IPM_Update::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	hl, #-18
	add	hl, sp
	ld	sp, hl
	C$input_manager.c$120$3_0$515	= .
	.globl	C$input_manager.c$120$3_0$515
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:120: for(u8 dev = 0; dev < IPM_DEVICE_MAX; ++dev)
	ld	-1 (ix), #0x00
00200$:
	ld	a, -1 (ix)
	sub	a, #0x04
	jp	NC, 00148$
	C$input_manager.c$122$3_0$515	= .
	.globl	C$input_manager.c$122$3_0$515
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:122: IPM_Process* proc = &g_IPM.Process[dev];
	ld	a, -1 (ix)
	add	a, a
	add	a, a
	add	a, a
	add	a, #<(_g_IPM)
	ld	c, a
	ld	a, #0x00
	adc	a, #>(_g_IPM)
	ld	-18 (ix), c
	ld	-17 (ix), a
	C$input_manager.c$123$2_0$513	= .
	.globl	C$input_manager.c$123$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:123: proc->PreviousStatus = proc->CurrentStatus;
	pop	bc
	push	bc
	inc	bc
	pop	hl
	push	hl
	ld	a, (hl)
	ld	(bc), a
	C$input_manager.c$125$3_0$515	= .
	.globl	C$input_manager.c$125$3_0$515
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:125: if(dev <= IPM_DEVICE_JOYSTICK_2) // Get joystick current status
	ld	a, #0x01
	sub	a, -1 (ix)
	jr	C, 00114$
	C$input_manager.c$127$4_0$516	= .
	.globl	C$input_manager.c$127$4_0$516
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:127: proc->CurrentStatus = Joystick_Read((dev == IPM_DEVICE_JOYSTICK_1) ? JOY_PORT_1 : JOY_PORT_2);
	pop	hl
	push	hl
	ld	a, -1 (ix)
	or	a, a
	jr	NZ, 00227$
	ld	de, #0x0003
	jr	00228$
00227$:
	ld	de, #0x004c
00228$:
	push	hl
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	call	_Joystick_Read
	ld	a, l
	pop	hl
	ld	(hl), a
	jp	00256$
00114$:
	C$input_manager.c$131$4_0$517	= .
	.globl	C$input_manager.c$131$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:131: u8 ks = dev - IPM_DEVICE_KEYBOARD_1;
	ld	a, -1 (ix)
	dec	a
	dec	a
	C$input_manager.c$132$4_0$517	= .
	.globl	C$input_manager.c$132$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:132: IPM_KeySet* keySet = &g_IPM.Config.KeySet[ks];
	ld	e, a
	add	a, a
	add	a, e
	add	a, a
	add	a, #<((_g_IPM + 129))
	ld	e, a
	ld	a, #0x00
	adc	a, #>((_g_IPM + 129))
	ld	d, a
	C$input_manager.c$134$4_0$517	= .
	.globl	C$input_manager.c$134$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:134: u8 flag = 0xFF;
	ld	-2 (ix), #0xff
	C$input_manager.c$135$4_0$517	= .
	.globl	C$input_manager.c$135$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:135: if(Keyboard_IsKeyPressed(keySet->Up))
	ld	a, (de)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	push	de
	ld	a, l
	call	_Keyboard_IsKeyPressed
	pop	de
	pop	bc
	or	a, a
	jr	Z, 00102$
	C$input_manager.c$136$4_0$517	= .
	.globl	C$input_manager.c$136$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:136: flag &= ~JOY_INPUT_DIR_UP;
	ld	-2 (ix), #0xfe
00102$:
	C$input_manager.c$137$4_0$517	= .
	.globl	C$input_manager.c$137$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:137: if(Keyboard_IsKeyPressed(keySet->Right))
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	ld	l, (hl)
;	spillPairReg hl
	push	bc
	push	de
	ld	a, l
	call	_Keyboard_IsKeyPressed
	pop	de
	pop	bc
	or	a, a
	jr	Z, 00104$
	C$input_manager.c$138$4_0$517	= .
	.globl	C$input_manager.c$138$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:138: flag &= ~JOY_INPUT_DIR_RIGHT;
	ld	a, -2 (ix)
	and	a, #0xf7
	ld	-2 (ix), a
00104$:
	C$input_manager.c$139$4_0$517	= .
	.globl	C$input_manager.c$139$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:139: if(Keyboard_IsKeyPressed(keySet->Down))
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	l, (hl)
;	spillPairReg hl
	push	bc
	push	de
	ld	a, l
	call	_Keyboard_IsKeyPressed
	pop	de
	pop	bc
	or	a, a
	jr	Z, 00106$
	C$input_manager.c$140$4_0$517	= .
	.globl	C$input_manager.c$140$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:140: flag &= ~JOY_INPUT_DIR_DOWN;
	ld	a, -2 (ix)
	and	a, #0xfd
	ld	-2 (ix), a
00106$:
	C$input_manager.c$141$4_0$517	= .
	.globl	C$input_manager.c$141$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:141: if(Keyboard_IsKeyPressed(keySet->Left))
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	inc	hl
	ld	l, (hl)
;	spillPairReg hl
	push	bc
	push	de
	ld	a, l
	call	_Keyboard_IsKeyPressed
	pop	de
	pop	bc
	or	a, a
	jr	Z, 00108$
	C$input_manager.c$142$4_0$517	= .
	.globl	C$input_manager.c$142$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:142: flag &= ~JOY_INPUT_DIR_LEFT;
	ld	a, -2 (ix)
	and	a, #0xfb
	ld	-2 (ix), a
00108$:
	C$input_manager.c$143$4_0$517	= .
	.globl	C$input_manager.c$143$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:143: if(Keyboard_IsKeyPressed(keySet->TriggerA))
	push	de
	pop	iy
	ld	l, 4 (iy)
;	spillPairReg hl
	push	bc
	push	de
	ld	a, l
	call	_Keyboard_IsKeyPressed
	pop	de
	pop	bc
	or	a, a
	jr	Z, 00110$
	C$input_manager.c$144$4_0$517	= .
	.globl	C$input_manager.c$144$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:144: flag &= ~JOY_INPUT_TRIGGER_A;
	ld	a, -2 (ix)
	and	a, #0xef
	ld	-2 (ix), a
00110$:
	C$input_manager.c$145$4_0$517	= .
	.globl	C$input_manager.c$145$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:145: if(Keyboard_IsKeyPressed(keySet->TriggerB))
	ld	hl, #5
	add	hl, de
	ld	e, (hl)
	push	bc
	ld	a, e
	call	_Keyboard_IsKeyPressed
	pop	bc
	or	a, a
	jr	Z, 00112$
	C$input_manager.c$146$4_0$517	= .
	.globl	C$input_manager.c$146$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:146: flag &= ~JOY_INPUT_TRIGGER_B;
	ld	a, -2 (ix)
	and	a, #0xdf
	ld	-2 (ix), a
00112$:
	C$input_manager.c$148$4_0$517	= .
	.globl	C$input_manager.c$148$4_0$517
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:148: proc->CurrentStatus = flag;
	pop	hl
	push	hl
	ld	a, -2 (ix)
	ld	(hl), a
	C$input_manager.c$152$2_0$513	= .
	.globl	C$input_manager.c$152$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:152: for(in = 0; in < IPM_INPUT_MAX; ++in)
00256$:
	ld	a, -18 (ix)
	add	a, #0x02
	ld	-16 (ix), a
	ld	a, -17 (ix)
	adc	a, #0x00
	ld	-15 (ix), a
	ld	-14 (ix), c
	ld	-13 (ix), b
	ld	-12 (ix), c
	ld	-11 (ix), b
	ld	a, -18 (ix)
	add	a, #0x05
	ld	-10 (ix), a
	ld	a, -17 (ix)
	adc	a, #0x00
	ld	-9 (ix), a
	ld	e, #0x00
00197$:
	C$input_manager.c$155$2_0$513	= .
	.globl	C$input_manager.c$155$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:155: if(proc->Timer[in] < 0xFF)
	ld	a, e
	add	a, -10 (ix)
	ld	-8 (ix), a
	ld	a, #0x00
	adc	a, -9 (ix)
	ld	-7 (ix), a
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	a, (hl)
	cp	a, #0xff
	jr	NC, 00117$
	C$input_manager.c$156$5_1$520	= .
	.globl	C$input_manager.c$156$5_1$520
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:156: proc->Timer[in]++;
	inc	a
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	(hl), a
00117$:
	C$input_manager.c$159$2_0$513	= .
	.globl	C$input_manager.c$159$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:159: if((proc->State[in] & IPM_STATE_PRESSMASK) == IPM_STATE_PRESS) // PRESS >> ON
	ld	a, e
	add	a, -16 (ix)
	ld	-6 (ix), a
	ld	a, #0x00
	adc	a, -15 (ix)
	ld	-5 (ix), a
	C$input_manager.c$200$2_0$513	= .
	.globl	C$input_manager.c$200$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:200: proc->State[in] &= ~IPM_STATE_PRESSMASK;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	d, (hl)
	C$input_manager.c$159$2_0$513	= .
	.globl	C$input_manager.c$159$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:159: if((proc->State[in] & IPM_STATE_PRESSMASK) == IPM_STATE_PRESS) // PRESS >> ON
	ld	-4 (ix), d
	ld	-3 (ix), #0x00
	ld	a, -4 (ix)
	and	a, #0x03
	ld	c, a
	ld	b, #0x00
	C$input_manager.c$161$2_0$513	= .
	.globl	C$input_manager.c$161$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:161: proc->State[in] &= ~IPM_STATE_PRESSMASK;
	ld	a, d
	and	a, #0xfc
	ld	-2 (ix), a
	C$input_manager.c$159$5_1$520	= .
	.globl	C$input_manager.c$159$5_1$520
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:159: if((proc->State[in] & IPM_STATE_PRESSMASK) == IPM_STATE_PRESS) // PRESS >> ON
	ld	a, c
	dec	a
	or	a, b
	jr	NZ, 00133$
	C$input_manager.c$161$6_1$521	= .
	.globl	C$input_manager.c$161$6_1$521
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:161: proc->State[in] &= ~IPM_STATE_PRESSMASK;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, -2 (ix)
	ld	(hl), a
	C$input_manager.c$162$6_1$521	= .
	.globl	C$input_manager.c$162$6_1$521
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:162: proc->State[in] |= IPM_STATE_ON;
	ld	a, -2 (ix)
	set	1, a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), a
	jp	00134$
00133$:
	C$input_manager.c$164$5_1$520	= .
	.globl	C$input_manager.c$164$5_1$520
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:164: else if((proc->State[in] & IPM_STATE_PRESSMASK) == IPM_STATE_RELEASE) // RELEASE >> OFF
	ld	a, c
	sub	a, #0x03
	or	a, b
	jr	NZ, 00130$
	C$input_manager.c$166$6_1$522	= .
	.globl	C$input_manager.c$166$6_1$522
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:166: proc->State[in] &= ~IPM_STATE_PRESSMASK;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, -2 (ix)
	ld	(hl), a
	C$input_manager.c$167$6_1$522	= .
	.globl	C$input_manager.c$167$6_1$522
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:167: proc->State[in] &= ~IPM_STATE_HOLDMASK;
	ld	a, -2 (ix)
	and	a, #0xcf
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), a
	C$input_manager.c$168$6_1$522	= .
	.globl	C$input_manager.c$168$6_1$522
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:168: proc->State[in] |= IPM_STATE_OFF;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), a
	jr	00134$
00130$:
	C$input_manager.c$170$5_1$520	= .
	.globl	C$input_manager.c$170$5_1$520
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:170: else if(((proc->State[in] & IPM_STATE_HOLDMASK) == 0) && ((proc->State[in] & IPM_STATE_PRESSMASK) == IPM_STATE_ON) && (proc->Timer[in] > g_IPM.Config.HoldTimer)) // ON >> ON + HOLD
	ld	a, d
	and	a, #0x30
	jr	NZ, 00125$
	ld	a, c
	sub	a, #0x02
	or	a, b
	jr	NZ, 00125$
	ld	hl, #_g_IPM + 127
	ld	c, (hl)
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	b, (hl)
	ld	a, c
	sub	a, b
	jr	NC, 00125$
	C$input_manager.c$172$6_1$523	= .
	.globl	C$input_manager.c$172$6_1$523
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:172: proc->State[in] |= IPM_STATE_HOLD;
	set	4, d
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), d
	jr	00134$
00125$:
	C$input_manager.c$174$5_1$520	= .
	.globl	C$input_manager.c$174$5_1$520
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:174: else if(((proc->State[in] & IPM_STATE_HOLDMASK) == IPM_STATE_HOLD)) // ON + HOLD >> ON + HOLDING
	ld	a, -4 (ix)
	and	a, #0x30
	ld	c, a
	ld	b, #0x00
	ld	a, c
	sub	a, #0x10
	or	a, b
	jr	NZ, 00122$
	C$input_manager.c$176$6_1$524	= .
	.globl	C$input_manager.c$176$6_1$524
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:176: proc->State[in] &= ~IPM_STATE_HOLDMASK;
	ld	a, d
	and	a, #0xcf
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), a
	C$input_manager.c$177$6_1$524	= .
	.globl	C$input_manager.c$177$6_1$524
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:177: proc->State[in] |= IPM_STATE_HOLDING;
	set	5, a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), a
	jr	00134$
00122$:
	C$input_manager.c$179$5_1$520	= .
	.globl	C$input_manager.c$179$5_1$520
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:179: else if(((proc->State[in] & IPM_STATE_PRESSMASK) == IPM_STATE_OFF) && (proc->Timer[in] > g_IPM.Config.DoubleClickTimer)) // OFF + DBL >> OFF
	ld	a, d
	and	a, #0x03
	jr	NZ, 00134$
	ld	hl, #(_g_IPM + 128)
	ld	c, (hl)
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	b, (hl)
	ld	a, c
	sub	a, b
	jr	NC, 00134$
	C$input_manager.c$181$6_1$525	= .
	.globl	C$input_manager.c$181$6_1$525
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:181: proc->State[in] &= ~IPM_STATE_DOUBLE;
	res	7, d
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), d
00134$:
	C$input_manager.c$123$2_0$513	= .
	.globl	C$input_manager.c$123$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:123: proc->PreviousStatus = proc->CurrentStatus;
	pop	hl
	push	hl
	ld	a, (hl)
	ld	-2 (ix), a
	C$input_manager.c$186$5_2$526	= .
	.globl	C$input_manager.c$186$5_2$526
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:186: if(in == IPM_INPUT_STICK)
	ld	a, e
	or	a, a
	jr	NZ, 00136$
	C$input_manager.c$188$6_2$527	= .
	.globl	C$input_manager.c$188$6_2$527
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:188: curOn = (proc->CurrentStatus & JOY_INPUT_DIR_MASK) != JOY_INPUT_DIR_MASK;
	ld	a, -2 (ix)
	and	a, #0x0f
	ld	c, a
	ld	b, #0x00
	ld	a, c
	sub	a, #0x0f
	or	a, b
	ld	a, #0x01
	jr	Z, 00554$
	xor	a, a
00554$:
	xor	a, #0x01
	ld	c, a
	C$input_manager.c$189$6_2$527	= .
	.globl	C$input_manager.c$189$6_2$527
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:189: prevOn = (proc->PreviousStatus & JOY_INPUT_DIR_MASK) != JOY_INPUT_DIR_MASK;
	ld	l, -12 (ix)
	ld	h, -11 (ix)
	ld	a, (hl)
	and	a, #0x0f
	ld	d, #0x00
	sub	a, #0x0f
	or	a, d
	ld	a, #0x01
	jr	Z, 00556$
	xor	a, a
00556$:
	xor	a, #0x01
	ld	-2 (ix), a
	jr	00137$
00136$:
	C$input_manager.c$193$6_2$528	= .
	.globl	C$input_manager.c$193$6_2$528
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:193: u8 mask = (in == IPM_INPUT_BUTTON_A) ? JOY_INPUT_TRIGGER_A : JOY_INPUT_TRIGGER_B;
	ld	a, e
	dec	a
	jr	NZ, 00229$
	ld	b, #0x10
	jr	00230$
00229$:
	ld	b, #0x20
00230$:
	C$input_manager.c$194$6_2$528	= .
	.globl	C$input_manager.c$194$6_2$528
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:194: curOn = (proc->CurrentStatus & mask) == 0;
	ld	a, -2 (ix)
	and	a,b
	ld	a, #0x01
	jr	Z, 00560$
	xor	a, a
00560$:
	ld	c, a
	C$input_manager.c$195$6_2$528	= .
	.globl	C$input_manager.c$195$6_2$528
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:195: prevOn = (proc->PreviousStatus & mask) == 0;
	ld	l, -14 (ix)
	ld	h, -13 (ix)
	ld	a, (hl)
	and	a,b
	ld	a, #0x01
	jr	Z, 00562$
	xor	a, a
00562$:
	ld	-2 (ix), a
00137$:
	C$input_manager.c$198$5_2$526	= .
	.globl	C$input_manager.c$198$5_2$526
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:198: if(curOn && !prevOn) // OFF >> PRESS
	ld	a, c
	or	a, a
	jr	Z, 00144$
	ld	a, -2 (ix)
	or	a, a
	jr	NZ, 00144$
	C$input_manager.c$200$6_2$529	= .
	.globl	C$input_manager.c$200$6_2$529
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:200: proc->State[in] &= ~IPM_STATE_PRESSMASK;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, (hl)
	and	a, #0xfc
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), a
	C$input_manager.c$201$6_2$529	= .
	.globl	C$input_manager.c$201$6_2$529
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:201: proc->State[in] |= IPM_STATE_PRESS;
	set	0, a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), a
	C$input_manager.c$202$6_2$529	= .
	.globl	C$input_manager.c$202$6_2$529
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:202: if(proc->Timer[in] <= g_IPM.Config.DoubleClickTimer)
	ld	hl, #(_g_IPM + 128)
	ld	c, (hl)
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	b, (hl)
	ld	a, c
	sub	a, b
	jr	C, 00139$
	C$input_manager.c$203$6_2$529	= .
	.globl	C$input_manager.c$203$6_2$529
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:203: proc->State[in] |= IPM_STATE_DOUBLE;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, (hl)
	set	7, a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), a
00139$:
	C$input_manager.c$204$6_2$529	= .
	.globl	C$input_manager.c$204$6_2$529
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:204: proc->Timer[in] = 0;
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	(hl), #0x00
	jr	00198$
00144$:
	C$input_manager.c$206$5_2$526	= .
	.globl	C$input_manager.c$206$5_2$526
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:206: else if(!curOn && prevOn) // ON >> RELEASE
	ld	a, c
	or	a, a
	jr	NZ, 00198$
	ld	a, -2 (ix)
	or	a, a
	jr	Z, 00198$
	C$input_manager.c$208$6_2$530	= .
	.globl	C$input_manager.c$208$6_2$530
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:208: proc->State[in] = IPM_STATE_RELEASE;
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), #0x03
	C$input_manager.c$209$6_2$530	= .
	.globl	C$input_manager.c$209$6_2$530
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:209: proc->Timer[in] = 0;
	ld	l, -8 (ix)
	ld	h, -7 (ix)
	ld	(hl), #0x00
00198$:
	C$input_manager.c$152$4_1$519	= .
	.globl	C$input_manager.c$152$4_1$519
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:152: for(in = 0; in < IPM_INPUT_MAX; ++in)
	inc	e
	ld	a, e
	sub	a, #0x03
	jp	C, 00197$
	C$input_manager.c$120$2_0$514	= .
	.globl	C$input_manager.c$120$2_0$514
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:120: for(u8 dev = 0; dev < IPM_DEVICE_MAX; ++dev)
	inc	-1 (ix)
	jp	00200$
00148$:
	C$input_manager.c$215$2_0$531	= .
	.globl	C$input_manager.c$215$2_0$531
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:215: for(u8 i = 0; i < g_IPM.EventsNum; ++i)
	ld	-3 (ix), #0x00
00224$:
	ld	hl, #_g_IPM + 112
	ld	a,-3 (ix)
	sub	a,(hl)
	jp	NC, 00225$
	C$input_manager.c$217$3_0$532	= .
	.globl	C$input_manager.c$217$3_0$532
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:217: IPM_Event* entry = &g_IPM.Events[i];
	ld	bc, #_g_IPM + 32
	ld	l, -3 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	e, l
	add	hl, hl
	add	hl, hl
	add	hl, de
	ld	h, #0x00
	add	hl, bc
	C$input_manager.c$219$3_0$532	= .
	.globl	C$input_manager.c$219$3_0$532
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:219: IPM_cb cb = entry->Callback;
;	spillPairReg hl
;	spillPairReg hl
	ld	-7 (ix), l
	ld	-6 (ix), h
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	inc	hl
	ld	a, (hl)
	ld	-13 (ix), a
	inc	hl
	ld	a, (hl)
	C$input_manager.c$220$3_0$532	= .
	.globl	C$input_manager.c$220$3_0$532
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:220: if(cb == NULL)
	ld	-12 (ix), a
	or	a, -13 (ix)
	jp	Z, 00195$
	C$input_manager.c$223$3_0$532	= .
	.globl	C$input_manager.c$223$3_0$532
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:223: if(entry->Device < IPM_DEVICE_MAX)
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	c, (hl)
	C$input_manager.c$226$2_0$513	= .
	.globl	C$input_manager.c$226$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:226: if(entry->Event < IPM_EVENT_MAX)
	ld	a, -7 (ix)
	add	a, #0x02
	ld	-5 (ix), a
	ld	a, -6 (ix)
	adc	a, #0x00
	ld	-4 (ix), a
	C$input_manager.c$229$2_0$513	= .
	.globl	C$input_manager.c$229$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:229: if(entry->Input < IPM_INPUT_MAX)
	ld	a, -7 (ix)
	add	a, #0x01
	ld	-2 (ix), a
	ld	a, -6 (ix)
	adc	a, #0x00
	ld	-1 (ix), a
	C$input_manager.c$232$2_0$513	= .
	.globl	C$input_manager.c$232$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:232: if(g_IPM.Checker[ev](dev, in))
	C$input_manager.c$223$3_0$532	= .
	.globl	C$input_manager.c$223$3_0$532
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:223: if(entry->Device < IPM_DEVICE_MAX)
	ld	a, c
	sub	a, #0x04
	jp	NC, 00289$
	C$input_manager.c$225$4_0$533	= .
	.globl	C$input_manager.c$225$4_0$533
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:225: u8 dev = entry->Device;
	ld	-10 (ix), c
	C$input_manager.c$226$4_0$533	= .
	.globl	C$input_manager.c$226$4_0$533
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:226: if(entry->Event < IPM_EVENT_MAX)
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	a, (hl)
	cp	a, #0x05
	jp	NC, 00274$
	C$input_manager.c$228$5_0$534	= .
	.globl	C$input_manager.c$228$5_0$534
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:228: u8 ev = entry->Event;
	ld	b, a
	C$input_manager.c$229$5_0$534	= .
	.globl	C$input_manager.c$229$5_0$534
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:229: if(entry->Input < IPM_INPUT_MAX)
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	ld	c, (hl)
	C$input_manager.c$232$2_0$513	= .
	.globl	C$input_manager.c$232$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:232: if(g_IPM.Checker[ev](dev, in))
	ld	a, b
	add	a, a
	ld	e, a
	ld	hl, #(_g_IPM + 113)
	ld	d, #0x00
	add	hl, de
	C$input_manager.c$229$5_0$534	= .
	.globl	C$input_manager.c$229$5_0$534
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:229: if(entry->Input < IPM_INPUT_MAX)
	ld	a, c
	sub	a, #0x03
	jr	NC, 00267$
	C$input_manager.c$231$6_0$535	= .
	.globl	C$input_manager.c$231$6_0$535
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:231: u8 in = entry->Input;
	C$input_manager.c$232$6_0$535	= .
	.globl	C$input_manager.c$232$6_0$535
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:232: if(g_IPM.Checker[ev](dev, in))
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	bc
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -10 (ix)
	push	de
	pop	iy
	call	___sdcc_call_iy
	pop	bc
	or	a, a
	jp	Z, 00195$
	C$input_manager.c$233$6_0$535	= .
	.globl	C$input_manager.c$233$6_0$535
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:233: cb(dev, in, ev);
	push	bc
	inc	sp
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -10 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -12 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
	jp	00195$
	C$input_manager.c$237$2_0$513	= .
	.globl	C$input_manager.c$237$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:237: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
00267$:
	ld	-2 (ix), l
	ld	-1 (ix), h
	ld	c, #0x00
00203$:
	ld	a, c
	sub	a, #0x03
	jp	NC, 00195$
	C$input_manager.c$238$7_0$537	= .
	.globl	C$input_manager.c$238$7_0$537
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:238: if(g_IPM.Checker[ev](dev, in))
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	bc
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -10 (ix)
	push	de
	pop	iy
	call	___sdcc_call_iy
	pop	bc
	or	a, a
	jr	Z, 00204$
	C$input_manager.c$239$7_0$537	= .
	.globl	C$input_manager.c$239$7_0$537
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:239: cb(dev, in, ev);
	push	bc
	push	bc
	inc	sp
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -10 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -12 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
	pop	bc
00204$:
	C$input_manager.c$237$7_0$537	= .
	.globl	C$input_manager.c$237$7_0$537
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:237: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
	inc	c
	jr	00203$
	C$input_manager.c$244$2_0$513	= .
	.globl	C$input_manager.c$244$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:244: for(u8 ev = 0; ev < IPM_EVENT_MAX; ++ev)
00274$:
	ld	a, -2 (ix)
	ld	-9 (ix), a
	ld	a, -1 (ix)
	ld	-8 (ix), a
	ld	-2 (ix), #0x00
00209$:
	ld	a, -2 (ix)
	sub	a, #0x05
	jp	NC, 00195$
	C$input_manager.c$246$7_0$540	= .
	.globl	C$input_manager.c$246$7_0$540
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:246: if(entry->Input < IPM_INPUT_MAX)
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-4 (ix), a
	C$input_manager.c$249$2_0$513	= .
	.globl	C$input_manager.c$249$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:249: if(g_IPM.Checker[ev](dev, in))
	ld	a, -2 (ix)
	add	a, a
	ld	-1 (ix), a
	C$input_manager.c$246$7_0$540	= .
	.globl	C$input_manager.c$246$7_0$540
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:246: if(entry->Input < IPM_INPUT_MAX)
	ld	a, -4 (ix)
	sub	a, #0x03
	jr	NC, 00273$
	C$input_manager.c$248$8_0$541	= .
	.globl	C$input_manager.c$248$8_0$541
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:248: u8 in = entry->Input;
	ld	a, -4 (ix)
	ld	-6 (ix), a
	C$input_manager.c$249$8_0$541	= .
	.globl	C$input_manager.c$249$8_0$541
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:249: if(g_IPM.Checker[ev](dev, in))
	ld	a, #<((_g_IPM + 113))
	add	a, -1 (ix)
	ld	-5 (ix), a
	ld	a, #>((_g_IPM + 113))
	adc	a, #0x00
	ld	-4 (ix), a
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	l, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -10 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -5 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -4 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
	or	a, a
	jp	Z, 00210$
	C$input_manager.c$250$8_0$541	= .
	.globl	C$input_manager.c$250$8_0$541
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:250: cb(dev, in, ev);
	ld	a, -2 (ix)
	push	af
	inc	sp
	ld	l, -6 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -10 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -12 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
	jr	00210$
	C$input_manager.c$254$2_0$513	= .
	.globl	C$input_manager.c$254$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:254: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
00273$:
	ld	a, -1 (ix)
	add	a, #<((_g_IPM + 113))
	ld	-7 (ix), a
	ld	a, #0x00
	adc	a, #>((_g_IPM + 113))
	ld	-6 (ix), a
	ld	-1 (ix), #0x00
00206$:
	ld	a, -1 (ix)
	sub	a, #0x03
	jr	NC, 00210$
	C$input_manager.c$255$9_0$543	= .
	.globl	C$input_manager.c$255$9_0$543
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:255: if(g_IPM.Checker[ev](dev, in))
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	a, (hl)
	ld	-5 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	l, -1 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -10 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -5 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -4 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
	ld	-4 (ix), a
	or	a, a
	jr	Z, 00207$
	C$input_manager.c$256$9_0$543	= .
	.globl	C$input_manager.c$256$9_0$543
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:256: cb(dev, in, ev);
	ld	a, -2 (ix)
	push	af
	inc	sp
	ld	l, -1 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -10 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -12 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
00207$:
	C$input_manager.c$254$9_0$543	= .
	.globl	C$input_manager.c$254$9_0$543
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:254: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
	inc	-1 (ix)
	jr	00206$
00210$:
	C$input_manager.c$244$6_0$539	= .
	.globl	C$input_manager.c$244$6_0$539
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:244: for(u8 ev = 0; ev < IPM_EVENT_MAX; ++ev)
	inc	-2 (ix)
	jp	00209$
	C$input_manager.c$263$2_0$513	= .
	.globl	C$input_manager.c$263$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:263: for(u8 dev = 0; dev < IPM_DEVICE_MAX; ++dev)
00289$:
	ld	a, -2 (ix)
	ld	-11 (ix), a
	ld	a, -1 (ix)
	ld	-10 (ix), a
	ld	a, -5 (ix)
	ld	-9 (ix), a
	ld	a, -4 (ix)
	ld	-8 (ix), a
	ld	a, -2 (ix)
	ld	-7 (ix), a
	ld	a, -1 (ix)
	ld	-6 (ix), a
	ld	-2 (ix), #0x00
00221$:
	ld	a, -2 (ix)
	sub	a, #0x04
	jp	NC, 00195$
	C$input_manager.c$265$6_0$546	= .
	.globl	C$input_manager.c$265$6_0$546
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:265: if(entry->Event < IPM_EVENT_MAX)
	ld	l, -9 (ix)
	ld	h, -8 (ix)
	ld	a, (hl)
	ld	-1 (ix), a
	sub	a, #0x05
	jp	NC, 00288$
	C$input_manager.c$267$7_0$547	= .
	.globl	C$input_manager.c$267$7_0$547
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:267: u8 ev = entry->Event;
	ld	b, -1 (ix)
	C$input_manager.c$268$7_0$547	= .
	.globl	C$input_manager.c$268$7_0$547
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:268: if(entry->Input < IPM_INPUT_MAX)
	ld	l, -11 (ix)
	ld	h, -10 (ix)
	ld	c, (hl)
	C$input_manager.c$271$2_0$513	= .
	.globl	C$input_manager.c$271$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:271: if(g_IPM.Checker[ev](dev, in))
	ld	a, b
	add	a, a
	ld	e, a
	C$input_manager.c$268$7_0$547	= .
	.globl	C$input_manager.c$268$7_0$547
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:268: if(entry->Input < IPM_INPUT_MAX)
	ld	a, c
	sub	a, #0x03
	jr	NC, 00281$
	C$input_manager.c$270$8_0$548	= .
	.globl	C$input_manager.c$270$8_0$548
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:270: u8 in = entry->Input;
	C$input_manager.c$271$8_0$548	= .
	.globl	C$input_manager.c$271$8_0$548
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:271: if(g_IPM.Checker[ev](dev, in))
	ld	hl, #(_g_IPM + 113)
	ld	d, #0x00
	add	hl, de
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	bc
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	push	de
	pop	iy
	call	___sdcc_call_iy
	pop	bc
	or	a, a
	jp	Z, 00222$
	C$input_manager.c$272$8_0$548	= .
	.globl	C$input_manager.c$272$8_0$548
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:272: cb(dev, in, ev);
	push	bc
	inc	sp
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -12 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
	jp	00222$
	C$input_manager.c$276$2_0$513	= .
	.globl	C$input_manager.c$276$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:276: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
00281$:
	ld	a, #<((_g_IPM + 113))
	add	a, e
	ld	-5 (ix), a
	ld	a, #>((_g_IPM + 113))
	adc	a, #0x00
	ld	-4 (ix), a
	ld	c, #0x00
00212$:
	ld	a, c
	sub	a, #0x03
	jp	NC, 00222$
	C$input_manager.c$277$9_0$550	= .
	.globl	C$input_manager.c$277$9_0$550
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:277: if(g_IPM.Checker[ev](dev, in))
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	bc
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	push	de
	pop	iy
	call	___sdcc_call_iy
	pop	bc
	or	a, a
	jr	Z, 00213$
	C$input_manager.c$278$9_0$550	= .
	.globl	C$input_manager.c$278$9_0$550
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:278: cb(dev, in, ev);
	push	bc
	push	bc
	inc	sp
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -12 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
	pop	bc
00213$:
	C$input_manager.c$276$9_0$550	= .
	.globl	C$input_manager.c$276$9_0$550
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:276: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
	inc	c
	jr	00212$
	C$input_manager.c$283$2_0$513	= .
	.globl	C$input_manager.c$283$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:283: for(u8 ev = 0; ev < IPM_EVENT_MAX; ++ev)
00288$:
	ld	-1 (ix), #0x00
00218$:
	ld	a, -1 (ix)
	sub	a, #0x05
	jp	NC, 00222$
	C$input_manager.c$285$9_0$553	= .
	.globl	C$input_manager.c$285$9_0$553
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:285: if(entry->Input < IPM_INPUT_MAX)
	ld	l, -7 (ix)
	ld	h, -6 (ix)
	ld	c, (hl)
	C$input_manager.c$288$2_0$513	= .
	.globl	C$input_manager.c$288$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:288: if(g_IPM.Checker[ev](dev, in))
	ld	a, -1 (ix)
	add	a, a
	ld	-4 (ix), a
	C$input_manager.c$285$9_0$553	= .
	.globl	C$input_manager.c$285$9_0$553
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:285: if(entry->Input < IPM_INPUT_MAX)
	ld	a, c
	sub	a, #0x03
	jr	NC, 00287$
	C$input_manager.c$287$10_0$554	= .
	.globl	C$input_manager.c$287$10_0$554
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:287: u8 in = entry->Input;
	C$input_manager.c$288$10_0$554	= .
	.globl	C$input_manager.c$288$10_0$554
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:288: if(g_IPM.Checker[ev](dev, in))
	ld	a, #<((_g_IPM + 113))
	add	a, -4 (ix)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, #>((_g_IPM + 113))
	adc	a, #0x00
	ld	h, a
;	spillPairReg hl
;	spillPairReg hl
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	bc
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	push	de
	pop	iy
	call	___sdcc_call_iy
	pop	bc
	or	a, a
	jr	Z, 00219$
	C$input_manager.c$289$10_0$554	= .
	.globl	C$input_manager.c$289$10_0$554
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:289: cb(dev, in, ev);
	ld	a, -1 (ix)
	push	af
	inc	sp
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -12 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
	jr	00219$
	C$input_manager.c$293$2_0$513	= .
	.globl	C$input_manager.c$293$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:293: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
00287$:
	ld	a, -4 (ix)
	add	a, #<((_g_IPM + 113))
	ld	-5 (ix), a
	ld	a, #0x00
	adc	a, #>((_g_IPM + 113))
	ld	-4 (ix), a
	ld	c, #0x00
00215$:
	ld	a, c
	sub	a, #0x03
	jr	NC, 00219$
	C$input_manager.c$294$11_0$556	= .
	.globl	C$input_manager.c$294$11_0$556
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:294: if(g_IPM.Checker[ev](dev, in))
	ld	l, -5 (ix)
	ld	h, -4 (ix)
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	bc
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	push	de
	pop	iy
	call	___sdcc_call_iy
	pop	bc
	or	a, a
	jr	Z, 00216$
	C$input_manager.c$295$11_0$556	= .
	.globl	C$input_manager.c$295$11_0$556
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:295: cb(dev, in, ev);
	push	bc
	ld	a, -1 (ix)
	push	af
	inc	sp
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	a, -2 (ix)
	push	iy
	ex	(sp), hl
	ld	l, -13 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	ex	(sp), hl
	ld	h, -12 (ix)
;	spillPairReg hl
;	spillPairReg hl
	ex	(sp), hl
	pop	iy
	call	___sdcc_call_iy
	pop	bc
00216$:
	C$input_manager.c$293$11_0$556	= .
	.globl	C$input_manager.c$293$11_0$556
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:293: for(u8 in = 0; in < IPM_INPUT_MAX; ++in)
	inc	c
	jr	00215$
00219$:
	C$input_manager.c$283$8_0$552	= .
	.globl	C$input_manager.c$283$8_0$552
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:283: for(u8 ev = 0; ev < IPM_EVENT_MAX; ++ev)
	inc	-1 (ix)
	jp	00218$
00222$:
	C$input_manager.c$263$5_0$545	= .
	.globl	C$input_manager.c$263$5_0$545
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:263: for(u8 dev = 0; dev < IPM_DEVICE_MAX; ++dev)
	inc	-2 (ix)
	jp	00221$
00195$:
	C$input_manager.c$215$2_0$531	= .
	.globl	C$input_manager.c$215$2_0$531
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:215: for(u8 i = 0; i < g_IPM.EventsNum; ++i)
	inc	-3 (ix)
	jp	00224$
00225$:
	C$input_manager.c$302$2_0$513	= .
	.globl	C$input_manager.c$302$2_0$513
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:302: }
	ld	sp, ix
	pop	ix
	C$input_manager.c$302$2_0$513	= .
	.globl	C$input_manager.c$302$2_0$513
	XG$IPM_Update$0$0	= .
	.globl	XG$IPM_Update$0$0
	ret
	G$IPM_RegisterEvent$0$0	= .
	.globl	G$IPM_RegisterEvent$0$0
	C$input_manager.c$306$2_0$558	= .
	.globl	C$input_manager.c$306$2_0$558
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:306: bool IPM_RegisterEvent(u8 dev, u8 input, u8 event, IPM_cb cb)
;	---------------------------------
; Function IPM_RegisterEvent
; ---------------------------------
_IPM_RegisterEvent::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	dec	sp
	ld	-1 (ix), a
	ld	-2 (ix), l
	C$input_manager.c$308$1_0$558	= .
	.globl	C$input_manager.c$308$1_0$558
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:308: if(g_IPM.EventsNum < IPM_EVENT_TAB_SIZE - 1)
	ld	a, (#(_g_IPM + 112) + 0)
	ld	-3 (ix), a
	sub	a, #0x0f
	jr	NC, 00102$
	C$input_manager.c$310$2_0$559	= .
	.globl	C$input_manager.c$310$2_0$559
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:310: u8 i = g_IPM.EventsNum++;
	ld	a, -3 (ix)
	inc	a
	ld	hl, #(_g_IPM + 112)
	ld	(hl), a
	ld	e, -3 (ix)
	C$input_manager.c$311$2_0$559	= .
	.globl	C$input_manager.c$311$2_0$559
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:311: IPM_Event* ev = &g_IPM.Events[i];
	ld	bc, #_g_IPM + 32
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	add	hl, hl
	add	hl, de
	ld	h, #0x00
	add	hl, bc
	ex	de, hl
	C$input_manager.c$312$2_0$559	= .
	.globl	C$input_manager.c$312$2_0$559
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:312: ev->Device = dev;
	ld	a, -1 (ix)
	ld	(de), a
	C$input_manager.c$313$2_0$559	= .
	.globl	C$input_manager.c$313$2_0$559
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:313: ev->Input = input;
	ld	c, e
	ld	b, d
	inc	bc
	ld	a, -2 (ix)
	ld	(bc), a
	C$input_manager.c$314$2_0$559	= .
	.globl	C$input_manager.c$314$2_0$559
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:314: ev->Event = event;
	ld	c, e
	ld	b, d
	inc	bc
	inc	bc
	ld	a, 4 (ix)
	ld	(bc), a
	C$input_manager.c$315$2_0$559	= .
	.globl	C$input_manager.c$315$2_0$559
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:315: ev->Callback = cb;
	inc	de
	inc	de
	inc	de
	ld	a, 5 (ix)
	ld	(de), a
	inc	de
	ld	a, 6 (ix)
	ld	(de), a
	C$input_manager.c$316$2_0$559	= .
	.globl	C$input_manager.c$316$2_0$559
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:316: return TRUE;
	ld	a, #0x01
	jr	00103$
00102$:
	C$input_manager.c$318$1_0$558	= .
	.globl	C$input_manager.c$318$1_0$558
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:318: return FALSE;
	xor	a, a
00103$:
	C$input_manager.c$319$1_0$558	= .
	.globl	C$input_manager.c$319$1_0$558
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:319: }
	ld	sp, ix
	pop	ix
	pop	hl
	pop	bc
	inc	sp
	jp	(hl)
	G$IPM_GetStickDirection$0$0	= .
	.globl	G$IPM_GetStickDirection$0$0
	C$input_manager.c$323$1_0$561	= .
	.globl	C$input_manager.c$323$1_0$561
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:323: u8 IPM_GetStickDirection(u8 dev)
;	---------------------------------
; Function IPM_GetStickDirection
; ---------------------------------
_IPM_GetStickDirection::
	ld	e, a
	C$input_manager.c$325$1_0$561	= .
	.globl	C$input_manager.c$325$1_0$561
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:325: u8 in = g_IPM.Process[dev].CurrentStatus;
	ld	bc, #_g_IPM+0
	ld	a, e
	add	a, a
	add	a, a
	add	a, a
	ld	l, a
	ld	h, #0x00
	add	hl, bc
	ld	a, (hl)
	C$input_manager.c$326$1_0$561	= .
	.globl	C$input_manager.c$326$1_0$561
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:326: in = ~in;
	cpl
	C$input_manager.c$327$1_0$561	= .
	.globl	C$input_manager.c$327$1_0$561
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:327: in &= JOY_INPUT_DIR_MASK;
	and	a, #0x0f
	ld	c, a
	C$input_manager.c$328$1_0$561	= .
	.globl	C$input_manager.c$328$1_0$561
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:328: switch(in)
	ld	a, #0x0a
	sub	a, c
	jr	C, 00110$
	ld	b, #0x00
	ld	hl, #00118$
	add	hl, bc
	add	hl, bc
	add	hl, bc
	jp	(hl)
00118$:
	jp	00110$
	jp	00101$
	jp	00105$
	jp	00110$
	jp	00107$
	jp	00108$
	jp	00106$
	jp	00110$
	jp	00103$
	jp	00102$
	jp	00104$
	C$input_manager.c$330$2_0$562	= .
	.globl	C$input_manager.c$330$2_0$562
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:330: case JOY_INPUT_DIR_UP:			return 0;
00101$:
	xor	a, a
	ret
	C$input_manager.c$331$2_0$562	= .
	.globl	C$input_manager.c$331$2_0$562
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:331: case JOY_INPUT_DIR_UP_RIGHT:	return 1;
00102$:
	ld	a, #0x01
	ret
	C$input_manager.c$332$2_0$562	= .
	.globl	C$input_manager.c$332$2_0$562
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:332: case JOY_INPUT_DIR_RIGHT:		return 2;
00103$:
	ld	a, #0x02
	ret
	C$input_manager.c$333$2_0$562	= .
	.globl	C$input_manager.c$333$2_0$562
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:333: case JOY_INPUT_DIR_DOWN_RIGHT:	return 3;
00104$:
	ld	a, #0x03
	ret
	C$input_manager.c$334$2_0$562	= .
	.globl	C$input_manager.c$334$2_0$562
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:334: case JOY_INPUT_DIR_DOWN:		return 4;
00105$:
	ld	a, #0x04
	ret
	C$input_manager.c$335$2_0$562	= .
	.globl	C$input_manager.c$335$2_0$562
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:335: case JOY_INPUT_DIR_DOWN_LEFT:	return 5;
00106$:
	ld	a, #0x05
	ret
	C$input_manager.c$336$2_0$562	= .
	.globl	C$input_manager.c$336$2_0$562
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:336: case JOY_INPUT_DIR_LEFT:		return 6;
00107$:
	ld	a, #0x06
	ret
	C$input_manager.c$337$2_0$562	= .
	.globl	C$input_manager.c$337$2_0$562
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:337: case JOY_INPUT_DIR_UP_LEFT:		return 7;
00108$:
	ld	a, #0x07
	ret
	C$input_manager.c$339$1_0$561	= .
	.globl	C$input_manager.c$339$1_0$561
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:339: }
00110$:
	C$input_manager.c$341$1_0$561	= .
	.globl	C$input_manager.c$341$1_0$561
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:341: return 0xFF;
	ld	a, #0xff
	C$input_manager.c$342$1_0$561	= .
	.globl	C$input_manager.c$342$1_0$561
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:342: }
	C$input_manager.c$342$1_0$561	= .
	.globl	C$input_manager.c$342$1_0$561
	XG$IPM_GetStickDirection$0$0	= .
	.globl	XG$IPM_GetStickDirection$0$0
	ret
	G$IPM_GetEventName$0$0	= .
	.globl	G$IPM_GetEventName$0$0
	C$input_manager.c$346$1_0$564	= .
	.globl	C$input_manager.c$346$1_0$564
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:346: const c8* IPM_GetEventName(u8 ev)
;	---------------------------------
; Function IPM_GetEventName
; ---------------------------------
_IPM_GetEventName::
	ld	c, a
	C$input_manager.c$348$1_0$564	= .
	.globl	C$input_manager.c$348$1_0$564
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:348: switch(ev)
	ld	a, #0x04
	sub	a, c
	jr	C, 00107$
	ld	b, #0x00
	ld	hl, #00115$
	add	hl, bc
	add	hl, bc
	add	hl, bc
	jp	(hl)
00115$:
	jp	00101$
	jp	00103$
	jp	00104$
	jp	00105$
	jp	00102$
	C$input_manager.c$350$2_0$565	= .
	.globl	C$input_manager.c$350$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:350: case IPM_EVENT_CLICK:
00101$:
	C$input_manager.c$351$2_0$565	= .
	.globl	C$input_manager.c$351$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:351: return "Clck";
	ld	de, #___str_0
	ret
	C$input_manager.c$352$2_0$565	= .
	.globl	C$input_manager.c$352$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:352: case IPM_EVENT_RELEASE:
00102$:
	C$input_manager.c$353$2_0$565	= .
	.globl	C$input_manager.c$353$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:353: return "Rel.";
	ld	de, #___str_1
	ret
	C$input_manager.c$354$2_0$565	= .
	.globl	C$input_manager.c$354$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:354: case IPM_EVENT_HOLD:
00103$:
	C$input_manager.c$355$2_0$565	= .
	.globl	C$input_manager.c$355$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:355: return "Hold";
	ld	de, #___str_2
	ret
	C$input_manager.c$356$2_0$565	= .
	.globl	C$input_manager.c$356$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:356: case IPM_EVENT_DOUBLE_CLICK:
00104$:
	C$input_manager.c$357$2_0$565	= .
	.globl	C$input_manager.c$357$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:357: return "DClk";
	ld	de, #___str_3
	ret
	C$input_manager.c$358$2_0$565	= .
	.globl	C$input_manager.c$358$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:358: case IPM_EVENT_DOUBLE_CLICK_HOLD:
00105$:
	C$input_manager.c$359$2_0$565	= .
	.globl	C$input_manager.c$359$2_0$565
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:359: return "DCHo";
	ld	de, #___str_4
	ret
	C$input_manager.c$362$1_0$564	= .
	.globl	C$input_manager.c$362$1_0$564
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:362: }
00107$:
	C$input_manager.c$363$1_0$564	= .
	.globl	C$input_manager.c$363$1_0$564
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:363: return "???";
	ld	de, #___str_5
	C$input_manager.c$364$1_0$564	= .
	.globl	C$input_manager.c$364$1_0$564
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/input_manager.c:364: }
	C$input_manager.c$364$1_0$564	= .
	.globl	C$input_manager.c$364$1_0$564
	XG$IPM_GetEventName$0$0	= .
	.globl	XG$IPM_GetEventName$0$0
	ret
Finput_manager$__str_0$0_0$0 == .
___str_0:
	.ascii "Clck"
	.db 0x00
Finput_manager$__str_1$0_0$0 == .
___str_1:
	.ascii "Rel."
	.db 0x00
Finput_manager$__str_2$0_0$0 == .
___str_2:
	.ascii "Hold"
	.db 0x00
Finput_manager$__str_3$0_0$0 == .
___str_3:
	.ascii "DClk"
	.db 0x00
Finput_manager$__str_4$0_0$0 == .
___str_4:
	.ascii "DCHo"
	.db 0x00
Finput_manager$__str_5$0_0$0 == .
___str_5:
	.ascii "???"
	.db 0x00
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)
