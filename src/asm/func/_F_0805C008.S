.file "_F_0805C008.S"
.thumb
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =0x00002B08
    mov	r0, r8
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    mov	sl, r3
    mov	r9, r4
    add	r7, r2, #0
.L_loop:
    mov	r1, r9
    mov	r0, r8
    mul	r0, r1
    add	r0, r6, r0
    ldr	r1, =0x00002824
    add	r1, sl
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r4, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #10
    bne	.L_skip_2
    add	r0, r4, #0
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001526
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #9
    cmp	r1, r0
    blt	.L_skip_4
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r0, =0x00001694
    cmp	r1, r0
    beq	.L_skip_2
.L_skip_4:
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrb	r3, [r7, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r4, [r7, #28]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .ltorg
