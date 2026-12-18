.file "_F_08096A5C.S"
.thumb
F_08096A5C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    movs	r0, #192
    lsl	r0, r0, #19
    mov	r9, r0
    ldr	r3, =PlayerDuelData
    movs	r4, #127
    and	r4, r7
    lsl	r1, r4, #2
    add	r1, r1, r4
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r5, r1, r3
    add	r6, r5, #0
    add	r6, #49
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    mov	r8, r0
    add	r2, sp, #4
    add	r0, r7, #0
    mov	r1, sp
    bl	F_08011C10
    sub	r4, #100
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    cmp	r4, #26
    bhi	.L_skip
    ldr	r1, =token_records
    ldrh	r5, [r5, #36]
    lsl	r0, r5, #17
    lsr	r0, r0, #13
    sub	r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #10]
    mov	r8, r0
.L_skip:
    ldr	r0, =0x000004AE
    add	r0, r9
    movs	r1, #20
    strh	r1, [r0, #0]
    ldr	r2, =0x000004EE
    add	r9, r2
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #28
    lsr	r5, r0, #28
    cmp	r5, #9
    bls	.L_skip_2
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r0, #23
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_3
    .ltorg
.L_skip_2:
    add	r0, r5, #0
    add	r0, #26
.L_skip_3:
    add	r4, r0, #0
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, r8
    bls	.L_skip_4
    cmp	r5, #9
    bls	.L_skip_5
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r0, #36
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r0, r5, #0
    add	r0, #39
.L_skip_6:
    add	r4, r0, #0
.L_skip_4:
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =PlayerDuelData
    add	r1, r1, r0
    add	r1, #49
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r0, r8
    bcs	.L_skip_7
    cmp	r5, #9
    bls	.L_skip_8
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r0, #49
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    add	r0, r5, #0
    add	r0, #52
.L_skip_9:
    add	r4, r0, #0
.L_skip_7:
    mov	r1, r9
    strh	r4, [r1, #0]
    ldr	r1, =VRAM + 0x4B0
    movs	r0, #21
    strh	r0, [r1, #0]
    movs	r0, #127
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r2, r0
    ldr	r1, =PlayerDuelData
    add	r1, #40
    add	r0, r0, r1
    ldrh	r5, [r0, #0]
    movs	r0, #0
    mov	r8, r0
    ldr	r1, =VRAM + 0x4BA
    mov	r9, r1
    mov	sl, r2
.L_loop:
    mov	r2, r8
    cmp	r2, #0
    ble	.L_skip_10
    cmp	r5, #0
    bne	.L_skip_10
    movs	r0, #19
    mov	r1, r9
    strh	r0, [r1, #0]
    b	.L_skip_11
    .ltorg
.L_skip_10:
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #9
    bls	.L_skip_12
    movs	r1, #10
    bl	FastModulo
    add	r0, #23
    b	.L_skip_13
.L_skip_12:
    add	r0, r1, #0
    add	r0, #26
.L_skip_13:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, sl
    ldr	r1, =PlayerDuelData
    add	r1, #40
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r6, [sp, #0]
    cmp	r0, r6
    bls	.L_skip_14
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #9
    bls	.L_skip_15
    movs	r1, #10
    bl	FastModulo
    add	r0, #36
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    add	r0, r1, #0
    add	r0, #39
.L_skip_16:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
.L_skip_14:
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, sl
    ldr	r1, =PlayerDuelData
    add	r1, #40
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, r6
    bcs	.L_skip_17
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #9
    bls	.L_skip_18
    movs	r1, #10
    bl	FastModulo
    add	r0, #49
    b	.L_skip_19
    .ltorg
.L_skip_18:
    add	r0, r1, #0
    add	r0, #52
.L_skip_19:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
.L_skip_17:
    mov	r2, r9
    strh	r4, [r2, #0]
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_11:
    movs	r0, #2
    neg	r0, r0
    add	r9, r0
    movs	r1, #1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #4
    bgt	.L_skip_20
    b	.L_loop
.L_skip_20:
    ldr	r1, =VRAM + 0x4F0
    movs	r0, #22
    strh	r0, [r1, #0]
    movs	r0, #127
    and	r0, r7
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, r2, r0
    ldr	r1, =PlayerDuelData
    add	r1, #44
    add	r0, r0, r1
    ldrh	r5, [r0, #0]
    movs	r0, #0
    mov	r8, r0
    ldr	r1, =VRAM + 0x4FA
    mov	r9, r1
    mov	sl, r2
.L_loop_2:
    mov	r2, r8
    cmp	r2, #0
    ble	.L_skip_21
    cmp	r5, #0
    bne	.L_skip_21
    movs	r0, #19
    mov	r1, r9
    strh	r0, [r1, #0]
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #9
    bls	.L_skip_23
    movs	r1, #10
    bl	FastModulo
    add	r0, #23
    b	.L_skip_24
.L_skip_23:
    add	r0, r1, #0
    add	r0, #26
.L_skip_24:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, sl
    ldr	r1, =PlayerDuelData
    add	r1, #44
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r6, [sp, #4]
    cmp	r0, r6
    bls	.L_skip_25
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #9
    bls	.L_skip_26
    movs	r1, #10
    bl	FastModulo
    add	r0, #36
    b	.L_skip_27
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_26:
    add	r0, r1, #0
    add	r0, #39
.L_skip_27:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
.L_skip_25:
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r0, sl
    ldr	r1, =PlayerDuelData
    add	r1, #44
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r0, r6
    bcs	.L_skip_28
    add	r0, r5, #0
    movs	r1, #10
    bl	FastModulo
    add	r1, r0, #0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    cmp	r0, #9
    bls	.L_skip_29
    movs	r1, #10
    bl	FastModulo
    add	r0, #49
    b	.L_skip_30
    .ltorg
.L_skip_29:
    add	r0, r1, #0
    add	r0, #52
.L_skip_30:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
.L_skip_28:
    mov	r2, r9
    strh	r4, [r2, #0]
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_22:
    movs	r0, #2
    neg	r0, r0
    add	r9, r0
    movs	r1, #1
    add	r8, r1
    mov	r2, r8
    cmp	r2, #4
    bgt	.L_skip_31
    b	.L_loop_2
.L_skip_31:
    movs	r0, #8
    ldr	r1, =DuelFieldState
    ldrh	r1, [r1, #4]
    orr	r0, r1
    ldr	r2, =DuelFieldState
    strh	r0, [r2, #4]
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
