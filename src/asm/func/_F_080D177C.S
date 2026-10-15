.file "_F_080D177C.S"
.thumb
    push	{r4, lr}
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x000017AD
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #4
    bne	.L_skip_2
    ldr	r4, =CardListScreen
    ldr	r3, =0x00001818
    add	r4, r4, r3
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	F_080B986C
    movs	r0, #1
    ldrb	r3, [r4, #0]
    orr	r0, r3
    strb	r0, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    push	{lr}
    bl	F_080D1F54
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_3:
    movs	r0, #1
.L_return_2:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    ldr	r6, =CardListData
    ldr	r1, =0x0000E19C
    add	r0, r6, #0
    bl	FastClearMemory
    ldr	r5, =CardListScreen
    ldr	r1, =0x00001908
    add	r0, r5, #0
    bl	FastClearMemory
    movs	r0, #192
    lsl	r0, r0, #5
    add	r2, r5, r0
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    str	r1, [r2, #0]
    movs	r1, #0
    str	r1, [r0, #0]
    bl	F_080D2864
    bl	F_080D2914
    bl	F_080D2550
    cmp	r0, #1
    bgt	.L_skip_4
    ldr	r1, =UnkRam_0203B630
    ldr	r2, =0x000017A4
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_4:
    movs	r0, #47
    bl	F_080D2514
    ldr	r4, =UnkRam_0203B630
    movs	r2, #189
    lsl	r2, r2, #5
    add	r1, r4, r2
    strb	r0, [r1, #0]
    bl	F_080D2A2C
    ldr	r0, =0x00001810
    add	r1, r5, r0
    ldr	r0, =F_080D4A48 + 0xE5
    str	r0, [r1, #0]
    ldr	r2, =0x00001814
    add	r1, r5, r2
    ldr	r0, =F_080D4C44+1
    str	r0, [r1, #0]
    ldr	r0, =0x0000E189
    add	r2, r6, r0
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #56
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x000017A4
    add	r4, r4, r2
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r0, r1
    str	r0, [r4, #0]
    bl	F_080D55B8
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    .hword 0xB510
    bl	F_080D3BBC
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r3, r4, #0
    cmp	r4, #0
    beq	.L_skip_5
    ldr	r1, =CardListScreen
    ldr	r0, =0x00001818
    add	r1, r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FEFF
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_5:
    ldr	r1, =UnkRam_0203B630
    ldr	r0, =0x000017A5
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    bl	F_080B3884
    bl	F_080B002C
    bl	F_080D2BE8
    bl	F_080D5458
    add	r0, r4, #0
    b	.L_return_3
    .ltorg
.L_skip_6:
    add	r0, r3, #0
.L_return_3:
    pop	{r4}
    pop	{r1}
    bx	r1
