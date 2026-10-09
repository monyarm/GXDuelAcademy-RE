.file "_F_0805FA04.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =0x00002B08
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    add	r5, r1, #0
    mov	sl, r4
    mov	r9, r2
    add	r7, r3, #0
.L_loop:
    mov	r1, r9
    add	r0, r6, r1
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    bl	F_080DCED4
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .ltorg
