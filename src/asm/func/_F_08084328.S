.file "_F_08084328.S"
.thumb
F_08084328:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r6, r5, #0
    ldr	r4, =UnkRam_0202B4D0
    add	r0, r4, #0
    movs	r1, #148
    bl	FastClearMemory
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #6
    bl	FastClearMemory
    ldr	r0, =ScreenWork
    bl	F_080E3ED8
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #0
    str	r1, [r0, #0]
    bl	BgResetOffsets
    movs	r0, #15
    add	r1, r5, #0
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    cmp	r5, #1
    beq	.L_skip
    cmp	r5, #1
    bgt	.L_skip_2
    cmp	r5, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r6, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    bl	F_08083970
    b	.L_skip_4
.L_skip:
    bl	F_08084758
    b	.L_skip_4
.L_skip_5:
    bl	F_08082824
.L_skip_4:
    ldr	r1, =UnkRam_0202B4D0
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
