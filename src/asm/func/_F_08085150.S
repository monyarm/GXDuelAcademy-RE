.file "_F_08085150.S"
.thumb
F_08085150:
    push	{r4, r5, r6, lr}
    ldr	r6, =DuelFieldState
    ldr	r3, [r6, #0]
    lsl	r2, r3, #15
    lsr	r0, r2, #24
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
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    lsr	r0, r2, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #9
    ldr	r1, =~DuelFieldState_unk_0_9_MASK
    and	r1, r3
    orr	r1, r0
    str	r1, [r6, #0]
    b	.L_skip_6
    .ltorg
.L_skip:
    movs	r0, #28
    movs	r1, #4
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    ldr	r4, =str_check_game_link_cable_connection
    add	r0, r4, #0
    bl	F_080DE72C
    add	r5, r0, #0
    movs	r0, #224
    sub	r0, r0, r5
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r5, r0, #1
    ldr	r2, =0x00002008
    add	r0, r5, #0
    movs	r1, #11
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r5, #0
    movs	r1, #11
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, =VRAM + 0x4940
    movs	r1, #0
    bl	F_080E0A84
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #2
    bl	F_080E6D88
.L_skip_7:
    ldr	r2, [r6, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
.L_skip_6:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
