.file "_F_08006EC4.S"
.thumb
F_08006EC4:
    push	{lr}
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x000009C4
    str	r0, [r2, #0]
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r2, r0
    movs	r0, #250
    lsl	r0, r0, #3
    str	r0, [r1, #0]
    ldr	r0, =DuelState
    movs	r1, #135
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #2
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0x0000562C
    add	r1, r2, r0
    ldrh	r0, [r1, #0]
    add	r0, #13
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0x0000562C
    add	r1, r2, r0
    ldrh	r0, [r1, #0]
    add	r0, #14
.L_skip_4:
    strh	r0, [r1, #0]
.L_skip_3:
    ldr	r0, =demo_power_bond_setup
    movs	r1, #15
    bl	F_08007F58
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .ltorg
