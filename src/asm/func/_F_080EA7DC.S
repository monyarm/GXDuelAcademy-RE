.file "_F_080EA7DC.S"
.thumb
    push	{r4, r5, lr}
    ldr	r5, =VRAM + 0x900
    movs	r4, #0
.L_loop:
    ldr	r0, =TimedDuelScreen
    ldrb	r1, [r0, #22]
    lsr	r0, r1, #4
    add	r0, r0, r4
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r5, #0
    bl	F_080EA7B8
    add	r5, #192
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
