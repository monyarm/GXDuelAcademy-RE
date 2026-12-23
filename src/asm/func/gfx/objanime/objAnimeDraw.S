.file "objAnimeDraw.S"
.thumb
ObjAnimeDraw:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #76
    str	r0, [sp, #8]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    str	r2, [sp, #12]
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    ldr	r0, [r0, #4]
    ldrb	r0, [r0, #0]
    str	r0, [sp, #20]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    str	r0, [sp, #24]
    lsr	r1, r1, #16
    str	r1, [sp, #28]
    ldr	r1, [sp, #8]
    ldrb	r1, [r1, #19]
    lsl	r0, r1, #29
    lsr	r1, r0, #30
    lsl	r2, r1, #10
    movs	r0, #128
    ldr	r4, [sp, #8]
    ldrb	r4, [r4, #18]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #128
    lsl	r0, r0, #6
    orr	r0, r2
    b	.L_skip_2
.L_skip:
    lsl	r0, r1, #10
.L_skip_2:
    str	r0, [sp, #32]
    lsl	r3, r3, #10
    ldr	r5, [sp, #8]
    ldrb	r2, [r5, #18]
    lsl	r1, r2, #28
    lsl	r0, r3, #16
    orr	r0, r1
    lsr	r0, r0, #16
    str	r0, [sp, #36]
    movs	r0, #64
    and	r0, r2
    str	r3, [sp, #72]
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r0, [r5, #0]
    ldr	r1, [r0, #12]
    add	r0, r0, r1
    add	r0, #4
    str	r0, [sp, #40]
    ldrh	r7, [r5, #16]
    mov	sl, r7
    movs	r0, #0
    str	r0, [sp, #44]
    ldr	r1, [r5, #4]
    ldr	r2, [sp, #20]
    lsl	r0, r2, #3
    add	r0, r0, r1
    sub	r0, #4
    mov	r9, r0
    movs	r3, #0
    str	r3, [sp, #16]
    cmp	r3, r2
    blt	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    mov	r4, sp
    str	r4, [sp, #60]
.L_loop_2:
    movs	r0, #240
    mov	r5, r9
    ldrh	r5, [r5, #6]
    and	r0, r5
    cmp	r0, #96
    beq	.L_skip_7
    cmp	r0, #96
    bgt	.L_skip_8
    cmp	r0, #32
    beq	.L_skip_9
    cmp	r0, #32
    bgt	.L_skip_10
    cmp	r0, #0
    beq	.L_skip_11
    cmp	r0, #16
    beq	.L_skip_12
    b	.L_skip_13
.L_skip_10:
    cmp	r0, #64
    beq	.L_skip_14
    cmp	r0, #80
    beq	.L_skip_15
    b	.L_skip_13
.L_skip_8:
    cmp	r0, #160
    beq	.L_skip_16
    cmp	r0, #160
    bgt	.L_skip_17
    cmp	r0, #128
    beq	.L_skip_18
    cmp	r0, #144
    beq	.L_skip_19
    b	.L_skip_13
.L_skip_17:
    cmp	r0, #208
    beq	.L_skip_20
    cmp	r0, #208
    bgt	.L_skip_21
    cmp	r0, #192
    beq	.L_skip_22
    b	.L_skip_13
.L_skip_21:
    cmp	r0, #224
    beq	.L_skip_23
    b	.L_skip_13
.L_skip_11:
    movs	r7, #1
    str	r7, [sp, #52]
    movs	r0, #1
    str	r0, [sp, #56]
    b	.L_skip_24
.L_skip_14:
    movs	r1, #2
    b	.L_skip_25
.L_skip_18:
    movs	r3, #4
    b	.L_skip_26
.L_skip_22:
    movs	r5, #8
    str	r5, [sp, #52]
    movs	r7, #8
    str	r7, [sp, #56]
    b	.L_skip_24
.L_skip_12:
    movs	r0, #2
    str	r0, [sp, #52]
    movs	r1, #1
    str	r1, [sp, #56]
    b	.L_skip_24
.L_skip_15:
    movs	r2, #4
    str	r2, [sp, #52]
    movs	r3, #1
    str	r3, [sp, #56]
    b	.L_skip_24
.L_skip_19:
    movs	r4, #4
    str	r4, [sp, #52]
    movs	r5, #2
    str	r5, [sp, #56]
    b	.L_skip_24
.L_skip_20:
    movs	r7, #8
    str	r7, [sp, #52]
    movs	r0, #4
    str	r0, [sp, #56]
    b	.L_skip_24
.L_skip_9:
    movs	r1, #1
.L_skip_25:
    str	r1, [sp, #52]
    movs	r2, #2
    str	r2, [sp, #56]
    b	.L_skip_24
.L_skip_7:
    movs	r3, #1
.L_skip_26:
    str	r3, [sp, #52]
    movs	r4, #4
    str	r4, [sp, #56]
    b	.L_skip_24
.L_skip_16:
    movs	r5, #2
    str	r5, [sp, #52]
    movs	r7, #4
    str	r7, [sp, #56]
    b	.L_skip_24
.L_skip_23:
    movs	r0, #4
    str	r0, [sp, #52]
    movs	r1, #8
    str	r1, [sp, #56]
    b	.L_skip_24
.L_skip_13:
    ldr	r0, =str_system_s_opdobj_c
    ldr	r1, =0x0000014D
    ldr	r2, =str_0
    movs	r3, #1
    bl	AgbAssert
.L_skip_24:
    movs	r0, #128
    ldr	r2, [sp, #8]
    ldrb	r2, [r2, #18]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_27
    ldr	r3, [sp, #52]
    lsl	r0, r3, #25
    lsr	r0, r0, #24
    str	r0, [sp, #52]
.L_skip_27:
    ldr	r5, [sp, #52]
    ldr	r7, [sp, #56]
    add	r4, r5, #0
    mul	r4, r7
    str	r4, [sp, #48]
    ldr	r1, [sp, #44]
    add	r0, r1, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #44]
    ldr	r2, [sp, #8]
    ldrb	r1, [r2, #19]
    movs	r0, #32
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_28
    movs	r3, #240
    lsl	r3, r3, #4
    add	r0, r3, #0
    mov	r4, r9
    ldrh	r4, [r4, #6]
    and	r0, r4
    lsl	r0, r0, #4
    ldr	r5, [sp, #72]
    orr	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #36]
.L_skip_28:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_29
    mov	r7, sl
    lsl	r0, r7, #5
    ldr	r1, =OBJ_VRAM
    add	r0, r0, r1
    mov	r2, r9
    ldrh	r2, [r2, #0]
    lsl	r1, r2, #5
    ldr	r3, [sp, #40]
    add	r1, r3, r1
    ldr	r4, [sp, #48]
    lsl	r2, r4, #5
    bl	LoadDataInWordChuncks
    ldr	r5, [sp, #36]
    mov	r8, r5
    mov	r0, r8
    orr	r0, r7
    mov	r8, r0
    ldr	r1, [sp, #16]
    add	r1, #1
    str	r1, [sp, #68]
    mov	r2, r9
    sub	r2, #8
    str	r2, [sp, #64]
    b	.L_skip_30
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    mov	r3, r9
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #5
    ldr	r4, [sp, #40]
    add	r7, r4, r0
    mov	r5, sl
    lsl	r0, r5, #5
    ldr	r1, =OBJ_VRAM
    add	r6, r0, r1
    ldr	r2, [sp, #36]
    mov	r8, r2
    mov	r3, r8
    orr	r3, r5
    mov	r8, r3
    ldr	r4, [sp, #16]
    add	r4, #1
    str	r4, [sp, #68]
    mov	r5, r9
    sub	r5, #8
    str	r5, [sp, #64]
    ldr	r0, [sp, #56]
    cmp	r0, #0
    ble	.L_skip_30
    ldr	r1, [sp, #52]
    lsl	r4, r1, #5
    add	r5, r0, #0
.L_loop:
    add	r0, r6, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	LoadDataInWordChuncks
    add	r7, r7, r4
    movs	r2, #128
    lsl	r2, r2, #3
    add	r6, r6, r2
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_skip_30:
    mov	r3, r9
    movs	r5, #2
    ldrsh	r4, [r3, r5]
    movs	r7, #4
    ldrsh	r2, [r3, r7]
    movs	r0, #48
    ldrh	r1, [r3, #6]
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r3, [sp, #32]
    orr	r0, r3
    ldr	r5, [sp, #28]
    add	r2, r2, r5
    movs	r1, #255
    and	r2, r1
    orr	r0, r2
    ldr	r7, [sp, #60]
    strh	r0, [r7, #0]
    mov	r0, r9
    ldrh	r3, [r0, #6]
    movs	r1, #192
    and	r1, r3
    lsl	r1, r1, #8
    movs	r2, #3
    ldr	r0, [sp, #12]
    eor	r0, r3
    and	r0, r2
    lsl	r0, r0, #12
    orr	r1, r0
    ldr	r2, [sp, #24]
    add	r4, r4, r2
    ldr	r3, =0x000001FF
    add	r0, r3, #0
    and	r4, r0
    orr	r1, r4
    strh	r1, [r7, #2]
    mov	r4, r8
    strh	r4, [r7, #4]
    mov	r0, sp
    bl	AddOamEntryAttributes
    movs	r0, #1
    ldr	r5, [sp, #8]
    ldrb	r5, [r5, #19]
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_31
    ldr	r0, [sp, #48]
    b	.L_skip_32
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_31:
    ldr	r0, [sp, #52]
.L_skip_32:
    add	r0, sl
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    ldr	r7, [sp, #68]
    str	r7, [sp, #16]
    ldr	r0, [sp, #64]
    mov	r9, r0
    add	r1, r7, #0
    ldr	r2, [sp, #20]
    cmp	r1, r2
    bge	.L_skip_6
    b	.L_loop_2
.L_skip_6:
    ldr	r0, [sp, #44]
    b	.L_skip_33
.L_skip_4:
    ldr	r3, [sp, #8]
    ldr	r1, [r3, #4]
    ldr	r4, [sp, #20]
    lsl	r0, r4, #3
    add	r0, r0, r1
    sub	r0, #4
    mov	r9, r0
    cmp	r4, #0
    beq	.L_skip_34
    mov	r5, sp
    str	r4, [sp, #16]
.L_loop_3:
    mov	r7, r9
    movs	r0, #2
    ldrsh	r6, [r7, r0]
    movs	r2, #4
    ldrsh	r1, [r7, r2]
    ldrb	r2, [r7, #0]
    ldrh	r3, [r7, #0]
    lsr	r0, r3, #8
    lsl	r0, r0, #5
    add	r0, r2, r0
    ldr	r4, [sp, #8]
    ldrh	r4, [r4, #16]
    add	r0, r4, r0
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    movs	r0, #128
    ldr	r7, [sp, #8]
    ldrb	r7, [r7, #18]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_35
    add	r0, r4, r2
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip_35:
    movs	r0, #32
    ldr	r2, [sp, #8]
    ldrb	r2, [r2, #19]
    and	r0, r2
    mov	r3, r9
    ldrh	r2, [r3, #6]
    cmp	r0, #0
    beq	.L_skip_36
    movs	r7, #240
    lsl	r7, r7, #4
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #4
    ldr	r3, [sp, #72]
    orr	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #36]
.L_skip_36:
    movs	r0, #48
    and	r0, r2
    lsl	r0, r0, #10
    ldr	r7, [sp, #32]
    orr	r0, r7
    ldr	r2, [sp, #28]
    add	r1, r1, r2
    movs	r2, #255
    and	r1, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    mov	r7, r9
    ldrh	r3, [r7, #6]
    movs	r2, #192
    and	r2, r3
    lsl	r2, r2, #8
    movs	r1, #3
    ldr	r0, [sp, #12]
    eor	r0, r3
    and	r0, r1
    lsl	r0, r0, #12
    orr	r2, r0
    ldr	r1, [sp, #24]
    add	r0, r6, r1
    ldr	r3, =0x000001FF
    add	r1, r3, #0
    and	r0, r1
    orr	r2, r0
    strh	r2, [r5, #2]
    ldr	r7, [sp, #36]
    orr	r4, r7
    strh	r4, [r5, #4]
    mov	r0, sp
    bl	AddOamEntryAttributes
    ldr	r0, [sp, #16]
    sub	r0, #1
    str	r0, [sp, #16]
    movs	r1, #8
    neg	r1, r1
    add	r9, r1
    cmp	r0, #0
    bne	.L_loop_3
.L_skip_34:
    movs	r0, #0
.L_skip_33:
    add	sp, #76
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
