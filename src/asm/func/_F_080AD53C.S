.file "_F_080AD53C.S"
.thumb
F_080AD53C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #32
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r4, =VRAM + 0x8040
    movs	r1, #15
    and	r0, r1
    lsl	r1, r0, #4
    orr	r1, r0
    lsl	r2, r1, #8
    orr	r2, r1
    movs	r0, #15
.L_loop:
    strh	r2, [r4, #0]
    add	r4, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop
    movs	r0, #0
    movs	r1, #0
.L_loop_2:
    cmp	r0, #13
    bgt	.L_skip
    strh	r2, [r4, #0]
    b	.L_skip_2
    .ltorg
.L_skip:
    strh	r1, [r4, #0]
.L_skip_2:
    add	r4, #2
    add	r0, #1
    cmp	r0, #15
    ble	.L_loop_2
    mov	r0, sp
    movs	r1, #32
    bl	FastClearMemory
    movs	r0, #0
    movs	r1, #7
    mov	r9, r1
    movs	r1, #1
    mov	ip, r1
    movs	r1, #11
    mov	r8, r1
.L_loop_4:
    movs	r3, #0
    add	r7, r0, #1
    mov	r1, r9
    sub	r6, r1, r0
    lsl	r5, r0, #2
.L_loop_3:
    cmp	r3, r6
    bge	.L_skip_3
    lsr	r0, r3, #31
    add	r0, r3, r0
    asr	r0, r0, #1
    add	r0, r5, r0
    mov	r1, sp
    add	r2, r1, r0
    add	r1, r3, #0
    mov	r0, ip
    and	r1, r0
    lsl	r1, r1, #2
    mov	r0, r8
    lsl	r0, r1
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_3:
    add	r3, #1
    cmp	r3, #7
    ble	.L_loop_3
    add	r0, r7, #0
    cmp	r0, #7
    ble	.L_loop_4
    add	r0, r4, #0
    mov	r1, sp
    movs	r2, #32
    bl	LoadDataInWordChuncks
    add	sp, #32
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
