.file "_F_080E1F60.S"
.thumb
F_080E1F60:
.ifdef REGION_JP
    push	{r4, r5, r6, lr}
.else
    push	{r4, r5, r6, r7, lr}
.endif
    add	r5, r0, #0
    add	r4, r1, #0
    movs	r6, #0
.ifdef REGION_JP
    b	.L_jp
.else
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_return
    ldr	r7, =str_item_9
.endif
.L_loop_2:
    cmp	r0, #37
    bne	.L_skip
    ldrb	r0, [r4, #1]
    cmp	r0, #99
    bne	.L_skip
    add	r4, #2
.ifdef REGION_JP
    ldr	r1, =str_item_9
    movs	r2, #3
.else
    movs	r1, #3
.endif
.L_loop:
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r6, r0, #1
    add	r0, r6, #0
    sub	r0, #48
.ifdef REGION_JP
    ldrb	r3, [r4, #0]
    add	r6, r3, r0
    add	r4, #1
    sub	r2, #1
    cmp	r2, #0
.else
    ldrb	r2, [r4, #0]
    add	r6, r2, r0
    add	r4, #1
    sub	r1, #1
    cmp	r1, #0
.endif
    bge	.L_loop
    movs	r0, #0
    strb	r0, [r5, #0]
    add	r0, r5, #0
.ifndef REGION_JP
    add	r1, r7, #0
.endif
    bl	StrCat
    lsl	r0, r6, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
.ifdef REGION_JP
    ldr	r1, =card_name_offsets
.else
    ldr	r1, =card_name_offsets - 0x4
.endif
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
    add	r1, r1, r0
    add	r0, r5, #0
    bl	StrCat
    add	r0, r5, #0
.ifdef REGION_JP
    ldr	r1, =str_item_9 + 0x4
.else
    add	r1, r7, #0
.endif
    bl	StrCat
    add	r0, r5, #0
    add	r1, r4, #0
    bl	StrCat
    b	.L_return
    .ltorg
.L_skip:
    ldrb	r0, [r4, #0]
    strb	r0, [r5, #0]
    add	r4, #1
    add	r5, #1
.L_jp:
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_loop_2
.L_return:
.ifdef REGION_JP
    pop	{r4, r5, r6}
.else
    pop	{r4, r5, r6, r7}
.endif
    pop	{r0}
    bx	r0
