.file "_F_080D650C.S"
.thumb
F_080D650C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #64
    add	r6, r0, #0
    add	r7, r1, #0
    lsl	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r9, r3
    mov	r5, sp
    movs	r4, #240
    lsl	r4, r4, #12
    and	r4, r2
    lsr	r4, r4, #16
    mov	r0, sp
    movs	r1, #64
    bl	FastClearMemory
    movs	r0, #15
    mov	r8, r0
    lsl	r4, r4, #4
    mov	ip, r4
    movs	r2, #15
.L_loop_2:
    ldrh	r4, [r7, #0]
    add	r7, #2
    movs	r3, #0
.L_loop:
    lsl	r0, r3, #2
    add	r1, r4, #0
    asr	r1, r0
    mov	r0, r8
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip
    mov	r0, ip
    orr	r1, r0
    lsl	r0, r1, #24
    lsr	r1, r0, #24
.L_skip:
    strb	r1, [r5, #0]
    add	r5, #1
    add	r3, #1
    cmp	r3, #3
    ble	.L_loop
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_2
    movs	r2, #0
    movs	r0, #128
    lsl	r0, r0, #3
    mov	r1, r9
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    movs	r0, #128
    lsl	r0, r0, #4
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	ip, r0
    movs	r0, #7
    mov	r9, r0
.L_loop_4:
    movs	r3, #0
    add	r7, r2, #1
    lsl	r5, r2, #16
    mov	r1, r9
    sub	r0, r1, r2
    lsl	r4, r0, #16
.L_loop_3:
    lsl	r0, r3, #16
    lsr	r1, r0, #16
    lsr	r2, r5, #16
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #3
    sub	r0, r0, r3
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_2:
    mov	r0, ip
    cmp	r0, #0
    beq	.L_skip_3
    lsr	r2, r4, #16
.L_skip_3:
    lsl	r0, r2, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r0, sp
    ldrh	r0, [r0, #0]
    strh	r0, [r6, #0]
    add	r6, #2
    add	r3, #1
    cmp	r3, #3
    ble	.L_loop_3
    add	r2, r7, #0
    cmp	r2, #7
    ble	.L_loop_4
    add	sp, #64
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
