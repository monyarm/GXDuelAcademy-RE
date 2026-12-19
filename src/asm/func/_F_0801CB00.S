.file "_F_0801CB00.S"
.thumb
F_0801CB00:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, =UnkRam_020214E0
    mov	r9, r0
    ldrh	r1, [r0, #0]
    lsr	r2, r1, #15
    ldr	r3, =UnkRam_02021DED - UnkRam_020214E0
    add	r3, r9
    mov	sl, r3
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #25
    lsr	r0, r0, #25
    mov	r4, r9
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #2
    beq	.L_skip_2
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r0, r2, #0
    mul	r0, r1
    mov	r3, ip
    add	r7, r0, r3
    ldrh	r1, [r7, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r2, #0
    bne	.L_skip_10
    ldr	r1, =PlayerDuelData
    ldrb	r3, [r1, #27]
    lsr	r2, r3, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    sub	r0, #1
    lsl	r0, r0, #24
    movs	r1, #240
    lsl	r1, r1, #12
    orr	r1, r0
    movs	r0, #1
    bl	F_0800A37C
    mov	r0, sl
    ldrb	r2, [r0, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    mov	r1, sl
    strb	r0, [r1, #0]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r1, #2
    movs	r0, #128
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    mov	r3, sl
    strb	r0, [r3, #0]
.L_skip_2:
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_skip_9
.L_skip_11:
    ldrh	r0, [r4, #4]
    sub	r0, #1
    strh	r0, [r4, #4]
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r1, r4, r0
    movs	r0, #128
    neg	r0, r0
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    cmp	r2, #0
    beq	.L_skip_14
    cmp	r2, #1
    beq	.L_skip_15
    b	.L_skip_16
.L_skip_14:
    ldr	r0, =EffectContext
    ldr	r3, =0x000007CE
    add	r0, r0, r3
    movs	r1, #1
    b	.L_skip_17
    .ltorg
.L_skip_15:
    ldr	r0, =EffectContext
    ldr	r3, =0x000007CE
    add	r0, r0, r3
    movs	r1, #2
.L_skip_17:
    ldrb	r2, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
.L_skip_16:
    movs	r3, #145
    lsl	r3, r3, #4
    add	r1, r4, r3
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r2, #0
    mul	r1, r0
    add	r1, r1, r3
    ldr	r3, =0x00002AA4
    add	r1, r1, r3
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
.L_skip_6:
    add	r0, r2, #0
    movs	r1, #12
    bl	F_0800A10C
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r4, r0
    b	.L_skip_18
    .ltorg
.L_skip_4:
    mov	r3, r9
    ldrh	r0, [r3, #4]
    cmp	r0, #0
    bne	.L_skip_19
    movs	r1, #145
    lsl	r1, r1, #4
    add	r1, r9
.L_skip_18:
    movs	r0, #33
    neg	r0, r0
.L_skip_13:
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_9
.L_skip_19:
    mov	r8, r2
    movs	r3, #2
    neg	r3, r3
    ldr	r0, [sp, #0]
    and	r0, r3
    orr	r0, r2
    movs	r2, #255
    neg	r2, r2
    and	r0, r2
    movs	r1, #24
    orr	r0, r1
    ldr	r5, =0xFFFFC0FF
    and	r0, r5
    ldr	r6, =0xFFFFBFFF
    and	r0, r6
    ldr	r4, =0xFFFF7FFF
    and	r0, r4
    str	r0, [sp, #0]
    ldr	r1, [sp, #4]
    and	r1, r3
    mov	r3, r8
    orr	r1, r3
    and	r1, r2
    movs	r0, #30
    orr	r1, r0
    str	r1, [sp, #4]
    ldrb	r0, [r7, #27]
    lsr	r0, r0, #7
    str	r0, [sp, #8]
    movs	r2, #63
    add	r0, r2, #0
    ldrb	r3, [r7, #28]
    and	r0, r3
    lsl	r0, r0, #1
    ldr	r3, [sp, #8]
    orr	r0, r3
    and	r0, r2
    lsl	r0, r0, #8
    and	r1, r5
    orr	r1, r0
    and	r1, r6
    and	r1, r4
    str	r1, [sp, #4]
    ldr	r1, =0x000028A4
    add	r0, r7, r1
    ldrb	r2, [r0, #0]
    movs	r4, #127
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    add	r2, sp, #4
    mov	r1, sp
    bl	F_0800A3B4
    mov	r3, r9
    ldrh	r1, [r3, #2]
    mov	r0, r8
    bl	F_08010248
    mov	r0, sl
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #25
    add	r0, #1
    and	r0, r4
    movs	r1, #128
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    mov	r2, sl
    strb	r1, [r2, #0]
.L_skip_9:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
