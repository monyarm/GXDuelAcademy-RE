.file "effectBottomlessShiftingSand.S"
.thumb
EffectBottomlessShiftingSand:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, [r5, #0]
    ldr	r1, =0x0007FE00
    and	r1, r0
    movs	r2, #172
    lsl	r2, r2, #8
    add	r4, r0, #0
    cmp	r1, r2
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r7, =PlayerDuelData
    ldrh	r2, [r5, #0]
    lsl	r3, r2, #23
    lsr	r1, r3, #24
    movs	r0, #127
    mov	r9, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r2
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    lsl	r1, r1, #16
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r0, r7, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r1, r1, #23
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    lsr	r1, r3, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r9
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    movs	r0, #1
    neg	r0, r0
    mov	ip, r0
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    cmp	r0, #127
    bgt	.L_skip_9
    cmp	r0, #126
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    b	.L_skip_4
    .ltorg
.L_skip_9:
    cmp	r0, #128
    beq	.L_skip_12
    b	.L_skip_4
.L_skip_12:
    movs	r0, #16
    neg	r0, r0
    add	r1, r0, #0
    ldrb	r2, [r5, #8]
    and	r1, r2
    strb	r1, [r5, #8]
    movs	r1, #255
    strb	r1, [r5, #9]
    movs	r4, #0
    ldr	r3, =PlayerDuelData
    add	r3, #40
    mov	sl, r3
    mov	r9, r0
.L_loop_2:
    movs	r7, #0
    add	r0, r4, #1
    mov	r8, r0
    movs	r2, #11
    add	r1, r4, #0
    mul	r1, r2
    ldr	r3, =PlayerDuelData
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r0, r3, r2
    add	r6, r1, r0
.L_loop:
    ldrb	r3, [r6, #0]
    cmp	r3, #255
    beq	.L_skip_13
    movs	r4, #127
    add	r0, r3, #0
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r2, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r2, r0
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_13
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r4, #0
    and	r1, r0
    cmp	r1, #0
    bne	.L_skip_13
    mov	r1, sl
    add	r0, r2, r1
    ldr	r2, [r0, #0]
    cmp	ip, r2
    bge	.L_skip_14
    mov	r0, r9
    ldrb	r1, [r5, #8]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r5, #8]
    strb	r3, [r5, #9]
    mov	ip, r2
    b	.L_skip_13
    .ltorg
.L_skip_14:
    cmp	ip, r2
    bne	.L_skip_13
    ldrb	r2, [r5, #8]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    add	r0, r5, #0
    add	r0, #9
    add	r0, r0, r1
    strb	r3, [r0, #0]
    ldrb	r2, [r5, #8]
    lsl	r1, r2, #28
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    mov	r0, r9
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #8]
.L_skip_13:
    add	r6, #1
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop
    mov	r4, r8
    cmp	r4, #1
    ble	.L_loop_2
    ldrb	r3, [r5, #8]
    lsl	r0, r3, #28
    lsr	r1, r0, #28
    cmp	r1, #0
    bne	.L_skip_15
    b	.L_skip_2
.L_skip_15:
    cmp	r1, #1
    beq	.L_skip_16
    add	r0, r1, #0
    cmp	r0, #1
    bhi	.L_skip_17
    b	.L_skip_2
.L_skip_17:
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_skip_19
.L_skip_16:
    ldrb	r1, [r5, #9]
    movs	r0, #1
    bl	F_08022084
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
.L_loop_3:
    lsr	r0, r0, #31
    ldrb	r1, [r5, #9]
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    bl	F_080184C0
    b	.L_skip_2
.L_skip_19:
    ldrb	r1, [r5, #9]
    movs	r0, #1
    bl	F_08022084
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    b	.L_loop_3
.L_skip_18:
    ldr	r1, =str_there_are_several_face_up_monsters_with
    ldrb	r3, [r5, #9]
    movs	r0, #127
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r0, #40
    add	r2, r2, r0
    ldr	r2, [r2, #0]
    mov	r0, sp
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #127
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_21
.L_loop_4:
    add	r0, r5, #0
    add	r0, #9
    add	r0, r0, r4
    ldrb	r1, [r0, #0]
    movs	r0, #55
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r4, #1
    ldrb	r2, [r5, #8]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop_4
    b	.L_skip_21
.L_skip_11:
    ldr	r0, =0x00E000E0
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r3, =0x00005668
    add	r0, r7, r3
    ldrb	r6, [r0, #0]
    add	r0, r6, #0
    mov	r1, r9
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r0, r6, #0
    mov	r3, r8
    and	r0, r3
    asr	r0, r0, #7
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    add	r4, r7, #0
    add	r4, #40
    add	r2, r2, r4
    ldrb	r3, [r5, #9]
    mov	r0, r9
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r8
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r2, [r2, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bne	.L_skip_22
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    movs	r4, #0
    lsl	r7, r6, #16
    cmp	r0, #0
    beq	.L_skip_23
.L_loop_5:
    add	r0, r5, #0
    add	r0, #9
    add	r0, r0, r4
    ldrb	r1, [r0, #0]
    movs	r0, #55
    movs	r2, #0
    bl	DrawDialogueNumber
    add	r4, #1
    ldrb	r2, [r5, #8]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop_5
.L_skip_23:
    lsr	r1, r7, #16
    movs	r0, #1
    bl	F_08022084
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r6, #0
    bl	F_080184C0
    b	.L_skip_2
    .ltorg
.L_skip_22:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_21:
    movs	r0, #126
    b	.L_skip_20
.L_skip_4:
    ldr	r0, =0x0007FE00
    and	r0, r4
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip_2
    ldr	r7, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r2, #127
    mov	r8, r2
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r7, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r0, r0, #23
    lsr	r1, r1, #31
    cmp	r0, r1
    bne	.L_skip_2
    lsr	r1, r3, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_2
    ldrb	r5, [r5, #0]
    lsl	r4, r5, #31
    lsr	r0, r4, #31
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #4
    bhi	.L_skip_2
    lsr	r0, r4, #31
    lsr	r1, r3, #24
    add	r2, r1, #0
    bl	F_080184C0
.L_skip_2:
    movs	r0, #0
.L_skip_20:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
