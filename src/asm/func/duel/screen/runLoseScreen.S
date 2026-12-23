.file "runLoseScreen.S"
.thumb
RunLoseScreen:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r1, #23
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #18
    movs	r1, #6
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =DuelState
    ldrb	r2, [r5, #14]
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_duel_text_lose_pal_0
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_text_lose
    movs	r2, #16
    movs	r3, #16
    bl	F_080E3D74
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =ui_duel_text_lose_layout
    ldr	r2, =UnkRam_0200000A
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r2, [r4, #19]
    orr	r0, r2
    strb	r0, [r4, #19]
    movs	r0, #2
    strb	r0, [r4, #14]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
    movs	r0, #20
    bl	PlaySfx
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r4, =DuelFieldState + 0x4C
    add	r1, r0, #0
    add	r1, #10
    movs	r0, #15
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #18]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #18]
    ldr	r1, =0x002E0038
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
