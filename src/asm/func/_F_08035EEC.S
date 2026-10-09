.file "_F_08035EEC.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #12
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08031FD0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000562E
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_2
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    movs	r1, #19
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #23
    lsr	r0, r0, #24
    movs	r1, #12
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
    push	{r4, r5, r6, r7, lr}
    movs	r3, #0
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r6, r0, #31
    ldr	r0, =card_number_to_id
    mov	ip, r0
    ldr	r0, =0x00005610
    add	r7, r5, r0
.L_loop:
    lsr	r1, r6, #31
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_3
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldrh	r2, [r0, #0]
    ldr	r0, =0x000016B3
    cmp	r2, r0
    beq	.L_skip_4
    cmp	r2, r0
    bgt	.L_skip_5
    sub	r0, #50
    cmp	r2, r0
    beq	.L_skip_6
    b	.L_skip_3
    .ltorg
.L_skip_5:
    ldr	r0, =0x000016B4
    cmp	r2, r0
    beq	.L_skip_7
    b	.L_skip_3
    .ltorg
.L_skip_6:
    movs	r0, #1
    orr	r3, r0
    b	.L_skip_3
.L_skip_4:
    movs	r0, #2
    b	.L_skip_8
.L_skip_7:
    movs	r0, #4
.L_skip_8:
    orr	r3, r0
    lsl	r0, r3, #16
    lsr	r3, r0, #16
.L_skip_3:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    cmp	r3, #7
    beq	.L_skip_9
    movs	r0, #0
    b	.L_return_3
.L_skip_9:
    movs	r0, #1
.L_return_3:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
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
    cmp	r0, #6
    bls	.L_skip_10
    movs	r0, #1
    b	.L_return_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #0
.L_return_4:
    bx	lr
