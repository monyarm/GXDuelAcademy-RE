.file "isUnionMonster.S"
.thumb
IsUnionMonster:
    lsl	r0, r0, #16
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_5591
    cmp	r1, r0
    bgt	.L_skip
    sub	r0, #2
    cmp	r1, r0
    bge	.L_skip_2
    sub	r0, #6
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_2
    sub	r0, #30
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #3
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_ZOMBIE_TIGER
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0x00001825
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_5
    movs	r0, #177
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, #115
.L_skip_4:
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_DOITSU
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_6
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_6:
    movs	r0, #0
.L_return:
    bx	lr
