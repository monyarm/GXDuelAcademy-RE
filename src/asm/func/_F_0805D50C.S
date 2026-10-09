.file "_F_0805D50C.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00002B08
    mov	r2, r8
    mul	r2, r0
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    mov	r9, r1
    add	r7, r2, #0
    add	r5, r3, #0
.L_loop:
    add	r0, r6, r7
    ldr	r1, =0x00002924
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r4, #0
    movs	r1, #4
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
