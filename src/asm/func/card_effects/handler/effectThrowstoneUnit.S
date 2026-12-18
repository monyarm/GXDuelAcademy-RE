.file "effectThrowstoneUnit.S"
.thumb
EffectThrowstoneUnit:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r3, r0, #0
    movs	r0, #15
    ldrb	r1, [r3, #8]
    and	r0, r1
    cmp	r0, #4
    bne	.L_skip
    ldrb	r5, [r3, #12]
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrh	r1, [r3, #0]
    lsl	r4, r1, #23
    lsr	r1, r4, #24
    movs	r0, #127
    mov	ip, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    mov	r0, r8
    add	r0, #40
    add	r1, r1, r0
    ldr	r2, [r1, #0]
    lsr	r0, r4, #24
    ldrb	r1, [r3, #11]
    cmp	r1, r0
    bne	.L_skip_2
    ldrb	r0, [r3, #10]
    lsl	r2, r0, #8
    ldrb	r1, [r3, #9]
    orr	r2, r1
.L_skip_2:
    add	r0, r5, #0
    mov	r1, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r7
    asr	r0, r0, #7
    mul	r0, r6
    add	r1, r1, r0
    mov	r0, r8
    add	r0, #44
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    cmp	r0, r2
    bhi	.L_skip
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    lsr	r2, r4, #24
    add	r1, r5, #0
    bl	F_080184C0
.L_skip:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
