.file "_F_080D3D58.S"
.thumb
F_080D3D58:
    push	{r4, lr}
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1901
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    add	r2, r1, #0
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    bl	F_080D3C80
    ldr	r1, =CardListScreen
    ldr	r3, =CardListScreen_unk_1902_0
    add	r2, r1, r3
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r4, =CardListScreen_unk_1901
    add	r1, r1, r4
    movs	r0, #1
    strb	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r0, =0x00001902
    add	r3, r2, r0
    ldrb	r0, [r3, #0]
    add	r1, r0, #0
    cmp	r1, #8
    bls	.L_skip_3
    ldr	r1, =0x00001901
    add	r0, r2, r1
    movs	r2, #0
    movs	r1, #2
    strb	r1, [r0, #0]
    strb	r2, [r3, #0]
.L_loop:
    bl	F_080B0FB4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, #1
    strb	r0, [r3, #0]
    add	r0, r1, #0
    bl	F_080B0EB4
    b	.L_skip_2
.L_case_3:
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r4, r0, r2
    movs	r0, #32
    ldrh	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_4
    bl	F_080B21F4
    ldr	r2, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r2, r2, r1
    movs	r1, #31
    and	r0, r1
    movs	r1, #32
    neg	r1, r1
    ldrb	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r2, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #27
    movs	r0, #1
    bl	F_080AE458
    movs	r0, #0
    bl	F_080E6D88
.L_skip_4:
    movs	r0, #16
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    bl	F_080B2254
    ldr	r2, =CardListScreen
    movs	r3, #193
    lsl	r3, r3, #5
    add	r2, r2, r3
    movs	r1, #31
    and	r0, r1
    movs	r1, #32
    neg	r1, r1
    ldrb	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strb	r1, [r2, #0]
    lsl	r1, r1, #27
    lsr	r1, r1, #27
    movs	r0, #1
    bl	F_080AE458
    movs	r0, #0
    bl	F_080E6D88
.L_skip_5:
    ldrh	r1, [r4, #0]
    movs	r3, #1
    and	r3, r1
    cmp	r3, #0
    beq	.L_skip_6
    ldr	r2, =UnkRam_0203B630
    ldr	r3, =CardListScreen
    movs	r4, #193
    lsl	r4, r4, #5
    add	r0, r3, r4
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    ldr	r0, =0x000017A4
    add	r2, r2, r0
    lsr	r1, r1, #25
    movs	r0, #125
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =CardListScreen_unk_1902_0
    add	r1, r3, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r1, =CardListScreen_unk_1901
    add	r3, r3, r1
    movs	r0, #3
    strb	r0, [r3, #0]
    b	.L_loop
    .ltorg
.L_skip_6:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop
    ldr	r2, =UnkRam_0203B630
    ldr	r4, =0x000017A4
    add	r2, r2, r4
    movs	r0, #125
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1902_0
    add	r1, r0, r2
    strb	r3, [r1, #0]
    ldr	r3, =CardListScreen_unk_1901
    add	r0, r0, r3
    movs	r1, #3
    strb	r1, [r0, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =0x00001902
    add	r4, r2, r0
    ldrb	r1, [r4, #0]
    cmp	r1, #8
    bls	.L_skip_7
    movs	r0, #0
    strb	r0, [r4, #0]
    ldr	r3, =0x00001901
    add	r1, r2, r3
    movs	r0, #4
    strb	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_skip_7:
    movs	r0, #8
    ldrb	r1, [r4, #0]
    sub	r0, r0, r1
    bl	F_080B0EB4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_skip_2
.L_case_5:
    ldr	r3, =0x00001901
    add	r0, r2, r3
    movs	r3, #0
    strb	r3, [r0, #0]
    ldr	r1, =UnkRam_0203B630
    ldr	r0, =0x000017A4
    add	r4, r1, r0
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #27
    add	r2, r1, #0
    cmp	r0, #4
    beq	.L_skip_8
    cmp	r0, #4
    bgt	.L_skip_9
    cmp	r0, #3
    beq	.L_skip_10
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    cmp	r0, #12
    beq	.L_skip_12
    cmp	r0, #13
    beq	.L_skip_13
    b	.L_skip_11
.L_skip_8:
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r4, =0x000017AC
    add	r0, r2, r4
    strb	r3, [r0, #0]
    b	.L_skip_14
    .ltorg
.L_skip_10:
    bl	F_080B88E8
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_14
    .ltorg
.L_skip_12:
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #5
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r1, =0x000017AC
    add	r0, r2, r1
    strb	r3, [r0, #0]
    movs	r0, #4
    bl	F_080B8B58
.L_skip_14:
    movs	r0, #1
    bl	F_080E6D88
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    movs	r0, #2
    bl	F_080E6D88
    movs	r0, #1
    b	.L_return
.L_skip_11:
    ldr	r1, =CardListData
    ldr	r3, =CardListData_unk_70C0_0
    add	r0, r1, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r4, #150
    lsl	r4, r4, #5
    add	r1, r1, r4
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_15
    ldr	r0, =0x000017A4
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #144
    lsl	r1, r1, #5
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r1, [pc, #24]
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFE01FF
    and	r1, r2
    str	r1, [r0, #0]
.L_skip_16:
    movs	r0, #2
    bl	F_080E6D88
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    asr	r4, r4, #30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
