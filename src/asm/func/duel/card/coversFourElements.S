.file "coversFourElements.S"
.thumb
CoversFourElements:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    add	r7, r1, #0
    cmp	r7, #3
    bgt	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r4, #0
    cmp	r7, #0
    ble	.L_skip_3
    ldr	r0, =card_number_to_id
    mov	sl, r0
    ldr	r1, =Duelist
    mov	r9, r1
    mov	r5, r8
    add	r6, r7, #0
.L_loop:
    ldrb	r1, [r5, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldr	r1, =CARD_ELEMENTAL_MISTRESS_DORIADO
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_4
    ldrb	r0, [r5, #0]
    movs	r1, #6
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #1
    orr	r4, r0
.L_skip_5:
    ldrb	r0, [r5, #0]
    movs	r1, #3
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #2
    orr	r4, r0
.L_skip_6:
    ldrb	r0, [r5, #0]
    movs	r1, #4
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #4
    orr	r4, r0
.L_skip_7:
    ldrb	r0, [r5, #0]
    movs	r1, #5
    bl	CardHasAttribute
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #8
    orr	r4, r0
.L_skip_4:
    add	r5, #1
    sub	r6, #1
    cmp	r6, #0
    bne	.L_loop
.L_skip_3:
    cmp	r4, #15
    bne	.L_skip_8
.L_loop_2:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r6, #0
    cmp	r6, r7
    bge	.L_skip_2
    ldr	r0, =card_number_to_id
    mov	ip, r0
    ldr	r5, =Duelist
.L_loop_3:
    movs	r3, #0
    mov	r1, r8
    add	r0, r1, r6
    ldrb	r1, [r0, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldr	r1, =CARD_ELEMENTAL_MISTRESS_DORIADO
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_9
    movs	r0, #1
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_10
    movs	r3, #1
    orr	r4, r3
.L_skip_10:
    movs	r1, #2
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    cmp	r3, #0
    bne	.L_skip_11
    movs	r3, #1
    orr	r4, r1
.L_skip_11:
    movs	r1, #4
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    cmp	r3, #0
    bne	.L_skip_12
    movs	r3, #1
    orr	r4, r1
.L_skip_12:
    movs	r1, #8
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_13
    cmp	r3, #0
    bne	.L_skip_13
    orr	r4, r1
.L_skip_13:
    cmp	r4, #15
    beq	.L_loop_2
.L_skip_9:
    add	r6, #1
    cmp	r6, r7
    blt	.L_loop_3
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
