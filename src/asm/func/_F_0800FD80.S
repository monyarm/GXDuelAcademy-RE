.file "_F_0800FD80.S"
.thumb
F_0800FD80:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	r8, r0
    add	r3, r1, #0
    ldr	r1, =PlayerDuelData
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r5
    add	r6, r2, r1
    ldrh	r0, [r6, #28]
    lsl	r4, r0, #19
    lsr	r0, r4, #25
    mov	ip, r1
    cmp	r3, r0
    bge	.L_skip
    add	r0, r3, r2
    ldr	r1, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, ip
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    str	r0, [sp, #0]
    lsr	r0, r4, #25
    sub	r0, #1
    cmp	r3, r0
    bge	.L_skip_2
    mov	sl, r5
    add	r5, r2, #0
    add	r7, r1, #0
    str	r6, [sp, #4]
    add	r0, r5, r7
    add	r4, r3, r0
    ldr	r1, =0xFFFFF00F
    mov	r9, r1
.L_loop:
    add	r0, r5, #1
    add	r0, r3, r0
    add	r0, r0, r7
    ldrb	r1, [r0, #0]
    strb	r1, [r4, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r6, sl
    mul	r6, r0
    add	r0, r6, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    movs	r0, #255
    add	r1, r3, #0
    and	r1, r0
    lsl	r1, r1, #4
    mov	r0, r9
    ldrh	r6, [r2, #50]
    and	r0, r6
    orr	r0, r1
    strh	r0, [r2, #50]
    add	r4, #1
    add	r3, #1
    ldr	r1, [sp, #4]
    ldrh	r1, [r1, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    sub	r0, #1
    cmp	r3, r0
    blt	.L_loop
.L_skip_2:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r0
    add	r2, ip
    ldrh	r3, [r2, #28]
    lsl	r1, r3, #19
    lsr	r1, r1, #25
    sub	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #28]
    ldr	r0, [sp, #0]
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #255
.L_skip_3:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
