.file "runAttackScreen.S"
.thumb
RunAttackScreen:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r6, r4, #0
    ldr	r5, =DuelState
    ldrb	r0, [r5, #14]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_duel_text_direct_attack_pal_0
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r1, =ui_duel_text_direct_attack
    cmp	r4, #0
    beq	.L_skip_3
    ldr	r1, =ui_duel_text_direct_attack_2
.L_skip_3:
    ldr	r0, =OBJ_VRAM + 0x4000
    movs	r2, #16
    movs	r3, #16
    bl	F_080E3D74
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =ui_duel_text_direct_attack_layout
    cmp	r6, #0
    beq	.L_skip_4
    ldr	r1, =ui_duel_text_direct_attack_2_layout
.L_skip_4:
    ldr	r2, =UnkRam_0200000A
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #2
    strb	r1, [r4, #14]
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_5
    .ltorg
.L_skip_2:
    ldr	r4, =DuelFieldState + 0x4C
    movs	r1, #200
    lsl	r1, r1, #14
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
.L_skip_5:
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
.L_skip_6:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
