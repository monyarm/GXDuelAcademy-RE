.file "_F_0805DE10.S"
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
    mov	r3, sl
    add	r4, r1, r3
    add	r0, r4, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #20
    bhi	.L_skip_2
    add	r0, r5, #0
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    add	r0, #49
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #4
    bhi	.L_skip_2
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #17
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrb	r4, [r7, #27]
    lsr	r1, r4, #7
    movs	r0, #63
    ldrb	r5, [r7, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .ltorg
