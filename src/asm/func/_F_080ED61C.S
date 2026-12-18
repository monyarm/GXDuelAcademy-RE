.file "_F_080ED61C.S"
.thumb
F_080ED61C:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #240
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r4, =UnkRam_03002ED0
    movs	r2, #48
    ldrsh	r0, [r4, r2]
    cmp	r0, #0
    bne	.L_skip
    movs	r2, #1
    neg	r2, r2
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r2, #0
.L_skip_2:
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    movs	r2, #1
.L_skip_3:
    movs	r0, #32
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    movs	r2, #2
.L_skip_4:
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r2, #3
.L_skip_5:
    movs	r3, #1
    neg	r3, r3
    cmp	r2, r3
    beq	.L_skip
    lsl	r0, r2, #1
    add	r1, r4, #0
    add	r1, #32
    add	r0, r0, r1
    movs	r7, #0
    ldrsh	r1, [r0, r7]
    cmp	r1, r3
    beq	.L_skip
    ldrh	r0, [r4, #40]
    strh	r0, [r4, #42]
    strh	r1, [r4, #44]
    ldr	r2, =0x0000FFFF
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #40]
    ldr	r2, =table_17D7A7C
    movs	r3, #44
    ldrsh	r1, [r4, r3]
    lsl	r1, r1, #4
    add	r1, r1, r2
    movs	r7, #42
    ldrsh	r0, [r4, r7]
    lsl	r0, r0, #4
    add	r0, r0, r2
    ldrh	r2, [r1, #0]
    ldrh	r3, [r0, #0]
    sub	r5, r2, r3
    ldrh	r1, [r1, #2]
    ldrh	r0, [r0, #2]
    sub	r1, r1, r0
    add	r0, r5, #0
    mul	r0, r5
    add	r7, r1, #0
    mul	r7, r1
    add	r1, r7, #0
    add	r0, r0, r1
    bl	BiosSqrt
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #1
    movs	r1, #60
    bl	BiosDiv
    strh	r0, [r4, #48]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    ldrh	r0, [r4, #48]
    add	r0, #1
    strh	r0, [r4, #48]
.L_skip_7:
    movs	r0, #48
    ldrsh	r1, [r4, r0]
    add	r0, r5, #0
    bl	BiosDiv
    ldr	r1, =BaseMemoryAddr
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #30
    add	r1, #1
    mul	r0, r1
    cmp	r0, #7
    bgt	.L_loop
.L_skip_6:
    ldr	r1, =UnkRam_03002ED0
    ldrh	r0, [r1, #48]
    strh	r0, [r1, #46]
    movs	r0, #0
    bl	F_080E6D88
.L_skip:
    bl	F_080ED3CC
    bl	F_080EBB70
    bl	F_080EC104
    bl	F_080EC2D4
    bl	F_080EC48C
    ldr	r6, =MapScreen
    ldrh	r5, [r6, #38]
    cmp	r5, #0
    beq	.L_skip_8
    ldr	r5, =SysState
    ldr	r1, =0x00000222
    add	r4, r5, r1
    movs	r0, #64
    ldrb	r2, [r4, #0]
    orr	r0, r2
    strb	r0, [r4, #0]
    movs	r3, #255
    add	r2, r3, #0
    ldrh	r7, [r6, #40]
    and	r2, r7
    lsl	r2, r2, #7
    ldr	r1, =0xFFFF807F
    add	r0, r1, #0
    ldrh	r7, [r4, #0]
    and	r0, r7
    orr	r0, r2
    strh	r0, [r4, #0]
    add	r4, r6, #0
    add	r4, #42
    movs	r0, #137
    lsl	r0, r0, #2
    add	r2, r5, r0
    add	r0, r3, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #7
    ldrh	r4, [r2, #0]
    and	r1, r4
    orr	r1, r0
    strh	r1, [r2, #0]
    add	r0, r6, #0
    add	r0, #43
    ldrb	r0, [r0, #0]
    and	r3, r0
    lsl	r3, r3, #15
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #0]
    movs	r7, #249
    lsl	r7, r7, #1
    add	r2, r5, r7
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #144
    lsl	r3, r3, #2
    add	r1, r3, #0
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r4, [pc, #64]
    movs	r7, #164
    lsl	r7, r7, #1
    add	r1, r4, r7
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    bl	F_080E17AC
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #14
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_11
    movs	r0, #1
    bl	F_080E6D88
    str	r5, [r6, #12]
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r4, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    b	.L_skip_9
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_11:
    ldr	r0, [pc, #52]
    movs	r4, #40
    ldrsh	r1, [r0, r4]
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    beq	.L_skip_10
    movs	r0, #0
    bl	F_080EBD78
    movs	r0, #0
    bl	F_080EC398
    movs	r0, #1
    bl	F_080E6D88
    ldr	r1, =MapScreen
    movs	r0, #0
    str	r0, [r1, #12]
    ldr	r0, =SysState
    movs	r7, #249
    lsl	r7, r7, #1
    add	r2, r0, r7
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #192
    b	.L_skip_9
    cmp	r6, #208
    lsl	r0, r0, #12
    .ltorg
.L_skip_10:
    ldr	r4, [pc, #20]
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r4, r2
    movs	r0, #8
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    movs	r0, #0
    b	.L_return
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
.L_skip_12:
    movs	r0, #1
    bl	F_080E6D88
    movs	r3, #249
    lsl	r3, r3, #1
    add	r2, r4, r3
    ldr	r0, =0xFFFFC03F
    ldrh	r4, [r2, #0]
    and	r0, r4
    movs	r7, #192
    lsl	r7, r7, #1
    add	r1, r7, #0
.L_skip_9:
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
