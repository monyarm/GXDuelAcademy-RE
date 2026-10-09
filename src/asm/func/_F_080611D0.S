.file "_F_080611D0.S"
.thumb
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r7, =0x00002B08
    mov	r0, r8
    mul	r0, r7
    add	r0, r0, r3
    ldrb	r5, [r0, #27]
    lsr	r2, r5, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    blt	.L_skip
    b	F_08061382
.L_skip:
    movs	r0, #128
    mov	r9, r0
    mov	r5, sl
    movs	r1, #127
    and	r5, r1
.L_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r2, =0x00002824
    add	r1, r3, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    mov	r0, r8
    add	r1, r4, #0
    str	r3, [sp, #152]
    bl	F_0806DCC0
    ldr	r3, [sp, #152]
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    mov	r0, sl
    mov	r2, r9
    and	r0, r2
    lsr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #28
    mov	ip, r1
    add	r0, r4, #0
    movs	r1, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    asr	r0, r0, #7
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	ip, r0
    bne	.L_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldr	r3, =PlayerDuelData
    ldr	r7, =0x00002B08
    mov	r0, r8
    mul	r0, r7
    add	r0, r0, r3
    ldrb	r4, [r0, #27]
    lsr	r2, r4, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    blt	.L_loop
    b	F_08061382
    .ltorg
