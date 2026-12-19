.file "_F_080CBC28.S"
.thumb
F_080CBC28:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    add	r7, r1, #0
    add	r6, r2, #0
    add	r5, r3, #0
    movs	r0, #0
    mov	sl, r0
    mov	r2, r8
    ldr	r1, [r2, #0]
    movs	r0, #240
    ldrh	r1, [r1, #14]
    sub	r0, r0, r1
    asr	r0, r0, #1
    mov	r9, r0
    ldr	r0, [r6, #0]
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
.L_case:
    mov	r0, r9
    lsl	r2, r0, #16
    lsr	r2, r2, #16
    movs	r0, #144
    lsl	r0, r0, #15
    orr	r2, r0
    mov	r0, r8
    add	r1, r7, #0
    bl	F_080A8310
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #30
    str	r0, [r5, #0]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_case_2:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    ldr	r2, [r5, #0]
    cmp	r2, r0
    bgt	.L_skip_4
    movs	r0, #90
    b	.L_skip_5
    .ltorg
.L_case_3:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    movs	r0, #0
    str	r0, [r5, #0]
.L_skip_6:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    ldr	r2, [r5, #0]
    cmp	r2, r0
    ble	.L_skip_7
    sub	r0, r2, #1
    lsr	r1, r1, #30
    sub	r0, r0, r1
    str	r0, [r5, #0]
    b	.L_skip_2
    .ltorg
.L_skip_7:
    movs	r0, #30
    str	r0, [r5, #0]
.L_skip_3:
    ldr	r0, [r6, #0]
    add	r0, #1
    str	r0, [r6, #0]
    b	.L_skip_2
.L_case_4:
    ldr	r4, =BaseMemoryAddr
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #27
    lsr	r0, r1, #30
    add	r0, #1
    ldr	r2, [r5, #0]
    cmp	r2, r0
    ble	.L_skip_8
.L_skip_4:
    sub	r0, r2, #1
    lsr	r1, r1, #30
    sub	r0, r0, r1
    str	r0, [r5, #0]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_skip_5:
    str	r0, [r5, #0]
    ldr	r0, [r6, #0]
    add	r0, #1
    str	r0, [r6, #0]
.L_skip_9:
    mov	r0, r9
    lsl	r2, r0, #16
    lsr	r2, r2, #16
    movs	r0, #144
    lsl	r0, r0, #15
    orr	r2, r0
    mov	r0, r8
    add	r1, r7, #0
    bl	F_080A8310
    b	.L_skip_2
.L_case_5:
    movs	r4, #0
    cmp	r4, r7
    bcs	.L_skip_10
    mov	r5, r8
.L_loop:
    ldmia	r5!, {r0}
    bl	F_080A8164
    add	r4, #1
    cmp	r4, r7
    bcc	.L_loop
.L_skip_10:
    ldr	r1, =SysState
    ldr	r2, =SysState_unk_222_0
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bl	FadeScreenToBlack
    movs	r0, #1
    mov	sl, r0
.L_skip_2:
    mov	r0, sl
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
