.file "_F_080C23E4.S"
.thumb
F_080C23E4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #16
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, sp, #8
    strh	r1, [r0, #0]
    add	r6, sp, #12
    strh	r2, [r6, #0]
    mov	r5, sp
    add	r5, #14
    strh	r3, [r5, #0]
    mov	r4, sp
    add	r4, #10
    movs	r0, #1
    strh	r0, [r4, #0]
    str	r5, [sp, #0]
    add	r0, r7, #0
    add	r1, sp, #8
    add	r2, r4, #0
    add	r3, r6, #0
    bl	GetPdaMail
    ldr	r0, =PdaScreen
    mov	r8, r0
    ldrh	r0, [r0, #18]
    mov	r9, r4
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =PdaDuelistsScreen
    movs	r1, #12
    bl	FastClearMemory
    cmp	r7, #3
    bne	.L_skip_8
    ldr	r5, =SaveData
    ldr	r1, =SaveData_period
    add	r5, r5, r1
    ldrb	r1, [r5, #0]
    lsr	r0, r1, #6
    add	r0, #1
    lsl	r2, r0, #6
    movs	r6, #63
    add	r4, r6, #0
    and	r4, r1
    orr	r4, r2
    strb	r4, [r5, #0]
    movs	r1, #3
    and	r0, r1
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #6
    and	r4, r6
    orr	r4, r0
    strb	r4, [r5, #0]
    bl	UpdateHeadChecksum
.L_skip_8:
    ldr	r0, =UnkRam_0203B550
    movs	r1, #1
    movs	r2, #0
    bl	InitLayers
    movs	r0, #0
    movs	r1, #0
    movs	r2, #16
    bl	InitLayer
.L_loop:
    add	r0, sp, #8
    ldrh	r1, [r0, #0]
    mov	r3, r9
.L_loop_2:
    ldrh	r2, [r3, #0]
    movs	r4, #0
    str	r4, [sp, #0]
    movs	r0, #0
    movs	r3, #0
    bl	LoadLayer
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
    bl	PlaceMailSpeaker
    ldr	r0, =OBJ_PLTT
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    movs	r0, #1
    movs	r1, #0
    bl	GetTextColor
    ldr	r1, =OBJ_PLTT + 0x2
    strh	r0, [r1, #0]
    movs	r0, #6
    movs	r1, #0
    bl	GetTextColor
    ldr	r1, =OBJ_PLTT + 0x4
    strh	r0, [r1, #0]
    movs	r0, #8
    movs	r1, #0
    bl	GetTextColor
    ldr	r1, =OBJ_PLTT + 0x6
    strh	r0, [r1, #0]
    ldr	r0, =OBJ_PLTT + 0x10
    strh	r4, [r0, #0]
    ldr	r1, =PdaScreen
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r5, #0]
    movs	r1, #0
    bl	LoadLocationBackground
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r4, =VRAM + 0x1000
    movs	r1, #128
    lsl	r1, r1, #4
    add	r0, r4, #0
    bl	FastClearMemory
    ldr	r0, =0x00000263
    str	r0, [sp, #0]
    ldr	r0, =scene_pda_call_dialog_element
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #79
    movs	r3, #9
    bl	CardPileBackgroundLoad
    ldr	r0, =PLTT + 0x140
    ldr	r1, =ui_bg_tiles_grass_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =VRAM + 0xCB60
    ldr	r1, =ui_bg_tiles_grass
    movs	r2, #128
    lsl	r2, r2, #1
    bl	LoadDataInWordChuncks
    movs	r0, #0
    bl	DrawBioPattern
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_pda_mail_icon_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x6980
    ldr	r1, =ui_pda_mail_icon
    movs	r2, #4
    movs	r3, #2
    bl	LoadTiles2D
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00001C42
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00000A06
    add	r0, r3, #0
    strh	r0, [r1, #0]
.L_skip_10:
    mov	r1, r8
.L_skip_9:
    ldrh	r0, [r1, #18]
    add	r0, #1
    strh	r0, [r1, #18]
    b	.L_skip_4
    .ltorg
.L_skip_7:
    add	r0, sp, #8
    ldrh	r1, [r0, #0]
    ldrh	r2, [r6, #0]
    add	r0, r7, #0
    bl	DrawDuelistReply
    ldr	r1, =REG_WIN0H
    ldr	r2, =0x000078F0
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #160
    strh	r0, [r1, #0]
    add	r1, #6
    movs	r0, #63
    strh	r0, [r1, #0]
    sub	r1, #2
    movs	r0, #47
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    mov	r1, r8
    strh	r0, [r1, #18]
    movs	r0, #1
    b	.L_skip_11
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_skip_11:
    add	sp, #16
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
