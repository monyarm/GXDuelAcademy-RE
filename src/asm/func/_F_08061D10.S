.file "_F_08061D10.S"
.thumb
F_08061D10:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r5, =PlayerDuelData
    ldr	r6, =UnkRam_02020C20
    ldr	r0, [r6, #0]
    lsl	r4, r0, #11
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    bne	.L_skip
    lsr	r0, r4, #24
    bl	F_0801FC5C
    cmp	r0, #0
    beq	.L_skip
    movs	r3, #0
    mov	ip, r5
    add	r2, r6, #0
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r0, ip
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #30
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, ip
    mov	r8, r0
    movs	r7, #1
    movs	r6, #11
    add	r5, r2, #0
    add	r5, #92
.L_loop:
    lsr	r0, r4, #31
    sub	r0, r7, r0
    mul	r0, r6
    add	r0, r3, r0
    add	r0, r8
    add	r1, r3, r5
    ldrb	r0, [r0, #0]
    ldrb	r1, [r1, #0]
    cmp	r0, r1
    bne	.L_skip
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldrh	r2, [r2, #2]
    movs	r1, #255
    lsl	r1, r1, #5
    add	r0, r1, #0
    and	r0, r2
    cmp	r0, r1
    beq	.L_skip_3
    lsl	r2, r2, #19
    lsr	r1, r2, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r0, ip
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r1, [r2, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    bl	F_0801F980
    cmp	r0, #0
    beq	.L_skip
.L_skip_3:
    ldr	r0, =UnkRam_02020C20
    ldr	r0, [r0, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    movs	r1, #13
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
