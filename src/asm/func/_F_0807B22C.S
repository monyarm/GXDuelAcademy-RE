.file "_F_0807B22C.S"
.thumb
F_0807B22C:
    push	{r4, lr}
    add	r4, r0, #0
    add	r3, r2, #0
    cmp	r1, #15
    bne	.L_skip
    add	r1, r3, #0
    bl	F_0807B1A4
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    lsr	r0, r0, #16
    b	.L_skip_2
.L_skip:
    cmp	r1, #10
    ble	.L_skip_3
    movs	r3, #0
.L_skip_3:
    ldr	r2, =field_positions_1
    add	r1, r1, r3
    lsl	r0, r4, #4
    sub	r0, r0, r4
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    add	r2, #4
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
.L_skip_2:
    lsl	r0, r0, #16
    orr	r1, r0
    add	r0, r1, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
