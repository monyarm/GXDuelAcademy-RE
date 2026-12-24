.file "drawPdaDuelists.S"
.thumb
DrawPdaDuelists:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =PdaScreen
    movs	r0, #96
    ldrb	r1, [r4, #1]
    and	r0, r1
    cmp	r0, #96
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r0, #32
    beq	.L_skip_2
    movs	r0, #20
    bl	SlidePda
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r0, [r4, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #26
    cmp	r0, #19
    bls	.L_skip_3
    b	.L_skip_4
.L_skip_2:
    movs	r6, #1
    ldr	r0, [r4, #0]
    ldr	r1, =~PdaScreen_slide_distance_MASK
    and	r0, r1
    str	r0, [r4, #0]
.L_skip_3:
    ldr	r0, =PdaScreen
    ldr	r0, [r0, #0]
    movs	r1, #252
    lsl	r1, r1, #13
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r2, =pda_duelist_positions
    ldr	r0, =PdaDuelistsScreen
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #28
    lsr	r0, r1, #27
    add	r0, r0, r2
    ldrb	r4, [r0, #0]
    add	r4, #142
    lsr	r1, r1, #27
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #8
    add	r1, r0, #0
    add	r1, #34
    lsl	r0, r1, #16
    orr	r4, r0
    ldr	r2, =0x0000E394
    add	r0, r4, #0
    movs	r1, #128
    bl	AddOamEntry
.L_skip_5:
    movs	r5, #0
    ldr	r7, =pda_duelist_positions
.L_loop:
    lsl	r3, r5, #1
    ldr	r0, =PdaScreen
    ldr	r2, [r0, #0]
    lsl	r2, r2, #11
    lsr	r1, r2, #26
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #1
    add	r0, r3, r0
    add	r0, r0, r7
    ldrb	r4, [r0, #0]
    add	r4, #143
    add	r2, r1, #0
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #1
    add	r3, r3, r0
    add	r3, r3, r7
    ldrh	r3, [r3, #0]
    lsr	r0, r3, #8
    add	r1, r0, #0
    add	r1, #35
    cmp	r6, #0
    beq	.L_skip_6
    ldr	r0, =PdaDuelistsScreen
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    bne	.L_skip_6
    lsl	r1, r1, #16
    orr	r1, r4
    add	r0, r5, #0
    cmp	r5, #0
    bge	.L_skip_7
    add	r0, r5, #3
.L_skip_7:
    asr	r0, r0, #2
    lsl	r2, r0, #2
    sub	r2, r5, r2
    lsl	r2, r2, #19
    lsr	r2, r2, #16
    lsl	r0, r0, #3
    add	r0, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #11
    add	r2, r2, r0
    add	r2, #8
    lsl	r2, r2, #15
    lsr	r2, r2, #16
    add	r0, r1, #0
    movs	r1, #128
    bl	AddOamEntry8bpp
    b	.L_skip_8
    .ltorg
.L_skip_6:
    lsl	r1, r1, #16
    orr	r1, r4
    add	r0, r5, #0
    cmp	r5, #0
    bge	.L_skip_9
    add	r0, r5, #3
.L_skip_9:
    asr	r0, r0, #2
    lsl	r2, r0, #2
    sub	r2, r5, r2
    lsl	r2, r2, #19
    lsr	r2, r2, #16
    lsl	r0, r0, #19
    lsr	r0, r0, #11
    add	r2, r2, r0
    add	r2, #8
    lsl	r2, r2, #15
    lsr	r2, r2, #16
    add	r0, r1, #0
    movs	r1, #128
    bl	AddOamEntry8bpp
.L_skip_8:
    add	r5, #1
    cmp	r5, #6
    ble	.L_loop
.L_skip_4:
    add	r0, r6, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    push	{lr}
    lsl	r0, r0, #16
    ldr	r1, =pda_duelist_positions
    ldrb	r3, [r1, #0]
    add	r3, #143
    ldrh	r1, [r1, #0]
    lsr	r1, r1, #8
    add	r1, #35
    lsl	r1, r1, #16
    orr	r3, r1
    movs	r2, #192
    lsl	r2, r2, #10
    and	r2, r0
    lsr	r2, r2, #13
    lsr	r0, r0, #18
    lsl	r0, r0, #3
    add	r0, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #11
    add	r2, r2, r0
    add	r2, #8
    lsl	r2, r2, #15
    lsr	r2, r2, #16
    add	r0, r3, #0
    movs	r1, #128
    bl	AddOamEntry8bpp
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
