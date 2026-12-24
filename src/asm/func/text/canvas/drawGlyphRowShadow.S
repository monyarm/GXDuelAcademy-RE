.file "drawGlyphRowShadow.S"
.thumb
DrawGlyphRowShadow:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #32
    str	r1, [sp, #4]
    str	r2, [sp, #8]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    movs	r0, #15
    and	r0, r3
    str	r0, [sp, #12]
    lsr	r3, r3, #4
    str	r3, [sp, #16]
    ldr	r2, =TextState
    add	r1, r2, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r7, #0
    mov	sl, r2
    movs	r1, #1
    mov	r9, r1
    ldr	r2, [sp, #8]
    add	r2, #1
    mov	r8, r2
    ldr	r4, [sp, #4]
    add	r4, #1
    mov	ip, r4
    movs	r0, #15
    and	r3, r0
    str	r3, [sp, #20]
.L_loop:
    movs	r0, #128
    lsl	r0, r0, #8
    asr	r0, r7
    ldr	r1, [sp, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, [sp, #4]
    add	r2, r2, r7
    str	r2, [sp, #24]
    mov	r4, ip
    asr	r6, r4, #3
    ldr	r0, [sp, #8]
    add	r3, r0, r7
    mov	r1, r8
    asr	r2, r1, #3
    mov	r5, ip
    movs	r4, #7
    and	r5, r4
    and	r1, r4
    mov	r0, sl
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #22
    str	r0, [sp, #28]
    lsr	r0, r0, #24
    mul	r0, r2
    add	r0, r6, r0
    lsl	r0, r0, #6
    mov	r4, sl
    ldr	r2, [r4, #0]
    add	r2, r2, r0
    lsr	r0, r5, #1
    lsl	r1, r1, #2
    add	r0, r0, r1
    add	r6, r2, r0
    add	r0, r5, #0
    mov	r1, r9
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r2, [sp, #20]
    lsl	r2, r0
    add	r1, r5, #1
    mov	r4, r9
    and	r1, r4
    lsl	r1, r1, #2
    movs	r0, #15
    lsl	r0, r1
    ldrb	r1, [r6, #0]
    and	r0, r1
    orr	r2, r0
    strb	r2, [r6, #0]
    ldr	r2, [sp, #24]
    asr	r6, r2, #3
    asr	r2, r3, #3
    movs	r5, #7
    ldr	r4, [sp, #24]
    and	r5, r4
    movs	r0, #7
    and	r3, r0
    mov	r1, sl
    ldrh	r1, [r1, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    mul	r0, r2
    add	r0, r6, r0
    lsl	r0, r0, #6
    mov	r2, sl
    ldr	r1, [r2, #0]
    add	r1, r1, r0
    lsr	r0, r5, #1
    lsl	r3, r3, #2
    add	r0, r0, r3
    add	r6, r1, r0
    ldr	r2, [sp, #12]
    movs	r4, #15
    and	r2, r4
    add	r0, r5, #0
    mov	r1, r9
    and	r0, r1
    lsl	r0, r0, #2
    lsl	r2, r0
    add	r1, r5, #1
    mov	r4, r9
    and	r1, r4
    lsl	r1, r1, #2
    movs	r0, #15
    lsl	r0, r1
    ldrb	r1, [r6, #0]
    and	r0, r1
    orr	r2, r0
    strb	r2, [r6, #0]
.L_skip_2:
    movs	r2, #1
    add	r8, r2
    add	ip, r2
    add	r7, #1
    cmp	r7, #15
    ble	.L_loop
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r7, #0
    add	r6, r2, #0
    movs	r4, #7
    mov	r8, r4
    ldr	r0, [sp, #8]
    add	r0, #1
    add	r1, r0, #0
    and	r1, r4
    lsl	r1, r1, #3
    mov	ip, r1
    asr	r0, r0, #3
    mov	sl, r0
    ldr	r0, [sp, #8]
    and	r0, r4
    lsl	r0, r0, #3
    mov	r9, r0
    ldr	r5, [sp, #4]
    add	r5, #1
.L_loop_2:
    movs	r0, #128
    lsl	r0, r0, #8
    asr	r0, r7
    ldr	r1, [sp, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, [sp, #4]
    add	r3, r2, r7
    add	r1, r5, #0
    mov	r4, r8
    and	r1, r4
    add	r1, ip
    asr	r2, r5, #3
    ldrh	r4, [r6, #8]
    lsl	r0, r4, #22
    lsr	r0, r0, #24
    mov	r4, sl
    mul	r4, r0
    add	r0, r4, #0
    add	r2, r2, r0
    lsl	r2, r2, #6
    add	r1, r1, r2
    ldr	r0, [r6, #0]
    add	r4, r0, r1
    mov	r1, sp
    ldrb	r1, [r1, #16]
    strb	r1, [r4, #0]
    add	r2, r3, #0
    mov	r4, r8
    and	r2, r4
    add	r2, r9
    asr	r3, r3, #3
    ldrh	r1, [r6, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    ldr	r4, [sp, #8]
    asr	r1, r4, #3
    mul	r0, r1
    add	r3, r3, r0
    lsl	r3, r3, #6
    add	r2, r2, r3
    ldr	r0, [r6, #0]
    add	r4, r0, r2
    mov	r1, sp
    ldrb	r1, [r1, #12]
    strb	r1, [r4, #0]
.L_skip_4:
    add	r5, #1
    add	r7, #1
    cmp	r7, #15
    ble	.L_loop_2
.L_skip_3:
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
