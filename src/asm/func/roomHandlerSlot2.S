.file "roomHandlerSlot2.S"
.thumb
RoomHandlerSlot2:
    push	{lr}
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #248
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .ltorg
