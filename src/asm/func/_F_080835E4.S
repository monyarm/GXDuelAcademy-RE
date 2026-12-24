.file "_F_080835E4.S"
.thumb
F_080835E4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    neg	r0, r6
    orr	r0, r6
    asr	r2, r0, #31
    movs	r0, #16
    and	r2, r0
    ldr	r1, =SpecialWinScreen
    ldrh	r3, [r1, #2]
    lsl	r0, r3, #20
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
    ldrb	r4, [r5, #3]
    lsr	r0, r4, #4
    movs	r3, #15
    add	r2, r3, #0
    ldrb	r1, [r5, #4]
    and	r2, r1
    lsl	r2, r2, #4
    orr	r2, r0
    add	r2, #1
    add	r1, r2, #0
    and	r1, r3
    lsl	r1, r1, #4
    add	r0, r3, #0
    and	r0, r4
    orr	r0, r1
    strb	r0, [r5, #3]
    lsr	r1, r2, #4
    and	r1, r3
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r5, #4]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r5, #4]
    movs	r3, #255
    and	r2, r3
    cmp	r2, #4
    bhi	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldrh	r0, [r5, #2]
    lsl	r1, r0, #20
    lsr	r1, r1, #24
    add	r1, #1
    and	r1, r3
    b	.L_skip_5
.L_case_2:
    movs	r4, #228
    lsl	r4, r4, #1
    cmp	r6, #0
    beq	.L_skip_6
    movs	r4, #232
.L_skip_6:
    movs	r7, #176
    lsl	r7, r7, #15
    mov	r8, r7
    add	r0, r4, #0
    mov	r1, r8
    orr	r0, r1
    movs	r1, #192
    add	r5, r1, #0
    orr	r5, r2
    add	r1, r5, #0
    movs	r2, #8
    bl	AddOamEntry8bpp
    movs	r7, #152
    lsl	r7, r7, #16
    orr	r4, r7
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #136
    bl	AddOamEntry8bpp
    movs	r4, #8
    cmp	r6, #0
    beq	.L_skip_7
    movs	r4, #168
.L_skip_7:
    add	r0, r4, #0
    mov	r3, r8
    orr	r0, r3
    movs	r2, #132
    lsl	r2, r2, #1
    add	r1, r5, #0
    bl	AddOamEntry8bpp
    orr	r4, r7
    movs	r2, #196
    lsl	r2, r2, #1
    add	r0, r4, #0
    add	r1, r5, #0
    bl	AddOamEntry8bpp
    ldr	r4, =SpecialWinScreen
    ldrb	r2, [r4, #3]
    lsr	r0, r2, #4
    movs	r5, #15
    add	r1, r5, #0
    ldrb	r7, [r4, #4]
    and	r1, r7
    lsl	r1, r1, #4
    orr	r1, r0
    add	r1, #1
    add	r0, r1, #0
    and	r0, r5
    lsl	r0, r0, #4
    add	r3, r5, #0
    and	r3, r2
    orr	r3, r0
    strb	r3, [r4, #3]
    lsr	r0, r1, #4
    and	r0, r5
    movs	r6, #16
    neg	r6, r6
    add	r2, r6, #0
    and	r2, r7
    orr	r2, r0
    strb	r2, [r4, #4]
    movs	r7, #255
    and	r1, r7
    cmp	r1, #2
    bhi	.L_skip_8
    b	.L_skip_4
.L_skip_8:
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r4, #244
    lsl	r4, r4, #1
    cmp	r6, #0
    beq	.L_skip_10
    movs	r4, #200
.L_skip_10:
    movs	r0, #192
    lsl	r0, r0, #14
    mov	r8, r0
    add	r0, r4, #0
    mov	r1, r8
    orr	r0, r1
    movs	r1, #192
    add	r5, r1, #0
    orr	r5, r2
    add	r1, r5, #0
    movs	r2, #0
    bl	AddOamEntry8bpp
    movs	r7, #224
    lsl	r7, r7, #15
    orr	r4, r7
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #128
    bl	AddOamEntry8bpp
    movs	r4, #40
    cmp	r6, #0
    beq	.L_skip_11
    movs	r4, #136
.L_skip_11:
    add	r0, r4, #0
    mov	r3, r8
    orr	r0, r3
    add	r1, r5, #0
    movs	r2, #8
    bl	AddOamEntry8bpp
    orr	r4, r7
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #136
    bl	AddOamEntry8bpp
    movs	r4, #104
    cmp	r6, #0
    beq	.L_skip_12
    movs	r4, #72
.L_skip_12:
    add	r0, r4, #0
    mov	r1, r8
    orr	r0, r1
    movs	r2, #132
    lsl	r2, r2, #1
    add	r1, r5, #0
    bl	AddOamEntry8bpp
    orr	r4, r7
    movs	r2, #196
    lsl	r2, r2, #1
    add	r0, r4, #0
    add	r1, r5, #0
    bl	AddOamEntry8bpp
    ldr	r4, =SpecialWinScreen
    ldrb	r2, [r4, #3]
    lsr	r0, r2, #4
    movs	r5, #15
    add	r1, r5, #0
    ldrb	r3, [r4, #4]
    and	r1, r3
    lsl	r1, r1, #4
    orr	r1, r0
    add	r1, #1
    add	r0, r1, #0
    and	r0, r5
    lsl	r0, r0, #4
    add	r3, r5, #0
    and	r3, r2
    orr	r3, r0
    strb	r3, [r4, #3]
    lsr	r0, r1, #4
    and	r0, r5
    movs	r6, #16
    neg	r6, r6
    add	r2, r6, #0
    ldrb	r7, [r4, #4]
    and	r2, r7
    orr	r2, r0
    strb	r2, [r4, #4]
    movs	r7, #255
    and	r1, r7
    cmp	r1, #2
    bhi	.L_skip_13
    b	.L_skip_4
.L_skip_13:
    b	.L_skip_9
    .ltorg
.L_case_4:
    movs	r4, #0
    cmp	r6, #0
    beq	.L_skip_14
    movs	r4, #176
.L_skip_14:
    movs	r0, #192
    lsl	r0, r0, #14
    orr	r0, r4
    movs	r1, #192
    add	r5, r1, #0
    orr	r5, r2
    movs	r2, #128
    lsl	r2, r2, #1
    add	r1, r5, #0
    bl	AddOamEntry8bpp
    movs	r0, #224
    lsl	r0, r0, #15
    orr	r4, r0
    movs	r2, #192
    lsl	r2, r2, #1
    add	r0, r4, #0
    add	r1, r5, #0
    bl	AddOamEntry8bpp
    movs	r4, #56
    cmp	r6, #0
    beq	.L_skip_15
    movs	r4, #120
.L_skip_15:
    movs	r7, #128
    lsl	r7, r7, #13
    add	r0, r4, #0
    orr	r0, r7
    add	r1, r5, #0
    movs	r2, #0
    bl	AddOamEntry8bpp
    movs	r0, #160
    lsl	r0, r0, #15
    mov	r8, r0
    orr	r4, r0
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #128
    bl	AddOamEntry8bpp
    movs	r4, #120
    cmp	r6, #0
    beq	.L_skip_16
    movs	r4, #56
.L_skip_16:
    add	r0, r4, #0
    orr	r0, r7
    add	r1, r5, #0
    movs	r2, #8
    bl	AddOamEntry8bpp
    mov	r1, r8
    orr	r4, r1
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #136
    bl	AddOamEntry8bpp
    movs	r4, #184
    cmp	r6, #0
    beq	.L_skip_17
    movs	r4, #252
    lsl	r4, r4, #1
.L_skip_17:
    add	r0, r4, #0
    orr	r0, r7
    movs	r2, #132
    lsl	r2, r2, #1
    add	r1, r5, #0
    bl	AddOamEntry8bpp
    mov	r3, r8
    orr	r4, r3
    movs	r2, #196
    lsl	r2, r2, #1
    add	r0, r4, #0
    add	r1, r5, #0
    bl	AddOamEntry8bpp
    ldr	r4, =SpecialWinScreen
    ldrb	r2, [r4, #3]
    lsr	r0, r2, #4
    movs	r5, #15
    add	r1, r5, #0
    ldrb	r7, [r4, #4]
    and	r1, r7
    lsl	r1, r1, #4
    orr	r1, r0
    add	r1, #1
    add	r0, r1, #0
    and	r0, r5
    lsl	r0, r0, #4
    add	r3, r5, #0
    and	r3, r2
    orr	r3, r0
    strb	r3, [r4, #3]
    lsr	r0, r1, #4
    and	r0, r5
    movs	r6, #16
    neg	r6, r6
    add	r2, r6, #0
    and	r2, r7
    orr	r2, r0
    strb	r2, [r4, #4]
    movs	r7, #255
    and	r1, r7
    cmp	r1, #4
    bls	.L_skip_4
.L_skip_9:
    and	r3, r5
    strb	r3, [r4, #3]
    and	r2, r6
    strb	r2, [r4, #4]
    ldrh	r0, [r4, #2]
    lsl	r1, r0, #20
    lsr	r1, r1, #24
    add	r1, #1
    and	r1, r7
    lsl	r1, r1, #4
    ldr	r2, =0xFFFFF00F
    and	r2, r0
    orr	r2, r1
    strh	r2, [r4, #2]
    b	.L_skip_4
    .ltorg
.L_case_5:
    add	r0, r5, #0
    ldrb	r1, [r0, #3]
    lsr	r2, r1, #4
    movs	r4, #15
    add	r1, r4, #0
    ldrb	r0, [r0, #4]
    and	r1, r0
    lsl	r1, r1, #4
    orr	r1, r2
    cmp	r1, #0
    bne	.L_skip_18
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r3, #128
    lsl	r3, r3, #4
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
.L_skip_18:
    ldrb	r2, [r5, #3]
    lsr	r0, r2, #4
    add	r1, r4, #0
    ldrb	r7, [r5, #4]
    and	r1, r7
    lsl	r1, r1, #4
    orr	r1, r0
    add	r1, #1
    add	r0, r1, #0
    and	r0, r4
    lsl	r0, r0, #4
    add	r3, r4, #0
    and	r3, r2
    orr	r3, r0
    strb	r3, [r5, #3]
    lsr	r0, r1, #4
    and	r0, r4
    movs	r6, #16
    neg	r6, r6
    add	r2, r6, #0
    and	r2, r7
    orr	r2, r0
    strb	r2, [r5, #4]
    movs	r7, #255
    and	r1, r7
    cmp	r1, #19
    bls	.L_skip_4
    and	r3, r4
    strb	r3, [r5, #3]
    and	r2, r6
    strb	r2, [r5, #4]
    ldrh	r0, [r5, #2]
    lsl	r1, r0, #20
    lsr	r1, r1, #24
    add	r1, #1
    and	r1, r7
.L_skip_5:
    lsl	r1, r1, #4
    ldr	r2, =0xFFFFF00F
    and	r2, r0
    orr	r2, r1
    strh	r2, [r5, #2]
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =0xFFFFF00F
    and	r0, r3
    strh	r0, [r1, #2]
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
