.file "_F_08033944.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r7, r1, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r5, r0, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    and	r0, r2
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
    ldr	r0, =0x00001881
    cmp	r1, r0
    bgt	.L_skip
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_2
    ldr	r0, =0x00001366
    cmp	r1, r0
    beq	.L_skip_2
    ldr	r0, =0x000015E6
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip:
    ldr	r0, =0x000018CC
    cmp	r1, r0
    bne	.L_skip_4
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    movs	r2, #250
    lsl	r2, r2, #1
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    movs	r2, #200
    lsl	r2, r2, #2
    b	.L_skip_5
.L_skip_3:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    ldr	r2, =0x000005DC
.L_skip_5:
    bl	F_08030280
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    add	r0, r6, #0
    add	r1, r7, #0
    bl	F_08032578
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #32
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r7, =PlayerDuelData
    ldrh	r2, [r5, #0]
    lsl	r4, r2, #23
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mov	r8, r2
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_6
    lsr	r1, r4, #24
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r7
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_6
    ldr	r1, =0x0000562E
    add	r0, r7, r1
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #30
    ldrb	r1, [r5, #0]
    lsl	r3, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r3, #31
    cmp	r0, r1
    beq	.L_skip_7
    movs	r0, #28
    and	r0, r2
    cmp	r0, #4
    bne	.L_skip_7
    lsr	r0, r3, #31
    lsr	r1, r4, #24
    movs	r2, #250
    lsl	r2, r2, #1
    bl	F_08030280
    cmp	r0, #0
    beq	.L_skip_7
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    mov	r1, r8
    mul	r1, r0
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_6
.L_skip_7:
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #1
.L_return_2:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
