.file "effectSystemDown.S"
.thumb
EffectSystemDown:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    bl	CleanupCardActions
    movs	r6, #0
    movs	r7, #1
    ldr	r0, =TargetSelect
    mov	r8, r0
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r7, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r6, r0
    add	r0, r8
    ldrb	r5, [r0, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r7, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #2
    orr	r1, r0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    bl	SendCardToGraveyard
.L_skip:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r0, r1, #0
    mul	r0, r3
    add	r0, r0, r5
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_2
    mov	r9, r5
    movs	r7, #1
    mov	r8, r3
.L_loop_2:
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r7, r0
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r6, r0
    ldr	r1, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_3
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r7, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #2
    orr	r1, r0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r5, #0
    bl	SendCardToGraveyard
.L_skip_3:
    add	r6, #1
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    sub	r0, r7, r0
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_2:
    bl	ProcessCardActions
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
