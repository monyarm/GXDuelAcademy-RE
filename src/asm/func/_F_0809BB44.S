.file "_F_0809BB44.S"
.thumb
F_0809BB44:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r4, #48
    movs	r5, #112
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #2
    bne	.L_skip_2
    movs	r4, #40
    movs	r5, #88
.L_skip_2:
    ldr	r0, =REG_WIN0H
    ldr	r1, =0x000035BB
    add	r3, r1, #0
    strh	r3, [r0, #0]
    ldr	r2, =REG_WIN0V
    add	r1, r4, #0
    add	r1, #27
    add	r0, r4, #5
    lsl	r0, r0, #8
    orr	r1, r0
    strh	r1, [r2, #0]
    ldr	r0, =REG_WIN1H
    strh	r3, [r0, #0]
    add	r2, #2
    add	r1, r5, #0
    add	r1, #27
    add	r0, r5, #5
    lsl	r0, r0, #8
    orr	r1, r0
    strh	r1, [r2, #0]
    ldr	r1, =REG_WININ
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #31
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #192
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r0, r1
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00009FFF
    and	r0, r1
.L_skip_3:
    strh	r0, [r2, #0]
    bl	ClearScreenFade
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
