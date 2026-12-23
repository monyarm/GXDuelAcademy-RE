.file "_F_080761E4.S"
.thumb
F_080761E4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r1, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    movs	r7, #0
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r6, #3]
    and	r0, r1
    movs	r1, #24
    orr	r0, r1
    strb	r0, [r6, #3]
    movs	r3, #0
    ldr	r0, =Duelist
    mov	r9, r0
    movs	r1, #208
    lsl	r1, r1, #4
    mov	r8, r1
.L_loop:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r0, r9
    add	r0, r3, r0
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    movs	r5, #127
    and	r5, r4
    add	r0, r5, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    mov	r0, sl
    lsl	r2, r0, #24
    add	r0, r4, #0
    movs	r1, #2
    lsr	r2, r2, #24
    str	r3, [sp, #0]
    bl	CanTributeCard
    lsl	r0, r0, #16
    ldr	r3, [sp, #0]
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4378
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_ORD_4379
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r0, #1
    orr	r7, r0
    mov	r0, r8
    orr	r4, r0
    strh	r4, [r6, #4]
    b	.L_skip_5
.L_skip_2:
    movs	r0, #2
    orr	r7, r0
    mov	r1, r8
    orr	r4, r1
    strh	r4, [r6, #6]
    b	.L_skip_5
.L_skip_6:
    movs	r0, #4
    orr	r7, r0
    mov	r0, r8
    orr	r4, r0
    strh	r4, [r6, #8]
.L_skip_5:
    cmp	r7, #7
    bne	.L_skip
    movs	r0, #1
    b	.L_skip_7
.L_skip:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    movs	r0, #0
.L_skip_7:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
