.file "_F_08035BA4.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r8, r0
    str	r1, [sp, #0]
    movs	r6, #0
    movs	r7, #0
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    mov	r1, r8
    ldrb	r3, [r1, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =0x00002B08
    mul	r0, r5
    add	r0, ip
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    mov	sl, ip
    cmp	r7, r0
    bge	.L_skip
.L_loop:
    ldr	r0, =card_number_to_id
    mov	r9, r0
    lsl	r3, r3, #31
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r7, r1
    ldr	r4, =0x00002924
    add	r4, ip
    add	r1, r1, r4
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #31
    add	r1, r3, #0
    mul	r1, r5
    add	r1, r7, r1
    add	r1, r1, r4
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r2, r2, r0
    add	r2, ip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    ldr	r1, =0xFFFFF049
    add	r0, r0, r1
    cmp	r0, #4
    bhi	.L_skip_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    movs	r0, #1
    b	.L_skip_3
.L_case_2:
    movs	r0, #2
    b	.L_skip_3
.L_case_3:
    movs	r0, #4
    b	.L_skip_3
.L_case_4:
    movs	r0, #8
    b	.L_skip_3
.L_case_5:
    movs	r0, #16
.L_skip_3:
    orr	r6, r0
.L_skip_2:
    add	r7, #1
    mov	ip, sl
    mov	r0, r8
    ldrb	r3, [r0, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =0x00002B08
    mul	r0, r5
    add	r0, sl
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
    blt	.L_loop
.L_skip:
    cmp	r6, #31
    bne	.L_skip_4
    mov	r0, r8
    ldr	r1, [sp, #0]
    bl	F_080317F8
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    movs	r0, #1
    b	.L_skip_6
.L_skip_5:
    movs	r7, #0
    ldr	r3, =PlayerDuelData
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r4, r1, #31
    lsr	r0, r4, #31
    ldr	r5, =0x00002B08
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    mov	sl, r3
    cmp	r7, r0
    bge	.L_skip_4
    ldr	r1, =card_number_to_id
    mov	r8, r1
    mov	r6, sl
    add	r3, r4, #0
    add	r4, r5, #0
    ldr	r5, =0x00002824
    add	r5, sl
.L_loop_3:
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r7, r1
    add	r1, r1, r5
    movs	r0, #127
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r7, r1
    add	r1, r1, r5
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r4
    add	r2, r2, r0
    add	r2, r2, r6
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =0x00001645
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_loop_2
    add	r7, #1
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, sl
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r7, r0
    blt	.L_loop_3
.L_skip_4:
    movs	r0, #0
.L_skip_6:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005610
    add	r6, r0, r1
    movs	r5, #127
    movs	r3, #0
.L_loop_5:
    movs	r2, #0
    add	r1, r3, r6
.L_loop_4:
    add	r0, r5, #0
    ldrb	r7, [r1, #0]
    and	r0, r7
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_skip_7
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r1, #1
    add	r2, #1
    cmp	r2, #9
    ble	.L_loop_4
    add	r3, #11
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop_5
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
