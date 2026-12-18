.file "_F_080819E0.S"
.thumb
F_080819E0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r9, r0
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bls	.L_skip
    lsr	r0, r1, #30
    add	r0, #1
    lsl	r1, r0, #2
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r1, #8
.L_skip_2:
    add	r6, r1, #0
    bl	F_08008CF4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #127
    add	r2, r0, #0
    and	r2, r1
    str	r2, [sp, #0]
    movs	r1, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    str	r0, [sp, #4]
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r9
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r4, [r1, #27]
    lsr	r2, r4, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r7, r0, #1
    orr	r7, r2
    movs	r0, #1
    bl	F_08011300
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #12]
    mov	r0, r9
    bl	F_08091F78
    cmp	r7, #10
    ble	.L_skip_3
    movs	r7, #10
.L_skip_3:
    mov	r0, r9
    cmp	r0, #0
    bne	.L_skip_4
    movs	r1, #56
    mov	r8, r1
    cmp	r7, #5
    ble	.L_skip_5
    sub	r1, r7, #1
    movs	r0, #128
    bl	F_080F240C
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r2, #32
    mov	sl, r2
    b	.L_skip_7
.L_skip_4:
    movs	r4, #180
    mov	r8, r4
    cmp	r7, #5
    ble	.L_skip_8
    sub	r1, r7, #1
    movs	r0, #128
    bl	F_080F240C
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    b	.L_skip_6
.L_skip_8:
    movs	r0, #32
.L_skip_6:
    mov	sl, r0
.L_skip_7:
    movs	r1, #0
    str	r1, [sp, #8]
    cmp	r1, r7
    blt	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    ldr	r2, =DuelFieldState
    str	r2, [sp, #16]
.L_loop:
    movs	r1, #1
    mov	r4, r9
    and	r1, r4
    lsl	r1, r1, #7
    movs	r0, #15
    orr	r1, r0
    ldr	r0, [sp, #16]
    add	r0, #43
    add	r0, r9
    ldrb	r0, [r0, #0]
    ldr	r2, [sp, #8]
    add	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r0, r1
    bl	F_08008C6C
    bl	F_08091FCC
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r4, #0
    bne	.L_skip_11
    ldr	r0, [sp, #16]
    add	r0, #42
    movs	r1, #122
    ldr	r4, [sp, #8]
    ldrb	r0, [r0, #0]
    cmp	r4, r0
    bne	.L_skip_12
    ldr	r2, =DuelFieldState + 0x29
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_skip_12
    movs	r1, #115
.L_skip_12:
    ldr	r0, =UnkRam_02028240
    ldrh	r4, [r0, #2]
    cmp	r4, #48
    bls	.L_skip_13
    ldrh	r0, [r0, #4]
    mul	r0, r6
    add	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_13:
    mov	r3, r8
    sub	r3, #4
    lsl	r0, r1, #16
    orr	r3, r0
    cmp	r5, #7
    beq	.L_skip_14
    movs	r0, #15
    and	r0, r5
    add	r0, #1
    lsl	r0, r0, #12
    ldr	r2, =0x00000838
    add	r1, r2, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldr	r2, =0x00000838
.L_skip_15:
    add	r0, r3, #0
    movs	r1, #128
    bl	F_080E2DF4
    mov	r0, r8
    add	r0, sl
    b	.L_skip_16
    .ltorg
.L_skip_11:
    ldr	r4, =UnkRam_02028240
    ldrh	r0, [r4, #2]
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #46
    bhi	.L_skip_17
    movs	r0, #48
    add	r1, r6, #0
    bl	F_080F240C
    ldrh	r1, [r4, #4]
    sub	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #2
    ldrb	r4, [r4, #10]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_18
    cmp	r6, #8
    beq	.L_skip_19
    cmp	r6, #8
    bgt	.L_skip_20
    cmp	r6, #4
    beq	.L_skip_21
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    cmp	r6, #16
    beq	.L_skip_22
    b	.L_skip_18
.L_skip_21:
    add	r0, r1, #0
    sub	r0, #8
    b	.L_skip_23
.L_skip_19:
    sub	r0, r1, #4
    b	.L_skip_23
.L_skip_22:
    sub	r0, r1, #2
.L_skip_23:
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_18:
    add	r0, r1, #0
    mul	r0, r6
    ldr	r2, =0x000001EF
    add	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    b	.L_skip_24
    .ltorg
.L_skip_17:
    ldr	r1, =0x000001EF
.L_skip_24:
    ldr	r4, [sp, #12]
    cmp	r4, #0
    bne	.L_skip_25
    mov	r3, r8
    sub	r3, #4
    lsl	r0, r1, #16
    orr	r3, r0
    cmp	r5, #7
    beq	.L_skip_26
    movs	r0, #15
    and	r0, r5
    add	r0, #1
    lsl	r0, r0, #12
    ldr	r2, =0x00000834
    add	r1, r2, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_27
    .ltorg
.L_skip_26:
    ldr	r2, =0x00000834
.L_skip_27:
    add	r0, r3, #0
    movs	r1, #128
    movs	r3, #128
    lsl	r3, r3, #6
    bl	F_080E347C
    b	.L_skip_28
    .ltorg
.L_skip_25:
    mov	r3, r8
    sub	r3, #4
    lsl	r0, r1, #16
    orr	r3, r0
    cmp	r5, #7
    beq	.L_skip_29
    movs	r0, #15
    and	r0, r5
    add	r0, #1
    lsl	r0, r0, #12
    ldr	r4, =0x00000838
    add	r1, r4, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_30
    .ltorg
.L_skip_29:
    ldr	r2, =0x00000838
.L_skip_30:
    add	r0, r3, #0
    movs	r1, #128
    movs	r3, #128
    lsl	r3, r3, #6
    bl	F_080E347C
.L_skip_28:
    mov	r1, r8
    mov	r2, sl
    sub	r0, r1, r2
.L_skip_16:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldr	r4, [sp, #8]
    add	r4, #1
    str	r4, [sp, #8]
    cmp	r4, r7
    bge	.L_skip_10
    b	.L_loop
.L_skip_10:
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r9
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #10
    bls	.L_skip_31
    ldr	r1, [sp, #0]
    cmp	r1, #15
    bne	.L_skip_31
    ldr	r2, [sp, #4]
    cmp	r2, r9
    bne	.L_skip_31
    ldr	r1, =UnkRam_02028240
    movs	r3, #1
    add	r0, r3, #0
    ldrb	r1, [r1, #10]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_31
    ldr	r1, =SysState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r0, r1, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #16
    lsr	r2, r0, #21
    and	r2, r3
    lsr	r7, r0, #20
    and	r7, r3
    movs	r3, #56
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_32
    movs	r3, #54
.L_skip_32:
    movs	r4, #198
    mov	sl, r4
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_33
    movs	r4, #196
    mov	sl, r4
.L_skip_33:
    cmp	r2, #0
    beq	.L_skip_34
    movs	r2, #253
    lsl	r2, r2, #1
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #1
    and	r2, r0
.L_skip_34:
    cmp	r7, #0
    beq	.L_skip_35
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r1, r4
    ldrh	r0, [r0, #0]
    lsr	r7, r0, #2
    movs	r0, #1
    and	r7, r0
.L_skip_35:
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r1, r4
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #2
    mov	r8, r0
    movs	r0, #3
    mov	r1, r8
    and	r1, r0
    mov	r8, r1
    movs	r6, #0
    mov	r4, r9
    cmp	r4, #0
    bne	.L_skip_36
    movs	r6, #128
.L_skip_36:
    mov	r1, r8
    sub	r0, r3, r1
    lsl	r6, r6, #16
    orr	r0, r6
    movs	r1, #156
    lsl	r1, r1, #1
    add	r4, r1, #0
    add	r2, r2, r4
    movs	r1, #128
    lsl	r1, r1, #3
    add	r5, r1, #0
    orr	r2, r5
    movs	r1, #16
    bl	F_080E2DF4
    mov	r0, sl
    add	r0, r8
    orr	r0, r6
    add	r4, r7, r4
    orr	r4, r5
    movs	r1, #0
    add	r2, r4, #0
    bl	F_080E2DF4
.L_skip_31:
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
