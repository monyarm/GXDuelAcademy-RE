.file "_F_0809CCD4.S"
.thumb
F_0809CCD4:
    push	{r4, r5, lr}
    ldr	r4, =VRAM + 0xE036
    ldr	r0, =RoomState
    ldrh	r0, [r0, #8]
    movs	r1, #20
    bl	BiosDiv
    movs	r1, #6
    bl	BiosMod
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
.L_skip:
    add	r1, r0, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r1, #2
.L_skip_3:
    lsl	r0, r1, #3
    add	r0, r0, r1
    ldr	r1, =0x00000109
    add	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldr	r0, =0x000003FF
    ldrh	r2, [r4, #0]
    and	r0, r2
    cmp	r0, r1
    beq	.L_return
    movs	r0, #0
    movs	r2, #208
    lsl	r2, r2, #8
    add	r5, r2, #0
.L_loop_2:
    movs	r2, #0
    add	r3, r0, #1
.L_loop:
    add	r0, r1, #0
    orr	r0, r5
    strh	r0, [r4, #0]
    add	r4, #2
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    add	r2, #1
    cmp	r2, #2
    bls	.L_loop
    add	r4, #58
    add	r0, r3, #0
    cmp	r0, #2
    bls	.L_loop_2
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
