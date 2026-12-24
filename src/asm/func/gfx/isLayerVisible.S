.file "isLayerVisible.S"
.thumb
IsLayerVisible:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r3, r2, #0
    ldr	r0, =SysState
    movs	r1, #230
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    cmp	r1, #0
    beq	.L_skip
    ldrh	r0, [r1, #4]
    cmp	r2, r0
    bcs	.L_skip
    movs	r0, #172
    mul	r0, r3
    add	r0, r0, r1
    add	r0, #182
    ldrb	r1, [r0, #0]
    movs	r2, #1
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    lsr	r0, r1, #1
    and	r0, r2
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
