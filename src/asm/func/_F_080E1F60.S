.file "_F_080E1F60.S"
.thumb
F_080E1F60:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    movs	r6, #0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_return
    ldr	r7, =str_item_9
.L_loop_2:
    cmp	r0, #37
    bne	.L_skip
    ldrb	r0, [r4, #1]
    cmp	r0, #99
    bne	.L_skip
    add	r4, #2
    movs	r1, #3
.L_loop:
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
    ldrb	r2, [r4, #0]
    add	r6, r2, r0
    add	r4, #1
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    movs	r0, #0
    strb	r0, [r5, #0]
    add	r0, r5, #0
    add	r1, r7, #0
    bl	F_080E1E20
    lsl	r0, r6, #16
    lsr	r0, r0, #16
    bl	F_080DD72C
    ldr	r1, =card_name_offsets - 0x4
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
    add	r1, r1, r0
    add	r0, r5, #0
    bl	F_080E1E20
    add	r0, r5, #0
    add	r1, r7, #0
    bl	F_080E1E20
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_080E1E20
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r0, [r4, #0]
    strb	r0, [r5, #0]
    add	r4, #1
    add	r5, #1
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop_2
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
