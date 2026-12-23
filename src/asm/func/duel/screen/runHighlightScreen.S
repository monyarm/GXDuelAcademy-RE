.file "runHighlightScreen.S"
.thumb
RunHighlightScreen:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =DuelState
    ldr	r4, [r1, #8]
    lsr	r3, r4, #22
    movs	r0, #1
    and	r3, r0
    add	r7, r1, #0
    cmp	r4, #0
    beq	.L_skip
    ldr	r6, =0x003FFFFF
    add	r2, r4, #0
    and	r2, r6
    cmp	r2, #0
    bne	.L_skip_2
.L_skip:
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #144
    movs	r2, #0
    str	r2, [r1, #0]
    add	r0, #98
    strb	r2, [r0, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    cmp	r3, #0
    beq	.L_skip_4
    ldr	r1, =DuelFieldState
    add	r1, #144
    ldr	r0, [r1, #0]
    orr	r0, r2
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =DuelFieldState
    add	r1, #144
    ldr	r0, [r1, #0]
    and	r0, r6
    and	r0, r4
.L_skip_5:
    str	r0, [r1, #0]
    ldr	r4, =DuelFieldState + 0x64
    add	r0, r4, #0
    movs	r1, #22
    bl	FastClearMemory
    sub	r4, #2
    movs	r0, #0
    strb	r0, [r4, #0]
    movs	r4, #0
.L_loop:
    ldr	r3, =DuelFieldState
    add	r2, r3, #0
    add	r2, #144
    movs	r1, #1
    lsl	r1, r4
    ldr	r0, =0x000007FF
    and	r1, r0
    ldr	r0, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    cmp	r4, #10
    bhi	.L_skip_7
    lsl	r0, r4, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
.L_case:
    lsl	r0, r4, #24
    lsr	r5, r0, #16
    b	.L_skip_7
.L_case_2:
    sub	r1, r4, #5
    lsl	r1, r1, #24
    movs	r0, #160
    lsl	r0, r0, #11
    orr	r0, r1
    lsr	r5, r0, #16
    b	.L_skip_7
.L_case_3:
    movs	r5, #10
.L_skip_7:
    add	r2, r3, #0
    add	r2, #98
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #1
    add	r1, r3, #0
    add	r1, #100
    add	r0, r0, r1
    strh	r5, [r0, #0]
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
.L_skip_6:
    add	r2, r3, #0
    add	r2, #144
    add	r0, r4, #0
    add	r0, #11
    movs	r1, #1
    lsl	r1, r0
    ldr	r0, =0x003FF800
    and	r1, r0
    ldr	r0, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r4, #10
    bhi	.L_skip_9
    lsl	r0, r4, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_2:
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_4
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_5
    .word .L_case_6
.L_case_4:
    lsl	r0, r4, #24
    lsr	r5, r0, #16
    movs	r0, #128
    orr	r5, r0
    b	.L_skip_9
.L_case_5:
    sub	r1, r4, #5
    lsl	r1, r1, #24
    movs	r0, #133
    lsl	r0, r0, #16
    orr	r0, r1
    lsr	r5, r0, #16
    b	.L_skip_9
.L_case_6:
    movs	r5, #138
.L_skip_9:
    add	r2, r3, #0
    add	r2, #98
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #1
    add	r1, r3, #0
    add	r1, #100
    add	r0, r0, r1
    strh	r5, [r0, #0]
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
.L_skip_8:
    add	r4, #1
    ldr	r7, =DuelState
    cmp	r4, #10
    bgt	.L_skip_3
    b	.L_loop
.L_skip_3:
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r7, #1]
    and	r0, r1
    strb	r0, [r7, #1]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
