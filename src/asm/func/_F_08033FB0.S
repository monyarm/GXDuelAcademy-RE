.file "_F_08033FB0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    movs	r0, #0
    mov	r8, r0
    mov	r9, r0
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip
    movs	r4, #0
    ldr	r2, =PlayerDuelData
    mov	ip, r2
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =0x00002B08
    add	r1, r0, #0
    mul	r1, r5
    add	r1, ip
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r8, r0
    bge	.L_skip_2
    ldr	r7, =0x00002824
    add	r7, ip
.L_loop:
    lsl	r3, r3, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r1, r7
    ldrh	r2, [r6, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    ldrb	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip_3
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r1, r7
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r4, r1
    add	r1, r1, r7
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r2, r2, r0
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r2, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_4
    add	r0, r2, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #1
    add	r9, r0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r1, #1
    add	r8, r1
.L_skip_3:
    add	r4, #1
    ldr	r2, =PlayerDuelData
    mov	ip, r2
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =0x00002B08
    add	r1, r0, #0
    mul	r1, r5
    add	r1, ip
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip
    mov	r2, r8
    cmp	r2, #1
    ble	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r4, r0, #0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_08011A88
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =0x000013F5
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bgt	.L_skip_6
.L_skip_5:
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_6:
    movs	r0, #1
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
