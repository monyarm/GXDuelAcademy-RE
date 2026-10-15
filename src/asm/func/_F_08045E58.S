.file "_F_08045E58.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_2
    add	r0, r2, #0
    add	r1, r3, #0
    bl	CardEffectHandlerAtkDefChange24cards
    b	.L_skip_3
.L_skip_2:
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08045DBC
.L_skip_3:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r2, r1, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, [r4, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #8
    cmp	r0, r1
    beq	.L_skip_5
    add	r0, r4, #0
    add	r1, r2, #0
    bl	F_08045DBC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
.L_skip_5:
    bl	CleanupCardActions
    movs	r5, #0
    movs	r6, #1
    ldr	r7, =TargetSelect
.L_loop:
    ldrb	r0, [r4, #0]
    lsl	r2, r0, #31
    lsr	r0, r2, #31
    sub	r0, r6, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r0, r7
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_6
    movs	r0, #127
    and	r0, r3
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_7
    lsr	r0, r2, #31
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #15
    orr	r1, r6
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
    b	.L_skip_6
    .ltorg
.L_skip_7:
    lsr	r0, r2, #31
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #4
    orr	r1, r0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_6:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    bl	ProcessCardActions
.L_skip_4:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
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
    push	{lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_15
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip_15
    ldrb	r1, [r2, #9]
    cmp	r1, #1
    beq	.L_skip_16
    cmp	r1, #1
    bgt	.L_skip_15
    cmp	r1, #0
    bne	.L_skip_15
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #1
    movs	r2, #1
    bl	F_08026ADC
    movs	r0, #10
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r1, r0
    movs	r1, #2
    movs	r2, #1
    bl	F_0801AB64
    movs	r0, #10
    b	.L_return_3
.L_skip_15:
    movs	r0, #0
.L_return_3:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    movs	r0, #0
    b	.L_return_4
.L_skip_17:
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_18
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08039320
    b	.L_skip_19
.L_skip_18:
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08045DBC
.L_skip_19:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return_4:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    ldrb	r2, [r0, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    movs	r2, #1
    sub	r5, r2, r1
    movs	r1, #8
    ldrb	r0, [r0, #2]
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_20
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #12
    beq	.L_skip_21
    cmp	r0, #12
    bgt	.L_skip_22
    cmp	r0, #10
    beq	.L_skip_23
    cmp	r0, #11
    beq	.L_skip_24
    b	.L_skip_20
    .ltorg
.L_skip_22:
    cmp	r0, #127
    beq	.L_skip_25
    cmp	r0, #128
    bne	.L_skip_20
    movs	r4, #5
.L_loop_3:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E874
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    bgt	.L_skip_26
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E874
    cmp	r0, #0
    bne	.L_skip_27
.L_skip_26:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_3
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    movs	r0, #224
    lsl	r0, r0, #12
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_28
.L_loop_4:
    movs	r0, #10
    b	.L_return_5
.L_skip_28:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_27
    movs	r0, #120
    b	.L_return_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    bl	F_08009EA0
    cmp	r0, #0
    beq	.L_loop_4
.L_loop_5:
    movs	r0, #11
    b	.L_return_5
.L_skip_24:
    bl	F_08003BDC
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop_5
.L_loop_6:
    movs	r0, #12
    b	.L_return_5
.L_skip_21:
    bl	F_08009E90
    cmp	r0, #0
    beq	.L_loop_6
.L_skip_27:
    movs	r0, #127
    b	.L_return_5
.L_skip_20:
    movs	r0, #0
.L_return_5:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_29
    movs	r0, #15
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_29
    ldrb	r5, [r4, #9]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_29
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #1
    bl	F_0801A36C
.L_skip_29:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_30
    movs	r0, #15
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_30
    ldrb	r5, [r4, #9]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_30
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_31
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #0
    bl	F_0801A2BC
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #1
    bl	F_0801A36C
.L_skip_30:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
