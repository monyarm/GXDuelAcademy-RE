.file "_F_080374E4.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	sl, r0
    str	r1, [sp, #0]
    movs	r5, #0
    movs	r7, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
.L_loop_2:
    movs	r6, #0
    add	r0, r7, #1
    mov	r8, r0
.L_loop:
    movs	r0, #11
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =0x00005610
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r9
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    add	r0, r4, #0
    movs	r1, #6
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    orr	r5, r0
.L_skip_2:
    add	r0, r4, #0
    movs	r1, #3
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #2
    orr	r5, r0
.L_skip_3:
    add	r0, r4, #0
    movs	r1, #4
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #4
    orr	r5, r0
.L_skip_4:
    add	r0, r4, #0
    movs	r1, #5
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #8
    orr	r5, r0
.L_skip:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    mov	r7, r8
    cmp	r7, #1
    ble	.L_loop_2
    cmp	r5, #15
    bne	.L_skip_5
    mov	r0, sl
    ldr	r1, [sp, #0]
    bl	F_080373A8
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
.L_skip_5:
    movs	r0, #0
    b	.L_skip_7
    .ltorg
.L_skip_6:
    movs	r0, #1
.L_skip_7:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    mov	ip, r1
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrh	r0, [r6, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r4, =0x00002B08
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_8
    add	r1, r2, #0
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_8
    add	r0, r6, #0
    mov	r1, ip
    bl	F_08031FD0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #31]
    lsr	r2, r0, #3
    add	r1, #32
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #1
.L_return_2:
    bx	lr
