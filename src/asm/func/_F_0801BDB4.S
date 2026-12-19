.file "_F_0801BDB4.S"
.thumb
F_0801BDB4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #36
    ldr	r0, =UnkRam_020214E0
    mov	sl, r0
    ldrb	r5, [r0, #2]
    movs	r3, #128
    add	r2, r5, #0
    and	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    movs	r4, #127
    add	r1, r5, #0
    and	r1, r4
    ldr	r7, =PlayerDuelData
    mov	ip, r7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    mov	r1, ip
    add	r2, r0, r1
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r3, r1
    lsl	r3, r3, #16
    lsr	r7, r3, #23
    add	r0, r1, #0
    mov	r8, r4
    mov	r3, r8
    and	r3, r0
    mov	r8, r3
    ldrh	r1, [r2, #50]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    add	r3, r4, #0
    and	r3, r0
    str	r3, [sp, #12]
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #31
    str	r1, [sp, #16]
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    str	r0, [sp, #20]
    mov	r4, sl
    ldrh	r1, [r4, #4]
    movs	r0, #128
    lsl	r0, r0, #8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #31
    movs	r0, #248
    lsl	r0, r0, #7
    and	r0, r1
    lsr	r0, r0, #10
    mov	r9, r0
    movs	r0, #252
    lsl	r0, r0, #2
    and	r0, r1
    lsr	r0, r0, #4
    str	r0, [sp, #24]
    movs	r0, #8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #19
    str	r0, [sp, #28]
    movs	r0, #4
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #18
    str	r0, [sp, #32]
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r0, sl
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r0, #1
    bne	.L_skip
    ldr	r1, =DuelState
    movs	r0, #16
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =card_number_to_id
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_METAL_REFLECT_SLIME
    cmp	r1, r0
    beq	.L_skip_5
    cmp	r1, r0
    bgt	.L_skip_6
    ldr	r0, =CARD_EMBODIMENT_OF_APOPHIS
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_ORD_5935
    cmp	r1, r0
    beq	.L_skip_5
    add	r0, #218
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_7
.L_skip_5:
    cmp	r7, r6
    bne	.L_skip_8
    mov	r3, r8
    cmp	r3, #5
    bne	.L_skip_8
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_8
    ldrh	r1, [r4, #4]
    add	r0, r5, #0
    bl	F_0800E38C
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    lsl	r0, r6, #7
    movs	r1, #5
    orr	r0, r1
    ldr	r3, [sp, #12]
    lsl	r1, r3, #8
    orr	r0, r1
    strh	r0, [r2, #56]
    str	r5, [sp, #0]
    add	r0, r6, #0
    ldr	r1, [sp, #24]
    ldr	r2, [sp, #28]
    ldr	r3, [sp, #32]
    bl	F_08009EE8
.L_skip_4:
    movs	r7, #145
    lsl	r7, r7, #4
    add	r1, r4, r7
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_3
    .ltorg
.L_skip_8:
    movs	r3, #127
    mov	sl, r3
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r4, =PlayerDuelData
    add	r1, r1, r4
    ldrh	r2, [r1, #56]
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    beq	.L_skip_9
    mov	r3, r8
    cmp	r3, #0
    bne	.L_skip_9
    ldrh	r2, [r1, #56]
    movs	r1, #128
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r4, r0, #31
    mov	ip, r4
    movs	r0, #127
    add	r3, r2, #0
    and	r3, r0
    lsr	r1, r2, #8
    mov	r0, sl
    and	r1, r0
    mov	sl, r1
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_9
    cmp	r2, #5
    beq	.L_skip_9
    movs	r0, #11
    mul	r0, r4
    add	r0, #5
    add	r0, r1, r0
    ldr	r4, =PlayerDuelData
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r4, r2
    add	r1, r0, r1
    ldrb	r0, [r1, #0]
    cmp	r0, r5
    bne	.L_skip_10
    movs	r0, #255
    strb	r0, [r1, #0]
.L_skip_10:
    mov	r4, sl
    add	r1, r3, r4
    movs	r0, #255
    str	r0, [sp, #0]
    mov	r0, ip
    movs	r2, #0
    movs	r3, #0
    bl	F_08009EE8
.L_skip_9:
    mov	r0, r8
    cmp	r0, #15
    bgt	.L_skip_7
    cmp	r0, #12
    blt	.L_skip_7
    mov	r1, r9
    cmp	r1, #5
    bne	.L_skip_7
    ldr	r2, [sp, #28]
    cmp	r2, #0
    bne	.L_skip_7
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #56]
.L_skip_7:
    add	r0, r5, #0
    mov	r1, r9
    bl	F_0800F26C
    movs	r0, #127
    and	r0, r5
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_skip_11
    movs	r0, #1
    mov	r3, r8
    cmp	r3, #5
    beq	.L_skip_12
    cmp	r3, #5
    bgt	.L_skip_13
    cmp	r3, #0
    beq	.L_skip_12
    b	.L_skip_14
    .ltorg
.L_skip_13:
    mov	r4, r8
    cmp	r4, #10
    beq	.L_skip_12
.L_skip_14:
    movs	r0, #0
.L_skip_12:
    mov	r1, r9
    cmp	r1, #5
    beq	.L_skip_15
    cmp	r1, #5
    bgt	.L_skip_16
    cmp	r1, #0
    beq	.L_skip_15
    b	.L_skip_17
.L_skip_16:
    mov	r2, r9
    cmp	r2, #10
    beq	.L_skip_15
.L_skip_17:
    movs	r0, #0
.L_skip_15:
    cmp	r0, #0
    bne	.L_skip_11
    ldr	r4, =UnkRam_020214E0
    ldrh	r1, [r4, #4]
    add	r0, r5, #0
    bl	F_0800E38C
    movs	r3, #145
    lsl	r3, r3, #4
    add	r4, r4, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
.L_skip_11:
    ldr	r4, =UnkRam_020214E0
    ldrh	r1, [r4, #4]
    add	r0, r5, #0
    bl	F_0800E38C
    movs	r1, #2
    neg	r1, r1
    ldr	r0, [sp, #4]
    and	r0, r1
    orr	r7, r0
    mov	r2, r8
    lsl	r0, r2, #1
    movs	r3, #255
    neg	r3, r3
    mov	r8, r3
    and	r7, r3
    orr	r7, r0
    movs	r0, #63
    mov	sl, r0
    ldr	r2, [sp, #12]
    and	r2, r0
    lsl	r0, r2, #8
    ldr	r3, =0xFFFFC0FF
    mov	ip, r3
    and	r7, r3
    orr	r7, r0
    ldr	r2, [sp, #20]
    lsl	r0, r2, #14
    ldr	r3, =0xFFFFBFFF
    and	r7, r3
    orr	r7, r0
    ldr	r2, [sp, #16]
    lsl	r0, r2, #15
    ldr	r2, =0xFFFF7FFF
    and	r7, r2
    orr	r7, r0
    str	r7, [sp, #4]
    ldr	r0, [sp, #8]
    and	r0, r1
    orr	r6, r0
    movs	r1, #127
    mov	r7, r9
    lsl	r0, r7, #1
    mov	r7, r8
    and	r6, r7
    orr	r6, r0
    ldr	r0, [sp, #24]
    mov	r7, sl
    and	r0, r7
    lsl	r0, r0, #8
    mov	r7, ip
    and	r6, r7
    orr	r6, r0
    ldr	r7, [sp, #32]
    lsl	r0, r7, #14
    and	r6, r3
    orr	r6, r0
    ldr	r3, [sp, #28]
    lsl	r0, r3, #15
    and	r6, r2
    orr	r6, r0
    str	r6, [sp, #8]
    ldr	r3, =PlayerDuelData
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r1, #128
    and	r5, r1
    lsl	r1, r5, #16
    lsr	r1, r1, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    add	r2, sp, #8
    add	r1, sp, #4
    bl	F_0800A3B4
    ldr	r7, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r4, r7
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_3:
    add	sp, #36
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
