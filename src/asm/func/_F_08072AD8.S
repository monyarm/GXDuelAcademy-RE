.file "_F_08072AD8.S"
.thumb
F_08072AD8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #32
    str	r0, [sp, #0]
    str	r2, [sp, #4]
    movs	r0, #255
    str	r0, [sp, #8]
    movs	r1, #0
    str	r1, [sp, #12]
    mov	sl, r1
.L_loop_2:
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r1
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    movs	r5, #0
    mov	r2, sl
    add	r2, #1
    str	r2, [sp, #16]
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =PlayerDuelData
    add	r0, #40
    mov	r9, r0
    movs	r3, #0
    ldr	r2, =PlayerDuelData
    mov	r8, r2
.L_loop:
    mov	r0, sl
    mul	r0, r1
    add	r1, r0, #0
    add	r1, r3, r1
    ldr	r2, =PlayerDuelData
    add	r0, r1, r2
    ldr	r0, [r0, #48]
    lsl	r0, r0, #12
    lsr	r7, r0, #24
    add	r1, r9
    ldrh	r6, [r1, #0]
    movs	r0, #1
    mov	r1, sl
    and	r0, r1
    lsl	r4, r0, #7
    movs	r2, #128
    and	r4, r2
    add	r0, r5, #0
    movs	r1, #127
    and	r0, r1
    orr	r4, r0
    ldr	r0, [sp, #0]
    add	r1, r4, #0
    str	r3, [sp, #28]
    bl	F_080616B8
    ldr	r3, [sp, #28]
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r7, #128
    bne	.L_skip_2
    ldr	r2, [sp, #4]
    cmp	r4, r2
    beq	.L_skip_2
    mov	r0, sl
    add	r1, r5, #0
    movs	r2, #10
    bl	F_0800E09C
    lsl	r0, r0, #16
    ldr	r3, [sp, #28]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, [sp, #12]
    cmp	r0, r6
    bge	.L_skip_2
    str	r4, [sp, #8]
    str	r6, [sp, #12]
.L_skip_2:
    add	r3, #80
    add	r5, #1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r1
    add	r0, r8
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    ldr	r1, [sp, #16]
    mov	sl, r1
    cmp	r1, #1
    ble	.L_loop_2
    ldr	r2, [sp, #8]
    cmp	r2, #255
    beq	.L_skip_3
    add	r0, r2, #0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #0
    str	r0, [sp, #12]
    mov	sl, r0
.L_loop_4:
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r1
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    movs	r5, #0
    mov	r2, sl
    add	r2, #1
    str	r2, [sp, #16]
    cmp	r0, #0
    beq	.L_skip_5
    mov	r8, r5
    ldr	r0, =PlayerDuelData
    mov	r9, r0
.L_loop_3:
    mov	r2, sl
    mul	r2, r1
    add	r1, r2, #0
    add	r1, r8
    ldr	r0, =PlayerDuelData
    add	r2, r1, r0
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r3, r0, #24
    ldr	r0, =UnkRam_02022278
    add	r1, r1, r0
    ldrh	r6, [r1, #0]
    add	r2, #51
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #27
    lsr	r7, r0, #31
    movs	r0, #1
    mov	r1, sl
    and	r0, r1
    lsl	r4, r0, #7
    movs	r2, #128
    and	r4, r2
    add	r0, r5, #0
    movs	r1, #127
    and	r0, r1
    orr	r4, r0
    ldr	r0, [sp, #0]
    add	r1, r4, #0
    str	r3, [sp, #28]
    bl	F_080616B8
    ldr	r3, [sp, #28]
    cmp	r0, #0
    beq	.L_skip_6
    cmp	r3, #128
    bne	.L_skip_6
    ldr	r2, [sp, #4]
    cmp	r4, r2
    beq	.L_skip_6
    cmp	r7, #0
    beq	.L_skip_6
    ldr	r0, [sp, #12]
    cmp	r0, r6
    bge	.L_skip_6
    str	r4, [sp, #8]
    str	r6, [sp, #12]
.L_skip_6:
    movs	r1, #80
    add	r8, r1
    add	r5, #1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r1
    add	r0, r9
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_3
.L_skip_5:
    ldr	r2, [sp, #16]
    mov	sl, r2
    cmp	r2, #1
    ble	.L_loop_4
    ldr	r0, [sp, #8]
    cmp	r0, #255
    bne	.L_skip_4
    ldr	r1, =0x000F423F
    str	r1, [sp, #12]
    movs	r2, #0
    mov	sl, r2
.L_loop_6:
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r1
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    movs	r5, #0
    mov	r2, sl
    add	r2, #1
    str	r2, [sp, #16]
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #0
    str	r0, [sp, #20]
.L_loop_5:
    mov	r2, sl
    mul	r2, r1
    add	r1, r2, #0
    ldr	r0, [sp, #20]
    add	r1, r0, r1
    ldr	r0, =PlayerDuelData
    add	r2, r1, r0
    add	r0, #40
    add	r0, r1, r0
    ldrh	r7, [r0, #0]
    mov	r8, r7
    ldr	r0, =UnkRam_0202227C
    add	r1, r1, r0
    ldrh	r6, [r1, #0]
    add	r3, r6, #0
    add	r2, #51
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #31
    mov	r9, r0
    lsl	r1, r1, #26
    lsr	r2, r1, #31
    movs	r0, #1
    mov	r1, sl
    and	r0, r1
    lsl	r4, r0, #7
    movs	r0, #128
    and	r4, r0
    add	r0, r5, #0
    movs	r1, #127
    and	r0, r1
    orr	r4, r0
    ldr	r0, [sp, #0]
    add	r1, r4, #0
    str	r2, [sp, #24]
    str	r3, [sp, #28]
    bl	F_080616B8
    ldr	r2, [sp, #24]
    ldr	r3, [sp, #28]
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, [sp, #4]
    cmp	r4, r0
    beq	.L_skip_8
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_8
    cmp	r2, #0
    bne	.L_skip_8
    ldr	r2, [sp, #12]
    cmp	r2, r7
    bgt	.L_skip_9
    cmp	r2, r6
    ble	.L_skip_8
.L_skip_9:
    str	r4, [sp, #8]
    ldr	r0, [sp, #12]
    cmp	r0, r8
    ble	.L_skip_10
    mov	r1, r8
    str	r1, [sp, #12]
.L_skip_10:
    ldr	r2, [sp, #12]
    cmp	r2, r3
    ble	.L_skip_8
    str	r3, [sp, #12]
.L_skip_8:
    ldr	r0, [sp, #20]
    add	r0, #80
    str	r0, [sp, #20]
    add	r5, #1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	r0, sl
    mul	r0, r1
    ldr	r2, =PlayerDuelData
    add	r0, r0, r2
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_5
.L_skip_7:
    ldr	r0, [sp, #16]
    mov	sl, r0
    cmp	r0, #1
    ble	.L_loop_6
    ldr	r0, [sp, #8]
.L_skip_4:
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
