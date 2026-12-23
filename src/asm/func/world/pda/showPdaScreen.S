.file "showPdaScreen.S"
.thumb
ShowPdaScreen:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #40
    ldr	r4, =SaveData
    ldr	r1, =DuelPoints - SaveData
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    mov	r8, r0
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r1, #44
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #15
    movs	r1, #20
    bl	InitTextCanvas
    movs	r7, #4
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    ldr	r1, =WeekDay - SaveData
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    add	r1, sp, #8
    movs	r2, #1
    bl	F_080DCA50
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, =WeekDay - SaveData
    add	r0, r4, r2
    ldr	r0, [r0, #0]
    add	r1, sp, #8
    movs	r2, #1
    bl	PdaFormatTime
.L_skip_2:
    lsl	r2, r7, #16
    lsr	r2, r2, #16
    movs	r6, #8
    str	r6, [sp, #0]
    movs	r5, #7
    str	r5, [sp, #4]
    movs	r0, #1
    movs	r1, #60
    add	r3, sp, #8
    bl	DrawCenteredText
    add	r7, #18
    ldr	r2, =0x00002008
    ldr	r0, =str_name
    mov	sl, r0
    movs	r0, #16
    add	r1, r7, #0
    mov	r3, sl
    bl	DrawText
    movs	r0, #16
    add	r1, r7, #0
    movs	r2, #7
    mov	r3, sl
    bl	DrawText
    ldr	r2, =0x00002007
    ldr	r1, =SaveData + SaveData_packs + 0xC0
    mov	r9, r1
    movs	r0, #60
    add	r1, r7, #0
    mov	r3, r9
    bl	DrawText
    movs	r0, #60
    add	r1, r7, #0
    movs	r2, #8
    mov	r3, r9
    bl	DrawText
    add	r7, #18
    ldr	r4, =TextState
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r4, #8]
    and	r0, r2
    strb	r0, [r4, #8]
    lsl	r2, r7, #16
    lsr	r2, r2, #16
.ifdef REGION_JP
    ldr	r3, =0xFFFFF094
.else
    ldr	r3, =0xFFFFF24C
.endif
    add	r3, sl
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r0, #1
    movs	r1, #60
    bl	DrawCenteredText
    add	r7, #12
    movs	r0, #2
    ldrb	r1, [r4, #8]
    orr	r0, r1
    strb	r0, [r4, #8]
    movs	r0, #11
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_3
.ifdef REGION_JP
    ldr	r4, =0xFFFFF196
.else
    ldr	r4, =0xFFFFF31E
.endif
    add	r4, sl
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    mov	r0, r9
    add	r0, #32
.L_skip_5:
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    bl	GetRankTitle
    add	r4, r0, #0
.L_skip_4:
    add	r0, r4, #0
    bl	GetTextWidth
    cmp	r0, #115
    ble	.L_skip_6
    ldr	r1, =TextState
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r2, r7, #1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #7
    str	r0, [sp, #0]
    movs	r0, #8
    str	r0, [sp, #4]
    movs	r0, #1
    movs	r1, #60
    add	r3, r4, #0
    bl	DrawCenteredText
    b	.L_skip_7
    .ltorg
.L_skip_6:
    lsl	r2, r7, #16
    lsr	r2, r2, #16
    movs	r0, #7
    str	r0, [sp, #0]
    movs	r0, #8
    str	r0, [sp, #4]
    movs	r0, #1
    movs	r1, #60
    add	r3, r4, #0
    bl	DrawCenteredText
.L_skip_7:
    add	r7, #18
    ldr	r4, =TextState
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    lsl	r2, r7, #16
    lsr	r2, r2, #16
    ldr	r3, =str_duel_points
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #1
    movs	r1, #60
    bl	DrawCenteredText
    ldr	r0, =VRAM + 0x83C0
    movs	r1, #0
    bl	CopyTextToBg
    add	r4, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    ldr	r4, =VRAM + 0x101E
    movs	r0, #30
    movs	r1, #0
.L_loop_2:
    add	r5, r4, #0
    add	r5, #64
    add	r6, r1, #1
    add	r2, r4, #0
    movs	r3, #14
.L_loop:
    add	r1, r0, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    add	r4, r5, #0
    add	r1, r6, #0
    cmp	r1, #19
    ble	.L_loop_2
    ldr	r4, =VRAM + 0x12A2
    ldr	r1, =0x0000C00C
    add	r0, r1, #0
    strh	r0, [r4, #0]
    ldr	r2, =0x0000C00D
    add	r0, r2, #0
    strh	r0, [r4, #2]
    add	r1, r4, #0
    add	r1, #64
    add	r2, #13
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r4, #20
    ldr	r1, =0x0000C00E
    add	r0, r1, #0
    strh	r0, [r4, #0]
    sub	r2, #12
    add	r0, r2, #0
    strh	r0, [r4, #2]
    add	r1, r4, #0
    add	r1, #64
    add	r2, #13
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =MaxInt
    cmp	r8, r0
    bls	.L_skip_8
    mov	r8, r0
.L_skip_8:
    ldr	r0, =0xFFFFC000
    add	r5, r0, #0
.L_loop_3:
    mov	r0, r8
    movs	r1, #10
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r4, #2
    add	r1, r0, #2
    orr	r1, r5
    strh	r1, [r4, #0]
    add	r1, r4, #0
    add	r1, #64
    add	r0, #16
    orr	r0, r5
    strh	r0, [r1, #0]
    mov	r0, r8
    movs	r1, #10
    bl	__udivsi3
    mov	r8, r0
    cmp	r0, #0
    bne	.L_loop_3
    add	sp, #40
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
