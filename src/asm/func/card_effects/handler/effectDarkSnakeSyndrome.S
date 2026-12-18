.file "effectDarkSnakeSyndrome.S"
.thumb
EffectDarkSnakeSyndrome:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, [r6, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    movs	r2, #1
    mov	r9, r2
    mov	r3, r9
    ldrb	r1, [r1, #0]
    lsl	r3, r1
    mov	r9, r3
    movs	r0, #100
    mov	r1, r9
    mul	r1, r0
    mov	r9, r1
    movs	r5, #0
    add	r2, sp, #16
    mov	r8, r2
    movs	r7, #1
    mov	sl, r8
    add	r4, sp, #12
    lsl	r1, r1, #16
    str	r1, [sp, #20]
    mov	r3, r9
    lsr	r0, r3, #16
    lsl	r0, r0, #16
    str	r0, [sp, #24]
.L_loop:
    strh	r7, [r4, #0]
    add	r2, r7, #0
    lsl	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #14
    str	r0, [sp, #0]
    str	r7, [sp, #4]
    mov	r0, sl
    str	r0, [sp, #8]
    ldr	r0, =CARD_DES_WOMBAT
    movs	r1, #255
    movs	r3, #1
    bl	F_08010A30
    cmp	r0, #0
    beq	.L_skip_5
    mov	r1, r8
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_6
    movs	r0, #87
    cmp	r5, #0
    beq	.L_skip_7
    ldr	r0, =0x00008057
.L_skip_7:
    mov	r2, sl
    ldrb	r1, [r2, #0]
    movs	r2, #1
    bl	DrawDialogueNumber
.L_skip_6:
    movs	r0, #0
    strh	r0, [r4, #0]
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #42
    cmp	r5, #0
    beq	.L_skip_9
    ldr	r0, =0x0000802A
.L_skip_9:
    ldr	r3, [sp, #20]
    lsr	r1, r3, #16
    ldr	r3, [sp, #24]
    lsr	r2, r3, #16
    bl	DrawDialogueNumber
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r5, #0
    mul	r2, r0
    add	r1, #8
    add	r2, r2, r1
    ldr	r0, [r2, #0]
    add	r0, r9
    str	r0, [r2, #0]
.L_skip_8:
    add	r4, #2
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r0, r1, #31
    movs	r7, #1
    sub	r0, r7, r0
    lsl	r0, r0, #1
    add	r0, sp
    add	r0, #12
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r0, =0x0000159B
    lsr	r1, r1, #31
    add	r2, r7, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #131
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #0
    str	r1, [sp, #4]
    mov	r4, r8
    str	r4, [sp, #8]
    movs	r1, #255
    movs	r3, #32
    bl	F_08010A30
    add	r5, r0, #0
    cmp	r5, #0
    ble	.L_skip_10
    ldrb	r0, [r4, #0]
    cmp	r0, #255
    beq	.L_skip_10
    add	r0, r7, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #87
    cmp	r0, #0
    bne	.L_skip_11
    ldr	r2, =0x00008057
.L_skip_11:
    mov	r3, r8
    ldrb	r1, [r3, #0]
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawDialogueNumber
    add	r0, r7, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #42
    cmp	r0, #0
    bne	.L_skip_12
    ldr	r2, =0x0000802A
.L_skip_12:
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #18
    lsr	r1, r1, #16
    add	r0, r2, #0
    movs	r2, #0
    bl	DrawDialogueNumber
.L_skip_10:
    movs	r5, #0
    mov	r2, r9
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    add	r4, sp, #12
.L_loop_2:
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip_13
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    lsl	r2, r5, #16
    orr	r2, r7
    movs	r1, #21
    bl	F_08059478
.L_skip_13:
    add	r4, #2
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_2
    b	.L_skip_2
    .ltorg
.L_skip_4:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r2, #66
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r2, =0x00008042
.L_skip_14:
    ldrh	r6, [r6, #0]
    lsl	r1, r6, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	F_08022084
.L_skip_2:
    movs	r0, #0
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
