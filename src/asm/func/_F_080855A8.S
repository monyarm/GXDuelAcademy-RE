.file "_F_080855A8.S"
.thumb
F_080855A8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    movs	r5, #0
    ldr	r4, =PlayerDuelData
    movs	r3, #127
    add	r0, r7, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #13
    bne	.L_skip
    movs	r0, #0
    add	r1, r7, #0
    bl	F_0805AC58
    cmp	r0, #0
    bne	.L_skip
    movs	r3, #0
    add	r0, r6, #2
    mov	r8, r0
    movs	r1, #1
    mov	r9, r1
    ldr	r2, =CardListScreen
    movs	r0, #128
    lsl	r0, r0, #4
    add	r2, r2, r0
    ldr	r1, =0xFFFFE000
    add	r5, r1, #0
    add	r1, r6, #0
    add	r1, #32
    lsl	r0, r6, #1
    add	r4, r0, r2
    ldr	r0, =0x000002DE
    mov	ip, r0
    add	r0, #2
    add	r6, r0, #0
    lsl	r1, r1, #1
    add	r1, r1, r2
.L_loop:
    mov	r2, ip
    add	r0, r3, r2
    orr	r0, r5
    strh	r0, [r4, #0]
    add	r0, r3, r6
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    add	r4, #2
    add	r3, #1
    cmp	r3, #1
    ble	.L_loop
    mov	r1, r8
    lsl	r0, r1, #16
    lsr	r6, r0, #16
    mov	r2, r9
    lsl	r0, r2, #16
    lsr	r5, r0, #16
.L_skip:
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #127
    and	r1, r7
    movs	r2, #4
    bl	F_0800E09C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r3, #0
    add	r5, #1
    mov	r9, r5
    ldr	r2, =CardListScreen
    movs	r0, #128
    lsl	r0, r0, #4
    add	r2, r2, r0
    ldr	r1, =0xFFFFE000
    add	r5, r1, #0
    add	r1, r6, #0
    add	r1, #32
    lsl	r0, r6, #1
    add	r4, r0, r2
    ldr	r0, =0x000002E2
    add	r7, r0, #0
    add	r0, #2
    add	r6, r0, #0
    lsl	r1, r1, #1
    add	r1, r1, r2
.L_loop_2:
    add	r0, r3, r7
    orr	r0, r5
    strh	r0, [r4, #0]
    add	r0, r3, r6
    orr	r0, r5
    strh	r0, [r1, #0]
    add	r1, #2
    add	r4, #2
    add	r3, #1
    cmp	r3, #1
    ble	.L_loop_2
    mov	r1, r9
    lsl	r0, r1, #16
    lsr	r5, r0, #16
.L_skip_2:
    add	r0, r5, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
