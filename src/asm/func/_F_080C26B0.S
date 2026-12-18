.file "_F_080C26B0.S"
.thumb
F_080C26B0:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =PdaScreen
    ldrh	r2, [r5, #18]
    add	r2, #1
    strh	r2, [r5, #18]
    ldr	r7, =SysState
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r7, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #1
    strh	r0, [r5, #18]
.L_skip:
    ldrh	r0, [r5, #18]
    movs	r1, #48
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r6, =UnkRam_0203B710
    ldrh	r1, [r6, #6]
    lsr	r0, r1, #1
    cmp	r4, r0
    bcs	.L_skip_2
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r7, r0
    sub	r0, #72
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
.L_skip_2:
    movs	r0, #0
    strh	r0, [r5, #18]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    movs	r1, #4
    movs	r2, #1
    bl	F_08001438
    movs	r0, #1
    movs	r1, #1
    bl	F_080C222C
    movs	r0, #6
    bl	F_080C20DC
    bl	F_08001E28
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrh	r1, [r6, #8]
    lsr	r0, r1, #1
    sub	r0, r4, r0
    cmp	r0, #6
    ble	.L_skip_4
    bl	F_080C21EC
    bl	F_080C21EC
.L_skip_4:
    ldrh	r0, [r5, #18]
    movs	r1, #6
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrh	r6, [r6, #6]
    lsr	r1, r6, #1
    lsl	r1, r1, #19
    lsr	r1, r1, #16
    bl	F_080C222C
    cmp	r4, #6
    bls	.L_skip_5
    movs	r4, #6
.L_skip_5:
    ldrh	r0, [r5, #18]
    movs	r1, #6
    bl	F_080F2574
    movs	r1, #7
    and	r0, r1
    add	r1, r4, #0
    bl	F_080C2160
    add	r0, r4, #0
    bl	F_080C20DC
    bl	F_08001E28
    movs	r0, #254
    lsl	r0, r0, #1
    add	r1, r7, r0
    ldrb	r0, [r1, #0]
    lsl	r2, r0, #16
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    lsr	r0, r2, #19
    bl	F_080C22B8
.L_skip_6:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
