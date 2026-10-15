.file "dialogShowReserve.S"
.thumb
DialogShowReserve:
    push	{lr}
    ldr	r1, =UnkRam_030030D0
    movs	r0, #0
    strh	r0, [r1, #0]
    strh	r0, [r1, #2]
    movs	r0, #210
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r1, #176
    lsl	r1, r1, #4
    ldr	r2, =0x0000091E
    movs	r0, #0
    bl	DialogFormatSetup
    movs	r0, #0
    bl	DialogSetTextAlignment
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
