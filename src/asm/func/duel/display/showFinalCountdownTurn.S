.file "showFinalCountdownTurn.S"
.thumb
ShowFinalCountdownTurn:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r0, #0
    mov	r9, r0
    ldr	r4, =0x00080078
    ldr	r1, =SpecialWinScreen
    ldrh	r2, [r1, #0]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r6, r1, #0
    cmp	r0, #6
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
    .word .L_case_7
.L_case:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =fx_fire_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =fx_fire
    movs	r2, #16
    movs	r3, #4
    bl	LoadTiles2D
    movs	r5, #0
    movs	r6, #0
.L_loop:
    ldr	r7, =UnkRam_0202B4D8
    add	r4, r6, r7
    add	r0, r4, #0
    ldr	r1, =fx_fire_layout
    ldr	r2, =(0x200 << 16) | 10
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r3, [r4, #19]
    orr	r0, r3
    strb	r0, [r4, #19]
    lsl	r2, r5, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    add	r1, r2, #0
    bl	ObjAnimeSetAnim
    add	r6, #20
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    movs	r4, #0
    add	r3, r7, #0
    sub	r3, #8
    ldr	r2, =0xFFFFF00F
    add	r0, r2, #0
    ldrh	r1, [r3, #4]
    and	r0, r1
    strh	r0, [r3, #4]
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    ldr	r0, =REG_BLDY
    strh	r4, [r0, #0]
    ldrh	r4, [r3, #0]
    lsl	r0, r4, #20
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    and	r2, r4
    orr	r2, r0
    strh	r2, [r3, #0]
.L_loop_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r4, =REG_BLDY
    ldr	r2, [r6, #0]
    lsl	r0, r2, #12
    lsr	r3, r0, #24
    add	r0, r3, #0
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r5, =0xFFF00FFF
    add	r1, r5, #0
    and	r1, r2
    orr	r1, r0
    str	r1, [r6, #0]
    strh	r3, [r4, #0]
    lsl	r0, r1, #12
    lsr	r0, r0, #24
    cmp	r0, #8
    bls	.L_loop_2
    and	r1, r5
    str	r1, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    .hword 0x2500
    cmp	r5, r7
    bge	.L_skip_3
    ldr	r6, =SpecialWinScreen
    movs	r2, #8
    add	r2, r2, r6
    mov	r8, r2
.L_loop_3:
    sub	r0, r7, #1
    cmp	r5, r0
    bne	.L_skip_4
    movs	r3, #255
    lsl	r3, r3, #4
    add	r0, r3, #0
    ldrh	r1, [r6, #4]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #18
    bl	PlaySfx
    cmp	r7, #20
    bne	.L_skip_5
    movs	r0, #17
    bl	PlayMusic
.L_skip_5:
    mov	r0, r8
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    mov	r0, r8
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    movs	r2, #1
    mov	r9, r2
.L_skip_6:
    ldrh	r2, [r6, #4]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r3, =0xFFFFF00F
    add	r1, r3, #0
    and	r2, r1
    orr	r2, r0
    strh	r2, [r6, #4]
    b	.L_skip_7
    .ltorg
.L_skip_4:
    ldr	r0, =UnkRam_0202B4EC
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
.L_skip_7:
    add	r0, r5, #0
    bl	F_08082308
    add	r4, r0, #0
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop_3
.L_skip_3:
    ldr	r4, =UnkRam_0202B4EC
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_loop_2
.L_skip_8:
    add	r2, r4, #0
    sub	r2, #28
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    .hword 0x2500
    cmp	r5, r7
    bge	.L_skip_9
.L_loop_4:
    ldr	r0, =UnkRam_0202B4EC
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r5, #0
    bl	F_08082308
    add	r4, r0, #0
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop_4
.L_skip_9:
    ldr	r4, =UnkRam_0202B4EC
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    sub	r4, #28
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
    bhi	.L_skip_10
    b	.L_loop_2
.L_skip_10:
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
    cmp	r7, #20
    beq	.L_skip_11
    b	.L_loop_2
.L_skip_11:
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r0, #1
    and	r0, r5
    lsl	r0, r0, #4
    and	r2, r3
    orr	r2, r0
    strh	r2, [r4, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    .hword 0x4C0A
    ldr	r2, [r6, #0]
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
    str	r1, [r6, #0]
    movs	r0, #8
    sub	r0, r0, r3
    strh	r0, [r4, #0]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    cmp	r1, #8
    bls	.L_skip_12
    b	.L_skip_2
.L_skip_12:
    b	.L_loop_2
    lsl	r4, r2, #1
    lsl	r0, r0, #16
    .ltorg
.L_case_6:
    .hword 0x2138
    neg	r1, r1
    mov	r8, r1
    movs	r5, #0
    cmp	r5, r7
    bge	.L_skip_13
    ldr	r6, =SpecialWinScreen
.L_loop_5:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #12
    lsr	r0, r1, #24
    lsl	r0, r0, #1
    add	r0, r8
    lsr	r1, r1, #24
    lsl	r1, r1, #25
    lsr	r1, r1, #24
    add	r2, r5, #0
    bl	GetCirclePosition
    add	r4, r0, #0
    add	r0, r6, #0
    add	r0, #28
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop_5
.L_skip_13:
    ldr	r4, =UnkRam_0202B4EC
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    ldr	r5, =REG_BLDY
    add	r6, r4, #0
    sub	r6, #28
    ldr	r2, [r6, #0]
    lsl	r0, r2, #12
    lsr	r3, r0, #24
    add	r0, r3, #0
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #12
    ldr	r7, =0xFFF00FFF
    add	r4, r7, #0
    and	r4, r2
    orr	r4, r0
    str	r4, [r6, #0]
    movs	r0, #8
    sub	r0, r0, r3
    strh	r0, [r5, #0]
    lsl	r0, r4, #12
    lsr	r0, r0, #24
    cmp	r0, #8
    bhi	.L_skip_14
    b	.L_loop_2
.L_skip_14:
    ldr	r1, =REG_BLDCNT
    movs	r0, #191
    strh	r0, [r1, #0]
    and	r4, r7
    str	r4, [r6, #0]
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    b	.L_loop_2
    .ltorg
.L_case_7:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    mov	r8, r0
    movs	r2, #56
    neg	r2, r2
    mov	r9, r2
    movs	r5, #0
    cmp	r5, r7
    bge	.L_skip_15
.L_loop_6:
    ldr	r1, [r6, #0]
    lsl	r1, r1, #12
    lsr	r0, r1, #24
    lsl	r0, r0, #3
    sub	r0, #16
    mov	r3, r9
    sub	r0, r3, r0
    lsr	r1, r1, #24
    lsl	r1, r1, #25
    movs	r2, #128
    lsl	r2, r2, #21
    add	r1, r1, r2
    lsr	r1, r1, #24
    add	r2, r5, #0
    bl	GetCirclePosition
    add	r4, r0, #0
    add	r0, r6, #0
    add	r0, #28
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop_6
.L_skip_15:
    ldr	r4, =UnkRam_0202B4EC
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    mov	r3, r8
    cmp	r3, #31
    ble	.L_skip_16
    movs	r0, #31
    mov	r8, r0
.L_skip_16:
    ldr	r0, =REG_BLDY
    mov	r1, r8
    strh	r1, [r0, #0]
    sub	r4, #28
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
    cmp	r2, #8
    bhi	.L_skip_17
    b	.L_loop_2
.L_skip_17:
    and	r1, r5
    str	r1, [r4, #0]
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
