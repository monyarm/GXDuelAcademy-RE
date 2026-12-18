.file "_F_08091AB0.S"
.thumb
F_08091AB0:
    push	{r4, r5, lr}
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    lsl	r1, r1, #24
    lsr	r5, r1, #24
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_card_info_frame_small
    movs	r2, #8
    movs	r3, #8
    bl	F_080E3D74
    ldr	r0, =OBJ_VRAM + 0x3800
    ldr	r1, =ui_duel_lp_digits
    movs	r2, #26
    movs	r3, #2
    bl	F_080E3D74
    ldr	r1, =UnkRam_020214E0
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =UnkRam_02020C20
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
.L_skip:
    movs	r0, #0
    add	r1, r4, #0
    bl	LoadDuelParticipantCardDisplay
.L_skip_2:
    ldr	r1, =UnkRam_020214E0
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =UnkRam_02020C20
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_3:
    movs	r0, #1
    add	r1, r5, #0
    bl	LoadDuelParticipantCardDisplay
.L_skip_4:
    ldr	r3, =DuelFieldState
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r3, #2]
    and	r0, r1
    strh	r0, [r3, #2]
    movs	r0, #0
    strh	r0, [r3, #10]
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r2, =0x00002060
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #63
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #31
    strh	r0, [r1, #0]
    add	r1, #6
    movs	r0, #206
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #8
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r4, #128
    lsl	r4, r4, #6
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #64
    ldrh	r1, [r3, #4]
    orr	r0, r1
    strh	r0, [r3, #4]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
