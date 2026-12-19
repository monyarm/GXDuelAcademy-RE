.file "_F_0800A10C.S"
.thumb
F_0800A10C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	r8, r0
    add	r6, r1, #0
    cmp	r6, #10
    bgt	.L_skip
    ldr	r4, =PlayerDuelData
    movs	r0, #11
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r6, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    add	r5, r3, #0
    cmp	r3, #255
    beq	.L_skip_2
    movs	r2, #127
    and	r2, r3
    add	r0, r2, #0
    sub	r0, #100
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #26
    bhi	.L_skip_3
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r3, r0
    lsl	r0, r3, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r2, r1, #0
    add	r2, #51
    ldrb	r2, [r2, #0]
    lsl	r2, r2, #26
    lsr	r2, r2, #31
    ldrh	r1, [r1, #36]
    lsl	r3, r1, #17
    lsr	r3, r3, #17
    mov	r0, r8
    add	r1, r6, #0
    bl	F_08009F5C
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r1, #51
    ldrb	r3, [r1, #0]
    lsl	r2, r3, #27
    lsr	r2, r2, #31
    lsl	r3, r3, #26
    lsr	r3, r3, #31
    str	r5, [sp, #0]
    mov	r0, r8
    add	r1, r6, #0
    bl	F_08009EE8
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r6, #4
    bgt	.L_skip_5
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r0
    add	r0, r3, #0
    add	r0, r0, r4
    ldr	r1, =0x00002AEA
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    asr	r0, r6
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    mov	r0, r8
    add	r1, r6, #0
    movs	r2, #1
    bl	F_08009FA8
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r0, #255
    str	r0, [sp, #0]
    mov	r0, r8
    add	r1, r6, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_08009EE8
    b	.L_skip_4
.L_skip:
    mov	r0, r8
    add	r1, r6, #0
    bl	F_0800DE44
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    movs	r2, #0
    cmp	r7, #0
    ble	.L_skip_6
    movs	r2, #1
.L_skip_6:
    mov	sl, r2
    movs	r2, #1
    str	r2, [sp, #4]
    cmp	r7, #0
    ble	.L_skip_7
    ldr	r3, =PlayerDuelData
    mov	r9, r3
    sub	r4, r7, #1
    mov	r0, r8
    add	r1, r6, #0
    add	r2, r4, #0
    bl	F_0800DF04
    add	r5, r0, #0
    mov	r0, r8
    add	r1, r6, #0
    add	r2, r4, #0
    bl	F_0800DF04
    movs	r1, #127
    and	r1, r5
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    movs	r1, #128
    and	r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r9
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #0
.L_skip_8:
    cmp	r0, #0
    beq	.L_skip_9
    sub	r2, r7, #1
    mov	r0, r8
    add	r1, r6, #0
    bl	F_0800DF04
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    bl	F_08091FCC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_10
.L_skip_9:
    movs	r0, #0
.L_skip_10:
    add	r5, r0, #0
    cmp	r7, #1
    beq	.L_skip_11
    lsl	r0, r7, #1
    add	r0, r0, r7
    ldr	r2, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r1
    add	r1, r3, #0
    add	r1, r1, r2
    ldrb	r1, [r1, #27]
    lsl	r1, r1, #25
    lsr	r1, r1, #25
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #0
.L_skip_12:
    add	r4, r0, #0
    cmp	r4, #2
    bls	.L_skip_13
    movs	r4, #2
.L_skip_13:
    cmp	r6, #12
    bgt	.L_skip_14
    cmp	r6, #11
    blt	.L_skip_14
    movs	r5, #0
    movs	r0, #0
    str	r0, [sp, #4]
.L_skip_14:
    ldr	r2, =table_17D5F74
    mov	r3, r8
    lsl	r1, r3, #4
    sub	r1, r1, r3
    add	r1, r1, r6
    lsl	r1, r1, #3
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    add	r2, #4
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    mov	r3, sl
    lsl	r2, r3, #7
    movs	r3, #7
    and	r3, r5
    lsl	r3, r3, #4
    orr	r2, r3
    movs	r3, #3
    and	r3, r4
    lsl	r3, r3, #2
    orr	r2, r3
    ldr	r3, [sp, #4]
    orr	r2, r3
    bl	F_08091DC8
.L_skip_4:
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
