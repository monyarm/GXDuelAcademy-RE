.file "_F_080BA708.S"
.thumb
F_080BA708:
    push	{r4, r5, lr}
    ldr	r0, =UnkRam_02028250
    ldrh	r1, [r0, #6]
    lsr	r2, r1, #8
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r4, r0, #1
    add	r5, r4, #0
    add	r5, #44
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r3, r0, #0
    add	r3, #85
    cmp	r2, #3
    bls	.L_skip
    add	r0, r4, #0
    add	r0, #40
    lsl	r1, r0, #16
    b	.L_skip_2
    .ltorg
.L_skip:
    lsl	r1, r5, #16
.L_skip_2:
    orr	r1, r3
    ldr	r0, =SysState
    movs	r2, #254
    lsl	r2, r2, #1
    add	r0, r0, r2
    movs	r2, #12
    ldrh	r0, [r0, #0]
    and	r2, r0
    lsr	r2, r2, #2
    movs	r3, #157
    lsl	r3, r3, #1
    add	r2, r2, r3
    movs	r3, #168
    lsl	r3, r3, #7
    add	r0, r3, #0
    orr	r2, r0
    add	r0, r1, #0
    movs	r1, #0
    bl	AddOamEntry
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
