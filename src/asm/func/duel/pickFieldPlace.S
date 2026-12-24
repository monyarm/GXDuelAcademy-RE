.file "pickFieldPlace.S"
.thumb
PickFieldPlace:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    ldr	r5, =DuelFieldState
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r2, [r5, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r1, #0
    ldrh	r2, [r5, #4]
    orr	r0, r2
    strh	r0, [r5, #4]
    bl	MoveFieldCursor
    movs	r0, #1
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip
    bl	GetCursorPlace
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    bl	GetCardAtPlace
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    cmp	r3, #255
    beq	.L_skip_2
    ldr	r1, =Duelist
    ldr	r2, =0x00005668
    add	r0, r1, r2
    strb	r3, [r0, #0]
    ldr	r0, =0x0000FEFF
    ldrh	r2, [r5, #4]
    and	r0, r2
    strh	r0, [r5, #4]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r2, =Duelist
    ldr	r0, =0x00005668
    add	r1, r2, r0
    movs	r0, #255
    strb	r0, [r1, #0]
    add	r1, r2, #0
.L_skip_3:
    ldr	r2, =0x00005666
    add	r0, r1, r2
    strh	r4, [r0, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
