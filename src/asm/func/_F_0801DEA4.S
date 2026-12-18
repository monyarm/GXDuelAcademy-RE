.file "_F_0801DEA4.S"
.thumb
F_0801DEA4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r4, =PlayerDuelData
    ldr	r5, =UnkRam_020214E0
    movs	r0, #128
    lsl	r0, r0, #8
    mov	ip, r0
    ldrh	r1, [r5, #0]
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
.L_skip:
    add	r2, r2, r4
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
.L_skip_2:
    add	r0, r1, r4
    ldr	r3, =0x00002AA4
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #25
    lsr	r1, r1, #29
    ldrh	r7, [r5, #2]
    orr	r1, r7
    add	r2, r2, r3
    movs	r0, #7
    mov	r8, r0
    mov	r7, r8
    and	r1, r7
    lsl	r1, r1, #4
    movs	r6, #113
    neg	r6, r6
    add	r0, r6, #0
    ldrb	r7, [r2, #0]
    and	r0, r7
    orr	r0, r1
    strb	r0, [r2, #0]
    mov	r0, ip
    ldrh	r1, [r5, #0]
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #0
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
.L_skip_3:
    add	r2, r2, r4
    movs	r1, #0
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
.L_skip_4:
    add	r0, r1, r4
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #25
    lsr	r1, r1, #29
    ldrh	r7, [r5, #4]
    bic	r1, r7
    add	r2, r2, r3
    mov	r0, r8
    and	r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r7, #145
    lsl	r7, r7, #4
    add	r1, r5, r7
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
