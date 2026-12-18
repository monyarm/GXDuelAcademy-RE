.file "_F_08010060.S"
.thumb
F_08010060:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r8, r0
    ldr	r5, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r0
    add	r4, r3, r5
    ldrh	r0, [r4, #28]
    lsl	r2, r0, #19
    lsr	r0, r2, #25
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    mul	r1, r0
    cmp	r1, #0
    ble	.L_skip_3
    add	r7, r3, #0
    add	r6, r4, #0
    ldr	r2, =0x000028A4
    add	r2, r2, r5
    mov	r9, r2
    add	r5, r1, #0
.L_loop:
    bl	F_080E5740
    ldrh	r2, [r6, #28]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    bl	F_080F24A4
    add	r4, r0, #0
    bl	F_080E5740
    ldrh	r2, [r6, #28]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    bl	F_080F24A4
    cmp	r4, r0
    beq	.L_skip_4
    add	r2, r4, r7
    add	r2, r9
    ldrb	r3, [r2, #0]
    add	r1, r0, r7
    add	r1, r9
    ldrb	r0, [r1, #0]
    strb	r0, [r2, #0]
    strb	r3, [r1, #0]
.L_skip_4:
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_skip_3:
    movs	r5, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r4
    add	r1, r2, r3
    ldrh	r6, [r1, #28]
    lsl	r0, r6, #19
    lsr	r0, r0, #25
    ldr	r7, =SysState
    mov	ip, r7
    cmp	r5, r0
    bge	.L_skip_5
    add	r6, r3, #0
    mov	r9, r4
    str	r1, [sp, #0]
    ldr	r1, =0x000028A4
    add	r0, r6, r1
    add	r3, r2, r0
    movs	r0, #1
    mov	r2, r8
    and	r2, r0
    lsl	r0, r2, #7
    movs	r1, #12
    orr	r0, r1
    movs	r7, #255
    mov	r8, r7
    lsl	r4, r0, #12
.L_loop_2:
    ldrb	r1, [r3, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r0, r9
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r6
    ldr	r0, [r2, #48]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    orr	r0, r4
    str	r0, [r2, #48]
    add	r1, r5, #0
    mov	r0, r8
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r7, [r2, #50]
    and	r0, r7
    orr	r0, r1
    strh	r0, [r2, #50]
    add	r3, #1
    add	r5, #1
    ldr	r1, [sp, #0]
    ldrh	r1, [r1, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_5:
    movs	r4, #130
    lsl	r4, r4, #2
    add	r4, ip
    movs	r0, #7
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #2
    bne	.L_skip_2
    bl	F_080E5740
    movs	r1, #1
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_2
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #22
    lsr	r0, r0, #26
    cmp	r0, #1
    beq	.L_skip_6
    cmp	r0, #7
    beq	.L_skip_7
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r4, [pc, #84]
    add	r0, r4, #0
    bl	F_08072A34
    ldr	r0, =CARD_ELEMENTAL_HERO_AVIAN
    bl	F_08072A34
    ldr	r0, =CARD_ELEMENTAL_HERO_BURSTINATRIX
    bl	F_08072A34
    ldr	r0, =CARD_SKYSCRAPER
    bl	F_08072A34
    mov	r6, sl
    cmp	r6, #0
    bne	.L_skip_2
    ldr	r0, =CARD_RAIGEKI
    bl	F_08072A34
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =CARD_DARK_HOLE
    bl	F_08072A34
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =CARD_MIRROR_FORCE
    bl	F_08072A34
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =CARD_NEGATE_ATTACK
    bl	F_08072A34
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r4, #0
    bl	F_08072A34
    b	.L_skip_2
    asr	r5, r4, #11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r4, =0x000018F6
    add	r0, r4, #0
    bl	F_08072A34
    add	r0, r4, #0
    bl	F_08072A34
    ldr	r0, =CARD_POWER_BOND
    bl	F_08072A34
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =CARD_POLYMERIZATION
    bl	F_08072A34
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
