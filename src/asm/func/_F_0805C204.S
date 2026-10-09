.file "_F_0805C204.S"
.thumb
    movs	r6, #0
.L_loop_2:
    movs	r5, #0
    ldr	r2, =0x00002B08
    add	r1, r6, #0
    mul	r1, r2
    ldr	r4, =PlayerDuelData
    add	r0, r1, r4
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r7, r6, #1
    cmp	r5, r0
    bge	.L_skip
    mov	sl, r4
    mov	r9, r2
    add	r1, r1, r4
    str	r1, [sp, #136]
.L_loop:
    mov	r0, r9
    mul	r0, r6
    add	r0, r5, r0
    ldr	r1, =0x00002924
    add	r1, sl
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
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, sl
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
    add	r5, #1
    ldr	r3, [sp, #136]
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    add	r6, r7, #0
    cmp	r6, #1
    ble	.L_loop_2
    bl	F_08061382
    .ltorg
