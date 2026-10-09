.file "_F_0805F480.S"
.thumb
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r7, =0x00002B08
    mov	r3, r8
    mul	r3, r7
    add	r2, r3, r4
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    add	r5, r4, #0
    mov	r9, r7
    add	r7, r3, #0
    add	r4, r2, #0
.L_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #9
    bne	.L_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
