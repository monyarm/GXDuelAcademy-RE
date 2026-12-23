.file "_F_080D4B2C.S"
.thumb
F_080D4B2C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    ldr	r2, [r2, #0]
    lsl	r0, r2, #21
    lsr	r3, r0, #21
    lsl	r0, r2, #13
    cmp	r0, #0
    bge	.L_skip_10
    lsl	r0, r2, #11
    lsr	r0, r0, #30
    add	r0, #1
    b	.L_skip_11
.L_skip_10:
    movs	r0, #0
.L_skip_11:
    add	r5, r0, #0
    movs	r7, #15
    cmp	r6, #3
    bls	.L_skip_12
    add	r0, r6, #0
    add	r0, #64
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_12:
    cmp	r5, #2
    beq	.L_skip_13
    cmp	r5, #2
    bgt	.L_skip_14
    cmp	r5, #1
    beq	.L_skip_15
    b	.L_skip_16
.L_skip_14:
    cmp	r5, #3
    beq	.L_skip_17
    cmp	r5, #4
    beq	.L_skip_18
    b	.L_skip_16
.L_skip_15:
    movs	r7, #2
    b	.L_skip_16
.L_skip_13:
    movs	r7, #9
    b	.L_skip_16
.L_skip_17:
    movs	r7, #10
    b	.L_skip_16
.L_skip_18:
    movs	r7, #6
.L_skip_16:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_19
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =card_name_offsets_jp
    lsl	r2, r3, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r0, =card_name_offsets_lookup
    lsl	r2, r3, #2
    add	r0, r2, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_20:
    add	r3, r1, r0
    add	r4, r2, #0
    add	r0, r6, #0
    mov	r1, r8
    ldr	r2, =0x00002001
    bl	DrawText
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_21
    ldr	r1, =SaveData
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r0, =card_name_offsets_jp
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldr	r0, =card_name_offsets_lookup
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_22:
    add	r3, r1, r0
    add	r0, r6, #0
    mov	r1, r8
    add	r2, r7, #0
    bl	DrawText
    cmp	r5, #4
    bgt	.L_return
    cmp	r5, #3
    blt	.L_return
    bl	F_080D4A48
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
