.file "_F_08084104.S"
.thumb
F_08084104:
    push	{r4, lr}
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =UnkRam_0202B4D0
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #24
    cmp	r0, #4
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    bl	F_08083A38
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_3
.L_case_2:
    bl	F_08083A60
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #144
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_3
.L_case_3:
    bl	F_08083BA8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_3
.L_case_4:
    bl	F_08083DF0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_3
.L_case_5:
    movs	r4, #128
    lsl	r4, r4, #19
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    strh	r0, [r4, #0]
    movs	r0, #1
    bl	F_080E271C
    cmp	r0, #0
    beq	.L_skip_2
    bl	BgResetOffsets
    movs	r0, #0
    strh	r0, [r4, #0]
.L_skip_3:
    ldr	r2, =UnkRam_0202B4D0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    .hword 0xF062
    .ifdef REGION_JP
    .hword 0xFDA4, 0x2001
    .else
    .hword 0xFE16, 0x2001   @ cdp2	0, 1, cr2, cr6, cr1, {0}
    .endif
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
