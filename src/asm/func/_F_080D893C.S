.file "_F_080D893C.S"
.thumb
F_080D893C:
    push	{r4, r5, r6, r7, lr}
    bl	F_080D8898
    bl	F_080D9F60
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r1, =ShopState
    add	r6, r1, #0
    add	r6, #119
    ldrb	r5, [r6, #0]
    movs	r0, #8
    and	r0, r5
    add	r2, r1, #0
    cmp	r0, #0
    beq	.L_skip_3
    add	r7, r2, #0
    add	r7, #112
    ldrb	r0, [r7, #0]
    lsl	r3, r0, #25
    lsr	r0, r3, #26
    lsl	r0, r0, #1
    add	r4, r2, #6
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_4
    lsr	r1, r3, #26
    lsl	r1, r1, #1
    add	r1, r1, r4
    lsr	r0, r3, #26
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    sub	r0, #1
    strh	r0, [r1, #0]
    ldrh	r0, [r2, #4]
    sub	r0, #1
    strh	r0, [r2, #4]
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    ldrb	r7, [r7, #0]
    lsl	r0, r7, #25
    lsr	r0, r0, #26
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldr	r1, [r2, #0]
    ldrh	r0, [r0, #6]
    sub	r1, r1, r0
.L_loop:
    str	r1, [r2, #0]
.L_loop_2:
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_2
    .ltorg
.L_skip_4:
    movs	r0, #9
    neg	r0, r0
    and	r0, r5
    strb	r0, [r6, #0]
.L_skip_3:
    add	r1, r2, #0
    add	r1, #119
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r1, #112
    add	r1, r1, r2
    mov	ip, r1
    ldrb	r5, [r1, #0]
    lsl	r3, r5, #25
    lsr	r0, r3, #26
    lsl	r0, r0, #1
    add	r4, r2, #6
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    add	r1, #1
    ldr	r5, =BaseMemoryAddr
    lsr	r0, r3, #26
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r6, =0x00004C08
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    cmp	r1, r0
    bgt	.L_skip_6
    ldrh	r0, [r2, #4]
    add	r0, #1
    cmp	r0, #99
    bgt	.L_skip_6
    ldr	r6, =shop_pack_dorothy_s_gift_dir + 0x28
    lsr	r0, r3, #26
    lsl	r0, r0, #4
    add	r0, r0, r6
    ldr	r1, [r2, #0]
    ldrh	r0, [r0, #6]
    add	r1, r0, r1
    ldr	r7, =DuelPoints - BaseMemoryAddr
    add	r0, r5, r7
    ldr	r0, [r0, #0]
    cmp	r1, r0
    bhi	.L_skip_6
    lsr	r1, r3, #26
    lsl	r1, r1, #1
    add	r1, r1, r4
    lsr	r0, r3, #26
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    ldrh	r0, [r2, #4]
    add	r0, #1
    strh	r0, [r2, #4]
    mov	r1, ip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #26
    lsl	r0, r0, #4
    add	r0, r0, r6
    ldr	r1, [r2, #0]
    ldrh	r0, [r0, #6]
    add	r1, r0, r1
    b	.L_loop
    .ltorg
.L_skip_6:
    add	r1, r2, #0
    add	r1, #119
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
.L_skip_5:
    ldr	r1, =SysState
    movs	r5, #164
    lsl	r5, r5, #1
    add	r1, r1, r5
    movs	r0, #128
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    add	r1, r2, #0
    add	r1, #112
    movs	r0, #126
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r1, r2, #6
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_8
    add	r1, #113
    movs	r0, #8
    ldrb	r6, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_7:
    ldr	r1, =SysState
    movs	r7, #164
    lsl	r7, r7, #1
    add	r1, r1, r7
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r3, =ShopState
    add	r0, r3, #0
    add	r0, #112
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #25
    lsr	r0, r2, #26
    lsl	r0, r0, #1
    add	r1, r3, #6
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r1, #1
    ldr	r4, =BaseMemoryAddr
    lsr	r0, r2, #26
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r5, =0x00004C08
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    cmp	r1, r0
    bgt	.L_skip_10
    ldrh	r0, [r3, #4]
    add	r0, #1
    cmp	r0, #99
    bgt	.L_skip_10
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    lsr	r0, r2, #26
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldr	r1, [r3, #0]
    ldrh	r0, [r0, #6]
    add	r1, r0, r1
    ldr	r6, =DuelPoints - BaseMemoryAddr
    add	r0, r4, r6
    ldr	r0, [r0, #0]
    cmp	r1, r0
    bhi	.L_skip_10
    add	r1, r3, #0
    add	r1, #119
    movs	r0, #4
    ldrb	r7, [r1, #0]
    orr	r0, r7
    strb	r0, [r1, #0]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_9:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r5, =ShopState
    add	r4, r5, #0
    add	r4, #112
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #26
    movs	r1, #1
    bl	F_080D84D0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #25
    lsr	r0, r0, #26
    cmp	r2, r0
    beq	.L_skip_11
    movs	r1, #63
    and	r1, r2
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFE07F
    ldrh	r6, [r4, #0]
    and	r0, r6
    orr	r0, r1
    strh	r0, [r4, #0]
    lsl	r0, r0, #19
    lsr	r0, r0, #26
    movs	r1, #1
    bl	F_080D84D0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r5, #0
    add	r1, #114
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #29
    lsr	r1, r1, #30
    add	r1, #2
    movs	r2, #3
    and	r1, r2
    bl	RenderCardPackLayoutType2
    movs	r0, #4
    bl	F_080D785C
    add	r2, r5, #0
    add	r2, #115
    movs	r0, #7
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #2
    orr	r0, r1
    movs	r1, #7
    and	r0, r1
    strb	r0, [r2, #0]
    add	r1, r5, #0
    add	r1, #116
    movs	r0, #32
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r1, [pc, #140]
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r5, =ShopState
    add	r4, r5, #0
    add	r4, #112
    ldrb	r6, [r4, #0]
    lsl	r0, r6, #25
    lsr	r0, r0, #26
    movs	r1, #0
    bl	F_080D84D0
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldrb	r7, [r4, #0]
    lsl	r0, r7, #25
    lsr	r0, r0, #26
    cmp	r2, r0
    beq	.L_skip_13
    movs	r1, #63
    and	r1, r2
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFE07F
    ldrh	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    lsl	r0, r0, #19
    lsr	r0, r0, #26
    movs	r1, #0
    bl	F_080D84D0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r5, #0
    add	r1, #114
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #29
    lsr	r1, r1, #30
    add	r1, #2
    movs	r2, #3
    and	r1, r2
    bl	RenderCardPackLayoutType2
    movs	r0, #4
    bl	F_080D785C
    add	r2, r5, #0
    add	r2, #115
    movs	r0, #7
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #4
    orr	r0, r1
    movs	r1, #7
    and	r0, r1
    strb	r0, [r2, #0]
    add	r1, r5, #0
    add	r1, #116
    movs	r0, #32
    neg	r0, r0
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
    b	.L_loop_2
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_13:
    ldr	r1, [pc, #92]
    movs	r6, #164
    lsl	r6, r6, #1
    add	r1, r1, r6
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r4, =ShopState
    add	r5, r4, #0
    add	r5, #112
    ldrb	r7, [r5, #0]
    lsl	r2, r7, #25
    lsr	r0, r2, #26
    lsl	r0, r0, #1
    add	r3, r4, #6
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_16
    lsr	r1, r2, #26
    lsl	r1, r1, #1
    add	r1, r1, r3
    lsr	r0, r2, #26
    lsl	r0, r0, #1
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    sub	r0, #1
    strh	r0, [r1, #0]
    ldrh	r0, [r4, #4]
    sub	r0, #1
    strh	r0, [r4, #4]
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #25
    lsr	r0, r0, #26
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldr	r1, [r4, #0]
    ldrh	r0, [r0, #6]
    sub	r1, r1, r0
    str	r1, [r4, #0]
    movs	r0, #0
    bl	F_080E6D88
    b	.L_skip_15
    .hword 0x0000
    lsl	r0, r0, #1
.L_skip_12:
    lsl	r0, r0, #12
    .ltorg
.L_skip_16:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_15:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r3, =ShopState
    movs	r1, #112
    add	r1, r1, r3
    mov	ip, r1
    ldrb	r5, [r1, #0]
    lsl	r2, r5, #25
    lsr	r0, r2, #26
    lsl	r0, r0, #1
    add	r4, r3, #6
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    add	r1, #1
    ldr	r5, =BaseMemoryAddr
    lsr	r0, r2, #26
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r6, =0x00004C08
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    cmp	r1, r0
    bgt	.L_skip_18
    ldrh	r0, [r3, #4]
    add	r0, #1
    cmp	r0, #99
    bgt	.L_skip_18
    ldr	r6, =shop_pack_dorothy_s_gift_dir + 0x28
    lsr	r0, r2, #26
    lsl	r0, r0, #4
    add	r0, r0, r6
    ldr	r1, [r3, #0]
    ldrh	r0, [r0, #6]
    add	r1, r0, r1
    ldr	r7, =DuelPoints - BaseMemoryAddr
    add	r0, r5, r7
    ldr	r0, [r0, #0]
    cmp	r1, r0
    bhi	.L_skip_18
    lsr	r1, r2, #26
    lsl	r1, r1, #1
    add	r1, r1, r4
    lsr	r0, r2, #26
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    ldrh	r0, [r3, #4]
    add	r0, #1
    strh	r0, [r3, #4]
    mov	r1, ip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #26
    lsl	r0, r0, #4
    add	r0, r0, r6
    ldr	r1, [r3, #0]
    ldrh	r0, [r0, #6]
    add	r1, r0, r1
    str	r1, [r3, #0]
    movs	r0, #0
.L_skip_14:
    bl	F_080E6D88
    b	.L_skip_17
    .ltorg
.L_skip_18:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_17:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #4
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r1, =ShopState
    add	r4, r1, #0
    add	r4, #118
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #30
    lsr	r0, r0, #30
    add	r2, r1, #0
    cmp	r0, #2
    bgt	.L_skip_20
    cmp	r0, #1
    blt	.L_skip_20
    movs	r0, #3
    orr	r0, r3
    strb	r0, [r4, #0]
    b	.L_skip_21
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    add	r0, r2, #0
    add	r0, #118
    movs	r1, #4
    neg	r1, r1
    ldrb	r3, [r0, #0]
    and	r1, r3
    movs	r2, #1
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_21:
    movs	r0, #1
    bl	F_080E6D88
.L_skip_19:
    ldr	r0, =SysState
    movs	r5, #164
    lsl	r5, r5, #1
    add	r7, r0, r5
    movs	r0, #8
    ldrh	r6, [r7, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r5, =ShopState
    add	r1, r5, #0
    add	r1, #224
    movs	r0, #0
    strb	r0, [r1, #0]
    add	r6, r5, #0
    add	r6, #115
    sub	r0, #7
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r4, #2
    orr	r0, r4
    strb	r0, [r6, #0]
    movs	r0, #4
    bl	F_080D785C
    bl	F_080D9960
    add	r0, r5, #0
    add	r0, #112
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #26
    bl	F_080BDC9C
    add	r2, r5, #0
    add	r2, #116
    ldr	r3, =0x000003FF
    add	r1, r3, #0
    and	r0, r1
    lsl	r0, r0, #5
    ldr	r1, =0xFFFF801F
    ldrh	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #0]
    movs	r0, #7
    ldrb	r1, [r6, #0]
    and	r0, r1
    strb	r0, [r6, #0]
    movs	r0, #32
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r4
    strb	r0, [r2, #0]
    add	r1, r5, #0
    add	r1, #222
    movs	r0, #1
    strb	r0, [r1, #0]
    add	r1, #4
    movs	r0, #9
    strb	r0, [r1, #0]
    movs	r0, #1
    bl	F_080E6D88
.L_skip_22:
    ldrh	r1, [r7, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_23
    movs	r0, #2
    bl	F_080E6D88
    bl	F_080D9980
    ldr	r2, =ShopState
    add	r1, r2, #0
    add	r1, #224
    movs	r0, #0
    strb	r0, [r1, #0]
    sub	r1, #2
    movs	r0, #1
    strb	r0, [r1, #0]
    add	r1, #4
    movs	r0, #8
    strb	r0, [r1, #0]
    movs	r0, #2
    bl	F_080E6D88
    b	.L_skip_2
    .ltorg
.L_skip_23:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r3, =ShopState
    ldrh	r0, [r3, #4]
    cmp	r0, #0
    bne	.L_skip_24
    add	r0, r3, #0
    add	r0, #112
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #25
    lsr	r0, r2, #26
    lsl	r0, r0, #1
    add	r1, r3, #6
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r1, #1
    ldr	r4, =BaseMemoryAddr
    lsr	r0, r2, #26
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r5, =0x00004C08
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    cmp	r1, r0
    bgt	.L_skip_25
    ldrh	r0, [r3, #4]
    add	r0, #1
    cmp	r0, #99
    bgt	.L_skip_25
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    lsr	r0, r2, #26
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldr	r1, [r3, #0]
    ldrh	r0, [r0, #6]
    add	r1, r0, r1
    ldr	r6, =DuelPoints - BaseMemoryAddr
    add	r0, r4, r6
    ldr	r0, [r0, #0]
    cmp	r1, r0
    bhi	.L_skip_25
    add	r1, r3, #0
    add	r1, #117
    movs	r0, #128
    ldrb	r7, [r1, #0]
    orr	r0, r7
    strb	r0, [r1, #0]
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_2
.L_skip_24:
    movs	r0, #1
    bl	F_080E6D88
    bl	F_080D9980
    ldr	r0, =ShopState
    add	r2, r0, #0
    add	r2, #222
    movs	r1, #1
    strb	r1, [r2, #0]
    add	r0, #226
    movs	r1, #10
    strb	r1, [r0, #0]
    movs	r0, #1
    bl	F_080E6D88
.L_skip_2:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
