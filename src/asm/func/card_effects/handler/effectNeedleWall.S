.file "effectNeedleWall.S"
.thumb
EffectNeedleWall:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, [r5, #0]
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
    ldrh	r0, [r5, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r1, r9
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r0, r0, #23
    lsr	r1, r1, #31
    cmp	r0, r1
    bne	.L_skip_2
    add	r1, r2, #0
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_2
    bl	F_080E5740
    movs	r1, #6
    bl	__modsi3
    add	r4, r0, #1
    movs	r1, #1
    mov	r8, r1
    mov	r0, r8
    ldrb	r2, [r5, #0]
    and	r0, r2
    movs	r2, #11
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x0000800B
.L_skip_4:
    lsl	r1, r4, #16
    lsr	r1, r1, #16
    add	r0, r2, #0
    bl	F_08022084
    cmp	r4, #1
    blt	.L_skip_2
    cmp	r4, #5
    ble	.L_skip_5
    cmp	r4, #6
    bne	.L_skip_2
    movs	r0, #128
    b	.L_return
    .ltorg
.L_skip_5:
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r0, r1, #31
    mov	r2, r8
    sub	r0, r2, r0
    movs	r7, #11
    mul	r0, r7
    sub	r0, #1
    add	r0, r4, r0
    ldr	r6, =TargetSelect - PlayerDuelData
    add	r6, r9
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_2
    lsr	r0, r1, #31
    sub	r0, r2, r0
    mul	r0, r7
    sub	r0, #1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    movs	r0, #1
    bl	F_08022084
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #31
    lsr	r0, r1, #31
    add	r1, r0, #0
    mov	r2, r8
    sub	r1, r2, r1
    mul	r1, r7
    sub	r1, #1
    add	r1, r4, r1
    add	r1, r1, r6
    ldrb	r1, [r1, #0]
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    bl	F_080184C0
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
