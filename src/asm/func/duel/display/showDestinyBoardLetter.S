.file "showDestinyBoardLetter.S"
.thumb
ShowDestinyBoardLetter:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r1, =SpecialWinScreen
    ldrh	r2, [r1, #0]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #5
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
    .word .L_case_6
.L_case:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =sprites_destiny_board_letters_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =sprites_destiny_board_letters
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r0, =OBJ_VRAM + 0x4200
    ldr	r1, =sprites_destiny_board_letters_part2
    movs	r2, #16
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r4, =UnkRam_0202B4D8
    ldr	r1, =sprites_destiny_board_letters_layout
    ldr	r2, =(0x200 << 16) | 10
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #0
    strh	r0, [r1, #0]
    cmp	r7, #5
    bne	.L_skip_3
    movs	r0, #16
    bl	PlayMusic
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r4, =REG_BLDY
    ldr	r2, [r5, #0]
    lsl	r1, r2, #12
    lsr	r3, r1, #24
    add	r1, r3, #0
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r6, =0xFFF00FFF
    add	r0, r6, #0
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    strh	r3, [r4, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    cmp	r0, #8
    bhi	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r7, #5
    beq	.L_skip_6
    movs	r0, #17
    bl	PlaySfx
.L_skip_6:
    ldr	r0, [r5, #0]
    and	r0, r6
    str	r0, [r5, #0]
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_skip_5
    .ltorg
.L_case_3:
    .hword 0x4C10
    ldr	r1, =0x00200058
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_5
.L_skip_7:
    add	r0, r4, #0
    add	r1, r7, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
.L_skip_3:
    add	r3, r4, #0
    sub	r3, #8
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_skip_5
    .hword 0x0000
    push	{r3, r4, r6, r7}
    lsl	r2, r0, #8
    .ltorg
.L_case_4:
    ldr	r4, =UnkRam_0202B4D8
    ldr	r1, =0x00200058
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r4, #8
    ldr	r3, [r4, #0]
    lsl	r2, r3, #12
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r5, =0xFFF00FFF
    add	r1, r5, #0
    and	r1, r3
    orr	r1, r0
    str	r1, [r4, #0]
    lsr	r2, r2, #24
    cmp	r2, #64
    bls	.L_skip_5
    and	r1, r5
    str	r1, [r4, #0]
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    add	r0, #1
    movs	r5, #255
    and	r0, r5
    lsl	r0, r0, #4
    ldr	r3, =0xFFFFF00F
    add	r2, r3, #0
    and	r2, r1
    orr	r2, r0
    strh	r2, [r4, #0]
    cmp	r7, #5
    bne	.L_skip_5
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r0, #1
    and	r0, r5
    lsl	r0, r0, #4
    and	r2, r3
    orr	r2, r0
    strh	r2, [r4, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    .hword 0x4C0A
    ldr	r2, [r5, #0]
    lsl	r0, r2, #12
    lsr	r3, r0, #24
    add	r0, r3, #0
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r1, =0xFFF00FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r5, #0]
    movs	r0, #8
    sub	r0, r0, r3
    strh	r0, [r4, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    cmp	r1, #8
    bhi	.L_skip_2
    b	.L_skip_5
    .hword 0x0000
    lsl	r4, r2, #1
    lsl	r0, r0, #16
    .ltorg
.L_case_6:
    .hword 0x4818
    movs	r7, #255
    strh	r7, [r0, #0]
    ldr	r4, =REG_BLDY
    ldr	r3, [r5, #0]
    lsl	r1, r3, #12
    lsr	r2, r1, #24
    add	r1, r2, #0
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r6, =0xFFF00FFF
    add	r0, r6, #0
    and	r0, r3
    orr	r0, r1
    str	r0, [r5, #0]
    add	r2, #8
    strh	r2, [r4, #0]
    add	r4, r5, #0
    add	r4, #8
    ldr	r1, =0x00200058
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    ldr	r1, [r5, #0]
    lsl	r0, r1, #12
    lsr	r0, r0, #24
    cmp	r0, #23
    bls	.L_skip_5
    and	r1, r6
    str	r1, [r5, #0]
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #20
    lsr	r1, r1, #24
    add	r1, #1
    and	r1, r7
    lsl	r1, r1, #4
    ldr	r2, =0xFFFFF00F
    and	r2, r0
    orr	r2, r1
    strh	r2, [r5, #0]
.L_skip_5:
    movs	r0, #0
    b	.L_return
    .hword 0x0000
    lsl	r0, r2, #1
    lsl	r0, r0, #16
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
