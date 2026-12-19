.file "_F_08076660.S"
.thumb
F_08076660:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, =PlayerDuelData
    mov	sl, r0
    movs	r1, #255
    ldr	r0, =UnkRam_0201A550
    movs	r2, #1
    mov	r9, r2
.L_loop:
    str	r1, [r0, #0]
    str	r1, [r0, #8]
    add	r0, #4
    movs	r3, #1
    neg	r3, r3
    add	r9, r3
    mov	r2, r9
    cmp	r2, #0
    bge	.L_loop
    movs	r3, #0
    mov	r9, r3
    ldr	r0, =SysState
    str	r0, [sp, #4]
.L_loop_3:
    movs	r1, #0
    str	r1, [sp, #0]
    mov	r2, r9
    add	r2, #1
    str	r2, [sp, #8]
.L_loop_2:
    movs	r0, #11
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    ldr	r1, [sp, #0]
    add	r0, r1, r0
    ldr	r2, =PlayerDuelData
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r1, r2, r3
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r4
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r0, r4, #0
    movs	r1, #128
    and	r0, r1
    asr	r0, r0, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    mov	r3, sl
    add	r1, r2, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    movs	r3, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r7, r0, #23
    ldrh	r0, [r1, #36]
    lsl	r3, r0, #17
    mov	r0, sl
    add	r0, #40
    add	r0, r2, r0
    ldrh	r6, [r0, #0]
    mov	r0, sl
    add	r0, #44
    add	r2, r2, r0
    ldrh	r5, [r2, #0]
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r2, r0, #31
    mov	r8, r2
    lsl	r1, r1, #26
    lsr	r1, r1, #31
    mov	ip, r1
    ldr	r0, =card_stats
    lsr	r3, r3, #15
    add	r3, r3, r0
    ldr	r0, [r3, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip
    ldr	r1, [sp, #4]
    movs	r3, #130
    lsl	r3, r3, #2
    add	r0, r1, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #26
    cmp	r0, #8
    beq	.L_skip_2
    cmp	r2, #0
    bne	.L_skip_3
    movs	r6, #0
    movs	r5, #0
.L_skip_3:
    mov	r0, r8
    cmp	r0, #0
    beq	.L_skip
.L_skip_2:
    mov	r1, ip
    cmp	r1, #0
    beq	.L_skip_4
    lsl	r0, r7, #2
    ldr	r2, =UnkRam_0201A558
    add	r1, r0, r2
    ldrh	r3, [r1, #2]
    cmp	r3, r5
    bcs	.L_skip
    lsl	r0, r5, #16
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    lsl	r0, r7, #2
    ldr	r2, =UnkRam_0201A550
    add	r1, r0, r2
    ldrh	r3, [r1, #2]
    cmp	r3, r6
    bcs	.L_skip
    lsl	r0, r6, #16
.L_skip_5:
    orr	r4, r0
    str	r4, [r1, #0]
.L_skip:
    ldr	r0, [sp, #0]
    add	r0, #1
    str	r0, [sp, #0]
    cmp	r0, #4
    ble	.L_loop_2
    ldr	r1, [sp, #8]
    mov	r9, r1
    cmp	r1, #1
    bgt	.L_skip_6
    b	.L_loop_3
.L_skip_6:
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
