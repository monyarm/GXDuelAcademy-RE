.file "_F_08011598.S"
.thumb
F_08011598:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r1, #128
    and	r1, r0
    asr	r1, r1, #7
    add	r7, r1, #0
    ldr	r2, =PlayerDuelData
    movs	r3, #127
    add	r1, r3, #0
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r1, r7, #0
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #50]
    lsl	r0, r0, #20
    lsr	r0, r0, #24
    add	r4, r3, #0
    and	r4, r0
    add	r3, r1, r2
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    sub	r0, #1
    mov	ip, r2
    cmp	r4, r0
    bge	.L_skip
    mov	sl, r5
    add	r5, r1, #0
    ldr	r6, =UnkRam_02024B74 - PlayerDuelData
    add	r6, ip
    mov	r8, r3
    ldr	r0, =0xFFFFF00F
    mov	r9, r0
.L_loop:
    add	r1, r4, r5
    add	r1, r1, r6
    add	r0, r5, #1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r3, [r0, #0]
    strb	r3, [r1, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r1, sl
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r3, =PlayerDuelData
    add	r2, r2, r3
    movs	r1, #255
    and	r1, r4
    lsl	r1, r1, #4
    mov	r0, r9
    ldrh	r3, [r2, #50]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #50]
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    mov	r1, r8
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    sub	r0, #1
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r7, #0
    mul	r2, r0
    add	r2, ip
    ldr	r3, [r2, #28]
    lsl	r0, r3, #12
    lsr	r0, r0, #25
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #13
    ldr	r1, =0xFFF01FFF
    and	r1, r3
    orr	r1, r0
    str	r1, [r2, #28]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
