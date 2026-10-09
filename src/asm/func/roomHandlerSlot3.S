.file "roomHandlerSlot3.S"
.thumb
RoomHandlerSlot3:
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldrh	r0, [r1, #8]
    sub	r0, #1
    strh	r0, [r1, #8]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    bx	lr
