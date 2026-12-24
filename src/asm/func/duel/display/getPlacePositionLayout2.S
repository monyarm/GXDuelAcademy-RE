.file "getPlacePositionLayout2.S"
.thumb
GetPlacePositionLayout2:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    ldr	r2, =field_positions_9
    lsl	r1, r0, #8
    lsr	r4, r1, #24
    lsl	r5, r4, #3
    lsr	r3, r0, #24
    sub	r1, r3, #1
    lsl	r0, r1, #3
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r5, r0
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    add	r6, r2, #4
    add	r0, r0, r6
    ldrh	r2, [r0, #0]
    cmp	r3, #2
    beq	.L_skip
    cmp	r3, #2
    bgt	.L_skip_2
    cmp	r3, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r3, #3
    beq	.L_skip_5
    cmp	r3, #5
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =Duelist
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r0, r1, #1
    orr	r0, r2
    cmp	r0, #10
    bls	.L_skip_7
    movs	r0, #10
.L_skip_7:
    cmp	r0, #5
    bhi	.L_skip_8
    ldr	r0, =DuelFieldState
    add	r0, #42
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #21
    movs	r2, #138
    lsl	r2, r2, #15
    add	r0, r0, r2
    b	.L_skip_9
    .ltorg
.L_skip_8:
    sub	r1, r0, #1
    movs	r0, #128
    bl	__divsi3
    ldr	r1, =DuelFieldState
    add	r1, #42
    ldrb	r1, [r1, #0]
    mul	r0, r1
    add	r0, #69
    lsl	r0, r0, #16
.L_skip_9:
    lsr	r1, r0, #16
    movs	r2, #119
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =FieldView
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    bne	.L_skip_4
    cmp	r4, #8
    bne	.L_skip_10
    movs	r2, #55
    b	.L_skip_4
    .ltorg
.L_skip_10:
    add	r0, r5, r6
    ldrh	r2, [r0, #0]
    b	.L_skip_4
.L_skip_5:
    ldr	r0, =FieldView
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    bne	.L_skip_4
    movs	r2, #15
    cmp	r4, #0
    bne	.L_skip_4
    movs	r2, #47
    b	.L_skip_4
    .ltorg
.L_skip_6:
    ldr	r1, =Duelist
    ldr	r2, =DUELIST_SIZE + Duelist_slots_used
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r0, =DUELIST_SIZE + Duelist_deck_count
    add	r1, r1, r0
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #10
    bls	.L_skip_11
    movs	r0, #10
.L_skip_11:
    cmp	r0, #5
    bhi	.L_skip_12
    ldr	r0, =DuelFieldState
    add	r0, #42
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #5
    b	.L_skip_13
    .ltorg
.L_skip_12:
    sub	r1, r0, #1
    movs	r0, #128
    bl	__divsi3
    ldr	r1, =DuelFieldState
    add	r1, #42
    ldrb	r1, [r1, #0]
    mul	r1, r0
.L_skip_13:
    movs	r0, #184
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r2, #0
.L_skip_4:
    lsl	r0, r2, #16
    orr	r1, r0
    add	r0, r1, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
