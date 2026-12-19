.file "_F_0801D20C.S"
.thumb
F_0801D20C:
    push	{r4, lr}
    ldr	r4, =UnkRam_020214E0
    ldr	r1, =UnkRam_02021DED - UnkRam_020214E0
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip
    bl	StopMusic
    ldrh	r0, [r4, #2]
    sub	r0, #1
    cmp	r0, #4
    bhi	.L_skip_2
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
.L_case:
    movs	r0, #11
    b	.L_skip_3
.L_case_2:
    movs	r0, #12
    b	.L_skip_3
.L_case_3:
    movs	r0, #13
    b	.L_skip_3
.L_case_4:
    movs	r0, #14
.L_skip_3:
    movs	r1, #0
    bl	SetDuelScreenState
    b	.L_skip_2
.L_case_5:
    movs	r0, #15
    movs	r1, #0
    bl	SetDuelScreenState
.L_skip_2:
    ldr	r2, =UnkRam_020214E0
    ldr	r3, =UnkRam_02021DED - UnkRam_020214E0
    add	r2, r2, r3
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_return_2
    .ltorg
.L_skip:
    ldr	r1, =Duelist
    ldr	r0, =0x0000562F
    add	r1, r1, r0
    ldrb	r3, [r4, #2]
    lsl	r2, r3, #5
    movs	r0, #31
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r4, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return_2:
    pop	{r4}
    pop	{r0}
.L_return:
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
