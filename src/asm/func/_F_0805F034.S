.file "_F_0805F034.S"
.thumb
    movs	r4, #0
    str	r4, [sp, #132]
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r5, =0x00002B08
    mov	r0, r8
    mul	r0, r5
    add	r2, r0, r4
    ldrb	r7, [r2, #31]
    lsr	r1, r7, #3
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
    add	r7, r4, #0
    mov	sl, r2
    mov	r9, r3
.L_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002A24
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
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
    mov	r0, r8
    add	r1, r4, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    mov	r3, sl
    ldrb	r3, [r3, #31]
    lsr	r1, r3, #3
    movs	r0, #3
    mov	r4, r9
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
