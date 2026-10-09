.file "_F_080DD1CC.S"
.thumb
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r2, r0, #0
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #1
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =card_number_to_id
    lsl	r1, r2, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =0x000015FA
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    ldr	r0, =0x000014DA
    cmp	r1, r0
    bne	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, =0x000012B1
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_4
.L_skip_9:
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #45
    cmp	r1, r0
    bne	.L_skip_11
    b	.L_skip_4
.L_skip_11:
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #3
    b	.L_skip_13
    .ltorg
.L_skip_12:
    ldr	r0, =0x00001294
    b	.L_skip_13
    .ltorg
.L_skip_10:
    ldr	r0, =0x000014B6
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_14
    ldr	r0, =0x0000138B
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r0, =0x000014C7
    b	.L_skip_13
    .ltorg
.L_skip_8:
    ldr	r0, =0x0000157E
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_4
    sub	r0, #117
    b	.L_skip_16
    .ltorg
.L_skip_15:
    ldr	r0, =0x000015B1
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #25
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =0x000015B4
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #44
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =0x0000183D
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_4
    ldr	r0, =0x00001642
    cmp	r1, r0
    bgt	.L_skip_19
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_4
    sub	r0, #69
    b	.L_skip_13
    .ltorg
.L_skip_19:
    ldr	r0, =0x00001695
    cmp	r1, r0
    blt	.L_skip_2
    add	r0, #1
    cmp	r1, r0
    ble	.L_skip_4
    ldr	r0, =0x000017EE
.L_skip_13:
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_2
    .ltorg
.L_skip_18:
    ldr	r0, =0x000018C9
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #3
    cmp	r1, r0
    bge	.L_skip_4
    sub	r0, #77
.L_skip_16:
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =0x000018FB
    cmp	r1, r0
    blt	.L_skip_2
    add	r0, #2
    cmp	r1, r0
    ble	.L_skip_4
    add	r0, #70
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_4:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    bx	lr
