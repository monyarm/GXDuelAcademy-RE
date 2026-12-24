.file "startCutIn.S"
.thumb
StartCutIn:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    mov	r8, r1
    ldr	r7, =DuelFieldState
    ldr	r0, [r7, #0]
    mov	ip, r0
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    ldr	r3, =REG_IME
    movs	r5, #0
    strh	r5, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =IrqHandlerTable
    ldr	r0, =AnnounceMoveHBlank+1
    str	r0, [r1, #4]
    movs	r4, #1
    strh	r4, [r3, #0]
    strh	r5, [r3, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #0]
    strh	r4, [r3, #0]
    ldr	r0, =~DuelFieldState_step_MASK
    mov	r1, ip
    and	r1, r0
    str	r1, [r7, #0]
    movs	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r1, #0
    strh	r0, [r7, #6]
    strh	r0, [r7, #10]
    strh	r0, [r7, #12]
    strh	r0, [r7, #14]
    strh	r0, [r7, #30]
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r7, #2]
    and	r0, r2
    strh	r0, [r7, #2]
    add	r0, r7, #0
    add	r0, #96
    strb	r1, [r0, #0]
    add	r0, #1
    strb	r1, [r0, #0]
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r2, =0x00004040
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #17
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #63
    strh	r0, [r1, #0]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r1, #0
    ldrh	r2, [r7, #4]
    orr	r0, r2
    strh	r0, [r7, #4]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r2, #0
    bl	F_080943C8
    cmp	r6, #8
    bls	.L_skip_5
    movs	r6, #0
    mov	r8, r6
.L_skip_5:
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =cutin_palettes_table
    lsl	r6, r6, #2
    add	r1, r6, r1
    ldr	r1, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #1
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =cutin_tiles_table
    add	r1, r6, r1
    ldr	r1, [r1, #0]
    mov	r2, r8
    lsl	r5, r2, #2
    add	r1, r5, r1
    ldr	r1, [r1, #0]
    movs	r2, #7
    str	r2, [sp, #0]
    movs	r2, #16
    movs	r3, #16
    bl	CopyTilesToPaletteBank
    add	r4, r7, #0
    add	r4, #56
    ldr	r0, =cutin_layouts_table
    add	r6, r6, r0
    ldr	r0, [r6, #0]
    add	r5, r5, r0
    ldr	r1, [r5, #0]
    ldr	r0, =SaveData + SaveData_cards + 0x7
    mov	sl, r0
    add	r0, r4, #0
    mov	r2, sl
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r1, #1
    mov	r9, r1
    mov	r0, r9
    ldrb	r2, [r4, #19]
    orr	r0, r2
    strb	r0, [r4, #19]
    movs	r5, #128
    ldrb	r0, [r4, #18]
    orr	r0, r5
    strb	r0, [r4, #18]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    mov	r0, r8
    cmp	r0, #0
    bne	.L_skip_6
    add	r4, #20
    ldr	r0, [r6, #0]
    ldr	r1, [r0, #0]
    add	r0, r4, #0
    mov	r2, sl
    movs	r3, #1
    bl	ObjAnimeInit
    mov	r0, r9
    ldrb	r1, [r4, #19]
    orr	r0, r1
    strb	r0, [r4, #19]
    ldrb	r0, [r4, #18]
    orr	r0, r5
    strb	r0, [r4, #18]
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #1
    bl	ObjAnimeSetAnim
.L_skip_6:
    ldr	r4, =PLTT + 0x140
    bl	Random
    movs	r1, #5
    bl	__modsi3
    add	r1, r0, #0
    lsl	r1, r1, #5
    ldr	r0, =fx_cutin_backdrop_pal_blue
    add	r1, r1, r0
    add	r0, r4, #0
    movs	r2, #32
.L_loop:
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xD800
    ldr	r1, =fx_cutin_backdrop
    movs	r2, #128
    lsl	r2, r2, #4
    bl	LoadDataInWordChuncks
.L_skip_4:
    ldr	r2, [r7, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_step_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r7, #0]
    movs	r0, #0
.L_skip_3:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
