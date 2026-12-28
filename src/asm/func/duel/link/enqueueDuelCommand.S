.file "enqueueDuelCommand.S"
.thumb
EnqueueDuelCommand:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r1, #0
    mov	ip, r0
    add	r0, r6, #1
    lsr	r6, r0, #1
    ldr	r0, =IrqHandlerTable
    ldr	r0, [r0, #24]
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =SysState
    movs	r1, #224
    lsl	r1, r1, #1
    add	r4, r0, r1
    ldr	r2, [r4, #0]
    ldr	r5, =LinkQueue_waiting_count
    add	r1, r2, r5
    mov	r8, r0
    ldrh	r3, [r1, #0]
    cmp	r3, #63
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    lsl	r0, r3, #3
    sub	r0, r0, r3
    lsl	r0, r0, #1
    cmp	r6, #6
    bhi	.L_skip_4
    add	r0, r2, r0
    lsl	r1, r6, #24
    lsr	r1, r1, #24
    movs	r3, #144
    lsl	r3, r3, #8
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    movs	r3, #0
    add	r7, r4, #0
    add	r4, r5, #0
.L_loop:
    cmp	r3, r6
    bge	.L_skip_5
    ldr	r2, [r7, #0]
    add	r3, #1
    add	r1, r2, r4
    ldrh	r5, [r1, #0]
    lsl	r0, r5, #3
    sub	r0, r0, r5
    add	r0, r0, r3
    lsl	r0, r0, #1
    add	r2, r2, r0
    mov	r1, ip
    ldrh	r0, [r1, #0]
    strh	r0, [r2, #0]
    movs	r5, #2
    add	ip, r5
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r2, [r7, #0]
    add	r3, #1
    add	r1, r2, r4
    ldrh	r5, [r1, #0]
    lsl	r0, r5, #3
    sub	r0, r0, r5
    add	r0, r0, r3
    lsl	r0, r0, #1
    add	r2, r2, r0
    movs	r0, #0
    strh	r0, [r2, #0]
.L_skip_6:
    cmp	r3, #5
    bls	.L_loop
    movs	r0, #224
    lsl	r0, r0, #1
    add	r0, r8
    ldr	r0, [r0, #0]
    ldr	r6, =LinkQueue_waiting_count
    add	r0, r0, r6
    b	.L_skip_7
    .ltorg
.L_skip_4:
    lsl	r0, r6, #24
    mov	r9, r4
    add	r7, r5, #0
    lsr	r0, r0, #24
    mov	sl, r0
.L_loop_4:
    cmp	r6, #6
    bhi	.L_skip_8
    mov	r0, r9
    ldr	r2, [r0, #0]
    add	r1, r2, r7
    ldrh	r3, [r1, #0]
    lsl	r0, r3, #3
    sub	r0, r0, r3
    lsl	r0, r0, #1
    add	r2, r2, r0
    movs	r5, #176
    lsl	r5, r5, #8
    add	r1, r5, #0
    mov	r0, sl
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r3, #0
    ldr	r6, =SysState + SysState_link_queue
    mov	r8, r6
    mov	r4, ip
    movs	r5, #2
.L_loop_2:
    mov	r0, r8
    ldr	r2, [r0, #0]
    add	r1, r2, r7
    ldrh	r6, [r1, #0]
    lsl	r0, r6, #3
    sub	r0, r0, r6
    lsl	r0, r0, #1
    add	r0, r5, r0
    add	r2, r2, r0
    ldrh	r0, [r4, #0]
    strh	r0, [r2, #0]
    add	r4, #2
    add	r5, #2
    add	r3, #1
    cmp	r3, #5
    bls	.L_loop_2
    mov	r1, r9
    ldr	r0, [r1, #0]
    add	r0, r0, r7
.L_skip_7:
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    movs	r0, #1
    b	.L_skip_9
    .ltorg
.L_skip_8:
    sub	r6, #6
    mov	r3, r9
    ldr	r2, [r3, #0]
    add	r1, r2, r7
    ldrh	r5, [r1, #0]
    lsl	r0, r5, #3
    sub	r0, r0, r5
    lsl	r0, r0, #1
    add	r2, r2, r0
    lsl	r0, r6, #24
    lsr	r0, r0, #24
    movs	r3, #160
    lsl	r3, r3, #8
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r3, #0
    ldr	r5, =SysState + SysState_link_queue
    mov	r8, r5
    lsl	r0, r6, #1
    mov	r1, ip
    add	r4, r0, r1
    movs	r5, #2
.L_loop_3:
    mov	r0, r8
    ldr	r2, [r0, #0]
    add	r1, r2, r7
    ldrh	r0, [r1, #0]
    lsl	r0, r0, #3
    str	r0, [sp, #0]
    ldrh	r1, [r1, #0]
    sub	r1, r0, r1
    lsl	r0, r1, #1
    add	r0, r5, r0
    add	r2, r2, r0
    ldrh	r0, [r4, #0]
    strh	r0, [r2, #0]
    add	r4, #2
    add	r5, #2
    add	r3, #1
    cmp	r3, #5
    bls	.L_loop_3
    mov	r1, r9
    ldr	r0, [r1, #0]
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    b	.L_loop_4
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_9:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
