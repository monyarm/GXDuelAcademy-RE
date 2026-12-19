.file "_F_08094ABC.S"
.thumb
F_08094ABC:
    push	{r4, r5, r6, lr}
    ldr	r6, =DuelFieldState
    ldrh	r1, [r6, #2]
    lsl	r0, r1, #23
    lsr	r5, r0, #24
    cmp	r5, #1
    beq	.L_skip
    cmp	r5, #1
    bgt	.L_skip_2
    cmp	r5, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r5, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    add	r0, r6, #0
    add	r0, #56
    ldr	r1, =0x00600078
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    ldrh	r2, [r6, #6]
    add	r2, #1
    strh	r2, [r6, #6]
    ldr	r4, =REG_WIN0V
    lsl	r3, r2, #1
    add	r1, r3, #0
    add	r1, #64
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    movs	r0, #64
    sub	r0, r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r4, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    cmp	r2, #15
    bhi	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    strh	r5, [r6, #6]
    ldrh	r2, [r6, #2]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #2]
    movs	r0, #25
    bl	PlaySfx
    b	.L_skip_7
    .ltorg
.L_skip:
    ldrh	r0, [r6, #6]
    cmp	r0, #29
    bhi	.L_skip_8
    add	r5, r6, #0
    add	r5, #56
    ldr	r4, =table_17D6F74
    ldrh	r0, [r6, #6]
    movs	r1, #10
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r0, r4
    movs	r2, #0
    ldrsb	r2, [r1, r2]
    movs	r1, #120
    sub	r1, r1, r2
    add	r4, #10
    add	r0, r0, r4
    movs	r2, #0
    ldrsb	r2, [r0, r2]
    movs	r0, #96
    sub	r0, r0, r2
    lsl	r0, r0, #16
    orr	r1, r0
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    ldrh	r0, [r6, #6]
    add	r0, #1
    strh	r0, [r6, #6]
    b	.L_skip_9
    .ltorg
.L_skip_8:
    add	r0, r6, #0
    add	r0, #56
    ldr	r1, =0x00600078
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
.L_skip_9:
    bl	F_080945B8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =DuelFieldState
    movs	r0, #0
    strh	r0, [r2, #6]
    ldrh	r3, [r2, #2]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #2]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r0, r6, #0
    add	r0, #56
    ldr	r1, =0x00600078
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    ldrh	r2, [r6, #6]
    add	r2, #1
    strh	r2, [r6, #6]
    ldr	r3, =REG_WIN0V
    lsl	r1, r2, #1
    movs	r0, #96
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r1, #32
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r3, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    cmp	r2, #15
    bls	.L_skip_7
    movs	r0, #0
    strh	r0, [r6, #6]
    ldrh	r2, [r6, #2]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #2]
.L_skip_7:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
