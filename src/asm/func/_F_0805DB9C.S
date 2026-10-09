.file "_F_0805DB9C.S"
.thumb
    movs	r6, #0
    ldr	r1, .L_pool
    ldr	r3, .L_pool_2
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
    mov	r9, r3
    str	r2, [sp, #140]
.L_loop:
    mov	r3, r9
    mov	r0, r8
    mul	r0, r3
    add	r0, r6, r0
    ldr	r4, .L_pool
    ldr	r5, .L_pool_3
    add	r1, r4, r5
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r7, r5, #0
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, .L_pool_4
    lsr	r0, r0, #15
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #17
    bne	.L_skip_2
    mov	r0, r8
    add	r1, r5, #0
    bl	F_0805AC58
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    mov	r3, sl
    cmp	r3, #6
    bne	.L_skip_3
    ldr	r0, [r4, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, #5
    bls	.L_skip_2
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
    b	.L_skip_2
.L_pool:
    .word PlayerDuelData
.L_pool_2:
    .word 0x00002B08
.L_pool_3:
    .word 0x00002924
.L_pool_4:
    .word card_stats
.L_skip_3:
    ldr	r0, [r4, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, sl
    bne	.L_skip_2
    add	r0, r7, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldr	r4, [sp, #140]
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
