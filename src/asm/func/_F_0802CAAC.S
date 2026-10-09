.file "_F_0802CAAC.S"
.thumb
    push	{r4, r5, lr}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =PlayerDuelData
    movs	r2, #127
    and	r2, r1
    lsl	r4, r2, #2
    add	r4, r4, r2
    lsl	r4, r4, #4
    movs	r3, #128
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r2, =0x00002B08
    mul	r1, r2
    add	r4, r4, r1
    add	r2, r4, r5
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    and	r3, r1
    lsl	r3, r3, #16
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r3, r3, #23
    lsr	r0, r0, #31
    cmp	r3, r0
    bne	.L_skip
    add	r0, r5, #0
    add	r0, #40
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    movs	r0, #250
    lsl	r0, r0, #3
    cmp	r1, r0
    bhi	.L_skip
    add	r0, r2, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #2
    bne	.L_skip
    add	r0, r2, #0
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
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    push	{r4, r5, lr}
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    add	r1, r5, #0
    bl	F_0802B2E4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00000FBE
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =0x000018C5
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_3:
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
