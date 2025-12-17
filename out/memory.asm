;--------------------------------------------------------
; File Created by SDCC : free open source ANSI-C Compiler
; Version 4.2.0 #13081 (MINGW64)
;--------------------------------------------------------
	.module memory
	.optsdcc -mz80
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _Mem_DynamicMerge
	.globl _g_MemChunkRoot
	.globl _g_StackAddress
	.globl _Mem_GetStackAddress
	.globl _Mem_HeapAlloc
	.globl _Mem_HeapFree
	.globl _Mem_Copy
	.globl _Mem_FastCopy
	.globl _Mem_Set
	.globl _Mem_Set_16b
	.globl _Mem_FastSet
	.globl _Mem_DynamicInitialize
	.globl _Mem_DynamicAlloc
	.globl _Mem_DynamicFree
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
G$g_StackAddress$0_0$0==.
_g_StackAddress::
	.ds 2
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
G$g_MemChunkRoot$0_0$0==.
_g_MemChunkRoot::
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
	G$Mem_GetStackAddress$0$0	= .
	.globl	G$Mem_GetStackAddress$0$0
	C$memory.c$24$0_0$25	= .
	.globl	C$memory.c$24$0_0$25
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:24: u16 Mem_GetStackAddress()
;	---------------------------------
; Function Mem_GetStackAddress
; ---------------------------------
_Mem_GetStackAddress::
	C$memory.c$29$1_0$25	= .
	.globl	C$memory.c$29$1_0$25
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:29: __endasm;
	ld	(_g_StackAddress), sp
	ld	de, (_g_StackAddress)
	C$memory.c$30$1_0$25	= .
	.globl	C$memory.c$30$1_0$25
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:30: }
	C$memory.c$30$1_0$25	= .
	.globl	C$memory.c$30$1_0$25
	XG$Mem_GetStackAddress$0$0	= .
	.globl	XG$Mem_GetStackAddress$0$0
	ret
	G$Mem_HeapAlloc$0$0	= .
	.globl	G$Mem_HeapAlloc$0$0
	C$memory.c$34$1_0$27	= .
	.globl	C$memory.c$34$1_0$27
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:34: void* Mem_HeapAlloc(u16 size)
;	---------------------------------
; Function Mem_HeapAlloc
; ---------------------------------
_Mem_HeapAlloc::
	ld	c, l
	ld	b, h
	C$memory.c$36$2_0$27	= .
	.globl	C$memory.c$36$2_0$27
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:36: u16 addr = g_HeapStartAddress;
	ld	de, (_g_HeapStartAddress)
	C$memory.c$37$1_0$27	= .
	.globl	C$memory.c$37$1_0$27
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:37: g_HeapStartAddress += size;
	ld	hl, #_g_HeapStartAddress
	ld	a, (hl)
	add	a, c
	ld	(hl), a
	inc	hl
	ld	a, (hl)
	adc	a, b
	ld	(hl), a
	C$memory.c$38$1_0$27	= .
	.globl	C$memory.c$38$1_0$27
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:38: return (void*)addr;
	C$memory.c$39$1_0$27	= .
	.globl	C$memory.c$39$1_0$27
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:39: }
	C$memory.c$39$1_0$27	= .
	.globl	C$memory.c$39$1_0$27
	XG$Mem_HeapAlloc$0$0	= .
	.globl	XG$Mem_HeapAlloc$0$0
	ret
	G$Mem_HeapFree$0$0	= .
	.globl	G$Mem_HeapFree$0$0
	C$memory.c$43$1_0$29	= .
	.globl	C$memory.c$43$1_0$29
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:43: void Mem_HeapFree(u16 size)
;	---------------------------------
; Function Mem_HeapFree
; ---------------------------------
_Mem_HeapFree::
	ex	de, hl
	C$memory.c$45$1_0$29	= .
	.globl	C$memory.c$45$1_0$29
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:45: g_HeapStartAddress -= size;	
	ld	hl, #_g_HeapStartAddress
	ld	a, (hl)
	sub	a, e
	ld	(hl), a
	inc	hl
	ld	a, (hl)
	sbc	a, d
	ld	(hl), a
	C$memory.c$46$1_0$29	= .
	.globl	C$memory.c$46$1_0$29
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:46: }
	C$memory.c$46$1_0$29	= .
	.globl	C$memory.c$46$1_0$29
	XG$Mem_HeapFree$0$0	= .
	.globl	XG$Mem_HeapFree$0$0
	ret
	G$Mem_Copy$0$0	= .
	.globl	G$Mem_Copy$0$0
	C$memory.c$51$1_0$31	= .
	.globl	C$memory.c$51$1_0$31
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:51: void Mem_Copy(const void* src, void* dest, u16 size) __NAKED // Stack: 4 bytes
;	---------------------------------
; Function Mem_Copy
; ---------------------------------
_Mem_Copy::
	C$memory.c$70$1_0$31	= .
	.globl	C$memory.c$70$1_0$31
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:70: __endasm;
	pop	iy
	pop	bc
	ldir
	 mem_copy_end:
	jp	(iy)
	C$memory.c$71$1_0$31	= .
	.globl	C$memory.c$71$1_0$31
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:71: }
	G$Mem_FastCopy$0$0	= .
	.globl	G$Mem_FastCopy$0$0
	C$memory.c$78$1_0$33	= .
	.globl	C$memory.c$78$1_0$33
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:78: void Mem_FastCopy(const void* src, void* dest, u16 size) __NAKED // Stack: 4 bytes
;	---------------------------------
; Function Mem_FastCopy
; ---------------------------------
_Mem_FastCopy::
	C$memory.c$117$1_0$33	= .
	.globl	C$memory.c$117$1_0$33
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:117: __endasm;
	pop	iy
	pop	bc
	 mem_fastcopy_setup:
	xor	a
	sub	c
	and	#15
	jp	z, mem_fastcopy_loop
	add	a
	exx
	add	a, #mem_fastcopy_loop
	ld	l, a
	ld	a, #0
	adc	a, #mem_fastcopy_loop >> 8
	ld	h, a
	push	hl
	exx
	ret
	 mem_fastcopy_loop:
	.rept	16
	ldi
	.endm
	jp	pe, mem_fastcopy_loop
	 mem_fastcopy_end:
	jp	(iy)
	C$memory.c$118$1_0$33	= .
	.globl	C$memory.c$118$1_0$33
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:118: }
	G$Mem_Set$0$0	= .
	.globl	G$Mem_Set$0$0
	C$memory.c$124$1_0$35	= .
	.globl	C$memory.c$124$1_0$35
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:124: void Mem_Set(u8 val, void* dest, u16 size) __NAKED // Stack: 4 bytes
;	---------------------------------
; Function Mem_Set
; ---------------------------------
_Mem_Set::
	C$memory.c$151$1_0$35	= .
	.globl	C$memory.c$151$1_0$35
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:151: __endasm;
	push	de
	pop	hl
	ld	(hl), a
	inc	de
	pop	iy
	pop	bc
	dec	bc
	ldir
	 mem_fill_end:
	jp	(iy)
	C$memory.c$152$1_0$35	= .
	.globl	C$memory.c$152$1_0$35
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:152: }
	G$Mem_Set_16b$0$0	= .
	.globl	G$Mem_Set_16b$0$0
	C$memory.c$157$1_0$37	= .
	.globl	C$memory.c$157$1_0$37
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:157: void Mem_Set_16b(u16 val, void* dest, u16 size)
;	---------------------------------
; Function Mem_Set_16b
; ---------------------------------
_Mem_Set_16b::
	C$memory.c$191$1_0$37	= .
	.globl	C$memory.c$191$1_0$37
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:191: __endasm;
	push	de
	ex	de, hl
	ld	(hl), d
	inc	hl
	ld	(hl), e
	inc	hl
	ex	de, hl
	pop	hl
	pop	iy
	pop	bc
	dec	bc
	dec	bc
	ldir
	 mem_fill16_end:
	jp	(iy)
	C$memory.c$192$1_0$37	= .
	.globl	C$memory.c$192$1_0$37
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:192: }
	pop	hl
	pop	af
	jp	(hl)
	G$Mem_FastSet$0$0	= .
	.globl	G$Mem_FastSet$0$0
	C$memory.c$197$1_0$39	= .
	.globl	C$memory.c$197$1_0$39
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:197: void Mem_FastSet(u8 val, void* dest, u16 size) __NAKED // Stack: 4 bytes
;	---------------------------------
; Function Mem_FastSet
; ---------------------------------
_Mem_FastSet::
	C$memory.c$245$1_0$39	= .
	.globl	C$memory.c$245$1_0$39
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:245: __endasm;
	push	de
	pop	hl
	ld	(hl), a
	inc	de
	pop	iy
	pop	bc
	dec	bc
	 mem_fastfill_setup:
	xor	a
	sub	c
	and	#15
	jp	z, mem_fastfill_loop
	add	a
	exx
	add	a, #mem_fastfill_loop
	ld	l, a
	ld	a, #0
	adc	a, #mem_fastfill_loop >> 8
	ld	h, a
	push	hl
	exx
	ret
	 mem_fastfill_loop:
	.rept	16
	ldi
	.endm
	jp	pe, mem_fastfill_loop
	 mem_fastfill_end:
	jp	(iy)
	C$memory.c$246$1_0$39	= .
	.globl	C$memory.c$246$1_0$39
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:246: }
	G$Mem_DynamicInitialize$0$0	= .
	.globl	G$Mem_DynamicInitialize$0$0
	C$memory.c$263$1_0$41	= .
	.globl	C$memory.c$263$1_0$41
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:263: void Mem_DynamicInitialize(void* base, u16 size)
;	---------------------------------
; Function Mem_DynamicInitialize
; ---------------------------------
_Mem_DynamicInitialize::
	C$memory.c$265$1_0$41	= .
	.globl	C$memory.c$265$1_0$41
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:265: g_MemChunkRoot = (struct MemChunkHeader*)base;
	C$memory.c$266$1_0$41	= .
	.globl	C$memory.c$266$1_0$41
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:266: g_MemChunkRoot->Size = (size - sizeof(struct MemChunkHeader)) | MEM_CHUNK_FREE;
	ld	(_g_MemChunkRoot), hl
	ld	a, e
	add	a, #0xfc
	ld	c, a
	ld	a, d
	adc	a, #0xff
	ld	b, a
	set	7, b
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$memory.c$267$1_0$41	= .
	.globl	C$memory.c$267$1_0$41
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:267: g_MemChunkRoot->Next = NULL;
	ld	hl, (_g_MemChunkRoot)
	inc	hl
	inc	hl
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
	C$memory.c$268$1_0$41	= .
	.globl	C$memory.c$268$1_0$41
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:268: }
	C$memory.c$268$1_0$41	= .
	.globl	C$memory.c$268$1_0$41
	XG$Mem_DynamicInitialize$0$0	= .
	.globl	XG$Mem_DynamicInitialize$0$0
	ret
	G$Mem_DynamicAlloc$0$0	= .
	.globl	G$Mem_DynamicAlloc$0$0
	C$memory.c$272$1_0$43	= .
	.globl	C$memory.c$272$1_0$43
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:272: void* Mem_DynamicAlloc(u16 size)
;	---------------------------------
; Function Mem_DynamicAlloc
; ---------------------------------
_Mem_DynamicAlloc::
	push	ix
	ld	ix,#0
	add	ix,sp
	ld	iy, #-10
	add	iy, sp
	ld	sp, iy
	ld	-2 (ix), l
	ld	-1 (ix), h
	C$memory.c$279$2_0$43	= .
	.globl	C$memory.c$279$2_0$43
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:279: struct MemChunkHeader* chunk = g_MemChunkRoot;
	ld	bc, (_g_MemChunkRoot)
	C$memory.c$280$1_0$43	= .
	.globl	C$memory.c$280$1_0$43
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:280: while(chunk)
00107$:
	ld	a, b
	or	a, c
	jp	Z, 00109$
	C$memory.c$282$2_0$44	= .
	.globl	C$memory.c$282$2_0$44
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:282: u16 chunkSize = chunk->Size;
	ld	l, c
	ld	h, b
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	C$memory.c$296$1_0$43	= .
	.globl	C$memory.c$296$1_0$43
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:296: newChunk->Next = chunk->Next;
	ld	a, c
	add	a, #0x02
	ld	-10 (ix), a
	ld	a, b
	adc	a, #0x00
	ld	-9 (ix), a
	C$memory.c$283$2_0$44	= .
	.globl	C$memory.c$283$2_0$44
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:283: if(chunkSize & MEM_CHUNK_FREE) // Free chunk
	bit	7, h
	jp	Z,00106$
	C$memory.c$285$3_0$45	= .
	.globl	C$memory.c$285$3_0$45
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:285: chunkSize &= ~MEM_CHUNK_FREE;
	res	7, h
	ld	-4 (ix), l
	ld	-3 (ix), h
	C$memory.c$289$1_0$43	= .
	.globl	C$memory.c$289$1_0$43
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:289: return (void*)((u16)chunk + sizeof(struct MemChunkHeader));
	push	bc
	pop	iy
	push	iy
	pop	hl
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	ld	-8 (ix), l
	ld	-7 (ix), h
	C$memory.c$286$3_0$45	= .
	.globl	C$memory.c$286$3_0$45
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:286: if(chunkSize == size) // Re-use chunk
	ld	a, -2 (ix)
	sub	a, -4 (ix)
	jr	NZ, 00102$
	ld	a, -1 (ix)
	sub	a, -3 (ix)
	jr	NZ, 00102$
	C$memory.c$288$4_0$46	= .
	.globl	C$memory.c$288$4_0$46
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:288: chunk->Size &= ~MEM_CHUNK_FREE;
	res	7, d
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
	C$memory.c$289$4_0$46	= .
	.globl	C$memory.c$289$4_0$46
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:289: return (void*)((u16)chunk + sizeof(struct MemChunkHeader));
	pop	hl
	pop	de
	push	de
	push	hl
	jr	00110$
00102$:
	C$memory.c$291$3_1$47	= .
	.globl	C$memory.c$291$3_1$47
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:291: u16 needSize = size + sizeof(struct MemChunkHeader);
	ld	e, -2 (ix)
	ld	d, -1 (ix)
	inc	de
	inc	de
	inc	de
	inc	de
	C$memory.c$292$3_1$47	= .
	.globl	C$memory.c$292$3_1$47
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:292: if(chunkSize > needSize) // Create new sub-chunk
	ld	a, e
	sub	a, -4 (ix)
	ld	a, d
	sbc	a, -3 (ix)
	jr	NC, 00106$
	C$memory.c$294$4_1$48	= .
	.globl	C$memory.c$294$4_1$48
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:294: struct MemChunkHeader* newChunk = (struct MemChunkHeader*)((u16)chunk + needSize); // New free sub-chunk
	push	iy
	pop	hl
	add	hl, de
	ld	-6 (ix), l
	ld	-5 (ix), h
	C$memory.c$295$4_1$48	= .
	.globl	C$memory.c$295$4_1$48
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:295: newChunk->Size = (chunkSize - needSize) | MEM_CHUNK_FREE;
	ld	a, -4 (ix)
	sub	a, e
	ld	e, a
	ld	a, -3 (ix)
	sbc	a, d
	ld	d, a
	set	7, d
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	(hl), e
	inc	hl
	ld	(hl), d
	C$memory.c$296$4_1$48	= .
	.globl	C$memory.c$296$4_1$48
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:296: newChunk->Next = chunk->Next;
	ld	e, -6 (ix)
	ld	d, -5 (ix)
	inc	de
	inc	de
	pop	hl
	push	hl
	ld	a, (hl)
	ld	-4 (ix), a
	inc	hl
	ld	a, (hl)
	ld	-3 (ix), a
	ld	a, -4 (ix)
	ld	(de), a
	inc	de
	ld	a, -3 (ix)
	ld	(de), a
	C$memory.c$298$4_1$48	= .
	.globl	C$memory.c$298$4_1$48
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:298: chunk->Size = size; // Allocated sub-chunk
	ld	a, -2 (ix)
	ld	(bc), a
	inc	bc
	ld	a, -1 (ix)
	ld	(bc), a
	C$memory.c$299$4_1$48	= .
	.globl	C$memory.c$299$4_1$48
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:299: chunk->Next = newChunk;
	pop	hl
	push	hl
	ld	a, -6 (ix)
	ld	(hl), a
	inc	hl
	ld	a, -5 (ix)
	ld	(hl), a
	C$memory.c$301$4_1$48	= .
	.globl	C$memory.c$301$4_1$48
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:301: return (void*)((u16)chunk + sizeof(struct MemChunkHeader));
	pop	hl
	pop	de
	push	de
	push	hl
	jr	00110$
00106$:
	C$memory.c$304$2_0$44	= .
	.globl	C$memory.c$304$2_0$44
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:304: chunk = chunk->Next;
	pop	hl
	push	hl
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	jp	00107$
00109$:
	C$memory.c$306$1_0$43	= .
	.globl	C$memory.c$306$1_0$43
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:306: return NULL;
	ld	de, #0x0000
00110$:
	C$memory.c$307$1_0$43	= .
	.globl	C$memory.c$307$1_0$43
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:307: }
	ld	sp, ix
	pop	ix
	C$memory.c$307$1_0$43	= .
	.globl	C$memory.c$307$1_0$43
	XG$Mem_DynamicAlloc$0$0	= .
	.globl	XG$Mem_DynamicAlloc$0$0
	ret
	G$Mem_DynamicMerge$0$0	= .
	.globl	G$Mem_DynamicMerge$0$0
	C$memory.c$311$1_0$49	= .
	.globl	C$memory.c$311$1_0$49
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:311: void Mem_DynamicMerge()
;	---------------------------------
; Function Mem_DynamicMerge
; ---------------------------------
_Mem_DynamicMerge::
	push	ix
	ld	ix,#0
	add	ix,sp
	push	af
	push	af
	C$memory.c$313$2_0$49	= .
	.globl	C$memory.c$313$2_0$49
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:313: struct MemChunkHeader* chunk = g_MemChunkRoot;
	ld	bc, (_g_MemChunkRoot)
	C$memory.c$314$1_0$49	= .
	.globl	C$memory.c$314$1_0$49
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:314: while(chunk)
00105$:
	ld	a, b
	or	a, c
	jr	Z, 00108$
	C$memory.c$316$1_0$49	= .
	.globl	C$memory.c$316$1_0$49
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:316: struct MemChunkHeader* nextChunk = chunk->Next;
	ld	hl, #0x0002
	add	hl, bc
	ex	(sp), hl
	pop	hl
	push	hl
	ld	a, (hl)
	ld	-2 (ix), a
	inc	hl
	ld	a, (hl)
	C$memory.c$317$2_0$50	= .
	.globl	C$memory.c$317$2_0$50
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:317: if((nextChunk != NULL) && (chunk->Size & MEM_CHUNK_FREE) && (nextChunk->Size & MEM_CHUNK_FREE))
	ld	-1 (ix), a
	or	a, -2 (ix)
	jr	Z, 00102$
	ld	l, c
	ld	h, b
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	bit	7, d
	jr	Z, 00102$
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	ld	a, (hl)
	inc	hl
	ld	h, (hl)
;	spillPairReg hl
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	bit	7, h
	jr	Z, 00102$
	C$memory.c$319$3_0$51	= .
	.globl	C$memory.c$319$3_0$51
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:319: chunk->Size += nextChunk->Size + sizeof(struct MemChunkHeader);
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	add	hl, de
	ex	de, hl
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
	C$memory.c$320$3_0$51	= .
	.globl	C$memory.c$320$3_0$51
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:320: chunk->Next = nextChunk->Next;
	pop	de
	pop	hl
	push	hl
	inc	hl
	inc	hl
	push	de
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	pop	hl
	push	hl
	ld	(hl), c
	inc	hl
	ld	(hl), b
00102$:
	C$memory.c$322$2_0$50	= .
	.globl	C$memory.c$322$2_0$50
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:322: chunk = chunk->Next;
	pop	hl
	push	hl
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	jr	00105$
00108$:
	C$memory.c$324$1_0$49	= .
	.globl	C$memory.c$324$1_0$49
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:324: }
	ld	sp, ix
	pop	ix
	C$memory.c$324$1_0$49	= .
	.globl	C$memory.c$324$1_0$49
	XG$Mem_DynamicMerge$0$0	= .
	.globl	XG$Mem_DynamicMerge$0$0
	ret
	G$Mem_DynamicFree$0$0	= .
	.globl	G$Mem_DynamicFree$0$0
	C$memory.c$328$1_0$53	= .
	.globl	C$memory.c$328$1_0$53
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:328: void Mem_DynamicFree(void* ptr)
;	---------------------------------
; Function Mem_DynamicFree
; ---------------------------------
_Mem_DynamicFree::
	C$memory.c$330$1_0$53	= .
	.globl	C$memory.c$330$1_0$53
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:330: struct MemChunkHeader* chunk = (struct MemChunkHeader*)((u16)ptr - sizeof(struct MemChunkHeader));
	ld	a, l
	add	a, #0xfc
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, h
	adc	a, #0xff
	ld	h, a
;	spillPairReg hl
;	spillPairReg hl
	C$memory.c$331$1_0$53	= .
	.globl	C$memory.c$331$1_0$53
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:331: chunk->Size |= MEM_CHUNK_FREE;
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	hl
	set	7, b
	ld	(hl), c
	inc	hl
	ld	(hl), b
	C$memory.c$332$1_0$53	= .
	.globl	C$memory.c$332$1_0$53
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:332: Mem_DynamicMerge();
	C$memory.c$333$1_0$53	= .
	.globl	C$memory.c$333$1_0$53
;E:\Dropbox\FAUSTO\SVILUPPI\MSX\CODE\C\MSXgl\engine/src/memory.c:333: }
	C$memory.c$333$1_0$53	= .
	.globl	C$memory.c$333$1_0$53
	XG$Mem_DynamicFree$0$0	= .
	.globl	XG$Mem_DynamicFree$0$0
	jp	_Mem_DynamicMerge
	.area _CODE
	.area _INITIALIZER
Fmemory$__xinit_g_MemChunkRoot$0_0$0 == .
__xinit__g_MemChunkRoot:
	.dw #0x0000
	.area _CABS (ABS)
