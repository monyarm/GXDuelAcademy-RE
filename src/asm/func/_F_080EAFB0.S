.file "_F_080EAFB0.S"
.thumb
F_080EAFB0:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    movs	r6, #0
    cmp	r4, #0
    bne	.L_skip
    ldr	r1, =TimedDuelScreen
    movs	r0, #60
    ldrh	r1, [r1, #30]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip:
    ldr	r5, =TimedDuelScreen
    ldrb	r0, [r5, #23]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    add	r0, r6, #0
    bl	F_080EAAF0
    cmp	r4, #0
    beq	.L_skip_2
    movs	r0, #240
    ldrb	r1, [r5, #22]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    add	r4, r5, #0
    add	r4, #76
    ldr	r1, =0x00100070
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
.L_skip_3:
    ldrb	r0, [r5, #22]
    lsr	r1, r0, #4
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    sub	r0, #5
    cmp	r1, r0
    bge	.L_skip_4
    add	r4, r5, #0
    add	r4, #96
    ldr	r1, =0x00900070
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
.L_skip_4:
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #5
    movs	r1, #15
    bl	F_080AE0C0
    ldrb	r5, [r5, #23]
    lsl	r0, r5, #28
    lsr	r0, r0, #28
    bl	F_080EAB5C
.L_skip_2:
    ldr	r0, =TimedDuelScreen
    ldrb	r0, [r0, #23]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    add	r0, r6, #0
    bl	F_080EA854
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
