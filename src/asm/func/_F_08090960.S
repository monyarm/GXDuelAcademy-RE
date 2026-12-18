.file "_F_08090960.S"
.thumb
F_08090960:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    add	r7, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    movs	r4, #0
    add	r0, r7, #0
    ldr	r6, =BaseMemoryAddr
.L_loop:
    add	r4, #1
    movs	r1, #10
    bl	F_080F240C
    cmp	r0, #0
    bne	.L_loop
    movs	r0, #64
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r1, r0, #1
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #4
    add	r0, #80
    add	r3, r1, r0
    cmp	r1, #56
    ble	.L_skip_2
    cmp	r5, #0
    beq	.L_skip_3
    cmp	r5, #1
    beq	.L_skip_4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r3, #0
    sub	r0, #56
    add	r3, r0, r1
    b	.L_skip_2
.L_skip_4:
    add	r0, r3, #0
    add	r0, #56
    sub	r3, r0, r1
.L_skip_2:
    movs	r5, #56
    movs	r4, #6
    b	.L_skip_5
.L_skip:
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r1, r0, #1
    lsl	r0, r5, #4
    sub	r0, r0, r5
    lsl	r0, r0, #3
    add	r0, #64
    add	r3, r1, r0
    cmp	r1, #56
    ble	.L_skip_6
    cmp	r5, #0
    beq	.L_skip_7
    cmp	r5, #1
    beq	.L_skip_8
    b	.L_skip_6
.L_skip_7:
    add	r0, r3, #0
    sub	r0, #56
    add	r3, r0, r1
    b	.L_skip_6
.L_skip_8:
    add	r0, r3, #0
    add	r0, #56
    sub	r3, r0, r1
.L_skip_6:
    movs	r5, #72
    movs	r4, #2
.L_skip_5:
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #2
    movs	r1, #1
    and	r0, r1
    sub	r4, r4, r0
.L_skip_9:
    neg	r2, r7
    add	r0, r3, #0
    add	r1, r5, #0
    add	r3, r4, #0
    bl	F_080908CC
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
