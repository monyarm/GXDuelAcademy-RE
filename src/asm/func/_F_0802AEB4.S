.file "_F_0802AEB4.S"
.thumb
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r6, #127
    add	r2, r1, #0
    and	r2, r6
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    movs	r4, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r2, =0x00002B08
    mul	r1, r2
    add	r3, r3, r1
    add	r3, r3, r5
    ldr	r1, [r3, #48]
    lsl	r2, r1, #12
    lsr	r1, r2, #24
    and	r4, r1
    lsl	r4, r4, #16
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r4, r4, #23
    lsr	r0, r0, #31
    cmp	r4, r0
    beq	.L_skip
    lsr	r0, r2, #24
    add	r1, r6, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_2
    cmp	r1, #10
    bne	.L_skip
.L_skip_2:
    add	r0, r3, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #22
    bne	.L_skip
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, lr}
    lsl	r1, r1, #16
    lsl	r0, r1, #8
    lsr	r6, r0, #24
    lsr	r5, r1, #24
    add	r0, r6, #0
    add	r1, r5, #0
    bl	F_0800E874
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bhi	.L_skip_3
    cmp	r4, #0
    beq	.L_skip_3
    add	r0, r6, #0
    add	r1, r5, #0
    bl	F_0800E888
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001302
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #108
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_3
    .ltorg
.L_skip_5:
    ldr	r0, =0x000014DA
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #4
    cmp	r1, r0
    bne	.L_skip_3
.L_skip_4:
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, r7, lr}
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    cmp	r2, #255
    beq	.L_skip_6
    ldrh	r0, [r0, #0]
    lsl	r4, r0, #23
    lsr	r0, r4, #24
    cmp	r2, r0
    beq	.L_skip_6
    ldr	r6, =PlayerDuelData
    movs	r5, #127
    add	r0, r2, #0
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    mov	ip, r0
    add	r0, r2, #0
    mov	r2, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =0x00002B08
    mul	r0, r7
    add	r2, r1, r0
    add	r3, r2, r6
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    add	r0, r3, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_6
    add	r3, r6, #0
    add	r3, #44
    add	r3, r2, r3
    lsr	r1, r4, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r0, r6, #0
    add	r0, #40
    add	r1, r1, r0
    ldr	r2, [r3, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bhi	.L_skip_6
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_6:
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
