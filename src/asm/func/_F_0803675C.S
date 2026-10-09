.file "_F_0803675C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    bl	F_08030304
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r4, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mov	r8, r1
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    bge	.L_skip_2
    mov	r7, r9
    mov	r6, r8
.L_loop_2:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r4, r0
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip_3
    add	r0, r2, #0
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loop
.L_skip_3:
    add	r4, #1
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    sub	r1, #24
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_skip_4
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return_2:
    bx	lr
    push	{r4, r5, r6, r7, lr}
    movs	r5, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =0x00005610
    add	r7, r6, r0
.L_loop_4:
    movs	r4, #0
    movs	r0, #11
    mul	r0, r5
    add	r3, r0, r7
.L_loop_3:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_5
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    add	r0, #51
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_5
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_5
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_5:
    add	r3, #1
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_3
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_4
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    add	r4, r1, #0
    bl	F_08011228
    ldr	r1, =0x0000175E
    cmp	r0, r1
    bne	.L_skip_6
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08030304
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_6
    .ltorg
.L_loop_5:
    movs	r0, #1
    b	.L_return_4
.L_skip_7:
    movs	r4, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mov	r8, r1
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    bge	.L_skip_6
    mov	r7, r9
    mov	r6, r8
.L_loop_6:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r6
    add	r0, r4, r0
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r0, r7
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip_8
    add	r0, r2, #0
    movs	r1, #1
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loop_5
.L_skip_8:
    add	r4, #1
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop_6
.L_skip_6:
    movs	r0, #0
.L_return_4:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
