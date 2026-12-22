.file "_F_08025D58.S"
.thumb
F_08025D58:
    push	{r4, r5, lr}
    ldr	r1, =Duelist
    ldr	r2, =0x00005634
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #9
    lsr	r0, r0, #24
    add	r4, r1, #0
    cmp	r0, #12
    bls	.L_skip
    b	.L_case_5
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
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_6
    .word .L_case_5
    .word .L_case_7
.L_case:
    ldr	r2, =UnkRam_02019EE0
    movs	r0, #1
    ldrb	r3, [r2, #0]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =SysState
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    cmp	r0, #2
    bne	.L_skip_3
    add	r3, #2
    add	r0, r1, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #SCRIPTED_DUEL
    bne	.L_skip_3
.L_skip_2:
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #26
    orr	r0, r1
    strh	r0, [r2, #0]
.L_loop:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_3:
    bl	F_08009E90
    cmp	r0, #0
    beq	.L_loop
    bl	HandleWinCondition
    ldr	r2, =Duelist
    ldr	r3, =0x00005634
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    .hword 0x490A
    ldr	r0, =0x00005630
    add	r1, r1, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =SysState
    ldr	r3, =UnkRam_03000249 - SysState
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #6
    bhi	.L_case_8
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
    .ltorg
.L_jumptable_2:
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_9
    .word .L_case_8
    .word .L_case_8
    .word .L_case_10
.L_case_9:
    movs	r0, #17
    bl	QueueAction
    b	.L_case_8
.L_case_10:
    movs	r0, #20
    bl	QueueAction
.L_case_8:
    ldr	r3, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r3, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_5
    ldr	r0, =Duelist
    ldr	r1, =0x0000562F
    add	r2, r0, r1
    ldrb	r1, [r2, #0]
    lsr	r0, r1, #5
    cmp	r0, #1
    beq	.L_skip_6
    cmp	r0, #1
    blt	.L_skip_5
    cmp	r0, #3
    bgt	.L_skip_5
    movs	r0, #31
    and	r0, r1
    movs	r1, #160
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #31
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =SaveData
    ldr	r1, =SysState_unk_20A
    add	r0, r3, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #2
    add	r1, r1, r2
    ldr	r2, =0x00005E44
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    bl	UpdateHeadChecksum
.L_skip_5:
    ldr	r4, =Duelist
    ldr	r1, =0x0000562F
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #5
    movs	r0, #15
    bl	QueueActionParam
    ldr	r1, =UnkRam_02020C88
    movs	r0, #12
    ldrb	r1, [r1, #6]
    and	r0, r1
    cmp	r0, #12
    bne	.L_skip_7
    movs	r0, #16
    bl	QueueAction
.L_skip_7:
    ldr	r2, =0x00005634
    add	r3, r4, r2
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =UnkRam_020214E0
    ldr	r3, =0x0000090C
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_loop
.L_skip_9:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =0x0000F003
    ldr	r2, =0x0000562F
    add	r1, r4, r2
    ldrb	r1, [r1, #0]
    lsr	r1, r1, #5
    bl	QueueDuelCommandOneArg
    ldr	r3, =0x00005636
    add	r1, r4, r3
    ldr	r0, =0xFFFF807F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =0x00005634
    add	r3, r4, r0
    b	.L_skip_8
    .ltorg
.L_skip_10:
    ldr	r1, =0x00005634
    add	r2, r4, r1
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
.L_skip_4:
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_loop
    .ltorg
.L_case_4:
    .hword 0x4A10
    add	r3, r4, r2
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #17
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r5, =0xFFFF807F
    add	r0, r5, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    lsl	r0, r0, #17
    lsr	r0, r0, #24
    cmp	r0, #29
    bhi	.L_skip_11
    b	.L_loop
.L_skip_11:
    ldr	r0, =0x00005634
    add	r2, r4, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFF807FFF
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #11
    orr	r0, r1
    str	r0, [r2, #0]
    add	r0, r5, #0
    ldrh	r1, [r3, #0]
    and	r0, r1
    strh	r0, [r3, #0]
    b	.L_loop
    .hword 0x0000
    ldrsb	r6, [r6, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    .hword 0x4918
    ldr	r2, =0x0000562F
    add	r0, r4, r2
    ldrb	r0, [r0, #0]
    lsr	r5, r0, #5
    ldr	r3, =0x00000209
    add	r1, r1, r3
    lsl	r2, r5, #5
    movs	r0, #31
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =UnkRam_02020C88
    ldrb	r0, [r3, #6]
    lsl	r1, r0, #30
    lsr	r0, r1, #30
    cmp	r0, #2
    bhi	.L_skip_12
    lsr	r0, r1, #29
    add	r0, r0, r3
    strh	r5, [r0, #0]
.L_skip_12:
    ldrb	r2, [r3, #6]
    lsl	r1, r2, #30
    lsr	r1, r1, #30
    add	r1, #1
    movs	r0, #3
    and	r1, r0
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #6]
    bl	StopSong
    ldr	r1, =0x00005634
    add	r3, r4, r1
.L_skip_8:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #9
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFF807FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_loop
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_case_7:
    .hword 0x4A07
    add	r3, r4, r2
    ldr	r2, [r3, #0]
    lsl	r0, r2, #9
    lsr	r0, r0, #24
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    ldr	r1, =0xFF807FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    b	.L_loop
    ldrsb	r4, [r6, r0]
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    .hword 0xF7E3
    .hword 0xFEF0, 0x0400   @ cdp2	4, 15, cr0, cr0, cr0, {0}
    lsr	r0, r0, #16
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
