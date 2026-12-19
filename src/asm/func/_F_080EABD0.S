.file "_F_080EABD0.S"
.thumb
F_080EABD0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #4]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #8]
    movs	r0, #0
    mov	r8, r0
    movs	r1, #192
    lsl	r1, r1, #14
    mov	sl, r1
.L_loop_2:
    movs	r1, #8
    movs	r0, #5
    mov	r2, r8
    sub	r0, r0, r2
    lsl	r0, r0, #3
    ldr	r2, [sp, #8]
    cmp	r2, r0
    ble	.L_skip
    sub	r1, r2, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #18
    movs	r1, #128
    lsl	r1, r1, #12
    add	r0, r0, r1
    lsr	r1, r0, #16
.L_skip:
    movs	r7, #0
    mov	r2, r8
    lsl	r2, r2, #2
    mov	r9, r2
    lsl	r6, r1, #16
.L_loop:
    mov	r0, r9
    add	r4, r0, r7
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r0, [sp, #0]
    add	r1, r4, #0
    bl	F_080E971C
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r5, #0
    lsr	r0, r6, #16
    add	r3, r0, #0
    ldr	r2, [sp, #4]
    cmp	r4, r2
    bcs	.L_skip_2
    cmp	r0, #239
    bhi	.L_skip_3
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, =0x00005FD4
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip_4
    movs	r5, #3
.L_skip_4:
    mov	r1, sl
    orr	r3, r1
    movs	r2, #1
    and	r2, r5
    lsl	r2, r2, #3
    lsr	r0, r5, #1
    lsl	r0, r0, #7
    add	r2, r2, r0
    add	r2, #1
    ldr	r1, =0xFFFF8800
    add	r0, r1, #0
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r3, #0
    ldr	r1, =0x000040C0
    bl	AddOamEntry
    movs	r2, #224
    lsl	r2, r2, #14
    add	r6, r6, r2
    add	r7, #1
    cmp	r7, #3
    ble	.L_loop
.L_skip_3:
    movs	r0, #192
    lsl	r0, r0, #13
    add	sl, r0
    movs	r1, #1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #2
    ble	.L_loop_2
.L_skip_2:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
