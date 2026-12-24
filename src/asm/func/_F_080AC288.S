.file "_F_080AC288.S"
.thumb
F_080AC288:
    push	{r4, r5, lr}
    sub	sp, #16
    ldr	r1, =str_deck_list
    mov	r0, sp
    bl	StrCopy
    movs	r4, #8
    ldr	r1, =TextState
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #8
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =0x0000200A
    movs	r0, #3
    movs	r1, #3
    mov	r3, sp
    bl	DrawText
    movs	r0, #3
    movs	r1, #3
    movs	r2, #11
    mov	r3, sp
    bl	DrawText
    ldr	r0, =VRAM + 0x80C0
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r2, =CardListScreen + 0x800
    movs	r3, #6
    movs	r1, #8
.L_loop:
    strh	r3, [r2, #0]
    add	r3, #1
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
    movs	r0, #32
    sub	r0, r0, r4
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldr	r5, =CardListScreen + 0x82C
    cmp	r4, #0
    ble	.L_skip
    add	r1, r4, #0
.L_loop_2:
    strh	r3, [r2, #0]
    add	r3, #1
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop_2
.L_skip:
    add	r0, r5, #0
    movs	r1, #16
.L_loop_3:
    bl	FastClearMemory
    add	r0, r5, #0
    add	r0, #64
    movs	r1, #16
    bl	FastClearMemory
    ldr	r1, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =0x00000FF6
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    bl	F_080BB120
    add	r1, r0, #0
    cmp	r1, #0
    bne	.L_skip_3
    mov	r0, sp
    strb	r1, [r0, #0]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    mov	r0, sp
    bl	StrCopy
    b	.L_skip_4
.L_skip_2:
    ldr	r2, =0x00000FF6
    add	r0, r5, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #2
    ldr	r0, =SaveData + SaveData_decks
    add	r1, r1, r0
    mov	r0, sp
    bl	StrCopy
.L_skip_4:
    mov	r1, sp
    movs	r0, #0
    strb	r0, [r1, #8]
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    mov	r0, sp
    bl	GetTextWidth
    add	r1, r0, #0
    add	r0, #9
    cmp	r0, #0
    bge	.L_skip_5
    add	r0, #7
.L_skip_5:
    asr	r4, r0, #3
    cmp	r4, #8
    ble	.L_skip_6
    movs	r4, #8
.L_skip_6:
    add	r0, r4, #0
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =0x0000200A
    movs	r0, #1
    movs	r1, #2
    mov	r3, sp
    bl	DrawText
    movs	r0, #1
    movs	r1, #2
    movs	r2, #11
    mov	r3, sp
    bl	DrawText
    ldr	r0, =VRAM + 0x82C0
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r2, =CardListScreen + 0x800
    movs	r0, #30
    sub	r0, r0, r4
    lsl	r0, r0, #1
    add	r2, r0, r2
    movs	r3, #22
    cmp	r4, #0
    ble	.L_skip_7
    add	r1, r4, #0
.L_loop_4:
    strh	r3, [r2, #0]
    add	r3, #1
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop_4
.L_skip_7:
    movs	r0, #32
    sub	r0, r0, r4
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldr	r0, =SysState
    cmp	r4, #0
    ble	.L_skip_8
    add	r1, r4, #0
.L_loop_5:
    strh	r3, [r2, #0]
    add	r3, #1
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop_5
.L_skip_8:
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_skip_9:
    add	sp, #16
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
