.file "_F_080D3750.S"
.thumb
F_080D3750:
    push	{r4, r5, r6, r7, lr}
    movs	r7, #0
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_18EC
    add	r0, r0, r1
    ldrh	r5, [r0, #0]
    ldr	r1, =CardListData
    ldr	r2, =CardListData_unk_70C0_0
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r2, #150
    lsl	r2, r2, #5
    add	r1, r1, r2
    add	r0, r0, r1
    ldrh	r6, [r0, #0]
    add	r0, r6, #0
    movs	r1, #36
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    bne	.L_skip
    movs	r4, #1
.L_skip:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r5, r4
    bcc	.L_skip_3
    sub	r0, r5, r4
    b	.L_skip_4
    .ltorg
.L_skip_3:
    cmp	r5, #0
    beq	.L_skip_2
    movs	r0, #0
.L_skip_4:
    bl	F_080B4F80
    movs	r7, #1
.L_skip_2:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    sub	r0, r6, r4
    cmp	r5, r0
    bge	.L_skip_6
    add	r0, r5, r4
    bl	F_080B4F80
    b	.L_skip_7
    .ltorg
.L_skip_6:
    sub	r0, r6, #1
    cmp	r5, r0
    bge	.L_skip_5
    bl	F_080B4F80
    movs	r7, #1
.L_skip_5:
    cmp	r7, #0
    beq	.L_skip_8
.L_skip_7:
    movs	r0, #0
    bl	F_080E6D88
.L_skip_8:
    ldr	r0, =SysState
    movs	r2, #163
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_18EC
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	F_080B50B4
    bl	F_080D4984
    ldr	r1, =UnkRam_0203B630
    ldr	r2, =0x000017A4
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    ldr	r2, =0xFFFE01FF
    and	r0, r2
    str	r0, [r1, #0]
    movs	r0, #1
    bl	F_080E6D88
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
