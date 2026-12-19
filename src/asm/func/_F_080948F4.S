.file "_F_080948F4.S"
.thumb
F_080948F4:
    push	{r4, r5, r6, r7, lr}
    ldr	r6, =DuelFieldState
    ldrh	r0, [r6, #2]
    mov	ip, r0
    mov	r1, ip
    lsl	r7, r1, #23
    lsr	r5, r7, #24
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
    cmp	r5, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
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
    bhi	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    strh	r5, [r6, #6]
    lsr	r0, r7, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r1, =0xFFFFFE01
    mov	r2, ip
    and	r1, r2
    orr	r1, r0
    strh	r1, [r6, #2]
    movs	r0, #24
    bl	PlaySfx
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r6, #0
    add	r0, #76
    ldrh	r2, [r6, #6]
    lsl	r1, r2, #3
    movs	r4, #188
    lsl	r4, r4, #1
    sub	r1, r4, r1
    movs	r5, #192
    lsl	r5, r5, #15
    orr	r1, r5
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    add	r0, r6, #0
    add	r0, #56
    ldrh	r2, [r6, #6]
    lsl	r1, r2, #3
    sub	r4, r4, r1
    orr	r4, r5
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    ldrh	r0, [r6, #6]
    add	r0, #1
    strh	r0, [r6, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #32
    bls	.L_skip_9
    b	.L_skip_10
.L_skip_5:
    add	r5, r6, #0
    add	r5, #76
    ldr	r4, =0x00600078
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    add	r0, r6, #0
    add	r0, #56
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
    ldrh	r1, [r6, #10]
    lsl	r0, r1, #5
    ldrh	r2, [r6, #12]
    cmp	r2, r0
    ble	.L_skip_11
    add	r0, r5, #0
    movs	r1, #2
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_11:
    add	r0, r6, #0
    add	r0, #96
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_12
    ldrh	r0, [r6, #12]
    add	r0, #4
    b	.L_skip_13
    .ltorg
.L_skip_12:
    cmp	r0, #0
    blt	.L_skip_14
    cmp	r0, #2
    bgt	.L_skip_14
    ldrh	r0, [r6, #12]
    add	r0, #2
.L_skip_13:
    strh	r0, [r6, #12]
.L_skip_14:
    bl	F_080945B8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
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
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r5, r6, #0
    add	r5, #76
    ldr	r4, =0x00600078
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    add	r0, r6, #0
    add	r0, #56
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #3
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	ObjAnimeUpdate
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
    bls	.L_skip_9
.L_skip_10:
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
.L_skip_9:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
