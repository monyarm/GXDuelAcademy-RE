.file "pickFieldLocation.S"
.thumb
PickFieldLocation:
    push	{r4, r5, lr}
    add	r1, r0, #0
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldrh	r4, [r0, #0]
    ldr	r5, =DuelFieldState
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r2, [r5, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r2, #128
    lsl	r2, r2, #1
    add	r0, r2, #0
    ldrh	r2, [r5, #4]
    orr	r0, r2
    strh	r0, [r5, #4]
    add	r0, r1, #0
    bl	F_0809366C
    movs	r0, #1
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip
    bl	F_08008CF4
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    cmp	r1, #255
    beq	.L_skip_2
    ldr	r0, =Duelist
    ldr	r2, =0x00005668
    add	r0, r0, r2
    strb	r1, [r0, #0]
    ldr	r0, =0x0000FCFF
    ldrh	r1, [r5, #4]
    and	r0, r1
    strh	r0, [r5, #4]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r2, r0, r1
    movs	r1, #255
    strb	r1, [r2, #0]
    ldr	r2, =0x00005666
    add	r0, r0, r2
    strh	r4, [r0, #0]
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
