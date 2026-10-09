.file "_F_08036978.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    add	r3, r1, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r7, =0x00002B08
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    mov	r9, r0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip
    add	r0, r6, #0
    add	r1, r3, #0
    bl	F_08030304
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =card_number_to_id
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
    lsr	r3, r2, #24
    movs	r1, #127
    and	r1, r3
    lsl	r3, r1, #2
    add	r3, r3, r1
    lsl	r3, r3, #4
    lsr	r4, r2, #24
    movs	r1, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mul	r1, r7
    add	r3, r3, r1
    add	r3, r8
    ldrh	r3, [r3, #36]
    lsl	r1, r3, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    add	r2, r4, #0
    bl	F_0805AEB0
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    add	r2, r1, #0
    mul	r2, r7
    add	r2, r8
    ldrb	r1, [r2, #27]
    lsr	r3, r1, #7
    mov	r1, r9
    ldrb	r2, [r2, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r3
    cmp	r0, r1
    blt	.L_skip
    movs	r0, #1
    b	.L_return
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
    push	{r4, r5, r6, lr}
    add	r2, r0, #0
    ldrb	r0, [r2, #0]
    lsl	r5, r0, #31
    ldr	r6, =PlayerDuelData
    ldr	r1, =0x0000562E
    add	r0, r6, r1
    ldrb	r3, [r0, #0]
    lsl	r0, r3, #30
    lsr	r1, r5, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_2
    movs	r0, #28
    and	r0, r3
    cmp	r0, #4
    bne	.L_skip_2
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip_2
    ldrh	r2, [r2, #0]
    lsl	r4, r2, #23
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    bne	.L_skip_2
    lsr	r0, r5, #31
    add	r1, r0, #0
    mul	r1, r2
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_2
    lsr	r0, r5, #31
    lsr	r1, r4, #24
    movs	r2, #250
    lsl	r2, r2, #1
    bl	F_08030280
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
