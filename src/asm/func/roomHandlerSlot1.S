.file "roomHandlerSlot1.S"
.thumb
RoomHandlerSlot1:
    push	{r4, lr}
    ldr	r0, =0x03000040
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    bl	F_080A52D4
    bl	F_080A4CE4
    bl	F_080A562C
    movs	r0, #0
    bl	F_08001958
    bl	F_080A533C
    movs	r0, #0
    bl	F_080A53C0
    movs	r0, #0
    strh	r0, [r4, #20]
    strh	r0, [r4, #18]
    bl	F_080A556C
    bl	F_080A55B0
    movs	r0, #30
    strh	r0, [r4, #8]
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
