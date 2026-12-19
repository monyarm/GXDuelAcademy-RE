.file "effectInspection.S"
.thumb
EffectInspection:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, [r6, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r2, =PlayerDuelData
    mov	r9, r2
    ldrb	r5, [r6, #0]
    lsl	r3, r5, #31
    lsr	r0, r3, #31
    movs	r7, #1
    sub	r0, r7, r0
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r1
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    mov	sl, r0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldr	r4, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_5
    cmp	r0, #127
    bgt	.L_skip_6
    cmp	r0, #126
    beq	.L_skip_7
    b	.L_skip_2
    .ltorg
.L_skip_6:
    cmp	r0, #128
    beq	.L_skip_8
    b	.L_skip_2
.L_skip_8:
    lsr	r0, r3, #31
    movs	r1, #250
    lsl	r1, r1, #1
    bl	F_0801ABD0
    movs	r0, #127
    b	.L_return
.L_skip_5:
    lsr	r0, r3, #31
    sub	r0, r7, r0
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    mov	r0, sl
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #1
    bne	.L_skip_9
    lsr	r0, r3, #31
    add	r1, r0, #0
    sub	r1, r7, r1
    mov	r2, r8
    mul	r2, r1
    add	r1, r2, #0
    add	r1, r9
    ldr	r2, =0x00002824
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    lsr	r0, r3, #31
    sub	r0, r7, r0
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    mov	r0, sl
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    lsl	r1, r0, #2
    add	r0, r1, r0
    asr	r1, r0, #2
    ldr	r2, =UnkRam_020204C7 - EffectContext
    add	r0, r4, r2
    strb	r1, [r0, #0]
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_7:
    ldr	r0, =UnkRam_020204C7 - EffectContext
    add	r1, r4, r0
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_11
    bl	F_080E5740
    ldrb	r5, [r6, #0]
    lsl	r4, r5, #31
    lsr	r1, r4, #31
    sub	r1, r7, r1
    mov	r2, r8
    mul	r2, r1
    add	r2, r9
    ldrb	r1, [r2, #27]
    lsr	r3, r1, #7
    mov	r1, sl
    ldrb	r2, [r2, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r3
    bl	__modsi3
    lsr	r4, r4, #31
    sub	r4, r7, r4
    mov	r1, r8
    mul	r1, r4
    add	r0, r0, r1
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r7, #0
    and	r0, r5
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r2, =0x00008001
.L_skip_12:
    add	r0, r2, #0
    add	r1, r4, #0
    bl	F_08022084
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
.L_skip_10:
    bl	F_0801AA64
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip_11:
    sub	r0, #1
    strb	r0, [r1, #0]
    add	r0, r7, #0
    and	r0, r5
    movs	r5, #3
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r5, =0x00008003
.L_skip_13:
    bl	F_080E5740
    ldrb	r6, [r6, #0]
    lsl	r4, r6, #31
    lsr	r1, r4, #31
    sub	r1, r7, r1
    mov	r2, r8
    mul	r2, r1
    add	r2, r9
    ldrb	r1, [r2, #27]
    lsr	r3, r1, #7
    mov	r1, sl
    ldrb	r2, [r2, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r3
    bl	__modsi3
    lsr	r4, r4, #31
    sub	r4, r7, r4
    mov	r1, r8
    mul	r1, r4
    add	r0, r0, r1
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	F_08022084
    movs	r0, #126
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
