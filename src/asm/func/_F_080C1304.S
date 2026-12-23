.file "_F_080C1304.S"
.thumb
F_080C1304:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    ldr	r0, [r2, #0]
    lsl	r0, r0, #21
    lsr	r2, r0, #21
    cmp	r5, #3
    bls	.L_skip_14
    add	r0, r5, #0
    add	r0, #13
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_14:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_15
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r0, =card_name_offsets_jp
    lsl	r2, r2, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =card_name_offsets_lookup
    lsl	r2, r2, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_16:
    add	r3, r1, r0
    add	r4, r2, #0
    add	r0, r5, #0
    add	r1, r6, #0
    ldr	r2, =0x0000200B
    bl	DrawText
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_17
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r0, =card_name_offsets_jp
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_18
    .ltorg
.L_skip_17:
    ldr	r0, =card_name_offsets_lookup
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_18:
    add	r3, r1, r0
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #10
    bl	DrawText
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
