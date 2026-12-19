.file "effectExhaustingSpell.S"
.thumb
EffectExhaustingSpell:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r9, r0
    movs	r0, #8
    mov	r1, r9
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    ldr	r2, =PlayerDuelData
    mov	sl, r2
.L_loop_2:
    movs	r6, #0
    add	r1, r0, #1
    mov	r8, r1
    movs	r2, #11
    add	r7, r0, #0
    mul	r7, r2
.L_loop:
    add	r0, r6, r7
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, sl
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_2
    movs	r4, #127
    and	r4, r5
    add	r0, r4, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_2
    mov	r0, r9
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, sl
    add	r0, #59
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	F_08019718
.L_skip_2:
    add	r6, #1
    cmp	r6, #9
    ble	.L_loop
    mov	r0, r8
    cmp	r0, #1
    ble	.L_loop_2
.L_skip:
    movs	r0, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
