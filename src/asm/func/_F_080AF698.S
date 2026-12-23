.file "_F_080AF698.S"
.thumb
F_080AF698:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    lsl	r0, r0, #21
    lsr	r4, r0, #21
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_unk_18D8_0
    add	r1, r2, r0
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #160
    lsl	r1, r1, #5
    add	r0, r2, r1
    movs	r1, #128
    bl	FastClearMemory
.L_skip:
    ldr	r0, =TextState
    movs	r1, #2
    ldrb	r2, [r0, #8]
    orr	r1, r2
    strb	r1, [r0, #8]
    movs	r0, #64
    movs	r1, #2
    movs	r2, #1
    movs	r3, #12
    bl	InitTextCanvasClip
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bhi	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_2
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_3
    ldr	r1, =SaveData
    add	r0, r6, #0
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r1, =card_name_offsets_lookup
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_4:
    add	r4, r1, r0
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_draw_entry
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    movs	r0, #1
    movs	r1, #2
    add	r2, r5, #0
    bl	CallFunctionBxR3
    add	r0, r4, #0
    bl	GetTextWidth
    lsl	r1, r0, #16
    lsr	r0, r1, #16
    cmp	r0, #189
    bls	.L_skip_5
    lsr	r1, r1, #19
    add	r1, #6
    movs	r0, #1
    bl	F_080AF4E8
    b	.L_skip_2
    .ltorg
.L_skip_5:
    movs	r0, #0
    movs	r1, #0
    bl	F_080AF4E8
.L_skip_2:
    ldr	r0, =VRAM + 0x9840
    movs	r1, #0
    bl	CopyTextToBg
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
