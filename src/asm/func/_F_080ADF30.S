.file "_F_080ADF30.S"
.thumb
F_080ADF30:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r1, =card_name_offsets_lookup
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_2:
    add	r5, r1, r0
    ldr	r1, =TextState
    add	r4, r1, #0
    add	r4, #44
    movs	r0, #1
    ldrb	r2, [r4, #0]
    orr	r0, r2
    strb	r0, [r4, #0]
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #4
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r2, =0x00002008
    movs	r0, #1
    movs	r1, #3
    add	r3, r5, #0
    bl	F_080ADE9C
    movs	r0, #1
    movs	r1, #3
    movs	r2, #7
    add	r3, r5, #0
    bl	F_080ADE9C
    ldr	r0, =OBJ_VRAM + 0x1400
    movs	r1, #0
    bl	CopyTextToBg
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
