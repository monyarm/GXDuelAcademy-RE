.file "_F_080ED3CC.S"
.thumb
F_080ED3CC:
    push	{r4, lr}
    ldr	r1, =UnkRam_03002ED0
    ldr	r2, =MapScreen
    ldr	r3, [r1, #4]
    ldr	r0, [r2, #0]
    sub	r4, r3, r0
    movs	r0, #180
    lsl	r0, r0, #4
    cmp	r4, r0
    ble	.L_skip
    ldr	r4, =0xFFFFF4C0
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =0x000003BF
    cmp	r4, r0
    bgt	.L_skip_3
    ldr	r4, =0xFFFFFC40
.L_skip_2:
    add	r0, r3, r4
    str	r0, [r2, #0]
.L_skip_3:
    ldr	r1, [r1, #8]
    ldr	r0, [r2, #4]
    sub	r3, r1, r0
    movs	r0, #240
    lsl	r0, r0, #3
    cmp	r3, r0
    ble	.L_skip_4
    ldr	r3, =0xFFFFF880
    add	r0, r1, r3
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =0x0000027F
    cmp	r3, r0
    bgt	.L_skip_6
    ldr	r4, =0xFFFFFD80
    add	r0, r1, r4
.L_skip_5:
    str	r0, [r2, #4]
.L_skip_6:
    add	r3, r2, #0
    ldr	r0, [r3, #0]
    cmp	r0, #0
    bge	.L_skip_7
    movs	r0, #0
.L_skip_7:
    movs	r1, #136
    lsl	r1, r1, #5
    cmp	r0, r1
    ble	.L_skip_8
    add	r0, r1, #0
.L_skip_8:
    str	r0, [r3, #0]
    ldr	r0, [r3, #4]
    cmp	r0, #0
    bge	.L_skip_9
    movs	r0, #0
.L_skip_9:
    movs	r1, #192
    lsl	r1, r1, #3
    cmp	r0, r1
    ble	.L_skip_10
    add	r0, r1, #0
.L_skip_10:
    str	r0, [r2, #4]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
