.file "_F_080C10B0.S"
.thumb
F_080C10B0:
    push	{r4, lr}
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1901
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    add	r2, r1, #0
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    bl	F_080C0BF0
    ldr	r1, =CardListScreen
    ldr	r3, =CardListScreen_unk_1902_0
    add	r2, r1, r3
    movs	r0, #0
    strb	r0, [r2, #0]
    ldr	r4, =CardListScreen_unk_1901
    add	r1, r1, r4
    movs	r0, #1
    strb	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r0, =0x00001902
    add	r3, r2, r0
    ldrb	r0, [r3, #0]
    add	r1, r0, #0
    cmp	r1, #8
    bls	.L_skip_3
    ldr	r1, =0x00001901
    add	r0, r2, r1
    movs	r2, #0
    movs	r1, #2
    strb	r1, [r0, #0]
    strb	r2, [r3, #0]
.L_loop:
    bl	F_080C0CB4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, #1
    strb	r0, [r3, #0]
    add	r0, r1, #0
    bl	F_080B0EB4
    b	.L_skip_2
.L_case_3:
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r4, r0, r2
    movs	r0, #32
    ldrh	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_4
    bl	F_080B21F4
    add	r2, r0, #0
    ldr	r1, =CardListScreen
    movs	r0, #193
    lsl	r0, r0, #5
    add	r1, r1, r0
    movs	r0, #31
    and	r2, r0
    movs	r0, #32
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r1, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    bl	F_080C0AA4
    movs	r0, #0
    bl	F_080E6D88
.L_skip_4:
    movs	r0, #16
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    bl	F_080B2254
    add	r2, r0, #0
    ldr	r1, =CardListScreen
    movs	r3, #193
    lsl	r3, r3, #5
    add	r1, r1, r3
    movs	r0, #31
    and	r2, r0
    movs	r0, #32
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r1, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    bl	F_080C0AA4
    movs	r0, #0
    bl	F_080E6D88
.L_skip_5:
    ldrh	r1, [r4, #0]
    movs	r3, #1
    and	r3, r1
    cmp	r3, #0
    beq	.L_skip_6
    ldr	r3, =UnkRam_02019DA8
    ldr	r2, =CardListScreen
    movs	r4, #193
    lsl	r4, r4, #5
    add	r0, r2, r4
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #25
    ldr	r0, =0xFFFFFC03
    ldrh	r4, [r3, #0]
    and	r0, r4
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =CardListScreen_unk_1902_0
    add	r1, r2, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r1, =CardListScreen_unk_1901
    add	r2, r2, r1
    movs	r0, #3
    strb	r0, [r2, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop
    ldr	r2, =UnkRam_02019DA8
    ldr	r0, =0xFFFFFC03
    ldrh	r4, [r2, #0]
    and	r0, r4
    movs	r1, #12
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_1902_0
    add	r1, r0, r2
    strb	r3, [r1, #0]
    ldr	r3, =CardListScreen_unk_1901
    add	r0, r0, r3
    movs	r1, #3
    strb	r1, [r0, #0]
    b	.L_loop
    .ltorg
.L_case_4:
    ldr	r0, =0x00001902
    add	r4, r2, r0
    ldrb	r1, [r4, #0]
    cmp	r1, #8
    bls	.L_skip_7
    movs	r0, #0
    strb	r0, [r4, #0]
    ldr	r3, =0x00001901
    add	r1, r2, r3
    movs	r0, #4
    strb	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_skip_7:
    movs	r0, #8
    ldrb	r1, [r4, #0]
    sub	r0, r0, r1
    bl	F_080B0EB4
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    b	.L_skip_2
.L_case_5:
    ldr	r3, =0x00001901
    add	r1, r2, r3
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r1, =UnkRam_02019DA8
    ldrh	r4, [r1, #0]
    lsl	r0, r4, #22
    lsr	r0, r0, #24
    add	r4, r1, #0
    cmp	r0, #1
    beq	.L_skip_8
    cmp	r0, #1
    bgt	.L_skip_9
    cmp	r0, #0
    beq	.L_skip_10
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    cmp	r0, #2
    beq	.L_skip_12
    b	.L_skip_11
.L_skip_10:
    movs	r0, #15
    ldrb	r1, [r4, #3]
    and	r0, r1
    movs	r1, #192
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #4]
    and	r0, r2
    b	.L_skip_13
.L_skip_12:
    movs	r0, #2
    bl	F_080E6D88
    movs	r0, #1
    b	.L_return
.L_skip_8:
    bl	F_080C0FCC
    movs	r0, #15
    ldrb	r3, [r4, #3]
    and	r0, r3
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #4]
    and	r0, r1
.L_skip_13:
    strb	r0, [r4, #4]
    movs	r0, #1
    bl	F_080E6D88
    b	.L_skip_2
.L_skip_11:
    movs	r0, #15
    ldrb	r2, [r4, #3]
    and	r0, r2
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    strb	r0, [r4, #4]
    movs	r0, #2
    bl	F_080E6D88
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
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
    ldr	r1, =BaseMemoryAddr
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
    ldr	r0, =card_name_offsets - 0x4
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
    bl	F_080E03B8
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip_17
    ldr	r1, =BaseMemoryAddr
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
    ldr	r0, =card_name_offsets - 0x4
    add	r0, r4, r0
    ldr	r1, [r0, #0]
    ldr	r0, =card_names
.L_skip_18:
    add	r3, r1, r0
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #10
    bl	F_080E03B8
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
