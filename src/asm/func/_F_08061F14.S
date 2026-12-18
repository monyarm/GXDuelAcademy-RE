.file "_F_08061F14.S"
.thumb
F_08061F14:
    push	{r4, lr}
    add	r3, r0, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005632
    add	r4, r1, r0
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #17
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #100
    beq	.L_skip_5
    cmp	r0, #101
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_5:
    ldr	r0, =str_skip_the_battle_phase
    bl	AskQuestion
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x00005630
    add	r2, r1, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #10
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_8
    .ltorg
.L_skip_3:
    ldr	r0, [pc, #44]
    mul	r0, r3
    add	r0, r0, r1
    ldr	r1, =0x00002AA6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    bge	.L_skip_9
    movs	r0, #47
    cmp	r3, #0
    beq	.L_skip_10
    ldr	r0, =0x0000802F
.L_skip_10:
    movs	r1, #0
    bl	F_08022084
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r4, #0]
    and	r0, r2
    movs	r2, #200
    lsl	r2, r2, #6
    add	r1, r2, #0
    b	.L_skip_11
    .hword 0x0000
    cmp	r3, #8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #94
    cmp	r3, #0
    beq	.L_skip_12
    ldr	r0, =0x0000805E
.L_skip_12:
    movs	r1, #1
    movs	r2, #0
    bl	DrawDialogueNumber
    ldr	r2, =UnkRam_02020C20
    ldr	r0, [r2, #0]
    movs	r1, #255
    lsl	r1, r1, #13
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0x0000562E
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #24
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r1, =0x00008018
.L_skip_13:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip_7:
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFF807F
    and	r0, r2
.L_skip_11:
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, [pc, #24]
    ldr	r1, =0xFFFFFC1F
    ldrh	r2, [r0, #0]
    and	r1, r2
    strh	r1, [r0, #0]
    movs	r1, #17
    neg	r1, r1
    ldrb	r2, [r0, #1]
    and	r1, r2
    strb	r1, [r0, #1]
.L_skip_8:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    lsr	r0, r4, #16
    lsl	r2, r0, #8
    .ltorg
