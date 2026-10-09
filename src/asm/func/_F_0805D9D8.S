.file "_F_0805D9D8.S"
.thumb
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r9, r2
    mov	r4, r8
    mul	r4, r2
    add	r2, r4, r5
    ldrb	r3, [r2, #31]
    lsr	r1, r3, #3
    add	r3, r2, #0
    add	r3, #32
    movs	r0, #3
    ldrb	r7, [r3, #0]
    and	r0, r7
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    mov	sl, r9
    mov	r9, r4
    add	r7, r2, #0
    add	r4, r3, #0
.L_loop:
    mov	r1, r9
    add	r0, r6, r1
    ldr	r2, =0x00002A24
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
    mov	r3, sl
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
    cmp	r0, #20
    bhi	.L_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrb	r0, [r7, #31]
    lsr	r1, r0, #3
    movs	r0, #3
    ldrb	r2, [r4, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
