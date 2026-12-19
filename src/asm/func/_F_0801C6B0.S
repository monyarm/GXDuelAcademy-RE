.file "_F_0801C6B0.S"
.thumb
F_0801C6B0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    ldr	r7, =UnkRam_020214E0
    ldrh	r1, [r7, #2]
    movs	r2, #128
    add	r0, r1, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r6, r0, #23
    movs	r0, #127
    mov	ip, r0
    mov	r4, ip
    and	r4, r1
    ldr	r3, =PlayerDuelData
    lsl	r0, r4, #2
    add	r0, r0, r4
    lsl	r0, r0, #4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r1, [r0, #48]
    lsl	r1, r1, #12
    lsr	r3, r1, #24
    and	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    add	r1, r3, #0
    mov	r3, ip
    and	r3, r1
    ldrh	r5, [r0, #50]
    lsl	r1, r5, #20
    lsr	r5, r1, #24
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #31
    mov	sl, r1
    lsl	r0, r0, #26
    lsr	r0, r0, #31
    mov	r9, r0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r0, r0, r7
    mov	r8, r0
    ldrb	r1, [r0, #0]
    lsl	r1, r1, #25
    str	r1, [sp, #4]
    cmp	r1, #0
    bne	.L_skip
    ldrh	r0, [r7, #4]
    cmp	r0, #0
    beq	.L_skip_2
    movs	r1, #2
    neg	r1, r1
    ldr	r0, [sp, #0]
    and	r0, r1
    orr	r2, r0
    mov	r0, ip
    and	r3, r0
    lsl	r1, r3, #1
    movs	r0, #255
    neg	r0, r0
    and	r2, r0
    orr	r2, r1
    movs	r0, #63
    and	r5, r0
    lsl	r1, r5, #8
    ldr	r0, =0xFFFFC0FF
    and	r2, r0
    orr	r2, r1
    mov	r5, r9
    lsl	r1, r5, #14
    ldr	r0, =0xFFFFBFFF
    and	r2, r0
    orr	r2, r1
    mov	r0, sl
    lsl	r1, r0, #15
    ldr	r0, =0xFFFF7FFF
    and	r2, r0
    orr	r2, r1
    str	r2, [sp, #0]
    mov	r0, sp
    movs	r1, #3
    bl	F_0800A3E0
    mov	r1, r8
    ldrb	r2, [r1, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    mov	r2, r8
    strb	r0, [r2, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r0, [r7, #4]
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #31
    bl	F_0800E0E0
    b	.L_skip_4
.L_skip_2:
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #31
    bl	F_0800E11C
.L_skip_4:
    ldr	r1, =UnkRam_020214E0
    movs	r5, #145
    lsl	r5, r5, #4
    add	r1, r1, r5
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_3:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
