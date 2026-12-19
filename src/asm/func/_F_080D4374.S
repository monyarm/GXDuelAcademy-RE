.file "_F_080D4374.S"
.thumb
F_080D4374:
    push	{r4, r5, lr}
    ldr	r5, =CardListData
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x000017AC
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #4
    bls	.L_skip
    .hword 0xE0E4   @ b.n	0x80d4550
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
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_18DE_0
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_3
    .hword 0xE0C6   @ b.n	0x80d4550
.L_skip_3:
    ldr	r3, =CardListScreen_unk_1818_0
    add	r0, r1, r3
    movs	r1, #2
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    bl	F_080D1958
    cmp	r0, #0
    bne	.L_skip_4
    .hword 0xE0BA   @ b.n	0x80d4550
.L_skip_4:
    ldr	r3, =REG_IME
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r4, #1
    strh	r4, [r3, #0]
    ldr	r3, =CardListHalf_unk_70C0_0
    add	r0, r5, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #0
    bl	GetCardListCard
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r3, =BaseMemoryAddr
    sub	r2, r0, #1
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r3, #8
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    bl	F_0808C658
    movs	r0, #0
    bl	F_080B8B58
    ldr	r1, =UnkRam_0203B630
    ldr	r0, =0x000017A5
    add	r2, r1, r0
    movs	r0, #1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    ldr	r0, =0x000017AC
    add	r1, r1, r0
    strb	r4, [r1, #0]
    .hword 0xE08E   @ b.n	0x80d4550
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    bl	F_0808CBF4
    cmp	r0, #0
    .hword 0xD073   @ beq.n	0x80d4550
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x000017AC
    add	r0, r0, r1
    movs	r1, #2
    strb	r1, [r0, #0]
    .hword 0xE06D   @ b.n	0x80d4550
    .ltorg
.L_case_3:
    bl	F_0808CC3C
    cmp	r0, #0
    .hword 0xD065   @ beq.n	0x80d4550
    ldr	r0, =UnkRam_0203B630
    ldr	r2, =0x000017AC
    add	r0, r0, r2
    movs	r1, #3
    strb	r1, [r0, #0]
    .hword 0xE05F   @ b.n	0x80d4550
    .ltorg
.L_case_4:
    movs	r0, #0
    bl	F_0808CEF8
    cmp	r0, #0
    .hword 0xD056   @ beq.n	0x80d4550
    ldr	r2, =CardListScreen
    ldr	r3, =CardListScreen_unk_18D8_0
    add	r1, r2, r3
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =CardListScreen_unk_18DA
    add	r0, r2, r1
    ldrb	r1, [r0, #0]
    movs	r0, #1
    bl	F_080AF4E8
.L_skip_5:
    bl	F_080D55B8
    movs	r0, #0
    bl	F_080B8B58
    ldr	r0, =UnkRam_0203B630
    ldr	r2, =0x000017AC
    add	r0, r0, r2
    movs	r1, #4
    strb	r1, [r0, #0]
    .hword 0xE03D   @ b.n	0x80d4550
    .ltorg
.L_case_5:
    bl	F_080D177C
    cmp	r0, #0
    beq	.L_skip_6
    bl	F_080D4984
    ldr	r1, =CardListScreen
    ldr	r3, =CardListScreen_unk_1818_0
    add	r1, r1, r3
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #5
    bl	F_080B8B58
    ldr	r2, =UnkRam_0203B630
    ldr	r3, =0x000017AC
    add	r1, r2, r3
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, =0x000017A5
    add	r1, r2, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r0, =0x000017A4
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r2, #0]
    .hword 0xE010   @ b.n	0x80d4550
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    .hword 0xF000
    .hword 0xFF84, 0xBC30   @ vmvn.i32	d11, #49407	@ 0x0000c0ff
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
