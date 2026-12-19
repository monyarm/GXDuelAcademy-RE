.file "_F_0802703C.S"
.thumb
F_0802703C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =UnkRam_02020630
    mov	ip, r1
    movs	r4, #129
    lsl	r4, r4, #2
    add	r4, ip
    ldr	r0, =0x0000F022
    strh	r0, [r4, #0]
    ldr	r3, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r7, #0
    mul	r2, r0
    mov	r8, r2
    add	r5, r2, r3
    ldrb	r6, [r5, #27]
    lsr	r0, r6, #7
    movs	r2, #63
    add	r1, r2, #0
    ldrb	r6, [r5, #28]
    and	r1, r6
    lsl	r1, r1, #1
    orr	r1, r0
    lsl	r0, r7, #24
    lsr	r0, r0, #16
    orr	r1, r0
    ldr	r0, =0x00000206
    add	r0, ip
    strh	r1, [r0, #0]
    movs	r6, #0
    ldrb	r1, [r5, #27]
    lsr	r0, r1, #7
    ldrb	r1, [r5, #28]
    and	r2, r1
    lsl	r2, r2, #1
    orr	r2, r0
    mov	r9, r3
    mov	sl, r4
    cmp	r6, r2
    bge	.L_skip
    add	r4, r5, #0
    movs	r5, #130
    lsl	r5, r5, #2
    add	r5, ip
    ldr	r0, =UnkRam_02024A74 - PlayerDuelData
    add	r0, r9
    movs	r2, #128
    mov	ip, r2
    mov	r1, r8
    add	r3, r1, r0
.L_loop:
    ldrb	r1, [r3, #0]
    movs	r2, #127
    and	r2, r1
    movs	r0, #128
    and	r1, r0
    mov	r0, ip
    bic	r0, r1
    orr	r2, r0
    strh	r2, [r5, #0]
    add	r5, #2
    add	r3, #1
    add	r6, #1
    ldrb	r2, [r4, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r0, r9
    ldrb	r6, [r0, #27]
    lsr	r2, r6, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    add	r1, #2
    lsl	r1, r1, #1
    mov	r0, sl
    bl	F_08026E1C
    ldr	r1, =0x00000149
    add	r1, sl
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
