.file "_F_0802C920.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r7, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    cmp	r4, #255
    beq	.L_skip
    add	r0, r4, #0
    movs	r1, #33
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #0
    mov	ip, r0
    ldr	r5, =card_stats
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    add	r6, r3, #0
    cmp	r0, #22
    bgt	.L_skip_3
    cmp	r0, #21
    blt	.L_skip_3
    lsr	r0, r2, #15
    add	r0, r0, r5
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #4
    bgt	.L_skip_4
    cmp	r0, #2
    bge	.L_skip_2
.L_skip_4:
    ldr	r3, =card_number_to_id
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r3, [r0, #0]
    ldr	r0, =0x000013EA
    cmp	r3, r0
    beq	.L_skip_5
    cmp	r3, r0
    bgt	.L_skip_6
    ldr	r0, =0x00001102
    cmp	r3, r0
    beq	.L_skip_5
    cmp	r3, r0
    bgt	.L_skip_7
    ldr	r0, =0x00000FEE
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r0, =0x00001238
    b	.L_skip_8
    .ltorg
.L_skip_6:
    ldr	r0, =0x0000149B
    cmp	r3, r0
    beq	.L_skip_5
    cmp	r3, r0
    bgt	.L_skip_9
    sub	r0, #155
.L_skip_8:
    cmp	r3, r0
    beq	.L_skip_5
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =0x00001809
    cmp	r3, r0
    bne	.L_skip_3
.L_skip_5:
    movs	r0, #1
    mov	ip, r0
.L_skip_3:
    mov	r0, ip
    cmp	r0, #0
    bne	.L_skip_2
.L_skip:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_0802B564
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    cmp	r2, #255
    beq	.L_skip_10
    ldr	r4, =PlayerDuelData
    movs	r6, #127
    add	r0, r2, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r2, #0
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r2, r1, r4
    ldr	r0, [r2, #48]
    lsl	r1, r0, #12
    lsr	r0, r1, #24
    and	r3, r0
    lsl	r3, r3, #16
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    bne	.L_skip_10
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    add	r0, r2, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #11
    bne	.L_skip_10
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
