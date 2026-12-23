.file "_F_0809B910.S"
.thumb
F_0809B910:
    push	{r4, r5, lr}
    movs	r5, #0
    ldr	r0, =SysState + SysState_unk_230
    ldr	r1, =0x0000042C
    add	r0, r0, r1
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r4, #6
    cmp	r1, #0
    bne	.L_skip
    movs	r4, #4
.L_skip:
    ldr	r1, =DuelSettings
    ldrb	r2, [r1, #0]
    cmp	r2, #1
    bls	.L_skip_2
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrb	r5, [r1, #1]
    lsl	r5, r0
    lsl	r1, r4, #5
    ldr	r0, =OBJ_PLTT + 0x16
    add	r0, r1, r0
    ldr	r2, =ui_duel_number_glyphs_pal_token + 0x16
    add	r1, r1, r2
    movs	r3, #128
    lsl	r3, r3, #1
    movs	r2, #4
    bl	F_080E282C
    b	.L_skip_3
    .ltorg
.L_skip_2:
    lsl	r1, r4, #5
    ldr	r0, =OBJ_PLTT + 0x16
    add	r0, r1, r0
    ldr	r2, =ui_duel_number_glyphs_pal_token + 0x16
    add	r1, r1, r2
    ldr	r3, =0x00600140
    movs	r2, #4
    bl	F_080E282C
.L_skip_3:
    ldr	r0, =DuelFieldState + 0x38
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #18]
    and	r1, r2
    orr	r1, r4
    strb	r1, [r0, #18]
    add	r0, r5, #0
    sub	r0, #64
    bl	F_0809A98C
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
