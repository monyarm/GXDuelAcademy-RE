.file "_F_08089850.S"
.thumb
F_08089850:
#define PTR r2
.ifdef REGION_JP
OUTER_PTR .req r5
ROW .req r4
.else
OUTER_PTR .req r4
ROW .req r5
.endif
    push	{r4, r5, lr}
    ldr	PTR, =VRAM + 0x84
    movs	r0, #136
    movs	r1, #0
.L_outer_loop:
    add	OUTER_PTR, PTR, #0
    add	OUTER_PTR, #0x40
    add	ROW, r1, #1
    movs	r3, #26
.L_inner_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [PTR, #0]
    add	PTR, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_inner_loop
    add	PTR, OUTER_PTR, #0
    add	r1, ROW, #0
    cmp	r1, #4
    ble	.L_outer_loop
    movs	r0, #27
    movs	r1, #5
    bl	InitTextCanvas
    ldr	PTR, =TextState
.ifdef REGION_JP
    @ JP tests the save option bits instead of the cartridge game-code character.
    ldr	r0, =SaveData
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    sub	r0, #76
.endif
    ldrb	r3, [PTR, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [PTR, #8]
    ldr	r3, =font_desc_glyphs
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [PTR, #4]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
