.file "replaceCardnameInTemplate.S"
.thumb
ReplaceCardnameInTemplate:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r0
    add	r7, r1, #0
    add	r6, r2, #0
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r9, r3
    movs	r0, #0
    mov	r8, r0
    b	.L_skip
.L_loop_3:
    ldrb	r0, [r7, #0]
    cmp	r0, #36
    beq	.L_skip_2
    cmp	r0, #37
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    add	r7, #1
    ldrb	r1, [r7, #0]
    add	r2, r1, #0
    sub	r2, #48
    add	r0, r1, #0
    sub	r0, #49
    cmp	r0, #3
    bls	.L_skip_5
    cmp	r2, #5
    bne	.L_skip_6
    mov	r1, sl
    ldrh	r4, [r1, #10]
    b	.L_skip_7
.L_skip_6:
    add	r0, r1, #0
    sub	r0, #54
    cmp	r0, #2
    bhi	.L_skip_8
.L_skip_5:
    lsl	r0, r2, #1
    add	r0, sl
    ldrh	r4, [r0, #0]
    b	.L_skip_7
.L_skip_8:
    movs	r4, #0
.L_skip_7:
    add	r7, #1
    mov	r0, r9
    cmp	r0, #1
    bne	.L_skip_9
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r0, r6, #0
    ldr	r1, =L_08017D7100 + 0x34
    bl	F_080E1E20
    add	r6, #2
    movs	r1, #2
    add	r8, r1
.L_skip_9:
    ldr	r0, =0x000003E7
    cmp	r4, r0
    bhi	.L_skip_10
    cmp	r4, #9
    bhi	.L_skip_11
    ldr	r1, =type_ptr_table_main + 0x64
    lsl	r0, r4, #2
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    add	r0, r4, #0
    sub	r0, #100
    cmp	r0, #29
    bhi	.L_skip_13
    ldr	r1, =type_ptr_table_main
    lsl	r0, r0, #2
.L_skip_12:
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_14
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	F_080DD72C
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_15
    .ltorg
.L_skip_14:
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	F_080DD72C
    ldr	r1, =card_name_offsets - 0x4
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_15:
    add	r5, r1, r0
    b	.L_skip_13
    .ltorg
.L_loop:
    strb	r0, [r6, #0]
    add	r5, #1
    add	r6, #1
.L_skip_13:
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_loop
    b	.L_skip_16
.L_skip_2:
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #5
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r1
    lsl	r4, r0, #3
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    movs	r0, #100
    mul	r0, r1
    add	r4, r4, r0
    add	r7, #1
    ldrb	r1, [r7, #0]
    sub	r1, #48
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r4, r4, r0
    add	r7, #1
    add	r0, r4, #0
    sub	r0, #48
    ldrb	r1, [r7, #0]
    add	r4, r1, r0
    mov	r0, r9
    cmp	r0, #1
    bne	.L_skip_17
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r0, r6, #0
    ldr	r1, =L_08017D7100 + 0x34
    bl	F_080E1E20
    add	r6, #2
    movs	r1, #2
    add	r8, r1
.L_skip_17:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_18
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	F_080DD72C
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names_jp
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	F_080DD72C
    ldr	r1, =card_name_offsets - 0x4
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_19:
    add	r5, r1, r0
    b	.L_skip_20
    .ltorg
.L_loop_2:
    strb	r0, [r6, #0]
    add	r5, #1
    add	r6, #1
.L_skip_20:
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_16:
    add	r0, r5, #0
    bl	StringLength
    add	r8, r0
    mov	r0, r9
    cmp	r0, #1
    bne	.L_skip
    movs	r0, #0
    strb	r0, [r6, #0]
    add	r0, r6, #0
    ldr	r1, =L_08017D7100 + 0x38
    bl	F_080E1E20
    add	r6, #2
    movs	r1, #2
    add	r8, r1
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    strb	r0, [r6, #0]
    add	r7, #1
    add	r6, #1
    movs	r0, #1
    add	r8, r0
.L_skip:
    ldrb	r0, [r7, #0]
    cmp	r0, #0
    beq	.L_skip_21
    b	.L_loop_3
.L_skip_21:
    movs	r0, #0
    strb	r0, [r6, #0]
    movs	r1, #1
    add	r8, r1
    mov	r0, r8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
