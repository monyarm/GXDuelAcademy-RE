.file "_F_08061382.S"
.thumb
    bl	F_0800B858
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    .hword 0xE07D   @ b.n	0x806148a
    .hword 0x0000
    add	r3, r3, r4
    .hword 0x0000
.L_skip:
    ldr	r1, .L_pool
    mov	r0, r8
    movs	r2, #255
    bl	F_08010CAC
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #0
    cmp	r0, #0
    bne	.L_skip_2
    cmp	r1, #0
    bne	.L_skip_3
.L_skip_2:
    ldr	r3, [sp, #128]
    cmp	r3, #0
    bne	.L_skip_3
    movs	r6, #0
    ldr	r5, .L_pool_2
    b	.L_skip_4
.L_pool:
    .word 0x000012BE
.L_pool_2:
    .word PlayerDuelData
.L_loop:
    add	r0, r6, #0
    bl	F_0800B86C
    add	r4, r0, #0
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    asr	r0, r0, #7
    ldr	r2, .L_pool_3
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	F_080DCDC0
    cmp	r0, #2
    bgt	.L_skip_5
    cmp	r0, #1
    blt	.L_skip_5
    add	r0, r4, #0
    bl	F_0800B7FC
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool_3:
    .word 0x00002B08
.L_skip_5:
    add	r6, #1
.L_skip_4:
    bl	F_0800B858
    cmp	r6, r0
    blt	.L_loop
.L_skip_3:
    ldr	r4, [sp, #132]
    cmp	r4, #0
    .hword 0xD03A   @ beq.n	0x8061486
    movs	r6, #0
    ldr	r5, .L_pool_4
    ldr	r4, .L_pool_5
    b	.L_skip_6
.L_pool_4:
    .word card_number_to_id
.L_pool_5:
    .word PlayerDuelData
.L_loop_2:
    add	r0, r6, #0
    bl	F_0800B86C
    add	r3, r0, #0
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, .L_pool_6
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    ldr	r0, .L_pool_7
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #3
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_9
.L_pool_6:
    .word 0x00002B08
.L_pool_7:
    .word 0x000015B4
.L_skip_8:
    ldr	r0, .L_pool_8
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_9
.L_skip_7:
    add	r0, r3, #0
    bl	F_0800B7FC
    b	.L_skip_6
.L_pool_8:
    .word 0x000015FA
.L_skip_9:
    add	r6, #1
.L_skip_6:
    bl	F_0800B858
    cmp	r6, r0
    blt	.L_loop_2
