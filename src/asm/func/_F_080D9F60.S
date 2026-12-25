.file "_F_080D9F60.S"
.thumb
F_080D9F60:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =ShopState
    ldr	r0, =UnkRam_0203B5B3
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #2
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    add	r0, r4, #0
    add	r0, #114
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    bl	PulseChosenPalette
    bl	DrawChosenAndNeighbors
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r7, =sine_table
    lsl	r1, r1, #24
    lsr	r1, r1, #27
    movs	r2, #116
    add	r2, r2, r4
    mov	sl, r2
    movs	r0, #31
    ldrb	r3, [r2, #0]
    and	r0, r3
    lsl	r0, r0, #5
    orr	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r7
    ldrh	r1, [r1, #0]
    movs	r5, #44
    add	r2, r1, #0
    mul	r2, r5
    lsl	r2, r2, #16
    lsl	r0, r0, #2
    add	r0, #64
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #19
    movs	r6, #50
    mov	r9, r6
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    lsl	r0, r0, #16
    lsr	r3, r2, #24
    lsr	r2, r1, #24
    lsr	r5, r0, #24
    movs	r0, #76
    sub	r6, r0, r3
    movs	r0, #80
    sub	r1, r0, r2
    add	r4, #114
    mov	r8, r4
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #29
    lsr	r0, r0, #30
    add	r3, r0, #3
    add	r2, r3, #0
    asr	r2, r2, #2
    lsl	r2, r2, #2
    sub	r2, r3, r2
    movs	r4, #100
    sub	r3, r4, r5
    add	r0, r6, #0
    bl	DrawPackArt
    ldr	r3, =UnkRam_0203B5B3
    ldrb	r3, [r3, #0]
    lsr	r0, r3, #3
    movs	r1, #31
    mov	r5, sl
    ldrb	r5, [r5, #0]
    and	r1, r5
    lsl	r1, r1, #5
    orr	r1, r0
    lsl	r0, r1, #2
    add	r0, #64
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    movs	r6, #44
    add	r2, r0, #0
    mul	r2, r6
    lsl	r2, r2, #16
    lsl	r1, r1, #2
    add	r1, r1, r7
    ldrh	r0, [r1, #0]
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #19
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    lsl	r0, r0, #16
    lsr	r3, r2, #24
    lsr	r2, r1, #24
    lsr	r5, r0, #24
    movs	r6, #76
    sub	r0, r6, r3
    add	r1, r2, #0
    add	r1, #80
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r2, r3, #29
    lsr	r2, r2, #30
    sub	r4, r4, r5
    add	r3, r4, #0
    bl	DrawPackArt
    ldr	r4, =UnkRam_0203B5B3
    ldrb	r4, [r4, #0]
    lsr	r1, r4, #3
    movs	r0, #31
    mov	r5, sl
    ldrb	r5, [r5, #0]
    and	r0, r5
    lsl	r0, r0, #5
    orr	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r7
    ldrh	r3, [r1, #0]
    lsl	r2, r3, #2
    add	r2, r2, r3
    lsl	r2, r2, #18
    lsl	r0, r0, #2
    add	r0, #64
    add	r0, r0, r7
    ldrh	r6, [r0, #0]
    lsl	r1, r6, #3
    sub	r1, r1, r6
    lsl	r1, r1, #19
    mov	r0, r9
    mul	r0, r3
    lsl	r0, r0, #16
    lsr	r3, r2, #24
    lsr	r2, r1, #24
    lsr	r5, r0, #24
    cmp	r5, #44
    bhi	.L_skip_5
    add	r4, r3, #0
    add	r4, #76
    add	r1, r2, #0
    add	r1, #80
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #29
    lsr	r0, r0, #30
    add	r3, r0, #1
    add	r2, r3, #0
    asr	r2, r2, #2
    lsl	r2, r2, #2
    sub	r2, r3, r2
    mov	r6, r9
    sub	r3, r6, r5
    add	r0, r4, #0
    bl	DrawPackArt
.L_skip_5:
    ldr	r2, =sine_table
    ldr	r4, =ShopState
    movs	r0, #115
    add	r0, r0, r4
    mov	r8, r0
    ldrb	r1, [r0, #0]
    lsr	r0, r1, #3
    add	r6, r4, #0
    add	r6, #116
    movs	r7, #31
    add	r1, r7, #0
    ldrb	r3, [r6, #0]
    and	r1, r3
    lsl	r1, r1, #5
    orr	r1, r0
    lsl	r0, r1, #2
    add	r0, #64
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #18
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrh	r5, [r1, #0]
    lsl	r2, r5, #3
    sub	r2, r2, r5
    lsl	r2, r2, #19
    movs	r1, #50
    mov	ip, r1
    mov	r5, ip
    mul	r5, r0
    add	r0, r5, #0
    lsl	r0, r0, #16
    lsr	r3, r3, #24
    lsr	r2, r2, #24
    lsr	r5, r0, #24
    cmp	r5, #44
    bhi	.L_skip_6
    add	r0, r3, #0
    add	r0, #76
    movs	r1, #80
    sub	r1, r1, r2
    add	r2, r4, #0
    add	r2, #114
    ldrb	r2, [r2, #0]
    lsl	r2, r2, #29
    lsr	r2, r2, #30
    add	r2, #2
    movs	r3, #3
    and	r2, r3
    mov	r3, ip
    sub	r5, r3, r5
    add	r3, r5, #0
    bl	DrawPackArt
.L_skip_6:
    mov	r5, r8
    ldrb	r3, [r5, #0]
    lsr	r0, r3, #3
    add	r1, r7, #0
    ldrb	r2, [r6, #0]
    and	r1, r2
    lsl	r1, r1, #5
    orr	r1, r0
    add	r1, #1
    add	r0, r1, #0
    and	r0, r7
    lsl	r0, r0, #3
    movs	r2, #7
    and	r2, r3
    orr	r2, r0
    strb	r2, [r5, #0]
    lsr	r1, r1, #5
    and	r1, r7
    movs	r0, #32
    neg	r0, r0
    ldrb	r3, [r6, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #0]
    lsl	r2, r2, #24
    lsr	r2, r2, #27
    add	r0, r7, #0
    ldrb	r6, [r6, #0]
    and	r0, r6
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r0, #15
    bhi	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    add	r4, #114
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #29
    lsr	r1, r0, #30
    add	r2, r1, #3
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r7, =sine_table
    lsl	r1, r1, #24
    lsr	r1, r1, #27
    movs	r5, #116
    add	r5, r5, r4
    mov	sl, r5
    movs	r0, #31
    ldrb	r6, [r5, #0]
    and	r0, r6
    lsl	r0, r0, #5
    orr	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r7
    ldrh	r1, [r1, #0]
    movs	r3, #44
    add	r2, r1, #0
    mul	r2, r3
    lsl	r2, r2, #16
    lsl	r0, r0, #2
    add	r0, #64
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #19
    movs	r5, #50
    mov	r9, r5
    mov	r6, r9
    mul	r6, r0
    add	r0, r6, #0
    lsl	r0, r0, #16
    lsr	r3, r2, #24
    lsr	r2, r1, #24
    lsr	r5, r0, #24
    movs	r0, #76
    sub	r1, r0, r3
    add	r6, r2, #0
    add	r6, #80
    add	r4, #114
    mov	r8, r4
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #29
    lsr	r0, r0, #30
    add	r3, r0, #1
    add	r2, r3, #0
    asr	r2, r2, #2
    lsl	r2, r2, #2
    sub	r2, r3, r2
    movs	r4, #100
    sub	r3, r4, r5
    add	r0, r1, #0
    add	r1, r6, #0
    bl	DrawPackArt
    ldr	r3, =UnkRam_0203B5B3
    ldrb	r3, [r3, #0]
    lsr	r0, r3, #3
    movs	r1, #31
    mov	r5, sl
    ldrb	r5, [r5, #0]
    and	r1, r5
    lsl	r1, r1, #5
    orr	r1, r0
    lsl	r0, r1, #2
    add	r0, #64
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    movs	r6, #44
    add	r2, r0, #0
    mul	r2, r6
    lsl	r2, r2, #16
    lsl	r1, r1, #2
    add	r1, r1, r7
    ldrh	r0, [r1, #0]
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #19
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    lsl	r0, r0, #16
    lsr	r3, r2, #24
    lsr	r2, r1, #24
    lsr	r5, r0, #24
    movs	r6, #76
    sub	r0, r6, r3
    movs	r3, #80
    sub	r1, r3, r2
    mov	r6, r8
    ldrb	r6, [r6, #0]
    lsl	r2, r6, #29
    lsr	r2, r2, #30
    sub	r4, r4, r5
    add	r3, r4, #0
    bl	DrawPackArt
    ldr	r0, =UnkRam_0203B5B3
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #3
    movs	r0, #31
    mov	r2, sl
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r7
    ldrh	r3, [r1, #0]
    lsl	r2, r3, #2
    add	r2, r2, r3
    lsl	r2, r2, #18
    lsl	r0, r0, #2
    add	r0, #64
    add	r0, r0, r7
    ldrh	r4, [r0, #0]
    lsl	r1, r4, #3
    sub	r1, r1, r4
    lsl	r1, r1, #19
    mov	r0, r9
    mul	r0, r3
    lsl	r0, r0, #16
    lsr	r3, r2, #24
    lsr	r2, r1, #24
    lsr	r5, r0, #24
    cmp	r5, #44
    bhi	.L_skip_10
    add	r4, r3, #0
    add	r4, #76
    movs	r6, #80
    sub	r1, r6, r2
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #29
    lsr	r0, r0, #30
    add	r3, r0, #3
    add	r2, r3, #0
    asr	r2, r2, #2
    lsl	r2, r2, #2
    sub	r2, r3, r2
    mov	r6, r9
    sub	r3, r6, r5
    add	r0, r4, #0
    bl	DrawPackArt
.L_skip_10:
    ldr	r2, =sine_table
    ldr	r4, =ShopState
    movs	r0, #115
    add	r0, r0, r4
    mov	r8, r0
    ldrb	r1, [r0, #0]
    lsr	r0, r1, #3
    add	r6, r4, #0
    add	r6, #116
    movs	r7, #31
    add	r1, r7, #0
    ldrb	r3, [r6, #0]
    and	r1, r3
    lsl	r1, r1, #5
    orr	r1, r0
    lsl	r0, r1, #2
    add	r0, #64
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #18
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrh	r5, [r1, #0]
    lsl	r2, r5, #3
    sub	r2, r2, r5
    lsl	r2, r2, #19
    movs	r1, #50
    mov	ip, r1
    mov	r5, ip
    mul	r5, r0
    add	r0, r5, #0
    lsl	r0, r0, #16
    lsr	r3, r3, #24
    lsr	r2, r2, #24
    lsr	r5, r0, #24
    cmp	r5, #44
    bhi	.L_skip_11
    add	r0, r3, #0
    add	r0, #76
    add	r1, r2, #0
    add	r1, #80
    add	r2, r4, #0
    add	r2, #114
    ldrb	r2, [r2, #0]
    lsl	r2, r2, #29
    lsr	r2, r2, #30
    add	r2, #2
    movs	r3, #3
    and	r2, r3
    mov	r3, ip
    sub	r5, r3, r5
    add	r3, r5, #0
    bl	DrawPackArt
.L_skip_11:
    mov	r5, r8
    ldrb	r3, [r5, #0]
    lsr	r0, r3, #3
    add	r1, r7, #0
    ldrb	r2, [r6, #0]
    and	r1, r2
    lsl	r1, r1, #5
    orr	r1, r0
    add	r1, #1
    add	r0, r1, #0
    and	r0, r7
    lsl	r0, r0, #3
    movs	r2, #7
    and	r2, r3
    orr	r2, r0
    strb	r2, [r5, #0]
    lsr	r1, r1, #5
    and	r1, r7
    movs	r0, #32
    neg	r0, r0
    ldrb	r3, [r6, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #0]
    lsl	r2, r2, #24
    lsr	r2, r2, #27
    add	r0, r7, #0
    ldrb	r6, [r6, #0]
    and	r0, r6
    lsl	r0, r0, #5
    orr	r0, r2
    cmp	r0, #15
    bls	.L_skip_8
    add	r4, #114
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #29
    lsr	r1, r0, #30
    add	r2, r1, #1
.L_skip_9:
    add	r0, r2, #0
    asr	r0, r0, #2
    lsl	r0, r0, #2
    sub	r0, r2, r0
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #1
    movs	r1, #7
    neg	r1, r1
    and	r1, r3
    orr	r1, r0
    strb	r1, [r4, #0]
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #1
    b	.L_return
.L_skip_12:
    ldr	r2, =ShopState
    add	r3, r2, #0
    add	r3, #115
    movs	r0, #7
    neg	r0, r0
    ldrb	r4, [r3, #0]
    and	r0, r4
    movs	r1, #7
    and	r0, r1
    strb	r0, [r3, #0]
    add	r1, r2, #0
    add	r1, #116
    movs	r0, #32
    neg	r0, r0
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
    add	r2, #112
    ldrh	r6, [r2, #0]
    lsl	r1, r6, #19
    lsr	r1, r1, #26
    lsl	r1, r1, #1
    movs	r0, #127
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #26
    bl	ShowPackName
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
