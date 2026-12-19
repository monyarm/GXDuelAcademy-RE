.file "_F_08010570.S"
.thumb
F_08010570:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	sl, r0
    movs	r3, #128
    and	r0, r3
    asr	r0, r0, #7
    str	r0, [sp, #0]
    movs	r4, #127
    mov	r0, sl
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    ldr	r2, [sp, #0]
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r0, r2, #0
    mul	r0, r5
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r2, r0, #24
    and	r3, r2
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    add	r0, r2, #0
    add	r6, r4, #0
    and	r6, r0
    ldrh	r1, [r1, #50]
    lsl	r0, r1, #20
    lsr	r0, r0, #24
    and	r4, r0
    ldr	r2, [sp, #0]
    add	r1, r2, #0
    mul	r1, r5
    mov	r9, r1
    ldr	r7, =PlayerDuelData
    add	r7, r9
    ldrb	r5, [r7, #31]
    lsr	r1, r5, #3
    movs	r0, #32
    add	r0, r0, r7
    mov	r8, r0
    movs	r0, #3
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r5, r0, #5
    orr	r5, r1
    ldr	r0, [sp, #0]
    cmp	r0, r3
    beq	.L_skip
    ldr	r0, =table_17D6064 + 0x120
    ldr	r2, =table_17D6064 + 0x144
    movs	r1, #63
    movs	r3, #1
    bl	DebugPrint
.L_skip:
    cmp	r6, #14
    beq	.L_skip_2
    ldr	r0, =table_17D6064 + 0x120
    ldr	r2, =table_17D6064 + 0x158
    movs	r1, #64
    movs	r3, #1
    bl	DebugPrint
.L_skip_2:
    cmp	r4, r5
    blt	.L_skip_3
    ldr	r0, =table_17D6064 + 0x120
    ldr	r2, =table_17D6064 + 0x170
    movs	r1, #65
    movs	r3, #1
    bl	DebugPrint
.L_skip_3:
    mov	r1, r9
    add	r0, r4, r1
    ldr	r2, =PlayerDuelData
    ldr	r3, =UnkRam_02024C74 - PlayerDuelData
    add	r6, r2, r3
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    cmp	r0, sl
    beq	.L_skip_4
    ldr	r0, =table_17D6064 + 0x120
    ldr	r2, =table_17D6064 + 0x180
    movs	r1, #66
    movs	r3, #1
    bl	DebugPrint
.L_skip_4:
    ldrb	r5, [r7, #31]
    lsr	r1, r5, #3
    movs	r0, #3
    mov	r2, r8
    ldrb	r2, [r2, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    sub	r0, #1
    cmp	r4, r0
    bge	.L_skip_5
    ldr	r3, =PlayerDuelData
    mov	ip, r3
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r5
    mov	r5, r9
    mov	r9, r7
    mov	r7, r8
    ldr	r0, =0xFFFFF00F
    mov	r8, r0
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
    add	r2, ip
    movs	r1, #255
    and	r1, r4
    lsl	r1, r1, #4
    mov	r0, r8
    ldrh	r3, [r2, #50]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #50]
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    mov	r0, r9
    ldrb	r0, [r0, #31]
    lsr	r1, r0, #3
    movs	r0, #3
    ldrb	r2, [r7, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    sub	r0, #1
    cmp	r4, r0
    blt	.L_loop
.L_skip_5:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    ldr	r5, [sp, #0]
    add	r3, r5, #0
    mul	r3, r0
    ldr	r0, =PlayerDuelData
    add	r3, r3, r0
    ldrb	r5, [r3, #31]
    lsr	r0, r5, #3
    add	r4, r3, #0
    add	r4, #32
    movs	r6, #3
    add	r1, r6, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #5
    orr	r1, r0
    sub	r1, #1
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #31
    and	r2, r0
    lsl	r2, r2, #3
    movs	r0, #7
    and	r0, r5
    orr	r0, r2
    strb	r0, [r3, #31]
    lsr	r1, r1, #21
    and	r1, r6
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
