.file "_F_08033BE0.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    movs	r4, #0
    movs	r5, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mov	sl, r1
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip
    mov	r6, sl
    ldr	r0, =0x00002924
    add	r0, r9
    mov	r8, r0
    ldr	r1, =0x0000129B
    mov	ip, r1
.L_loop:
    lsl	r3, r3, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r5, r1
    add	r1, r8
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #31
    add	r1, r3, #0
    mul	r1, r6
    add	r1, r5, r1
    add	r1, r8
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r6
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    cmp	r1, ip
    beq	.L_skip_2
    cmp	r1, ip
    bgt	.L_skip_3
    ldr	r0, =0x00001288
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    ldr	r0, =0x000012B8
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r0, #1
    b	.L_skip_7
.L_skip_2:
    movs	r0, #2
    b	.L_skip_7
.L_skip_6:
    movs	r0, #4
.L_skip_7:
    orr	r4, r0
.L_skip_5:
    add	r5, #1
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    cmp	r4, #7
    bne	.L_skip_8
    movs	r0, #1
    b	.L_return
.L_skip_8:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #1
    ble	.L_skip_9
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08033BE0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
.L_skip_9:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #10
    cmp	r0, r1
    bne	.L_skip_10
    ldr	r4, =PlayerDuelData
    ldrh	r6, [r5, #6]
    add	r2, r6, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	r3, r0
    beq	.L_skip_10
    lsr	r0, r6, #8
    cmp	r0, #255
    bne	.L_skip_10
    movs	r0, #1
    b	.L_return_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #0
.L_return_3:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
