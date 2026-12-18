.file "_F_0800AA3C.S"
.thumb
F_0800AA3C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r7, =DuelState
    ldr	r2, [r7, #8]
    movs	r5, #1
    mov	r9, r2
    mov	r0, r9
    and	r0, r5
    mov	r9, r0
    movs	r0, #2
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #17
    str	r0, [sp, #4]
    lsr	r2, r2, #16
    lsl	r1, r2, #24
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r6, r0, #31
    movs	r3, #127
    mov	r8, r1
    and	r1, r3
    mov	r8, r1
    lsr	r2, r2, #8
    mov	sl, r2
    add	r4, r6, #0
    and	r4, r5
    lsl	r4, r4, #7
    mov	r0, r8
    and	r0, r3
    orr	r4, r0
    lsl	r0, r2, #8
    orr	r4, r0
    add	r0, r4, #0
    bl	F_08008C6C
    add	r0, r4, #0
    bl	F_08008ED8
    lsl	r2, r0, #16
    lsr	r4, r2, #16
    add	r5, r4, #0
    ldrb	r3, [r7, #14]
    cmp	r3, #0
    beq	.L_skip
    cmp	r3, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    mov	r0, r8
    cmp	r0, #15
    bne	.L_skip_4
    ldr	r5, =DuelFieldState
    lsr	r0, r2, #24
    add	r1, r5, #0
    add	r1, #41
    strb	r0, [r1, #0]
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r6, #0
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r7, r5, #0
    cmp	r0, #10
    bls	.L_skip_5
    lsl	r0, r4, #24
    lsr	r1, r0, #24
    add	r0, r5, #0
    add	r0, #43
    add	r0, r6, r0
    ldrb	r2, [r0, #0]
    cmp	r2, r1
    bls	.L_skip_6
    add	r2, r1, #0
    movs	r1, #0
    b	.L_skip_7
    .ltorg
.L_skip_6:
    add	r0, r2, #0
    add	r0, #9
    cmp	r0, r1
    bge	.L_skip_8
    add	r0, r1, #0
    sub	r0, #9
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    movs	r1, #9
    b	.L_skip_7
.L_skip_8:
    sub	r0, r1, r2
    lsl	r0, r0, #24
    lsr	r1, r0, #24
.L_skip_7:
    add	r0, r7, #0
    add	r0, #43
    add	r0, r6, r0
    strb	r2, [r0, #0]
    add	r0, r7, #0
    add	r0, #42
    b	.L_skip_9
.L_skip_5:
    add	r0, r5, #0
    add	r0, #43
    add	r0, r6, r0
    strb	r3, [r0, #0]
    add	r0, r5, #0
    add	r0, #42
    strb	r4, [r0, #0]
    b	.L_skip_10
.L_skip_4:
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #40
    strb	r5, [r1, #0]
    lsr	r1, r2, #24
    add	r0, #41
.L_skip_9:
    strb	r1, [r0, #0]
.L_skip_10:
    movs	r0, #0
    str	r0, [sp, #0]
    mov	r0, r9
    add	r1, r6, #0
    mov	r2, r8
    mov	r3, sl
    bl	F_08094318
    ldr	r1, =DuelFieldState
    ldr	r0, =0x0000FFFD
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    ldr	r0, [sp, #4]
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_3
    .ltorg
.L_skip_11:
    ldr	r1, =DuelState
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #1]
    and	r0, r2
    strb	r0, [r1, #1]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #10]
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip_3
    ldrb	r1, [r7, #15]
    lsr	r0, r1, #2
    movs	r1, #1
    and	r0, r1
    str	r0, [sp, #0]
    mov	r0, r9
    add	r1, r6, #0
    mov	r2, r8
    mov	r3, sl
    bl	F_08094318
    ldrb	r0, [r7, #15]
    add	r0, #1
    strb	r0, [r7, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r1, =BaseMemoryAddr
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #27
    lsr	r2, r2, #30
    movs	r1, #8
    sub	r1, r1, r2
    bl	F_080F240C
    cmp	r0, #4
    ble	.L_skip_3
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r7, #1]
    and	r0, r2
    strb	r0, [r7, #1]
.L_skip_3:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
