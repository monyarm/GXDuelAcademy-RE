.file "_F_080D2754.S"
.thumb
F_080D2754:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	sl, r0
    ldr	r0, [sp, #40]
    ldr	r4, [sp, #44]
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	ip, r2
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r8, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    mov	r9, r4
    mov	r7, ip
    lsr	r4, r1, #16
    cmp	r4, r7
    bge	.L_skip
    lsl	r6, r4, #16
    lsl	r0, r4, #2
    mov	r1, sl
    add	r5, r0, r1
.L_loop:
    ldr	r1, [r5, #0]
    lsl	r0, r1, #26
    lsr	r3, r0, #26
    add	r2, r3, #0
    lsl	r0, r1, #10
    lsr	r0, r0, #19
    cmp	r9, r0
    bne	.L_skip_2
    cmp	r8, r3
    bne	.L_skip_3
    lsr	r1, r1, #22
    add	r1, #1
    lsl	r1, r1, #6
    movs	r0, #63
    ldrh	r2, [r5, #2]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #2]
    movs	r0, #0
    b	.L_skip_4
.L_skip_3:
    cmp	r8, r2
    bcs	.L_skip_5
    lsr	r7, r6, #16
    b	.L_skip
.L_skip_2:
    cmp	r9, r0
    bcs	.L_skip_5
    lsr	r7, r6, #16
    b	.L_skip
.L_skip_5:
    movs	r0, #128
    lsl	r0, r0, #9
    add	r6, r6, r0
    add	r5, #4
    add	r4, #1
    cmp	r4, ip
    blt	.L_loop
.L_skip:
    mov	r4, ip
    lsl	r1, r7, #2
    str	r1, [sp, #4]
    cmp	r4, r7
    ble	.L_skip_6
    lsl	r1, r4, #2
    sub	r0, r1, #4
    mov	r2, sl
    add	r6, r0, r2
    add	r5, r1, r2
.L_loop_2:
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #4
    bl	LoadDataInWordChuncks
    sub	r6, #4
    sub	r5, #4
    sub	r4, #1
    cmp	r4, r7
    bgt	.L_loop_2
.L_skip_6:
    ldr	r3, [sp, #4]
    add	r3, sl
    movs	r0, #63
    mov	r1, r8
    and	r1, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r1, #7
    ldr	r0, [sp, #0]
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFFE3F
    ldrh	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r1, =0x00001FFF
    mov	r0, r9
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, [r3, #0]
    ldr	r2, =0xFFC001FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r0, #63
    ldrh	r1, [r3, #2]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r3, #2]
    movs	r0, #1
.L_skip_4:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
