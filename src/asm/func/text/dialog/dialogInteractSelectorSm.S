.file "dialogInteractSelectorSm.S"
.thumb
DialogInteractSelectorSm:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #8
    movs	r1, #0
    mov	r8, r1
    ldrh	r5, [r0, #0]
    ldrh	r6, [r0, #2]
    ldrh	r7, [r0, #4]
    ldr	r2, =RoomState
    movs	r4, #170
    lsl	r4, r4, #1
    add	r1, r2, r4
    movs	r3, #2
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r4, =UnkRam_03002EC0
    cmp	r0, #0
    bne	.L_skip
    cmp	r5, #0
    beq	.L_skip_2
    mov	r0, r8
    strh	r0, [r4, #40]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    strh	r3, [r4, #40]
.L_skip_3:
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldrh	r0, [r4, #40]
    cmp	r0, #9
    bls	.L_skip_4
    b	.L_skip_5
.L_skip_4:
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
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
.L_case:
    ldr	r1, =0x00000B01
    ldr	r2, =0x0000081D
    add	r0, r5, #0
    bl	DialogFormatSetup
    movs	r2, #0
    ldr	r0, =UnkRam_03002EF0
    movs	r3, #2
    neg	r3, r3
    movs	r4, #228
    lsl	r4, r4, #1
    add	r1, r0, r4
.L_loop:
    add	r0, r3, #0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    add	r1, #20
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_6
    movs	r2, #204
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #16
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    bl	DialogUpdateAndCheckBusy
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_5
.L_skip_7:
    b	.L_skip_6
.L_case_3:
    bl	F_080A14C4
    b	.L_skip_6
.L_case_4:
    bl	F_080A14D0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_5
    bl	F_080A157C
    b	.L_skip_6
.L_case_5:
    bl	F_080A15E4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_5
    ldr	r4, =UnkRam_03002EC0
    ldr	r1, =ScreenWork
    movs	r2, #240
    lsl	r2, r2, #2
    movs	r0, #24
    str	r0, [sp, #0]
    movs	r0, #0
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r3, #15
    bl	F_08000B14
    movs	r0, #0
    movs	r1, #120
    movs	r2, #140
    bl	F_08000C4C
    b	.L_skip_8
    .ltorg
.L_case_6:
    bl	F_08000C7C
    ldr	r4, =UnkRam_03002EC0
    strh	r0, [r4, #36]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    bl	F_080A1674
.L_skip_8:
    ldrh	r0, [r4, #40]
    add	r0, #1
    strh	r0, [r4, #40]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    bl	F_08000C7C
    bl	F_080A16D4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_5
    bl	F_080A1760
    b	.L_skip_6
.L_case_8:
    bl	F_080A14C4
    b	.L_skip_6
.L_case_9:
    bl	F_080A1528
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_5
    bl	F_080BD478
.L_skip_6:
    ldr	r1, =UnkRam_03002EC0
    ldrh	r0, [r1, #40]
    add	r0, #1
    strh	r0, [r1, #40]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_10:
    ldrh	r4, [r4, #36]
    cmp	r4, #1
    bne	.L_skip_9
    cmp	r6, #0
    beq	.L_skip_9
    add	r0, r6, #0
    bl	F_0809FEE8
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r0, =UnkRam_03002EC0
    ldrh	r0, [r0, #36]
    cmp	r0, #2
    bne	.L_skip_11
    cmp	r7, #0
    beq	.L_skip_11
    add	r0, r7, #0
    bl	F_0809FEE8
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r4, #170
    lsl	r4, r4, #1
    add	r1, r1, r4
.L_skip_10:
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_11:
    ldr	r1, =UnkRam_03002EC0
    movs	r0, #0
    strh	r0, [r1, #40]
    movs	r4, #1
    mov	r8, r4
.L_skip_5:
    mov	r0, r8
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
