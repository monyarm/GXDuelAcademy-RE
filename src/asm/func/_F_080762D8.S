.file "_F_080762D8.S"
.thumb
F_080762D8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r7, r1, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    movs	r0, #0
    bl	CountEmptyFieldSlots
    movs	r1, #0
    cmp	r0, #0
    ble	.L_skip
    movs	r1, #1
.L_skip:
    str	r1, [sp, #4]
    movs	r6, #0
    movs	r0, #121
    neg	r0, r0
    ldrb	r1, [r7, #3]
    and	r0, r1
    movs	r1, #24
    orr	r0, r1
    strb	r0, [r7, #3]
    mov	r8, r6
    ldr	r5, =Duelist
    ldr	r0, =DUELIST_SIZE + Duelist_slots_used
    add	r3, r5, r0
    ldrb	r1, [r3, #0]
    lsr	r2, r1, #7
    add	r0, #1
    add	r1, r5, r0
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r8, r0
    bge	.L_skip_2
    ldr	r1, =card_number_to_id
    mov	sl, r1
    movs	r0, #208
    lsl	r0, r0, #4
    add	r4, r0, #0
    ldr	r1, =0x0000129B
    mov	ip, r1
    mov	r9, r3
.L_loop:
    ldr	r0, =Duelist + DUELIST_SIZE + Duelist_hand
    add	r0, r8
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    ldr	r0, =Duelist
    add	r1, r1, r0
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    cmp	r1, ip
    beq	.L_skip_3
    cmp	r1, ip
    bgt	.L_skip_4
    ldr	r0, =CARD_ALPHA_THE_MAGNET_WARRIOR
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_GAMMA_THE_MAGNET_WARRIOR
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r0, #1
    orr	r6, r0
    orr	r3, r4
    strh	r3, [r7, #4]
    b	.L_skip_6
.L_skip_3:
    movs	r0, #2
    orr	r6, r0
    orr	r3, r4
    strh	r3, [r7, #6]
    b	.L_skip_6
.L_skip_7:
    movs	r0, #4
    orr	r6, r0
    orr	r3, r4
    strh	r3, [r7, #8]
.L_skip_6:
    movs	r1, #1
    add	r8, r1
    mov	r0, r9
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r0, =DUELIST_SIZE + Duelist_deck_count
    add	r1, r5, r0
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r8, r0
    blt	.L_loop
.L_skip_2:
    cmp	r6, #7
    bne	.L_skip_8
    ldr	r1, [sp, #4]
    cmp	r1, #0
    beq	.L_skip_8
.L_loop_2:
    movs	r0, #1
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
    mov	r8, r0
    ldr	r1, =Duelist
    mov	r9, r1
    ldr	r0, =card_number_to_id
    mov	sl, r0
    movs	r1, #208
    lsl	r1, r1, #4
    add	r3, r1, #0
.L_loop_3:
    ldr	r0, =TargetSelect - Duelist + TargetSelect_field + 0xB
    add	r0, r9
    add	r0, r8
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_10
    movs	r5, #127
    and	r5, r4
    add	r0, r5, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_10
    ldr	r0, [sp, #0]
    lsl	r2, r0, #24
    add	r0, r4, #0
    movs	r1, #2
    lsr	r2, r2, #24
    str	r3, [sp, #8]
    bl	CanTributeCard
    lsl	r0, r0, #16
    ldr	r3, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_10
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BETA_THE_MAGNET_WARRIOR
    cmp	r1, r0
    beq	.L_skip_11
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #19
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_GAMMA_THE_MAGNET_WARRIOR
    cmp	r1, r0
    beq	.L_skip_15
    b	.L_skip_14
    .ltorg
.L_skip_13:
    movs	r1, #1
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_14
    orr	r6, r1
    orr	r4, r3
    strh	r4, [r7, #4]
    b	.L_skip_14
.L_skip_11:
    movs	r0, #1
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_14
    movs	r0, #2
    orr	r6, r0
    orr	r4, r3
    strh	r4, [r7, #6]
    b	.L_skip_14
.L_skip_15:
    movs	r0, #1
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_14
    movs	r0, #4
    orr	r6, r0
    orr	r4, r3
    strh	r4, [r7, #8]
.L_skip_14:
    cmp	r6, #7
    beq	.L_loop_2
.L_skip_10:
    movs	r1, #1
    add	r8, r1
    mov	r0, r8
    cmp	r0, #4
    ble	.L_loop_3
    movs	r0, #0
.L_skip_9:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
