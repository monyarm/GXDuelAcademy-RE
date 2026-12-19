.file "_F_0807A0AC.S"
.thumb
F_0807A0AC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    add	r2, r0, #0
    ldr	r0, =deck_pool_table
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r7, [r1, #0]
    ldr	r0, [r7, #8]
    mov	r9, r0
    ldr	r1, [r7, #12]
    str	r1, [sp, #8]
    ldr	r4, =UnkRam_02020C88
    ldr	r0, =UnkRam_02019EE0
    add	r1, r7, #0
    add	r3, r0, #4
    movs	r6, #1
.L_loop:
    ldrh	r0, [r1, #0]
    stmia	r3!, {r0}
    add	r1, #2
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
    movs	r0, #49
    neg	r0, r0
    ldrb	r1, [r4, #6]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r4, #6]
    add	r0, r2, #0
    bl	F_0807A098
    bl	F_08025664
    movs	r6, #0
    ldr	r0, [r7, #12]
    cmp	r6, r0
    bge	.L_skip
    mov	r5, r9
.L_loop_2:
    ldrh	r0, [r5, #0]
    bl	CardIdToNumber
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldrh	r1, [r5, #0]
    ldr	r0, =table_17D621C + 0x1CC
    bl	Adds4RegistersInStackAndReturns
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldrb	r2, [r5, #2]
    lsl	r4, r2, #31
    lsr	r4, r4, #31
    ldrh	r0, [r5, #0]
    bl	CardIdToNumber
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_0800F9DC
.L_skip_3:
    add	r5, #8
    add	r6, #1
    ldr	r0, [r7, #12]
    cmp	r6, r0
    blt	.L_loop_2
.L_skip:
    movs	r6, #0
    movs	r5, #0
    mov	r4, sp
.L_loop_3:
    stmia	r4!, {r5}
    add	r0, r6, #0
    bl	F_08010270
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_3
    movs	r6, #0
    ldr	r0, [sp, #8]
    cmp	r6, r0
    blt	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    lsl	r3, r6, #3
    mov	r1, r9
    add	r2, r3, r1
    ldrb	r1, [r2, #2]
    lsl	r0, r1, #31
    lsr	r1, r0, #31
    lsl	r7, r1, #7
    add	r0, r1, #0
    lsl	r0, r0, #2
    add	r0, sp
    ldr	r0, [r0, #0]
    movs	r1, #127
    and	r0, r1
    orr	r7, r0
    ldrh	r2, [r2, #2]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    and	r1, r0
    mov	r8, r3
    cmp	r1, #15
    bls	.L_skip_6
    b	.L_case_2
.L_skip_6:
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_2
    .word .L_case_2
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case_4:
    mov	r0, r8
    add	r0, r9
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #32
    bl	SetDuelScreenState
.L_case_3:
    mov	r1, r8
    add	r1, r9
    movs	r0, #1
    ldrb	r1, [r1, #4]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    add	r0, r7, #0
    movs	r1, #32
    bl	SetCardFlagAt
    b	.L_case
.L_skip_7:
    add	r0, r7, #0
    movs	r1, #30
    bl	SetCardFlagAt
.L_case:
    add	r0, r7, #0
    bl	F_0800FFA8
    ldr	r2, =Duelist
    mov	sl, r2
    movs	r4, #127
    add	r0, r7, #0
    and	r0, r4
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    lsr	r1, r7, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r1
    add	r3, r3, r0
    add	r3, sl
    mov	r5, r8
    add	r5, r9
    ldrh	r0, [r5, #2]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    lsl	r2, r2, #12
    ldr	r0, [r3, #48]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #48]
    ldrb	r2, [r5, #3]
    lsr	r1, r2, #1
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    ldrb	r0, [r5, #4]
    lsl	r1, r0, #31
    movs	r2, #51
    add	r2, r2, r3
    mov	ip, r2
    lsr	r1, r1, #31
    lsl	r1, r1, #4
    str	r1, [sp, #12]
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    ldr	r2, [sp, #12]
    orr	r0, r2
    mov	r1, ip
    strb	r0, [r1, #0]
    ldrb	r5, [r5, #4]
    lsl	r2, r5, #30
    lsr	r2, r2, #31
    lsl	r2, r2, #5
    movs	r1, #33
    neg	r1, r1
    and	r0, r1
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    ldr	r1, [r3, #48]
    lsl	r1, r1, #12
    lsr	r0, r1, #24
    and	r4, r0
    ldrh	r3, [r3, #50]
    lsl	r0, r3, #20
    lsr	r0, r0, #24
    add	r4, r4, r0
    lsr	r1, r1, #31
    movs	r0, #11
    mul	r0, r1
    add	r4, r4, r0
    ldr	r0, =TargetSelect
    add	r4, r4, r0
    strb	r7, [r4, #0]
    b	.L_case_2
    .ltorg
.L_case_5:
    add	r0, r7, #0
    bl	F_0800FFA8
    add	r0, r7, #0
    bl	F_08011468
    b	.L_case_2
.L_case_6:
    add	r0, r7, #0
    bl	F_0800FFA8
    add	r0, r7, #0
    bl	F_0801045C
    b	.L_case_2
.L_case_7:
    add	r0, r7, #0
    bl	F_0800FFA8
    mov	r0, r8
    add	r0, r9
    ldrh	r0, [r0, #2]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    add	r1, r7, #0
    bl	F_080117A0
.L_case_2:
    mov	r0, r8
    add	r0, r9
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #31
    lsr	r1, r0, #31
    lsl	r1, r1, #2
    add	r1, sp
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    add	r0, sp
    ldr	r0, [r0, #0]
    add	r0, #1
    str	r0, [r1, #0]
    add	r6, #1
    ldr	r1, [sp, #8]
    cmp	r6, r1
    bge	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
