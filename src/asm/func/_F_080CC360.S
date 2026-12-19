.file "_F_080CC360.S"
.thumb
F_080CC360:
    push	{r4, r5, r6, lr}
    ldr	r5, =SysState
    movs	r0, #222
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r0, #0
    str	r0, [r1, #0]
    ldr	r6, =UnkRam_03001800
    add	r0, r6, #0
    movs	r1, #112
    bl	CallsFastClearMemory
    ldr	r1, =SysState_unk_222_0
    add	r3, r5, r1
    ldrb	r2, [r3, #0]
    movs	r0, #16
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    cmp	r4, #0
    bne	.L_skip
    ldr	r0, =SysState_unk_202_0
    add	r1, r5, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #16
    orr	r0, r2
    strb	r0, [r3, #0]
    movs	r0, #4
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_2
    ldr	r0, =F_080C51C4 + 0x75
    str	r0, [r6, #0]
    movs	r1, #249
    lsl	r1, r1, #1
    add	r2, r5, r1
    ldr	r0, =0xFFFFC03F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    str	r4, [r6, #0]
    b	.L_skip_4
.L_skip:
    ldr	r1, =UnkRam_03001800
    movs	r0, #0
    str	r0, [r1, #0]
.L_skip_4:
    movs	r0, #2
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_5
    ldr	r1, =SysState
    ldr	r0, =SysState_unk_222_0
    add	r1, r1, r0
    movs	r0, #6
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =F_0809FD74+1
    bl	F_080E17E0
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r5, =SysState
    ldr	r1, =SysState_unk_222_0
    add	r4, r5, r1
    movs	r0, #8
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_3
    bl	F_080E67A4
    ldr	r3, =SysState_unk_21E
    add	r1, r5, r3
    strh	r0, [r1, #0]
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
