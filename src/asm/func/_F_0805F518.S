.file "_F_0805F518.S"
.thumb
    movs	r6, #0
    movs	r0, #1
    mov	r3, r8
    sub	r0, r0, r3
    ldr	r2, =TargetSelect
    movs	r1, #11
    mul	r0, r1
    add	r4, r0, r2
.L_loop:
    ldrb	r0, [r4, #0]
    cmp	r0, #255
    beq	.L_skip
    bl	RemoveCardFromEffectRegister
.L_skip:
    add	r4, #1
    add	r6, #1
    cmp	r6, #10
    ble	.L_loop
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    movs	r0, #1
    mov	r5, r8
    sub	r0, r0, r5
    ldr	r1, =0x00002B08
    add	r3, r0, #0
    mul	r3, r1
    add	r2, r3, r4
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip_2
    bl	F_08061382
.L_skip_2:
    add	r7, r4, #0
    add	r5, r3, #0
    add	r4, r2, #0
.L_loop_2:
    add	r0, r6, r5
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	RemoveCardFromEffectRegister
    add	r6, #1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_2
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
