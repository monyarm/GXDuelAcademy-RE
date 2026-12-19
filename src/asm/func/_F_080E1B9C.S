.file "_F_080E1B9C.S"
.thumb
F_080E1B9C:
    push	{r4, lr}
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    movs	r0, #0
    bl	F_080E14A4
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #1
    bl	F_080E14A4
.L_skip_2:
    bl	F_080E1A24
    ldr	r1, =UnkRam_0200A1C0
    ldr	r2, =0x0000FFFF
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #224
    lsl	r0, r0, #20
    ldr	r4, =BaseMemoryAddr
    ldr	r2, =0x00006188
    add	r1, r4, #0
    bl	F_080F2260
    bl	CheckConsistencyWRAMB
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =UnkRam_0200384E - BaseMemoryAddr
    add	r1, r4, r0
    movs	r2, #0
    movs	r0, #7
.L_loop:
    strb	r2, [r1, #0]
    add	r1, #1
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop
    b	.L_skip_4
    .ltorg
.L_skip_3:
    bl	CheckConsistencyYUGIOHGX
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_5
    movs	r0, #0
    bl	F_080E14A4
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #1
    bl	F_080E14A4
.L_skip_6:
    bl	F_080E6EF8
    bl	F_080E6F18
.L_skip_4:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_7
    movs	r0, #0
    bl	F_080E14A4
    b	.L_skip_8
    .ltorg
.L_skip_7:
    movs	r0, #1
    bl	F_080E14A4
.L_skip_8:
    bl	F_080E19A0
    pop	{r4}
    pop	{r0}
    bx	r0
