.file "_F_08027308.S"
.thumb
F_08027308:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	ip, r0
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =UnkRam_02020630
    mov	r8, r1
    movs	r3, #129
    lsl	r3, r3, #2
    add	r3, r8
    ldr	r0, =0x0000F025
    strh	r0, [r3, #0]
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r7, ip
    mul	r7, r0
    add	r5, r7, r2
    ldrh	r4, [r5, #30]
    lsl	r1, r4, #21
    lsr	r1, r1, #25
    mov	r4, ip
    lsl	r0, r4, #24
    lsr	r0, r0, #16
    orr	r1, r0
    ldr	r0, =0x00000206
    add	r0, r8
    strh	r1, [r0, #0]
    movs	r4, #0
    ldrh	r1, [r5, #30]
    lsl	r0, r1, #21
    lsr	r0, r0, #25
    mov	r9, r2
    mov	sl, r3
    cmp	r4, r0
    bge	.L_skip
    add	r6, r5, #0
    movs	r5, #130
    lsl	r5, r5, #2
    add	r5, r8
    ldr	r0, =PlayerDuelData_unk_29A4_0
    add	r0, r9
    movs	r2, #128
    mov	r8, r2
    add	r3, r7, r0
.L_loop:
    ldrb	r1, [r3, #0]
    movs	r2, #127
    and	r2, r1
    movs	r0, #128
    and	r1, r0
    mov	r0, r8
    bic	r0, r1
    orr	r2, r0
    strh	r2, [r5, #0]
    add	r5, #2
    add	r3, #1
    add	r4, #1
    ldrh	r1, [r6, #30]
    lsl	r0, r1, #21
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r9
    ldrh	r0, [r0, #30]
    lsl	r1, r0, #21
    lsr	r1, r1, #25
    add	r1, #2
    lsl	r1, r1, #1
    mov	r0, sl
    bl	F_08026E1C
    movs	r1, #165
    lsl	r1, r1, #1
    add	r1, sl
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
