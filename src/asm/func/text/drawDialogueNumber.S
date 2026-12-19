.file "drawDialogueNumber.S"
.thumb
DrawDialogueNumber:
    push	{r4, r5, r6, lr}
    ldr	r4, =UnkRam_020214E0
    ldr	r3, =0x0000090C
    add	r5, r4, r3
    ldrb	r6, [r5, #0]
    lsl	r3, r6, #3
    add	r3, r3, r4
    movs	r6, #0
    strh	r0, [r3, #12]
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #3
    add	r0, r0, r4
    strh	r1, [r0, #14]
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #3
    add	r0, r0, r4
    strh	r2, [r0, #16]
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #3
    add	r0, r0, r4
    strh	r6, [r0, #18]
    ldr	r6, =0x0000080C
    add	r4, r4, r6
    ldrb	r0, [r5, #0]
    add	r4, r0, r4
    movs	r0, #3
    strb	r0, [r4, #0]
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
