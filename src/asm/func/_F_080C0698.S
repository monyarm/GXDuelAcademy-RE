.file "_F_080C0698.S"
.thumb
F_080C0698:
    push	{lr}
    ldr	r1, =UnkRam_02019DA8
    ldrh	r2, [r1, #4]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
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
    bl	F_080C14DC
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1902_0
    add	r0, r0, r1
    movs	r1, #0
    strb	r1, [r0, #0]
    ldr	r2, =UnkRam_02019DA8
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r2, #4]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strh	r0, [r2, #4]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1902_0
    add	r3, r0, r1
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #7
    bls	.L_skip_3
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r2, #4]
    and	r0, r1
    movs	r1, #32
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r2, #4]
    and	r0, r1
    movs	r1, #48
    orr	r0, r1
    strh	r0, [r2, #4]
.L_skip_5:
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1902_0
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    bl	F_080C16EC
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_1902_0
    add	r3, r0, r1
    ldrb	r0, [r3, #0]
    sub	r0, #1
    strb	r0, [r3, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r2, #4]
    and	r0, r1
    movs	r1, #64
.L_skip_4:
    orr	r0, r1
    strh	r0, [r2, #4]
.L_skip_3:
    ldrb	r0, [r3, #0]
    bl	F_080C16EC
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r2, #4]
    and	r0, r1
    strh	r0, [r2, #4]
    movs	r0, #15
    ldrb	r1, [r2, #3]
    and	r0, r1
    movs	r1, #192
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #4]
    and	r0, r1
    strb	r0, [r2, #4]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
