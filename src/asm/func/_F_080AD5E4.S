.file "_F_080AD5E4.S"
.thumb
F_080AD5E4:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    ldr	r0, [r2, #0]
    lsl	r0, r0, #21
    lsr	r4, r0, #21
    add	r0, r4, #0
    bl	GetCardLimit
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    movs	r3, #11
    ldr	r1, =CardListData
    ldr	r0, =0x0000E189
    add	r1, r1, r0
    movs	r0, #120
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #8
    bne	.L_skip_4
    cmp	r2, #0
    beq	.L_skip_4
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_4:
    lsl	r0, r3, #24
    lsr	r5, r0, #24
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r5, r0
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_5
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =card_name_offsets_jp
    lsl	r2, r4, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r0, =card_name_offsets_lookup
    lsl	r2, r4, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_6:
    add	r3, r1, r0
    add	r4, r2, #0
    add	r0, r7, #0
    add	r1, r6, #0
    add	r2, r5, #0
    bl	DrawText
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_7
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =card_name_offsets_jp
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_8
    .ltorg
.L_skip_7:
    ldr	r0, =card_name_offsets_lookup
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_8:
    add	r3, r1, r0
    add	r0, r7, #0
    add	r1, r6, #0
    movs	r2, #10
    bl	DrawText
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
