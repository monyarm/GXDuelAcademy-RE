.file "_F_08097DE8.S"
.thumb
F_08097DE8:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =SysState
    movs	r0, #163
    lsl	r0, r0, #1
    add	r2, r1, r0
    movs	r7, #0
    sub	r0, #70
    ldrh	r2, [r2, #0]
    and	r0, r2
    add	r6, r1, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =DuelFieldState
    ldr	r0, [r2, #52]
    cmp	r0, #11
    ble	.L_skip_2
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r6, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    add	r3, r2, #0
    add	r3, #48
    ldrb	r1, [r3, #0]
    cmp	r1, #0
    beq	.L_skip_3
    add	r5, r2, #0
    add	r5, #49
    ldrb	r0, [r5, #0]
    add	r0, #8
    strb	r0, [r5, #0]
    sub	r0, r1, #1
    strb	r0, [r3, #0]
    add	r4, r2, #0
    add	r4, #45
    ldrb	r0, [r4, #0]
    add	r0, #13
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #13
    bls	.L_skip_4
    sub	r0, #14
    lsl	r0, r0, #24
    lsr	r0, r0, #24
.L_skip_4:
    lsl	r0, r0, #9
    ldr	r1, =OBJ_VRAM + 0x6400
    add	r0, r0, r1
    ldrb	r1, [r3, #0]
    sub	r1, #1
    lsl	r1, r1, #20
    lsr	r1, r1, #16
    movs	r2, #1
    bl	BlitTilesToVram
    ldrb	r0, [r4, #0]
    sub	r0, #1
    strb	r0, [r4, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_5
    movs	r0, #13
    strb	r0, [r4, #0]
.L_skip_5:
    strb	r7, [r5, #0]
.L_skip_3:
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r6, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =DuelFieldState
    add	r3, r2, #0
    add	r3, #48
    ldrb	r1, [r3, #0]
    add	r1, #13
    ldr	r0, [r2, #52]
    cmp	r1, r0
    bge	.L_skip_2
    add	r5, r2, #0
    add	r5, #49
    ldrb	r0, [r5, #0]
    sub	r0, #8
    movs	r6, #0
    strb	r0, [r5, #0]
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
    add	r4, r2, #0
    add	r4, #45
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #9
    ldr	r1, =OBJ_VRAM + 0x6400
    add	r0, r0, r1
    ldrb	r1, [r3, #0]
    add	r1, #12
    lsl	r1, r1, #4
    movs	r2, #1
    bl	BlitTilesToVram
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #14
    bne	.L_skip_6
    strb	r6, [r4, #0]
.L_skip_6:
    strb	r6, [r5, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r7, #1
.L_skip_2:
    movs	r0, #0
    bl	F_08097CBC
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
