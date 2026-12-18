.file "_F_0809F118.S"
.thumb
F_0809F118:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r5, =UnkRam_03002EC0
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r5, #38]
    sub	r0, r1, r0
    strh	r0, [r5, #38]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_11
    movs	r1, #0
.L_skip_11:
    strh	r1, [r5, #38]
    movs	r1, #38
    ldrsh	r0, [r5, r1]
    lsl	r0, r0, #3
    movs	r1, #20
    bl	BiosDiv
    add	r4, r0, #0
    movs	r1, #38
    ldrsh	r0, [r5, r1]
    lsl	r0, r0, #3
    movs	r1, #20
    bl	BiosDiv
    ldr	r1, =REG_WIN0H
    mov	r8, r1
    movs	r7, #240
    strh	r7, [r1, #0]
    add	r1, #4
    mov	ip, r1
    add	r2, r4, #0
    add	r2, #88
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    movs	r1, #88
    sub	r1, r1, r4
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r2, r1
    mov	r1, ip
    strh	r2, [r1, #0]
    ldr	r6, =REG_BLDY
    strh	r0, [r6, #0]
    movs	r0, #38
    ldrsh	r4, [r5, r0]
    cmp	r4, #0
    beq	.L_skip_12
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_12:
    ldr	r0, =REG_WININ
    ldr	r1, =0x00003F3F
    add	r3, r1, #0
    strh	r3, [r0, #0]
    add	r0, #2
    strh	r3, [r0, #0]
    mov	r0, r8
    strh	r7, [r0, #0]
    movs	r0, #160
    mov	r1, ip
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =REG_BLDCNT
    strh	r3, [r0, #0]
    strh	r4, [r6, #0]
    movs	r0, #1
.L_return_2:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
