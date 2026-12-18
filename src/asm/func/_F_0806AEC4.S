.file "_F_0806AEC4.S"
.thumb
F_0806AEC4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r3, r0, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005644
    add	r5, r1, r0
    ldrh	r2, [r5, #0]
    add	r0, r2, #1
    asr	r0, r0, #1
    mov	ip, r0
    ldr	r0, =0x00005654
    add	r4, r1, r0
    ldrb	r0, [r4, #0]
    add	r7, r1, #0
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r6, #0
    cmp	r6, ip
    blt	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =DuelState
    mov	r8, r1
    b	.L_skip_5
    .ltorg
.L_skip:
    cmp	r3, #0
    beq	.L_skip_6
    movs	r6, #0
    cmp	r6, r2
    bge	.L_skip_7
    add	r3, r5, #0
    ldr	r0, =DuelState
    add	r4, r0, #0
    add	r4, #36
.L_loop:
    asr	r1, r6, #1
    movs	r0, #1
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_8
    add	r0, r1, #1
    lsl	r0, r0, #1
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    b	.L_skip_9
    .ltorg
.L_skip_8:
    add	r0, r1, #1
    lsl	r0, r0, #1
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
.L_skip_9:
    lsl	r0, r0, #11
    ldr	r1, [r4, #0]
    ldr	r2, =0xFFF807FF
    and	r1, r2
    orr	r1, r0
    stmia	r4!, {r1}
    add	r6, #1
    ldrh	r0, [r3, #0]
    cmp	r6, r0
    blt	.L_loop
.L_skip_7:
    ldr	r4, =0x00005654
    add	r1, r7, r4
    movs	r0, #2
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_6:
    ldr	r0, =str_select_the_order_of_effects_to_add_to_th
    bl	AskQuestion
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r6, #0
    ldrh	r0, [r5, #0]
    cmp	r6, r0
    bge	.L_skip_10
    add	r4, r5, #0
    ldr	r1, =0x00005641
    add	r7, r7, r1
    movs	r5, #128
.L_loop_2:
    asr	r1, r6, #1
    movs	r0, #1
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_11
    add	r0, r1, #1
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #8
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    add	r0, r1, #1
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrb	r2, [r0, #0]
.L_skip_12:
    movs	r1, #5
    ldrb	r0, [r7, #0]
    and	r1, r0
    cmp	r1, #1
    bne	.L_skip_13
    cmp	r2, #255
    beq	.L_skip_14
    add	r0, r2, #0
    and	r0, r5
    asr	r0, r0, #7
    sub	r0, r1, r0
    and	r0, r1
    lsl	r1, r0, #7
    and	r1, r5
    movs	r0, #127
    and	r0, r2
    orr	r1, r0
    b	.L_skip_15
.L_skip_14:
    movs	r1, #255
.L_skip_15:
    add	r2, r1, #0
.L_skip_13:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldrh	r1, [r4, #0]
    cmp	r6, r1
    blt	.L_loop_2
.L_skip_10:
    ldr	r5, =PlayerDuelData
    ldr	r4, =0x00005644
    add	r0, r5, r4
    ldrh	r1, [r0, #0]
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #7
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0x00005654
    add	r5, r5, r0
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    lsl	r0, r6, #1
    add	r3, r0, #1
    lsl	r0, r6, #3
    add	r0, r8
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r4, r0, #24
    lsl	r0, r3, #2
    add	r0, r8
    ldr	r0, [r0, #36]
    lsl	r0, r0, #13
    lsr	r5, r0, #24
    ldr	r1, =0x00005641
    add	r0, r7, r1
    movs	r2, #5
    ldrb	r0, [r0, #0]
    and	r2, r0
    cmp	r2, #1
    bne	.L_skip_16
    cmp	r4, #255
    beq	.L_skip_17
    movs	r0, #128
    lsr	r1, r4, #7
    sub	r1, r2, r1
    and	r1, r2
    lsl	r1, r1, #7
    and	r1, r0
    movs	r0, #127
    and	r0, r4
    orr	r1, r0
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    movs	r1, #255
.L_skip_18:
    add	r4, r1, #0
    cmp	r5, #255
    beq	.L_skip_19
    movs	r2, #128
    add	r0, r5, #0
    and	r0, r2
    asr	r0, r0, #7
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    and	r1, r2
    movs	r0, #127
    and	r0, r5
    orr	r1, r0
    b	.L_skip_20
.L_skip_19:
    movs	r1, #255
.L_skip_20:
    add	r5, r1, #0
.L_skip_16:
    ldr	r1, =0x00005644
    add	r0, r7, r1
    ldrh	r0, [r0, #0]
    cmp	r3, r0
    bge	.L_skip_21
    add	r3, r6, #1
    lsl	r2, r3, #1
    add	r1, #18
    add	r0, r7, r1
    add	r2, r2, r0
    lsl	r1, r4, #24
    lsr	r1, r1, #24
    lsl	r0, r5, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    add	r3, r6, #1
    lsl	r2, r3, #1
    ldr	r1, =0x00005656
    add	r0, r7, r1
    add	r2, r2, r0
    lsl	r0, r4, #24
    lsr	r0, r0, #24
    movs	r4, #255
    lsl	r4, r4, #8
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_22:
    add	r6, r3, #0
    cmp	r6, ip
    blt	.L_skip_5
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
