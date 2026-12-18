.file "_F_080CA5B0.S"
.thumb
F_080CA5B0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    str	r0, [sp, #4]
    str	r1, [sp, #8]
    add	r6, r0, #0
    movs	r7, #0
    lsl	r0, r1, #16
    str	r0, [sp, #12]
    ldr	r1, =student_ranking_histogram
    mov	r9, r1
    movs	r2, #0
    mov	r8, r2
.L_loop_2:
    mov	r3, r9
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_skip
    mov	r5, r8
    add	r4, r0, #0
.L_loop:
    bl	F_080E5740
    movs	r1, #10
    bl	F_080F24A4
    add	r0, r0, r5
    strh	r0, [r6, #0]
    add	r6, #2
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_skip:
    movs	r0, #1
    add	r9, r0
    movs	r1, #10
    add	r8, r1
    add	r7, #1
    cmp	r7, #49
    ble	.L_loop_2
    movs	r7, #1
    ldr	r2, =student_ranking_scores
    mov	sl, r2
    movs	r3, #4
    add	r3, sl
    mov	r9, r3
.L_loop_3:
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    bl	F_080CA50C
    ldr	r1, =UnkRam_02019DB0
    mov	r8, r1
    lsl	r1, r7, #3
    mov	r2, r8
    add	r5, r1, r2
    strh	r0, [r5, #8]
    ldr	r0, =0x0000FFFF
    strh	r0, [r5, #12]
    movs	r3, #0
    strh	r3, [r5, #10]
    cmp	r7, #0
    beq	.L_skip_2
    bl	F_080E5740
    lsl	r2, r7, #2
    mov	r1, sl
    add	r1, #2
    add	r2, r2, r1
    mov	r1, r9
    ldrh	r4, [r1, #0]
    ldrh	r2, [r2, #0]
    sub	r1, r2, r4
    add	r1, #1
    bl	F_080F24A4
    add	r4, r4, r0
    strh	r4, [r5, #10]
    strh	r4, [r6, #0]
    add	r6, #2
.L_skip_2:
    movs	r2, #4
    add	r9, r2
    add	r7, #1
    cmp	r7, #14
    ble	.L_loop_3
    mov	r3, r8
    ldrh	r0, [r3, #10]
    strh	r0, [r6, #0]
    movs	r0, #0
    strh	r0, [r3, #8]
    mov	r0, sp
    ldrh	r0, [r0, #8]
    strh	r0, [r3, #12]
    ldr	r2, [sp, #12]
    lsr	r1, r2, #16
    ldr	r3, =F_080CA50C + 0x8D
    ldr	r0, [sp, #4]
    movs	r2, #2
    bl	F_080E2908
    movs	r7, #0
    movs	r6, #1
    mov	r5, r8
    add	r5, #10
    mov	r9, r5
    mov	r4, r8
.L_loop_4:
    mov	r3, r8
    ldrh	r0, [r3, #4]
    asr	r0, r7
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_3
    lsl	r2, r7, #3
    ldrh	r1, [r5, #0]
    cmp	r1, #0
    beq	.L_skip_4
    movs	r0, #250
    lsl	r0, r0, #1
    cmp	r1, r0
    bne	.L_skip_5
    strh	r6, [r5, #2]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #150
    b	.L_skip_6
.L_skip_5:
    cmp	r1, #0
    beq	.L_skip_3
    mov	r1, r9
    add	r0, r2, r1
    ldr	r1, =F_080CA50C + 0x9D
    str	r1, [sp, #0]
    ldr	r1, [sp, #4]
    ldr	r3, [sp, #12]
    lsr	r2, r3, #16
    movs	r3, #2
    bl	F_080E2A50
    ldr	r1, [sp, #8]
    cmp	r0, r1
    bge	.L_skip_7
    add	r0, #1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =0x0000FFFF
.L_skip_6:
    strh	r0, [r4, #12]
.L_skip_3:
    add	r5, #8
    add	r4, #8
    add	r7, #1
    cmp	r7, #14
    ble	.L_loop_4
    ldr	r0, =UnkRam_02019DB8
    ldr	r3, =F_080CA50C + 0x95
    movs	r1, #15
    movs	r2, #8
    bl	F_080E2908
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
