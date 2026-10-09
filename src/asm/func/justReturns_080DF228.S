.file "justReturns_080DF228.S"
.thumb
JustReturns_080DF228:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r9, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    str	r0, [sp, #0]
    movs	r0, #7
    add	r4, r1, #0
    and	r4, r0
    mov	r8, r2
    mov	r3, r8
    and	r3, r0
    mov	r8, r3
    asr	r6, r1, #3
    asr	r2, r2, #3
    mov	sl, r2
    ldr	r2, =0x02006190
    add	r1, r2, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r5, #0
    movs	r7, #15
    mov	ip, r7
    mov	r0, ip
    mov	r1, r9
    and	r0, r1
    mov	ip, r0
    movs	r2, #1
    mov	r9, r2
.L_loop:
    movs	r0, #128
    asr	r0, r5
    ldr	r3, [sp, #0]
    and	r0, r3
    add	r7, r4, #1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =0x02006190
    ldrh	r1, [r1, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r6, r0
    lsl	r0, r0, #6
    ldr	r1, =0x02006190
    ldr	r3, [r1, #0]
    add	r3, r3, r0
    lsr	r0, r4, #31
    add	r0, r4, r0
    asr	r0, r0, #1
    mov	r2, r8
    lsl	r1, r2, #2
    add	r0, r0, r1
    add	r3, r3, r0
    mov	r0, r9
    and	r4, r0
    lsl	r0, r4, #2
    mov	r2, ip
    lsl	r2, r0
    add	r1, r7, #0
    mov	r0, r9
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #15
    lsl	r0, r1
    ldrb	r1, [r3, #0]
    and	r0, r1
    orr	r2, r0
    strb	r2, [r3, #0]
.L_skip_2:
    add	r4, r7, #0
    cmp	r4, #7
    ble	.L_skip_3
    movs	r4, #0
    add	r6, #1
.L_skip_3:
    add	r5, #1
    cmp	r5, #7
    ble	.L_loop
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r5, #0
    add	r3, r2, #0
.L_loop_2:
    movs	r0, #128
    asr	r0, r5
    ldr	r2, [sp, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, [r3, #0]
    mov	r7, r8
    lsl	r1, r7, #3
    add	r1, r4, r1
    ldrh	r7, [r3, #8]
    lsl	r0, r7, #22
    lsr	r0, r0, #24
    mov	r7, sl
    mul	r7, r0
    add	r0, r7, #0
    add	r0, r6, r0
    lsl	r0, r0, #6
    add	r1, r1, r0
    add	r2, r2, r1
    mov	r0, r9
    strb	r0, [r2, #0]
.L_skip_5:
    add	r4, #1
    cmp	r4, #7
    ble	.L_skip_6
    movs	r4, #0
    add	r6, #1
.L_skip_6:
    add	r5, #1
    cmp	r5, #7
    ble	.L_loop_2
.L_skip_4:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
