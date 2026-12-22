.file "_F_080B8244.S"
.thumb
F_080B8244:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r6, #0
    ldr	r1, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r2, r1, r0
    ldr	r3, =0x0000E189
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #3
    beq	.L_skip
    cmp	r0, #3
    bgt	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #4
    beq	.L_skip_4
    cmp	r0, #5
    beq	.L_skip_5
    b	.L_return
.L_skip_3:
    ldr	r7, =str_trunk
    ldrb	r2, [r2, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r2, =0x0000E18A
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    bl	F_080BB120
    add	r6, r0, #0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r3, =0x0000E18A
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, =UnkRam_02004AE8
    add	r6, r1, r0
.L_skip_7:
    movs	r0, #2
    mov	r8, r0
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r7, =str_main
.ifdef REGION_JP
    .hword 0x1C3E, 0x3608, 0x2202, 0x4690, 0xE00B
.else
    add	r6, r7, #6
    movs	r2, #2
    mov	r8, r2
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.endif
    .ltorg
.L_skip_4:
    ldr	r7, =str_select_card_3
    movs	r3, #1
    mov	r8, r3
    b	.L_skip_8
    .ltorg
.L_skip_5:
    movs	r0, #1
    bl	F_0808596C
    b	.L_return
.L_skip_8:
    ldr	r5, =CardListScreen + 0x800
    add	r0, r5, #0
    movs	r1, #16
    bl	FastClearMemory
    add	r0, r5, #0
    add	r0, #64
    movs	r1, #16
    bl	FastClearMemory
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip_9
    movs	r4, #8
    cmp	r0, #1
    bne	.L_skip_10
    movs	r4, #29
.L_skip_10:
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r0, r4, #0
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, =0x0000200A
    movs	r0, #1
    movs	r1, #2
    add	r3, r7, #0
    bl	F_080E03B8
    movs	r0, #1
    movs	r1, #2
    movs	r2, #11
    add	r3, r7, #0
    bl	F_080E03B8
    ldr	r0, =VRAM + 0x80C0
    movs	r1, #0
    bl	F_080E0A84
    add	r1, r5, #0
    movs	r2, #6
    cmp	r4, #0
    ble	.L_skip_11
    add	r0, r4, #0
.L_loop:
    strh	r2, [r1, #0]
    add	r2, #1
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop
.L_skip_11:
    movs	r0, #32
    sub	r0, r0, r4
    lsl	r0, r0, #1
    add	r1, r1, r0
    cmp	r4, #0
    ble	.L_skip_9
    add	r0, r4, #0
.L_loop_2:
    strh	r2, [r1, #0]
    add	r2, #1
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_9:
    ldr	r5, =CardListScreen + 0x82C
    add	r0, r5, #0
    movs	r1, #16
    bl	FastClearMemory
    add	r0, r5, #0
    add	r0, #64
    movs	r1, #16
    bl	FastClearMemory
    mov	r3, r8
    cmp	r3, #1
    bls	.L_skip_12
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r0, r6, #0
    bl	GetTextWidth
    add	r1, r0, #0
    add	r0, #9
    cmp	r0, #0
    bge	.L_skip_13
    add	r0, #7
.L_skip_13:
    asr	r4, r0, #3
    cmp	r4, #8
    ble	.L_skip_14
    movs	r4, #8
.L_skip_14:
    add	r0, r4, #0
    movs	r1, #2
    bl	F_080DEE70
    cmp	r6, #0
    beq	.L_skip_15
    ldr	r2, =0x0000200A
    movs	r0, #1
    movs	r1, #2
    add	r3, r6, #0
    bl	F_080E03B8
    movs	r0, #1
    movs	r1, #2
    movs	r2, #11
    add	r3, r6, #0
    bl	F_080E03B8
.L_skip_15:
    ldr	r0, =VRAM + 0x82C0
    movs	r1, #0
    bl	F_080E0A84
    add	r1, r5, #0
    sub	r1, #44
    movs	r0, #30
    sub	r0, r0, r4
    lsl	r0, r0, #1
    add	r1, r0, r1
    movs	r2, #22
    cmp	r4, #0
    ble	.L_skip_16
    add	r0, r4, #0
.L_loop_3:
    strh	r2, [r1, #0]
    add	r2, #1
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_3
.L_skip_16:
    movs	r0, #32
    sub	r0, r0, r4
    lsl	r0, r0, #1
    add	r1, r1, r0
    cmp	r4, #0
    ble	.L_skip_12
    add	r0, r4, #0
.L_loop_4:
    strh	r2, [r1, #0]
    add	r2, #1
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bne	.L_loop_4
.L_skip_12:
    ldr	r0, =SysState
    movs	r3, #242
    lsl	r3, r3, #1
    add	r1, r0, r3
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
