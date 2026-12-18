.file "_F_0809D908.S"
.thumb
F_0809D908:
    push	{r4, r5, r6, r7, lr}
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =UnkRam_03002EC0
    movs	r7, #36
    ldrsh	r1, [r0, r7]
    add	r6, r0, #0
    cmp	r1, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r1, #2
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
    ldr	r2, =RoomState
    movs	r0, #20
    ldrsh	r1, [r2, r0]
    movs	r3, #22
    ldrsh	r0, [r2, r3]
    movs	r4, #0
    cmn	r1, r0
    beq	.L_skip_7
.L_skip_5:
    ldr	r5, =0x0000FCFF
    add	r3, r2, #0
    add	r3, #36
.L_loop:
    ldmia	r3!, {r1}
    add	r0, r5, #0
    ldrh	r7, [r1, #12]
    and	r0, r7
    strh	r0, [r1, #12]
    add	r4, #1
    movs	r1, #20
    ldrsh	r0, [r2, r1]
    movs	r7, #22
    ldrsh	r1, [r2, r7]
    add	r0, r0, r1
    cmp	r4, r0
    bcc	.L_loop
.L_skip_7:
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003FEF
    add	r0, r2, #0
    strh	r0, [r1, #0]
.L_skip_6:
    add	r1, #4
    movs	r0, #8
    strh	r0, [r1, #0]
    b	.L_skip_8
    .ltorg
.L_case_2:
    ldrh	r0, [r6, #38]
    sub	r0, #1
    strh	r0, [r6, #38]
    movs	r3, #38
    ldrsh	r1, [r6, r3]
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #5
    movs	r1, #10
    bl	BiosDiv
    add	r5, r0, #0
    movs	r7, #38
    ldrsh	r1, [r6, r7]
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #3
    movs	r1, #10
    bl	BiosDiv
    add	r3, r0, #0
    ldr	r2, =REG_WIN0H
    movs	r1, #216
    sub	r1, r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    add	r0, r5, #0
    add	r0, #24
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
.L_skip_4:
    add	r2, #4
    movs	r1, #136
    sub	r1, r1, r3
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    add	r0, r3, #0
    add	r0, #24
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    movs	r1, #38
    ldrsh	r0, [r6, r1]
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    movs	r0, #90
    strh	r0, [r6, #38]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldrh	r0, [r6, #38]
    sub	r0, #1
    strh	r0, [r6, #38]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #10
    strh	r0, [r6, #38]
    b	.L_skip_8
.L_case_4:
    ldrh	r0, [r6, #38]
    sub	r0, #1
    strh	r0, [r6, #38]
    movs	r2, #38
    ldrsh	r1, [r6, r2]
    movs	r0, #10
    sub	r4, r0, r1
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #5
    movs	r1, #10
    bl	BiosDiv
    add	r5, r0, #0
    lsl	r0, r4, #3
    sub	r0, r0, r4
    lsl	r0, r0, #3
    movs	r1, #10
    bl	BiosDiv
    add	r3, r0, #0
    ldr	r2, =REG_WIN0H
    movs	r1, #216
    sub	r1, r1, r5
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    add	r0, r5, #0
    add	r0, #24
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    add	r2, #4
    movs	r1, #136
    sub	r1, r1, r3
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    add	r0, r3, #0
    add	r0, #24
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    movs	r3, #38
    ldrsh	r0, [r6, r3]
    cmp	r0, #0
    bne	.L_skip_10
    ldr	r2, =RoomState
    movs	r7, #20
    ldrsh	r1, [r2, r7]
    movs	r3, #22
    ldrsh	r0, [r2, r3]
    movs	r4, #0
    cmn	r1, r0
    beq	.L_skip_8
    movs	r7, #128
    lsl	r7, r7, #2
    add	r3, r7, #0
    add	r5, r2, #0
    add	r5, #36
.L_loop_2:
    ldmia	r5!, {r1}
    ldrh	r0, [r1, #12]
    orr	r0, r3
    strh	r0, [r1, #12]
    add	r4, #1
    movs	r1, #20
    ldrsh	r0, [r2, r1]
    movs	r7, #22
    ldrsh	r1, [r2, r7]
    add	r0, r0, r1
    cmp	r4, r0
    bcc	.L_loop_2
.L_skip_8:
    ldrh	r0, [r6, #36]
    add	r0, #1
    strh	r0, [r6, #36]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r2, =RoomState
    movs	r0, #20
    ldrsh	r1, [r2, r0]
    movs	r3, #22
    ldrsh	r0, [r2, r3]
    movs	r4, #0
    cmn	r1, r0
    beq	.L_skip_11
    add	r5, r2, #0
    add	r6, r5, #0
    add	r6, #36
.L_loop_3:
    ldmia	r6!, {r0}
    bl	F_080A8164
    add	r4, #1
    movs	r7, #20
    ldrsh	r0, [r5, r7]
    movs	r2, #22
    ldrsh	r1, [r5, r2]
    add	r0, r0, r1
    cmp	r4, r0
    bcc	.L_loop_3
.L_skip_11:
    ldr	r0, =UnkRam_03002EC0
    movs	r1, #0
    strh	r1, [r0, #38]
    ldrh	r1, [r0, #36]
    add	r1, #1
    strh	r1, [r0, #36]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
    b	.L_return
.L_skip_10:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
