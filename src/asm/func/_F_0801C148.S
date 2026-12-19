.file "_F_0801C148.S"
.thumb
F_0801C148:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    ldr	r0, =UnkRam_020214E0
    mov	ip, r0
    ldrh	r7, [r0, #2]
    movs	r2, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r8, r0
    movs	r4, #127
    add	r5, r7, #0
    and	r5, r4
    mov	r1, ip
    ldrh	r1, [r1, #4]
    str	r1, [sp, #8]
    ldr	r3, =PlayerDuelData
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r6, r8
    mul	r6, r0
    add	r0, r6, #0
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r3, r0, #24
    and	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    str	r2, [sp, #12]
    add	r0, r3, #0
    and	r4, r0
    ldrh	r2, [r1, #50]
    lsl	r0, r2, #20
    lsr	r6, r0, #24
    add	r1, #51
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #27
    lsr	r0, r0, #31
    str	r0, [sp, #16]
    lsl	r3, r2, #26
    lsr	r0, r3, #31
    mov	r9, r0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r0, ip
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
    movs	r1, #145
    lsl	r1, r1, #4
    add	r1, ip
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_3
    .ltorg
.L_skip:
    cmp	r3, #0
    bge	.L_skip_4
    movs	r0, #33
    neg	r0, r0
    and	r0, r2
    b	.L_skip_5
.L_skip_4:
    movs	r0, #32
    orr	r0, r2
.L_skip_5:
    strb	r0, [r1, #0]
    lsl	r3, r5, #2
    mov	sl, r3
    ldr	r0, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r2, =PlayerDuelData
    add	r0, r3, r5
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r2
    add	r2, r0, #0
    add	r2, #51
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_7
    movs	r0, #17
    neg	r0, r0
    and	r0, r1
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #16
    orr	r0, r1
.L_skip_8:
    strb	r0, [r2, #0]
.L_skip_6:
    add	r0, r7, #0
    bl	F_0800E2E4
    movs	r0, #2
    neg	r0, r0
    ldr	r2, [sp, #0]
    and	r2, r0
    ldr	r0, [sp, #12]
    orr	r2, r0
    lsl	r1, r4, #1
    movs	r0, #255
    neg	r0, r0
    and	r2, r0
    orr	r2, r1
    movs	r0, #63
    and	r6, r0
    lsl	r1, r6, #8
    ldr	r0, =0xFFFFC0FF
    and	r2, r0
    orr	r2, r1
    mov	r1, r9
    lsl	r0, r1, #14
    ldr	r4, =0xFFFFBFFF
    and	r2, r4
    orr	r2, r0
    movs	r3, #1
    ldr	r6, [sp, #16]
    lsl	r0, r6, #15
    ldr	r6, =0xFFFF7FFF
    and	r2, r6
    orr	r2, r0
    str	r2, [sp, #0]
    str	r2, [sp, #4]
    movs	r1, #0
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_9
    movs	r1, #1
.L_skip_9:
    add	r0, r3, #0
    and	r0, r1
    lsl	r0, r0, #14
    add	r1, r4, #0
    and	r1, r2
    orr	r1, r0
    str	r1, [sp, #4]
    ldr	r2, [sp, #8]
    cmp	r2, #0
    beq	.L_skip_10
    movs	r0, #0
    ldr	r2, [sp, #16]
    cmp	r2, #0
    bne	.L_skip_11
    movs	r0, #1
.L_skip_11:
    and	r3, r0
    lsl	r0, r3, #15
    and	r1, r6
    orr	r1, r0
    str	r1, [sp, #4]
.L_skip_10:
    ldr	r2, =PlayerDuelData
    mov	r3, sl
    add	r0, r3, r5
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r6, r8
    mul	r6, r1
    add	r1, r6, #0
    add	r0, r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #17
    add	r2, sp, #4
    mov	r1, sp
    bl	F_0800A3B4
    ldr	r2, =UnkRam_020214E0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_3:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
