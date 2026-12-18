.file "_F_080C3FFC.S"
.thumb
F_080C3FFC:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    movs	r1, #7
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #46
    cmp	r1, #74
    bne	.L_skip
    movs	r0, #30
    cmp	r1, #74
    bne	.L_skip
    movs	r1, #6
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r1, #5
.L_skip_2:
    bl	F_080F240C
    add	r4, r0, #0
    add	r4, #22
    cmp	r6, #3
    ble	.L_skip_3
    movs	r0, #6
    sub	r6, r0, r6
.L_skip_3:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #8
    movs	r1, #46
    cmp	r2, #74
    bne	.L_skip_4
    movs	r1, #30
.L_skip_4:
    ldr	r0, =UnkRam_02019D50
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r5, r0, #29
    cmp	r2, #74
    bne	.L_skip_5
    add	r0, r1, #0
    movs	r1, #6
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r0, r1, #0
    movs	r1, #5
.L_skip_6:
    bl	F_080F240C
    add	r0, #16
    mul	r0, r5
    add	r4, r4, r0
    lsl	r7, r4, #16
    lsl	r0, r6, #6
    add	r4, r0, #0
    add	r4, #16
    movs	r6, #16
    movs	r5, #2
.L_loop:
    add	r0, r6, #0
    orr	r0, r7
    movs	r2, #144
    lsl	r2, r2, #7
    add	r1, r2, #0
    add	r2, r4, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #129
    lsl	r1, r1, #7
    bl	F_080E2DF4
    add	r4, #4
    add	r6, #32
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
