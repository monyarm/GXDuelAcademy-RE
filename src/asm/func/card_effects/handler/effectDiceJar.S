.file "effectDiceJar.S"
.thumb
EffectDiceJar:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    movs	r7, #1
.L_loop_2:
    bl	F_080E5740
    movs	r1, #6
    bl	F_080F24A4
    add	r5, r0, #1
    bl	F_080E5740
    movs	r1, #6
    bl	F_080F24A4
    add	r4, r0, #1
    add	r0, r7, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #11
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r2, =0x0000800B
.L_skip_9:
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #0
    bl	DrawDialogueNumber
    add	r0, r7, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #11
    cmp	r0, #0
    bne	.L_skip_10
    ldr	r2, =0x0000800B
.L_skip_10:
    lsl	r1, r4, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #0
    bl	DrawDialogueNumber
    cmp	r5, r4
    bge	.L_skip_11
    cmp	r4, #6
    bne	.L_skip_12
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00001770
    bl	F_0801ABF0
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsl	r1, r4, #5
    sub	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r4
    lsl	r1, r1, #2
    bl	F_0801ABF0
.L_skip_11:
    cmp	r5, r4
    ble	.L_skip_13
    cmp	r5, #6
    bne	.L_skip_14
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r7, r0
    ldr	r1, =0x00001770
    bl	F_0801ABF0
    b	.L_skip_13
    .ltorg
.L_skip_14:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r7, r0
    lsl	r1, r5, #5
    sub	r1, r1, r5
    lsl	r1, r1, #2
    add	r1, r1, r5
    lsl	r1, r1, #2
    bl	F_0801ABF0
.L_skip_13:
    cmp	r5, r4
    beq	.L_loop_2
.L_skip_8:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
