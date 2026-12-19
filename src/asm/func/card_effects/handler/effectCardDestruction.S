.file "effectCardDestruction.S"
.thumb
EffectCardDestruction:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r2, =0x000007C6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #125
    beq	.L_skip_3
    cmp	r0, #128
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    bl	CleanupCardActions
    movs	r4, #0
    add	r3, r6, #0
    add	r3, #9
    str	r3, [sp, #0]
    movs	r5, #1
    mov	r9, r5
    movs	r0, #63
    mov	sl, r0
.L_loop_2:
    cmp	r4, #0
    beq	.L_skip_5
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r2, r9
    sub	r1, r2, r0
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r1, r0, #31
.L_skip_6:
    ldr	r5, [sp, #0]
    add	r2, r5, r1
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r7, r1, #0
    mul	r7, r0
    mov	r1, ip
    add	r3, r7, r1
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    mov	r0, sl
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r5, #0
    ldrb	r0, [r3, #27]
    lsr	r1, r0, #7
    mov	r0, sl
    ldrb	r2, [r3, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    add	r4, #1
    mov	r8, r4
    cmp	r5, r0
    bge	.L_skip_7
    add	r4, r3, #0
.L_loop:
    add	r0, r5, r7
    ldr	r3, =PlayerDuelData
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r3, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    ldrb	r3, [r6, #0]
    lsl	r2, r3, #31
    lsr	r2, r2, #31
    mov	r1, r9
    and	r1, r2
    lsl	r1, r1, #15
    mov	r2, r9
    orr	r1, r2
    ldrh	r3, [r6, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    add	r5, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    mov	r0, sl
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop
.L_skip_7:
    mov	r4, r8
    cmp	r4, #1
    ble	.L_loop_2
    bl	ProcessCardActions
    movs	r0, #125
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r4, #0
    add	r3, r6, #0
    add	r3, #9
    str	r3, [sp, #0]
.L_loop_3:
    cmp	r4, #0
    beq	.L_skip_9
    ldrb	r5, [r6, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r2, r1, r0
    b	.L_skip_10
.L_skip_9:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r2, r0, #31
.L_skip_10:
    ldr	r3, [sp, #0]
    add	r1, r3, r2
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_11
    add	r1, r0, #0
    add	r0, r2, #0
    bl	F_0801B28C
.L_skip_11:
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_3
    movs	r0, #124
    b	.L_skip_8
.L_skip_2:
    movs	r0, #0
.L_skip_8:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
