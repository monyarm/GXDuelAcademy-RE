.file "_F_08011468.S"
.thumb
F_08011468:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r8, r0
    movs	r7, #127
    and	r7, r6
    ldr	r5, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r4, r8
    mul	r4, r0
    add	r0, r6, #0
    bl	F_0800F174
    ldr	r1, =card_number_to_id
    lsl	r0, r7, #2
    add	r0, r0, r7
    lsl	r0, r0, #4
    add	r0, r0, r4
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001571
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =CARD_ORD_6101
    cmp	r1, r0
    beq	.L_skip
    mov	r0, r8
    add	r1, r7, #0
    movs	r2, #14
    bl	F_0800E11C
.L_skip:
    ldr	r2, =card_number_to_id
    ldr	r5, =PlayerDuelData
    movs	r0, #127
    mov	r9, r0
    add	r0, r6, #0
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r3
    mov	r3, ip
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r4, r1, r5
    ldrh	r0, [r4, #36]
    lsl	r3, r0, #17
    lsr	r0, r3, #16
    add	r0, r0, r2
    ldr	r1, =CARD_HOMUNCULUS_THE_ALCHEMIC_BEING
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    ldr	r0, =card_stats
    lsr	r1, r3, #15
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    lsr	r0, r0, #29
    strh	r0, [r4, #56]
.L_skip_2:
    mov	r1, ip
    mov	r3, r8
    mul	r3, r1
    add	r4, r3, r5
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    add	r0, r0, r3
    ldr	r2, =UnkRam_02024B74 - PlayerDuelData
    add	r1, r5, r2
    add	r0, r0, r1
    strb	r6, [r0, #0]
    lsl	r2, r7, #2
    add	r2, r2, r7
    lsl	r2, r2, #4
    add	r2, r2, r3
    add	r2, r2, r5
    mov	r0, r8
    lsl	r3, r0, #7
    movs	r0, #13
    orr	r3, r0
    lsl	r3, r3, #12
    ldr	r0, [r2, #48]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #48]
    ldr	r0, [r4, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    lsl	r0, r0, #4
    ldr	r1, =0xFFFFF00F
    ldrh	r3, [r2, #50]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #50]
    ldr	r2, [r4, #28]
    lsl	r0, r2, #12
    lsr	r0, r0, #25
    add	r0, #1
    mov	r1, r9
    and	r0, r1
    lsl	r0, r0, #13
    ldr	r1, =0xFFF01FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r4, #28]
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
