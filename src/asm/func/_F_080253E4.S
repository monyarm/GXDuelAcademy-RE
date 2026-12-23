.file "_F_080253E4.S"
.thumb
F_080253E4:
    push	{r4, lr}
    ldr	r1, =MonsterRecord
    add	r0, r1, #0
    add	r0, #94
    ldrb	r2, [r0, #0]
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r2, [r1, #3]
    lsl	r0, r2, #31
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldrb	r1, [r1, #3]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r1, r1, #31
    cmp	r0, r1
    bne	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip:
    ldr	r1, =Duelist
    ldr	r2, =0x00005641
    add	r0, r1, r2
    ldrb	r2, [r0, #0]
    movs	r0, #2
    and	r0, r2
    add	r3, r1, #0
    cmp	r0, #0
    beq	.L_skip_5
    lsl	r1, r2, #29
    ldr	r2, =0x0000562E
    add	r0, r3, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_unk_7BC_0
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    add	r4, r1, #0
    cmp	r0, #12
    ble	.L_skip_6
    cmp	r0, #103
    blt	.L_skip_7
    cmp	r0, #106
    ble	.L_skip_8
    cmp	r0, #112
    bgt	.L_skip_7
    cmp	r0, #111
    blt	.L_skip_7
    b	.L_skip_3
    .ltorg
.L_skip_6:
    cmp	r0, #11
    bge	.L_skip_3
    cmp	r0, #6
    bgt	.L_skip_7
    cmp	r0, #3
    blt	.L_skip_7
.L_skip_8:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r1, =0x0000562E
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r1, r4, #0
    ldr	r2, =0x000007BF
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #248
    lsl	r0, r0, #3
    add	r1, r1, r0
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #6
    orr	r0, r2
    cmp	r0, #11
    beq	.L_skip_3
    cmp	r0, #21
    beq	.L_skip_3
    ldr	r1, =0x000007CC
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    cmp	r0, #7
    beq	.L_skip_3
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
