.file "_F_08089794.S"
.thumb
F_08089794:
#define BASE_PTR r4
#define FLAG_VAL r5
    push	{r4, r5, lr}
    ldr	BASE_PTR, =TextState
    .ifdef REGION_JP
    @ JP tests the save option bits instead of the cartridge game-code character.
    ldr	r1, =SaveData
    movs	r2, #7
    ldrb	r1, [r1, #0]
    and	r2, r1
    neg	r2, r2
    movs	r5, #1
    lsr	r2, r2, #31
    movs	r1, #2
    neg	r1, r1
    .else
    ldr	r1, =rom_game_code + 0x2
    ldrh	r1, [r1, #0]
    lsr	r2, r1, #8
    movs	r1, #74
    eor	r2, r1
    neg	r2, r2
    movs	r5, #1
    lsr	r2, r2, #31
    sub	r1, #76
    .endif
    ldrb	r3, [BASE_PTR, #8]
    and	r1, r3
    orr	r1, r2
    and	r0, FLAG_VAL
    lsl	r0, r0, #1
    movs	r2, #3
    neg	r2, r2
    and	r1, r2
    orr	r1, r0
    strb	r1, [BASE_PTR, #8]
    ldr	r2, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [BASE_PTR, #4]
    movs	r0, #27
    movs	r1, #32
    movs	r2, #1
    movs	r3, #1
    bl	InitTextCanvasWrap
    add	BASE_PTR, #44
    ldrb	r0, [BASE_PTR, #0]
    orr	FLAG_VAL, r0
    strb	FLAG_VAL, [BASE_PTR, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
