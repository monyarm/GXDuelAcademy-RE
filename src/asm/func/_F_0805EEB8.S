.file "_F_0805EEB8.S"
.thumb
    movs	r6, #0
.L_loop_2:
    movs	r5, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =0x00002B08
    add	r2, r6, #0
    mul	r2, r4
    add	r3, r2, r1
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r7, r6, #1
    cmp	r5, r0
    bge	.L_skip
    add	r6, r1, #0
    mov	sl, r4
    mov	r9, r2
    add	r4, r3, #0
.L_loop:
    mov	r1, r9
    add	r0, r5, r1
    ldr	r2, =0x00002924
    add	r1, r6, r2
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
    add	r1, r1, r6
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
    add	r5, #1
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    add	r6, r7, #0
    cmp	r6, #1
    ble	.L_loop_2
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
