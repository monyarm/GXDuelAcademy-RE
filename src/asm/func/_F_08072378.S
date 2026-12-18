.file "_F_08072378.S"
.thumb
F_08072378:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    add	r4, r1, #0
    add	r0, r4, #0
    movs	r1, #48
    bl	FastClearMemory
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r0, r6, #0
    mul	r0, r1
    add	r0, ip
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    movs	r5, #0
    cmp	r0, #0
    beq	.L_skip
    mov	r9, ip
    ldr	r0, =card_stats
    mov	r8, r0
    movs	r7, #0
.L_loop:
    add	r0, r6, #0
    mul	r0, r1
    add	r0, r7, r0
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r8
    ldr	r2, [r0, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r3, r0, #1
    ldr	r1, =0x000001FF
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #1
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_2
    cmp	r0, #22
    bne	.L_skip_3
    ldr	r0, [r4, #16]
    add	r0, #1
    str	r0, [r4, #16]
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldr	r0, [r4, #20]
    add	r0, #1
    str	r0, [r4, #20]
    b	.L_skip_4
.L_skip_3:
    movs	r0, #240
    lsl	r0, r0, #21
    and	r2, r0
    lsr	r0, r2, #25
    cmp	r0, #0
    blt	.L_skip_5
    cmp	r0, #4
    ble	.L_skip_6
    cmp	r0, #6
    bgt	.L_skip_5
    ldr	r0, [r4, #8]
    add	r0, #1
    str	r0, [r4, #8]
    b	.L_skip_7
.L_skip_6:
    ldr	r0, [r4, #24]
    cmp	r0, r3
    bge	.L_skip_8
    str	r3, [r4, #24]
.L_skip_8:
    ldr	r0, [r4, #28]
    cmp	r0, r1
    bge	.L_skip_9
    str	r1, [r4, #28]
.L_skip_9:
    ldr	r0, [r4, #0]
    add	r0, #1
    str	r0, [r4, #0]
    ldr	r0, =0x000005DC
    cmp	r3, r0
    ble	.L_skip_7
    ldr	r0, [r4, #4]
    add	r0, #1
    str	r0, [r4, #4]
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldr	r0, [r4, #12]
    add	r0, #1
    str	r0, [r4, #12]
.L_skip_7:
    ldr	r0, [r4, #32]
    cmp	r0, r3
    bge	.L_skip_10
    str	r3, [r4, #32]
.L_skip_10:
    ldr	r0, [r4, #36]
    cmp	r0, r1
    bge	.L_skip_11
    str	r1, [r4, #36]
.L_skip_11:
    ldr	r0, [r4, #40]
    add	r0, r0, r3
    str	r0, [r4, #40]
    ldr	r0, [r4, #44]
    add	r0, r0, r1
    str	r0, [r4, #44]
.L_skip_4:
    add	r7, #80
    add	r5, #1
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    add	r0, r6, #0
    mul	r0, r1
    add	r0, ip
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    ldr	r0, [r4, #0]
    ldr	r1, [r4, #8]
    add	r0, r0, r1
    ldr	r1, [r4, #12]
    add	r5, r0, r1
    cmp	r5, #0
    ble	.L_return
    ldr	r0, [r4, #40]
    add	r1, r5, #0
    bl	F_080F240C
    str	r0, [r4, #40]
    ldr	r0, [r4, #44]
    add	r1, r5, #0
    bl	F_080F240C
    str	r0, [r4, #44]
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
