.file "startDuel.S"
.thumb
StartDuel:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #0
    ldr	r2, =duel_runners
    mov	r8, r2
    ldr	r3, =SysState
    ldr	r4, =SysState_duel
    add	r4, r4, r3
    mov	r9, r4
    movs	r6, #130
    lsl	r6, r6, #2
    add	r5, r3, r6
    ldr	r7, =0x0000022A
    add	r7, r7, r3
    mov	ip, r7
    movs	r2, #7
    mov	sl, r2
    mov	r2, r8
.L_loop:
    lsl	r4, r0, #3
    ldrh	r6, [r2, #0]
    ldr	r7, [sp, #0]
    cmp	r6, r7
    bne	.L_skip
    mov	r0, r9
    strh	r1, [r0, #0]
    mov	r1, sl
    ldrb	r3, [r2, #0]
    and	r1, r3
    movs	r0, #8
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r1, #1
    ldrb	r2, [r2, #2]
    and	r1, r2
    lsl	r1, r1, #3
    movs	r7, #9
    neg	r7, r7
    and	r0, r7
    orr	r0, r1
    strb	r0, [r5, #0]
    mov	r0, r8
    add	r0, #4
    add	r0, r4, r0
    ldr	r0, [r0, #0]
    ldr	r1, =SysState + SysState_run_duel
    str	r0, [r1, #0]
    ldr	r2, =SysState + SysState_unk_228_0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC03FF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFFC03
    mov	r3, ip
    ldrh	r3, [r3, #0]
    and	r0, r3
    mov	r4, ip
    strh	r0, [r4, #0]
    movs	r0, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r2, #8
    add	r0, #1
    cmp	r0, #4
    bls	.L_loop
    ldr	r6, =0x0000020A
    add	r0, r3, r6
    movs	r2, #0
    strh	r2, [r0, #0]
    movs	r7, #130
    lsl	r7, r7, #2
    add	r1, r3, r7
    movs	r0, #8
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    sub	r6, #6
    add	r0, r3, r6
    str	r2, [r0, #0]
    movs	r0, #0
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
