.file "normalizeDuelActionParams.S"
.thumb
NormalizeDuelActionParams:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =UnkRam_02020630
    ldrh	r6, [r1, #2]
    ldrh	r2, [r1, #4]
    ldrh	r4, [r1, #6]
    ldrh	r5, [r1, #8]
    movs	r3, #128
    lsl	r3, r3, #8
    add	r0, r6, #0
    and	r0, r3
    add	r7, r1, #0
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x00007FFF
    and	r6, r0
    b	.L_skip_2
    .ltorg
.L_skip:
    orr	r6, r3
.L_skip_2:
    ldr	r0, =0x00000FFF
    and	r0, r6
    sub	r0, #1
    cmp	r0, #101
    bls	.L_skip_3
    b	.L_case_2
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_5
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case_6
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_7
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_9
    .word .L_case_10
    .word .L_case_2
    .word .L_case_2
    .word .L_case_8
    .word .L_case_2
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case
.L_case_6:
    cmp	r2, #255
    beq	.L_skip_4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r2
    orr	r1, r0
    b	.L_skip_5
.L_skip_4:
    movs	r1, #255
.L_skip_5:
    add	r2, r1, #0
    movs	r1, #128
    lsl	r1, r1, #8
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_8
.L_case:
    cmp	r2, #255
    beq	.L_skip_9
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r2
    orr	r1, r0
    b	.L_skip_10
.L_skip_9:
    movs	r1, #255
.L_skip_10:
    add	r2, r1, #0
    b	.L_case_2
.L_case_7:
    cmp	r2, #255
    beq	.L_skip_11
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r2
    orr	r1, r0
    b	.L_skip_12
.L_skip_11:
    movs	r1, #255
.L_skip_12:
    add	r2, r1, #0
    cmp	r4, #255
    beq	.L_skip_13
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r4
    orr	r1, r0
    b	.L_skip_14
.L_skip_13:
    movs	r1, #255
.L_skip_14:
    add	r4, r1, #0
    cmp	r5, #255
    beq	.L_skip_15
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r5
    orr	r1, r0
    b	.L_skip_16
.L_skip_15:
    movs	r1, #255
.L_skip_16:
    add	r5, r1, #0
    b	.L_case_2
.L_case_8:
    cmp	r2, #255
    beq	.L_skip_17
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r2
    orr	r1, r0
    b	.L_skip_18
.L_skip_17:
    movs	r1, #255
.L_skip_18:
    add	r2, r1, #0
    cmp	r4, #255
    beq	.L_skip_19
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r4
    orr	r1, r0
    b	.L_skip_20
.L_case_9:
    ldrh	r2, [r7, #6]
    cmp	r2, #255
    beq	.L_skip_21
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r2
    orr	r1, r0
    b	.L_skip_22
.L_skip_21:
    movs	r1, #255
.L_skip_22:
    add	r2, r1, #0
    ldrh	r3, [r7, #4]
    cmp	r3, #255
    beq	.L_skip_19
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #1
    eor	r0, r1
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r3
    orr	r1, r0
    b	.L_skip_20
.L_skip_19:
    movs	r1, #255
.L_skip_20:
    add	r4, r1, #0
    b	.L_case_2
.L_case_10:
    ldrh	r2, [r7, #6]
    ldrh	r4, [r7, #4]
    ldrh	r0, [r7, #8]
    lsr	r1, r0, #8
    lsl	r0, r0, #24
    lsr	r5, r0, #16
    orr	r5, r1
    b	.L_case_2
.L_case_4:
    ldr	r0, =0x0000034F
    add	r1, r7, r0
    movs	r0, #16
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldrh	r0, [r7, #4]
    cmp	r0, #2
    beq	.L_skip_23
    cmp	r0, #2
    bgt	.L_skip_24
    cmp	r0, #1
    beq	.L_skip_25
    b	.L_case_2
    .ltorg
.L_skip_24:
    cmp	r0, #3
    beq	.L_skip_26
    b	.L_case_2
.L_skip_25:
    movs	r2, #2
    b	.L_case_2
.L_skip_23:
    movs	r2, #1
    b	.L_case_2
.L_skip_26:
    movs	r2, #3
    b	.L_case_2
.L_case_5:
    movs	r3, #255
    lsl	r3, r3, #8
    and	r3, r2
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    beq	.L_skip_27
    movs	r1, #128
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r2, r1
    orr	r0, r2
    orr	r0, r3
    lsl	r0, r0, #16
    b	.L_skip_28
.L_skip_27:
    orr	r3, r0
    lsl	r0, r3, #16
.L_skip_28:
    lsr	r0, r0, #16
    add	r2, r0, #0
    movs	r1, #128
    lsl	r1, r1, #8
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
.L_skip_7:
    ldr	r0, =0x00007FFF
    and	r4, r0
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    orr	r4, r1
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    b	.L_case_2
.L_case_3:
    movs	r3, #255
    lsl	r3, r3, #8
    and	r3, r2
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    beq	.L_skip_29
    movs	r1, #128
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r2, r1
    orr	r0, r2
    orr	r0, r3
    lsl	r0, r0, #16
    b	.L_skip_30
.L_skip_29:
    orr	r3, r0
    lsl	r0, r3, #16
.L_skip_30:
    lsr	r0, r0, #16
    add	r2, r0, #0
.L_case_2:
    ldr	r1, =0x000005D4
    add	r0, r7, r1
    strh	r6, [r0, #0]
    ldr	r3, =0x000005D6
    add	r0, r7, r3
    strh	r2, [r0, #0]
    add	r1, #4
    add	r0, r7, r1
    strh	r4, [r0, #0]
    add	r3, #4
    add	r0, r7, r3
    strh	r5, [r0, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
