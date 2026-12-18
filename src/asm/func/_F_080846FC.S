.file "_F_080846FC.S"
.thumb
F_080846FC:
    push	{r4, r5, lr}
    ldr	r4, =UnkRam_0202B4D0
    ldrh	r3, [r4, #2]
    lsl	r2, r3, #20
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r5, =0xFFFFF00F
    add	r1, r5, #0
    and	r1, r3
    orr	r1, r0
    strh	r1, [r4, #2]
    lsr	r2, r2, #24
    cmp	r2, #22
    bls	.L_skip
    and	r1, r5
    strh	r1, [r4, #2]
.L_skip:
    ldr	r0, =PLTT + 0x40
    ldr	r2, =field_position_sequence
    ldrh	r4, [r4, #2]
    lsl	r1, r4, #20
    lsr	r1, r1, #24
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    lsl	r1, r1, #5
    ldr	r2, =destiny_board_palette_steps
    add	r1, r1, r2
    movs	r2, #32
    bl	LoadDataInWordChuncks
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
