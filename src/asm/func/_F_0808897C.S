.file "_F_0808897C.S"
.thumb
F_0808897C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsl	r2, r0, #2
    ldr	r0, =CardListData
    add	r2, r2, r0
    movs	r7, #1
    cmp	r1, #0
    bne	.L_skip
    sub	r7, #2
.L_skip:
    ldr	r3, =PlayerDuelData
    ldr	r2, [r2, #0]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    add	r0, #59
    ldrb	r6, [r0, #0]
    ldr	r1, =CardListParams
    ldr	r0, =0x00000FFF
    ldrh	r2, [r1, #8]
    and	r0, r2
    add	r3, r1, #0
    cmp	r0, #9
    bne	.L_skip_2
    neg	r7, r7
    mov	r4, r8
    lsl	r1, r4, #1
    add	r0, r3, #0
    add	r0, #12
    add	r0, r1, r0
    ldrh	r0, [r0, #0]
    add	r2, r0, r7
    sub	r6, r6, r2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #8
    beq	.L_skip_4
    movs	r0, #0
    b	.L_return
.L_skip_4:
    mov	r0, r8
    lsl	r1, r0, #1
    add	r0, r3, #0
    add	r0, #12
    add	r0, r1, r0
    ldrh	r0, [r0, #0]
    add	r2, r0, r7
    add	r6, r6, r2
.L_skip_3:
    mov	ip, r1
    ldr	r0, [r3, #0]
    lsl	r4, r0, #11
    ldrh	r0, [r3, #0]
    lsl	r5, r0, #21
    lsr	r1, r4, #22
    lsr	r0, r5, #22
    cmp	r1, r0
    bcc	.L_skip_5
    add	r0, r1, #0
    lsr	r1, r5, #22
    sub	r0, r0, r1
    cmp	r0, r7
    blt	.L_skip_6
    b	.L_skip_7
.L_skip_5:
    cmp	r7, #0
    ble	.L_skip_7
.L_skip_6:
    ldr	r0, =dummy_text
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    cmp	r2, #0
    bge	.L_skip_9
    ldr	r0, =str_scc_num_is_orign_n
    b	.L_skip_8
    .ltorg
.L_skip_9:
    cmp	r6, #0
    bge	.L_skip_10
    ldr	r0, =str_scc_num_is_zero_n
.L_skip_8:
    bl	Adds4RegistersInStackAndReturns
    bl	JustReturnsToo
    movs	r0, #3
    bl	F_080E6D88
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_10:
    add	r0, r3, #0
    add	r0, #12
    add	r0, ip
    ldrh	r2, [r0, #0]
    add	r1, r2, r7
    strh	r1, [r0, #0]
    cmp	r7, #0
    blt	.L_skip_11
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #21
    lsr	r1, r1, #22
    add	r1, #1
    b	.L_skip_12
.L_skip_11:
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #21
    lsr	r1, r1, #22
    sub	r1, #1
.L_skip_12:
    ldr	r4, =0x000003FF
    add	r0, r4, #0
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFF801
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    mov	r0, r8
    bl	F_080888C0
    bl	F_08088D88
    movs	r0, #0
    bl	F_080E6D88
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
