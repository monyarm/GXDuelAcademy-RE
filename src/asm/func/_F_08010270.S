.file "_F_08010270.S"
.thumb
F_08010270:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r8, r0
    mov	r5, r8
    mul	r5, r7
    ldr	r4, =UnkRam_02024AF4
    add	r0, r5, r4
    movs	r1, #128
    bl	FastClearMemory
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r4, r1
    add	r0, r5, r0
    movs	r1, #128
    bl	FastClearMemory
    ldr	r2, =0xFFFFD75C
    add	r4, r4, r2
    add	r5, r5, r4
    ldr	r0, =0xFFFFE03F
    ldrh	r1, [r5, #28]
    and	r0, r1
    strh	r0, [r5, #28]
    ldr	r0, =0xFFFFF80F
    ldrh	r2, [r5, #30]
    and	r0, r2
    strh	r0, [r5, #30]
    ldrb	r1, [r5, #27]
    lsl	r0, r1, #25
    movs	r6, #0
    cmp	r0, #0
    beq	.L_return
    movs	r2, #128
    mov	r9, r2
    mov	r8, r5
    ldr	r0, =UnkRam_02000008
    mov	sl, r0
.L_loop:
    movs	r0, #1
    and	r0, r7
    lsl	r4, r0, #7
    mov	r1, r9
    and	r4, r1
    movs	r1, #127
    add	r0, r6, #0
    and	r0, r1
    orr	r4, r0
    add	r0, r4, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    mov	r2, r9
    and	r0, r2
    asr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r5, r0, #17
    add	r0, r7, #0
    add	r1, r6, #0
    bl	F_0800E1B0
    cmp	r7, #0
    bne	.L_skip
    sub	r0, r5, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r1, [r1, #0]
    add	r0, r4, #0
    bl	F_0800F7D8
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r5, #0
    bl	F_0800F898
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_0800F7D8
.L_skip_2:
    ldr	r0, =card_stats
    lsl	r1, r5, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_3
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #2
    bne	.L_skip_3
    mov	r2, r8
    ldrh	r2, [r2, #30]
    lsl	r1, r2, #21
    lsr	r1, r1, #25
    add	r2, r4, #0
    add	r0, r7, #0
    bl	F_0800FA38
    b	.L_skip_4
    .ltorg
.L_skip_3:
    mov	r0, r8
    ldrh	r0, [r0, #30]
    lsl	r1, r0, #21
    lsr	r1, r1, #25
    add	r2, r4, #0
    add	r0, r7, #0
    bl	F_0800FBDC
.L_skip_4:
    add	r6, #1
    mov	r1, r8
    ldrb	r1, [r1, #27]
    lsl	r0, r1, #25
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
