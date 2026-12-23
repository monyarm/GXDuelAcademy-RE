.file "runSelectScreen.S"
.thumb
RunSelectScreen:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =DuelState
    ldrb	r0, [r1, #10]
    lsr	r6, r0, #7
    add	r7, r6, #0
    movs	r2, #127
    add	r5, r2, #0
    and	r5, r0
    ldrh	r1, [r1, #10]
    lsr	r1, r1, #8
    movs	r4, #1
    and	r4, r6
    lsl	r4, r4, #7
    add	r0, r5, #0
    and	r0, r2
    orr	r4, r0
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    lsl	r1, r1, #8
    orr	r4, r1
    add	r0, r4, #0
    bl	GetCardAtPlace
    add	r0, r4, #0
    bl	PlaceToCursor
    lsl	r2, r0, #16
    lsr	r4, r2, #16
    cmp	r5, #15
    bne	.L_skip
    ldr	r3, =DuelFieldState
    lsr	r0, r2, #24
    add	r1, r3, #0
    add	r1, #41
    strb	r0, [r1, #0]
    ldr	r2, =Duelist
    ldr	r0, =DUELIST_SIZE
    add	r1, r6, #0
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #10
    bls	.L_skip_2
    lsl	r0, r4, #24
    lsr	r2, r0, #24
    add	r0, r3, #0
    add	r0, #43
    add	r0, r6, r0
    ldrb	r1, [r0, #0]
    cmp	r1, r2
    bls	.L_skip_3
    add	r1, r2, #0
    movs	r2, #0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    add	r0, r1, #0
    add	r0, #9
    cmp	r0, r2
    bge	.L_skip_5
    add	r0, r2, #0
    sub	r0, #9
    lsl	r0, r0, #24
    lsr	r1, r0, #24
    movs	r2, #9
    b	.L_skip_4
.L_skip_5:
    sub	r0, r2, r1
    lsl	r0, r0, #24
    lsr	r2, r0, #24
.L_skip_4:
    add	r0, r3, #0
    add	r0, #43
    add	r0, r7, r0
    strb	r1, [r0, #0]
    add	r0, r3, #0
    add	r0, #42
    strb	r2, [r0, #0]
    b	.L_skip_6
.L_skip_2:
    add	r0, r3, #0
    add	r0, #43
    add	r0, r7, r0
    movs	r1, #0
    strb	r1, [r0, #0]
    add	r0, r3, #0
    add	r0, #42
    strb	r4, [r0, #0]
    b	.L_skip_6
.L_skip:
    ldr	r1, =DuelFieldState
    add	r0, r1, #0
    add	r0, #40
    strb	r4, [r0, #0]
    lsr	r0, r2, #24
    add	r2, r1, #0
    add	r2, #41
    strb	r0, [r2, #0]
    add	r3, r1, #0
.L_skip_6:
    movs	r0, #6
    ldrb	r1, [r3, #3]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r1, =UnkRam_02028234
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_7:
    ldr	r1, =UnkRam_02028240
    movs	r0, #1
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =0x0000FFFD
    ldrh	r1, [r3, #4]
    and	r0, r1
    strh	r0, [r3, #4]
    ldr	r1, =DuelState
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #1]
    and	r0, r2
    strb	r0, [r1, #1]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
