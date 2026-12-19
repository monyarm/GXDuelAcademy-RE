.file "effectLeviaDragonDaedalus.S"
.thumb
EffectLeviaDragonDaedalus:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    bl	CleanupCardActions
    movs	r1, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
.L_loop_3:
    add	r7, r1, #1
    movs	r0, #11
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r8
    add	r4, r1, r0
    movs	r5, #10
.L_loop_2:
    ldrb	r3, [r4, #0]
    cmp	r3, #255
    beq	.L_skip_18
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    cmp	r3, r0
    beq	.L_skip_18
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_18:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
    add	r1, r7, #0
    cmp	r1, #1
    ble	.L_loop_3
    bl	ProcessCardActions
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
