.file "effectTargetingDispatch.S"
.thumb
EffectTargetingDispatch:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #176
    str	r0, [sp, #160]
    movs	r0, #0
    str	r0, [sp, #164]
    ldr	r0, [sp, #160]
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, [sp, #160]
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    add	r5, sp, #172
    strb	r3, [r5, #0]
    cmp	r4, r0
    bge	.L_skip_3
    add	r7, r1, #0
    add	r5, r2, #0
    add	r0, r7, #0
    ldr	r1, =0x000029A4
    add	r6, r0, r1
.L_loop:
    mov	r0, sp
    add	r2, r0, r4
    lsl	r1, r3, #31
    lsr	r0, r1, #31
    mul	r0, r5
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    strb	r0, [r2, #0]
    add	r4, #1
    lsr	r1, r1, #31
    add	r0, r1, #0
    mul	r0, r5
    add	r0, r0, r7
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_3:
    add	r2, sp, #172
    ldrb	r1, [r2, #0]
    lsl	r1, r1, #31
    mov	sl, r1
.L_loop_3:
    movs	r5, #0
    str	r5, [sp, #168]
    movs	r4, #0
    mov	r7, sl
    lsr	r0, r7, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    sub	r0, #1
    cmp	r4, r0
    bge	.L_skip_4
    add	r5, r2, #0
    mov	ip, r5
    movs	r7, #127
    mov	r9, r7
    movs	r0, #128
    mov	r8, r0
    add	r7, r1, #0
.L_loop_2:
    mov	r1, sp
    add	r6, r1, r4
    ldrb	r2, [r6, #0]
    mov	r0, r9
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    add	r5, r4, #1
    mov	r0, sp
    add	r4, r0, r5
    ldrb	r3, [r4, #0]
    mov	r0, r9
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    cmp	r2, r0
    bls	.L_skip_5
    ldrb	r0, [r6, #0]
    strb	r3, [r6, #0]
    strb	r0, [r4, #0]
    movs	r1, #1
    str	r1, [sp, #168]
.L_skip_5:
    add	r4, r5, #0
    mov	r2, sl
    lsr	r0, r2, #31
    mul	r0, r7
    add	r0, ip
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    sub	r0, #1
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_4:
    ldr	r5, [sp, #168]
    cmp	r5, #0
    bne	.L_loop_3
    movs	r4, #0
    add	r7, sp, #172
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r1
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    ldr	r5, =PlayerDuelData
    add	r0, r0, r5
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip_2
    mov	r8, r5
    movs	r7, #127
    mov	r9, r7
    mov	r6, sl
.L_loop_4:
    mov	r1, sp
    add	r0, r1, r4
    ldrb	r2, [r0, #0]
    add	r0, r2, #0
    mov	r5, r9
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r2, #0
    movs	r7, #128
    and	r0, r7
    asr	r0, r0, #7
    mul	r0, r6
    add	r1, r1, r0
    mov	r0, r8
    add	r5, r1, r0
    ldrh	r7, [r5, #36]
    lsl	r1, r7, #17
    lsr	r0, r1, #17
    ldr	r7, [sp, #164]
    cmp	r0, r7
    beq	.L_skip_6
    add	r1, r0, #0
    str	r1, [sp, #164]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    add	r1, r2, #0
    add	r2, sp, #32
    bl	BuildTargetListExec
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, [sp, #160]
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_POWER_BOND
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_7
    add	r0, r5, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #7
    bne	.L_skip_6
.L_skip_7:
    movs	r0, #1
    b	.L_skip_8
    .ltorg
.L_skip_6:
    add	r4, #1
    ldr	r2, [sp, #160]
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r5, sl
    mul	r5, r0
    add	r0, r5, #0
    ldr	r7, =PlayerDuelData
    add	r0, r0, r7
    ldrh	r0, [r0, #30]
    lsl	r0, r0, #21
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_4
.L_skip_2:
    movs	r0, #0
.L_skip_8:
    add	sp, #176
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
