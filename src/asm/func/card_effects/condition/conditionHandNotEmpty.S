.file "conditionHandNotEmpty.S"
.thumb
ConditionHandNotEmpty:
@ name: low confidence, shared by #5152; #5729; Back to Square One; Elemental Hero Thunder Giant; Lightning Vortex; Malice Dispersion
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r4, #0
    ldr	r3, =PlayerDuelData
    ldrb	r0, [r6, #0]
    lsl	r5, r0, #31
    lsr	r0, r5, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r1
    mov	r1, ip
    mul	r1, r0
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r7, r3, #0
    cmp	r4, r0
    bge	.L_skip
    add	r3, r5, #0
    mov	r5, ip
    ldr	r1, =0x00002824
    add	r1, r1, r7
    mov	ip, r1
    ldrh	r6, [r6, #0]
    lsl	r6, r6, #23
.L_loop:
    lsr	r0, r3, #31
    mul	r0, r5
    add	r0, r4, r0
    add	r0, ip
    lsr	r1, r6, #24
    ldrb	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r4, #1
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
