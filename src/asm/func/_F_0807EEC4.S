.file "_F_0807EEC4.S"
.thumb
F_0807EEC4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	sl, r0
    bl	F_08008CF4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #127
    add	r2, r0, #0
    and	r2, r1
    str	r2, [sp, #4]
    movs	r1, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    str	r0, [sp, #8]
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r1, sl
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r3, [r1, #27]
    lsr	r2, r3, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r7, r0, #1
    orr	r7, r2
    movs	r0, #1
    bl	F_08011300
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #16]
    mov	r0, sl
    bl	F_08091F78
    cmp	r7, #10
    ble	.L_skip
    movs	r7, #10
.L_skip:
    mov	r4, sl
    cmp	r4, #0
    bne	.L_skip_2
    movs	r0, #56
    mov	r8, r0
    cmp	r7, #5
    ble	.L_skip_3
    sub	r1, r7, #1
    movs	r0, #104
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r1, #27
    mov	r9, r1
    b	.L_skip_5
.L_skip_2:
    movs	r2, #144
    mov	r8, r2
    movs	r3, #0
    str	r3, [sp, #0]
    cmp	r7, #5
    ble	.L_skip_6
    sub	r1, r7, #1
    movs	r0, #64
.L_skip_4:
    bl	F_080F240C
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    mov	r9, r0
    b	.L_skip_5
.L_skip_6:
    movs	r4, #16
    mov	r9, r4
.L_skip_5:
    movs	r0, #0
    str	r0, [sp, #12]
    cmp	r0, r7
    blt	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldr	r1, =DuelFieldState
    str	r1, [sp, #20]
.L_loop:
    movs	r1, #1
    mov	r2, sl
    and	r1, r2
    lsl	r1, r1, #7
    movs	r0, #15
    orr	r1, r0
    ldr	r0, [sp, #20]
    add	r0, #43
    add	r0, sl
    ldrb	r0, [r0, #0]
    ldr	r3, [sp, #12]
    add	r0, r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r0, r1
    bl	F_08008C6C
    bl	F_08091FCC
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r4, r0, #0
    mov	r1, sl
    cmp	r1, #0
    bne	.L_skip_9
    ldr	r0, [sp, #20]
    add	r0, #42
    movs	r2, #122
    str	r2, [sp, #0]
    ldr	r3, [sp, #12]
    ldrb	r0, [r0, #0]
    cmp	r3, r0
    bne	.L_skip_10
    ldr	r1, =DuelFieldState + 0x29
    ldrb	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_10
    movs	r2, #113
    str	r2, [sp, #0]
.L_skip_10:
    ldr	r3, [sp, #0]
    lsl	r0, r3, #16
    mov	r3, r8
    orr	r3, r0
    ldr	r6, =0x00008080
    add	r5, r0, #0
    cmp	r4, #7
    beq	.L_skip_11
    add	r0, r4, #0
    movs	r1, #15
    and	r0, r1
    add	r0, #1
    lsl	r0, r0, #12
    ldr	r2, =0x00000839
    add	r1, r2, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_12
    .ltorg
.L_skip_11:
    ldr	r2, =0x00000839
.L_skip_12:
    add	r0, r3, #0
    add	r1, r6, #0
    bl	F_080E2DF4
    mov	r3, r8
    add	r3, #16
    orr	r3, r5
    ldr	r5, =0x00008040
    cmp	r4, #7
    beq	.L_skip_13
    movs	r0, #15
    and	r4, r0
    add	r0, r4, #1
    lsl	r0, r0, #12
    ldr	r2, =0x0000083B
    add	r1, r2, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r2, =0x0000083B
.L_skip_14:
    add	r0, r3, #0
    add	r1, r5, #0
    bl	F_080E2DF4
    mov	r0, r8
    add	r0, r9
    b	.L_skip_15
    .ltorg
.L_skip_9:
    ldr	r3, [sp, #16]
    cmp	r3, #0
    bne	.L_skip_16
    ldr	r4, [sp, #0]
    lsl	r3, r4, #16
    mov	r1, r8
    orr	r3, r1
    cmp	r0, #7
    beq	.L_skip_17
    movs	r2, #15
    and	r0, r2
    add	r0, #1
    lsl	r0, r0, #12
    ldr	r4, =0x00000834
    add	r1, r4, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r2, =0x00000834
.L_skip_18:
    add	r0, r3, #0
    movs	r1, #64
    bl	F_080E2DF4
    b	.L_skip_19
    .ltorg
.L_skip_16:
    ldr	r0, [sp, #0]
    lsl	r3, r0, #16
    mov	r1, r8
    orr	r3, r1
    cmp	r4, #7
    beq	.L_skip_20
    movs	r2, #15
    and	r4, r2
    add	r0, r4, #1
    lsl	r0, r0, #12
    ldr	r4, =0x00000874
    add	r1, r4, #0
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    b	.L_skip_21
    .ltorg
.L_skip_20:
    ldr	r2, =0x00000874
.L_skip_21:
    add	r0, r3, #0
    movs	r1, #64
    bl	F_080E2DF4
.L_skip_19:
    mov	r1, r8
    mov	r2, r9
    sub	r0, r1, r2
.L_skip_15:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    ldr	r3, [sp, #12]
    add	r3, #1
    str	r3, [sp, #12]
    cmp	r3, r7
    bge	.L_skip_8
    b	.L_loop
.L_skip_8:
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r1, sl
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r4, [r1, #27]
    lsr	r2, r4, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #10
    bls	.L_skip_22
    ldr	r0, [sp, #4]
    cmp	r0, #15
    bne	.L_skip_22
    ldr	r1, [sp, #8]
    cmp	r1, sl
    bne	.L_skip_22
    ldr	r3, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r3, r2
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #16
    lsr	r2, r1, #21
    movs	r0, #1
    and	r2, r0
    lsr	r7, r1, #20
    and	r7, r0
    movs	r1, #56
    mov	r4, sl
    cmp	r4, #0
    beq	.L_skip_23
    movs	r1, #76
.L_skip_23:
    movs	r0, #172
    mov	r9, r0
    mov	r4, sl
    cmp	r4, #0
    beq	.L_skip_24
    movs	r0, #156
    mov	r9, r0
.L_skip_24:
    cmp	r2, #0
    beq	.L_skip_25
    movs	r2, #253
    lsl	r2, r2, #1
    add	r0, r3, r2
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #1
    and	r2, r0
.L_skip_25:
    cmp	r7, #0
    beq	.L_skip_26
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r3, r4
    ldrh	r0, [r0, #0]
    lsr	r7, r0, #2
    movs	r0, #1
    and	r7, r0
.L_skip_26:
    movs	r4, #253
    lsl	r4, r4, #1
    add	r0, r3, r4
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #2
    mov	r8, r0
    movs	r0, #3
    mov	r3, r8
    and	r3, r0
    mov	r8, r3
    movs	r6, #128
    mov	r4, sl
    cmp	r4, #0
    beq	.L_skip_27
    movs	r6, #4
.L_skip_27:
    mov	r3, r8
    sub	r0, r1, r3
    lsl	r6, r6, #16
    orr	r0, r6
    movs	r1, #156
    lsl	r1, r1, #1
    add	r4, r1, #0
    add	r2, r2, r4
    movs	r3, #128
    lsl	r3, r3, #3
    add	r5, r3, #0
    orr	r2, r5
    movs	r1, #16
    bl	F_080E2DF4
    mov	r0, r9
    add	r0, r8
    orr	r0, r6
    add	r4, r7, r4
    orr	r4, r5
    movs	r1, #0
    add	r2, r4, #0
    bl	F_080E2DF4
.L_skip_22:
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    ldr	r2, =REG_BG1VOFS
    ldr	r0, =UnkRam_02028240
    ldrh	r1, [r0, #2]
    strh	r1, [r2, #0]
    ldr	r0, =REG_BG2VOFS
    strh	r1, [r0, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
