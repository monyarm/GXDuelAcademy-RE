.file "_F_08087454.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =UnkRam_0203B520
    ldrb	r2, [r0, #0]
    movs	r3, #1
    add	r0, r3, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_return
.L_skip:
    ldr	r6, =CardListScreen
    ldr	r0, =0x000018EE
    add	r1, r6, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_return
.L_skip_2:
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
.L_skip_3:
    bl	F_080866B0
    ldr	r1, =0x000018DE
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_4
    b	.L_return
.L_skip_4:
    ldr	r4, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r7, r4, r0
    add	r0, #184
    ldrh	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    bl	F_08087258
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_return
.L_skip_5:
    movs	r0, #165
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r5, #128
    lsl	r5, r5, #1
    add	r0, r5, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    bl	F_080873AC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_return
.L_skip_6:
    add	r0, r5, #0
    ldrh	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_7
    bl	F_080872C0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
.L_skip_7:
    ldr	r0, =0x0000180D
    add	r1, r6, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r4, r0
    add	r0, r5, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    bl	F_0808730C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
.L_skip_8:
    ldr	r4, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    bl	F_08086F74
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
.L_skip_9:
    movs	r0, #165
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r5, #2
    add	r0, r5, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    bl	F_080871A8
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
.L_skip_10:
    ldr	r1, =CardListScreen
    ldr	r0, =0x0000180D
    add	r1, r1, r0
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #163
    lsl	r0, r0, #1
    add	r1, r4, r0
    add	r0, r5, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    bl	F_08087114
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
.L_skip_11:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #2
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    bl	F_0808707C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
.L_skip_12:
    movs	r0, #8
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    bl	F_08087420
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
.L_skip_13:
    movs	r0, #64
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    bl	F_080867D0
.L_skip_14:
    movs	r0, #128
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    bl	F_08086990
.L_skip_15:
    movs	r0, #32
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_16
    bl	F_08086B44
.L_skip_16:
    movs	r0, #16
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_return
    bl	F_08086D2C
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
