.file "_F_0801C320.S"
.thumb
F_0801C320:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    ldr	r0, =UnkRam_020214E0
    mov	r9, r0
    ldrh	r1, [r0, #2]
    mov	r8, r1
    movs	r2, #128
    mov	r0, r8
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    str	r0, [sp, #8]
    movs	r4, #127
    mov	r7, r8
    and	r7, r4
    ldr	r3, =PlayerDuelData
    lsl	r1, r7, #2
    add	r1, r1, r7
    lsl	r1, r1, #4
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r5, [sp, #8]
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r3, r0, #24
    and	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    mov	sl, r2
    add	r0, r3, #0
    add	r5, r4, #0
    and	r5, r0
    ldrh	r6, [r1, #50]
    lsl	r0, r6, #20
    lsr	r6, r0, #24
    add	r1, #51
    ldrb	r2, [r1, #0]
    lsl	r3, r2, #27
    lsr	r0, r3, #31
    str	r0, [sp, #12]
    lsl	r0, r2, #26
    lsr	r4, r0, #31
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r0, r9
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
    add	r1, r9
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r3, #0
    bge	.L_skip_4
    movs	r0, #17
    neg	r0, r0
    and	r0, r2
    b	.L_skip_5
.L_skip_4:
    movs	r0, #16
    orr	r0, r2
.L_skip_5:
    strb	r0, [r1, #0]
    mov	r0, r8
    bl	F_0800E2E4
    movs	r3, #1
    mov	ip, r3
    mov	r2, ip
    mov	r0, sl
    and	r2, r0
    ldr	r0, [sp, #0]
    movs	r1, #2
    neg	r1, r1
    and	r0, r1
    orr	r0, r2
    lsl	r5, r5, #1
    mov	r9, r5
    movs	r3, #255
    neg	r3, r3
    mov	r8, r3
    and	r0, r3
    orr	r0, r5
    movs	r1, #63
    and	r6, r1
    lsl	r6, r6, #8
    str	r6, [sp, #16]
    ldr	r5, =0xFFFFC0FF
    and	r0, r5
    orr	r0, r6
    mov	r6, ip
    and	r4, r6
    lsl	r4, r4, #14
    ldr	r3, =0xFFFFBFFF
    and	r0, r3
    orr	r0, r4
    ldr	r1, [sp, #12]
    and	r1, r6
    lsl	r1, r1, #15
    ldr	r6, =0xFFFF7FFF
    mov	sl, r6
    and	r0, r6
    orr	r0, r1
    str	r0, [sp, #0]
    ldr	r1, [sp, #4]
    movs	r0, #2
    neg	r0, r0
    and	r1, r0
    orr	r1, r2
    mov	r2, r8
    and	r1, r2
    mov	r6, r9
    orr	r1, r6
    and	r1, r5
    ldr	r0, [sp, #16]
    orr	r1, r0
    and	r1, r3
    orr	r1, r4
    str	r1, [sp, #4]
    movs	r2, #0
    ldr	r3, [sp, #12]
    cmp	r3, #0
    bne	.L_skip_6
    movs	r2, #1
.L_skip_6:
    mov	r0, ip
    and	r0, r2
    lsl	r0, r0, #15
    mov	r5, sl
    and	r1, r5
    orr	r1, r0
    str	r1, [sp, #4]
    ldr	r2, =PlayerDuelData
    lsl	r0, r7, #2
    add	r0, r0, r7
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    ldr	r6, [sp, #8]
    mul	r1, r6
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
