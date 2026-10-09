.file "_F_0805F8C0.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    ldr	r4, =card_stats
    mov	r9, r2
.L_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_2
    lsr	r0, r2, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #4
    bne	.L_skip_2
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    mov	r3, r9
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
