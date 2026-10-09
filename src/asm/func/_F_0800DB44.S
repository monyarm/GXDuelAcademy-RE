.file "_F_0800DB44.S"
.thumb
    lsl	r0, r0, #16
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x0000138E
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #190
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip
    sub	r0, #158
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =0x0000112F
    cmp	r1, r0
    beq	.L_skip
    add	r0, #6
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =0x00001238
    cmp	r1, r0
    beq	.L_skip
    add	r0, #31
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000132A
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip
    sub	r0, #55
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_7
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x00001330
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldr	r0, =0x00001752
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, =0x00001492
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #164
    cmp	r1, r0
    beq	.L_skip
    add	r0, #27
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =0x000015A6
    cmp	r1, r0
    beq	.L_skip
    add	r0, #58
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =0x00001882
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #163
    cmp	r1, r0
    beq	.L_skip
    add	r0, #74
    b	.L_skip_5
    .ltorg
.L_skip_10:
    ldr	r0, =0x00001906
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_11
    sub	r0, #19
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =0x0000192D
    cmp	r1, r0
    bne	.L_skip_7
.L_skip:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #0
.L_return:
    bx	lr
