.file "effectCurseOfAging.S"
.thumb
EffectCurseOfAging:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r6, #0
    ldr	r7, =PlayerDuelData
    movs	r2, #1
    mov	r8, r2
.L_loop:
    ldrb	r0, [r5, #0]
    lsl	r3, r0, #31
    lsr	r0, r3, #31
    mov	r1, r8
    sub	r0, r1, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r6, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_2
    lsr	r0, r3, #31
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r2, r4, #0
    movs	r3, #4
    bl	F_0801A5BC
    mov	r0, r8
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x00008003
.L_skip_3:
    add	r1, r4, #0
    add	r0, r2, #0
    bl	F_08022084
.L_skip_2:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
.L_skip:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
