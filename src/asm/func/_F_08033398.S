.file "_F_08033398.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000562E
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip
    ldrh	r2, [r2, #0]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    movs	r1, #14
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    add	r7, r1, #0
    movs	r2, #128
    add	r0, r2, #0
    ldrh	r1, [r6, #4]
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r4, r0, #23
    ldr	r5, =card_number_to_id
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r3, r3, #24
    and	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    ldr	r2, =0xFFFFECB5
    add	r0, r0, r2
    cmp	r0, #15
    bls	.L_skip_2
    b	.L_case_11
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_11
    .word .L_case_8
.L_case_2:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    cmp	r4, r0
    beq	.L_skip_3
    b	.L_case_11
.L_skip_3:
    b	.L_case_4
.L_case_3:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    cmp	r4, r0
    beq	.L_skip_4
    b	.L_case_11
.L_skip_4:
    b	.L_case_4
.L_case_5:
    cmp	r7, #0
    bne	.L_skip_5
    b	.L_case_11
.L_skip_5:
    ldr	r4, =card_stats
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =0x00002B08
    mul	r0, r5
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_6
    b	.L_case_11
.L_skip_6:
    add	r1, r2, #0
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #2
    bne	.L_skip_7
    b	.L_case_4
.L_skip_7:
    b	.L_case_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    cmp	r7, #0
    bne	.L_skip_8
    b	.L_case_11
.L_skip_8:
    ldr	r4, =card_stats
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =0x00002B08
    mul	r0, r5
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    beq	.L_skip_9
    b	.L_case_11
.L_skip_9:
    add	r1, r2, #0
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #4
    bne	.L_skip_10
    b	.L_case_4
.L_skip_10:
    b	.L_case_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    cmp	r7, #0
    bne	.L_skip_11
    b	.L_case_11
.L_skip_11:
    ldr	r4, =card_stats
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r6, #128
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r5, =0x00002B08
    mul	r0, r5
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip_12
    b	.L_case_11
.L_skip_12:
    b	.L_skip_9
    .ltorg
.L_case_8:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #20
    beq	.L_skip_13
    cmp	r0, #21
    beq	.L_skip_14
    b	.L_case_11
.L_skip_13:
    ldrb	r2, [r6, #6]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, ip
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    cmp	r3, r0
    beq	.L_case_4
    b	.L_case_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #6]
    cmp	r6, r0
    beq	.L_case_4
    b	.L_case_11
.L_case_9:
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r0, r1, #31
    cmp	r4, r0
    beq	.L_case_11
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =0x00001353
    movs	r2, #255
    bl	F_08010C78
    cmp	r0, #0
    bgt	.L_case_11
    b	.L_case_4
    .ltorg
.L_case_10:
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #31
    lsr	r0, r1, #31
    cmp	r4, r0
    bne	.L_case_11
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =0x00001354
    movs	r2, #255
    bl	F_08010C78
    cmp	r0, #0
    bgt	.L_case_11
    b	.L_case_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldrb	r1, [r6, #4]
    ldrh	r2, [r6, #4]
    lsr	r0, r2, #8
    movs	r2, #127
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_15
    cmp	r0, #17
    bne	.L_case_11
.L_skip_15:
    cmp	r1, #255
    beq	.L_case_11
    add	r3, r1, #0
    and	r3, r2
    add	r0, r3, #0
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bls	.L_case_11
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #16
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r5, r1, #23
    lsr	r0, r0, #31
    cmp	r5, r0
    bne	.L_case_11
    ldr	r2, =card_stats
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #4
    ldr	r1, =0x00002B08
    mul	r1, r5
    add	r0, r0, r1
    add	r0, ip
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_case_11
.L_case_4:
    movs	r0, #1
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_11:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
