.file "_F_080CF798.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #88
    movs	r0, #0
    str	r0, [sp, #56]
    ldr	r6, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r1, r1, #28
    str	r1, [sp, #60]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    str	r0, [sp, #64]
    movs	r2, #0
    mov	sl, r2
    movs	r3, #0
    str	r3, [sp, #68]
    add	r0, sp, #4
    bl	F_080CF4C0
    ldr	r4, =0x00003844
    add	r5, r6, r4
    ldr	r0, [r5, #0]
    sub	r4, r0, #2
    movs	r1, #7
    bl	FastModulo
    add	r4, r4, r0
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080E6670
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, [r5, #0]
    movs	r1, #7
    bl	FastModulo
    add	r0, #62
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =0xFFFF0000
    ldr	r1, [sp, #36]
    and	r1, r2
    orr	r1, r0
    ldr	r0, =0xFFFCFFFF
    and	r1, r0
    ldr	r0, =0xFF83FFFF
    and	r1, r0
    ldr	r0, =0xF07FFFFF
    and	r1, r0
    movs	r0, #192
    lsl	r0, r0, #18
    orr	r1, r0
    movs	r0, #224
    lsl	r0, r0, #23
    orr	r1, r0
    str	r1, [sp, #36]
    movs	r2, #16
    neg	r2, r2
    add	r0, sp, #36
    ldr	r1, [r0, #4]
    and	r1, r2
    movs	r2, #4
    orr	r1, r2
    ldr	r2, =0xFFFF000F
    and	r1, r2
    movs	r2, #128
    lsl	r2, r2, #9
    orr	r1, r2
    ldr	r2, =0x0001FFFF
    and	r1, r2
    str	r1, [r0, #4]
    bl	F_080E63BC
.L_skip:
    add	r0, sp, #4
    bl	F_080CF460
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r0, =0x00004D1C
    add	r2, r6, r0
    ldrb	r1, [r2, #0]
    movs	r3, #1
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, [r5, #0]
    cmp	r0, #7
    bls	.L_skip_2
    add	r0, r1, #0
    orr	r0, r3
    strb	r0, [r2, #0]
    ldr	r2, =0x00004ED8
    add	r1, r6, r2
    ldrb	r0, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
.L_skip_2:
    ldr	r1, =BaseMemoryAddr
    ldr	r3, =0x00004D34
    add	r4, r1, r3
    movs	r0, #1
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r3, =0x00003844
    add	r0, r1, r3
    ldr	r0, [r0, #0]
    cmp	r0, #14
    bls	.L_skip_3
    movs	r0, #18
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #1
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_3:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004D64
    add	r3, r1, r2
    ldrb	r2, [r3, #0]
    movs	r0, #1
    and	r0, r2
    mov	r8, r1
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, =0x00003844
    add	r0, r8
    ldr	r0, [r0, #0]
    cmp	r0, #31
    bls	.L_skip_4
    movs	r0, #1
    orr	r0, r2
    strb	r0, [r3, #0]
.L_skip_4:
    ldr	r3, =0x00004D70
    add	r3, r8
    ldrb	r2, [r3, #0]
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r0, =0x00003844
    add	r0, r8
    ldr	r0, [r0, #0]
    cmp	r0, #61
    bls	.L_skip_5
    ldr	r4, [sp, #64]
    cmp	r4, #1
    bne	.L_skip_5
    movs	r0, #1
    orr	r0, r2
    strb	r0, [r3, #0]
.L_skip_5:
    ldr	r2, =BaseMemoryAddr
    ldr	r1, =0x00006178
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    cmp	r0, #89
    bls	.L_skip_6
    ldr	r3, =0x00004DDC
    add	r5, r2, r3
    ldrb	r4, [r5, #0]
    movs	r3, #1
    add	r0, r3, #0
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r0, =0x00004DD0
    add	r1, r2, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r3, =0x00004CE8
    add	r1, r2, r3
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    movs	r0, #1
    orr	r0, r4
    strb	r0, [r5, #0]
    movs	r0, #8
    movs	r1, #30
    movs	r2, #1
    movs	r3, #1
    bl	F_080E6CF8
.L_skip_6:
    ldr	r1, =BaseMemoryAddr
    ldr	r4, =0x00006178
    add	r0, r1, r4
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    cmp	r0, #119
    bls	.L_skip_7
    ldr	r0, =0x00004DE8
    add	r3, r1, r0
    ldrb	r2, [r3, #0]
    movs	r0, #1
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r4, =0x00004CE8
    add	r1, r1, r4
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    movs	r0, #1
    orr	r0, r2
    strb	r0, [r3, #0]
    movs	r0, #7
    movs	r1, #30
    movs	r2, #1
    movs	r3, #1
    bl	F_080E6CF8
.L_skip_7:
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r0, #2
    bhi	.L_skip_8
    movs	r0, #13
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r2, #1
    bne	.L_skip_8
    ldr	r0, =0x00004D7C
    add	r3, r4, r0
    ldrb	r1, [r3, #0]
    movs	r5, #1
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    add	r0, r1, #0
    orr	r0, r5
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_9:
    ldr	r1, =0x00004D88
    add	r3, r4, r1
    ldrb	r1, [r3, #0]
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    add	r0, r1, #0
    orr	r0, r5
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r3, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r4, =BaseMemoryAddr
    ldr	r3, =0x00004D7C
    add	r2, r4, r3
    ldrb	r1, [r2, #0]
    movs	r3, #1
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #2
    neg	r0, r0
    and	r0, r1
    movs	r1, #5
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
.L_skip_11:
    ldr	r0, =0x00004D88
    add	r2, r4, r0
    ldrb	r1, [r2, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    movs	r0, #2
    neg	r0, r0
    and	r0, r1
    movs	r1, #5
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
.L_skip_10:
    ldr	r1, [sp, #64]
    cmp	r1, #0
    beq	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    movs	r0, #1
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #4
    ble	.L_skip_14
    movs	r0, #2
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_14
    movs	r0, #5
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_14
    cmp	r7, #0
    beq	.L_skip_14
    add	r2, sp, #36
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #176
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r2, #4]
    and	r0, r4
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    ldrb	r0, [r2, #6]
    orr	r1, r0
    strb	r1, [r2, #6]
    movs	r0, #1
    ldrh	r1, [r2, #6]
    and	r0, r1
    ldr	r3, =0x00000424
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    bl	F_080CF514
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_14
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r4, #1
    str	r4, [sp, #56]
.L_skip_14:
    ldr	r0, [sp, #64]
    cmp	r0, #0
    bne	.L_skip_13
    ldr	r5, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r0, #7
    bhi	.L_skip_13
    movs	r0, #6
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #1
    bne	.L_skip_13
    ldr	r2, =0x000060F0
    add	r1, r5, r2
    movs	r5, #1
    add	r0, r4, #0
    ldrb	r3, [r1, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r0, =0x0000FFF8
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_13
.L_skip_15:
    movs	r0, #18
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_13
    cmp	r7, #0
    beq	.L_skip_13
    add	r2, sp, #36
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #24
    orr	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #144
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #4]
    and	r0, r1
    orr	r0, r5
    strb	r0, [r2, #4]
    ldrb	r0, [r2, #6]
    orr	r0, r5
    strb	r0, [r2, #6]
    add	r0, r4, #0
    ldrh	r3, [r2, #6]
    and	r0, r3
    ldr	r4, =0x00000444
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    bl	F_080CF514
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_13
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #1
    str	r0, [sp, #56]
    mov	sl, r0
.L_skip_13:
    movs	r0, #18
    movs	r1, #6
    bl	GetDuelStatByType
    ldr	r1, [sp, #60]
    sub	r1, #8
    str	r1, [sp, #72]
    mov	r2, sp
    add	r2, #44
    str	r2, [sp, #76]
    mov	r3, sp
    add	r3, #48
    str	r3, [sp, #80]
    mov	r4, sp
    add	r4, #52
    str	r4, [sp, #84]
    cmp	r0, #0
    bgt	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    movs	r0, #28
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_18
    b	.L_skip_17
.L_skip_18:
    movs	r0, #36
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_19
    b	.L_skip_17
.L_skip_19:
    cmp	r7, #1
    bhi	.L_skip_20
    b	.L_skip_17
.L_skip_20:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #1]
    lsl	r4, r0, #26
    lsr	r4, r4, #27
    ldr	r0, =0x00001296
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_080E5AD4
    cmp	r0, #0
    bne	.L_skip_21
    b	.L_skip_17
.L_skip_21:
    ldr	r0, =0x0000FFFF
    mov	r9, r0
    mov	r8, r9
    movs	r5, #0
    cmp	r5, r7
    bcs	.L_skip_22
    add	r6, sp, #4
.L_loop_2:
    ldrh	r1, [r6, #0]
    lsr	r0, r1, #8
    cmp	r0, #2
    bne	.L_skip_23
    mov	r8, r5
    movs	r3, #0
    cmp	r3, r7
    bcs	.L_skip_24
    lsl	r0, r5, #1
    add	r0, sp
    add	r0, #4
    ldrb	r0, [r0, #0]
    add	r0, #1
    mov	ip, r0
    add	r2, sp, #4
.L_loop:
    ldrb	r0, [r2, #0]
    ldrh	r4, [r2, #0]
    lsr	r1, r4, #8
    cmp	r0, ip
    bne	.L_skip_25
    cmp	r1, #2
    bne	.L_skip_25
    mov	r9, r3
    b	.L_skip_24
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    add	r2, #2
    add	r3, #1
    cmp	r3, r7
    bcc	.L_loop
.L_skip_24:
    ldr	r0, =0x0000FFFF
    cmp	r9, r0
    bne	.L_skip_22
    mov	r8, r9
.L_skip_23:
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    bcc	.L_loop_2
.L_skip_22:
    mov	r1, r8
    lsl	r0, r1, #1
    mov	r1, sp
    add	r1, r1, r0
    add	r1, #4
    ldrb	r5, [r1, #0]
    ldr	r0, =0x0000FFFF
    cmp	r8, r0
    bne	.L_skip_26
    b	.L_skip_17
.L_skip_26:
    cmp	r9, r0
    bne	.L_skip_27
    b	.L_skip_17
.L_skip_27:
    add	r0, r5, #0
    add	r0, #64
    add	r4, sp, #36
    strh	r0, [r4, #0]
    movs	r0, #3
    ldrh	r1, [r1, #0]
    lsr	r1, r1, #8
    and	r1, r0
    ldrb	r2, [r4, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    movs	r1, #125
    neg	r1, r1
    and	r0, r1
    movs	r1, #72
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    movs	r0, #1
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r2, #150
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, r4, #0
    bl	F_080E63BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_28
    add	r0, sp, #4
    mov	r1, r8
    bl	F_080CF4D8
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r8, r9
    bcs	.L_skip_29
    movs	r3, #1
    neg	r3, r3
    add	r9, r3
.L_skip_29:
    movs	r5, #1
    b	.L_skip_30
    .ltorg
.L_skip_28:
    movs	r5, #0
.L_skip_30:
    mov	r1, r9
    lsl	r0, r1, #1
    mov	r1, sp
    add	r1, r1, r0
    add	r1, #4
    ldrb	r0, [r1, #0]
    add	r0, #64
    strh	r0, [r4, #0]
    add	r3, sp, #36
    movs	r0, #3
    ldrh	r1, [r1, #0]
    lsr	r1, r1, #8
    and	r1, r0
    ldrb	r2, [r3, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    movs	r1, #125
    neg	r1, r1
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r3, #2]
    ldrh	r1, [r3, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    strh	r0, [r3, #2]
    ldrb	r0, [r3, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r3, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r3, #4]
    and	r0, r2
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r3, #4]
    ldrb	r4, [r3, #6]
    orr	r1, r4
    strb	r1, [r3, #6]
    movs	r0, #1
    ldrh	r1, [r3, #6]
    and	r0, r1
    ldr	r2, =0x000004BA
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r3, #6]
    cmp	r5, #1
    bne	.L_skip_17
    add	r0, r3, #0
    bl	F_080E63BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_17
    add	r0, sp, #4
    mov	r1, r9
    bl	F_080CF4D8
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip_17:
    ldr	r4, =BaseMemoryAddr
    ldr	r3, =0x00004CF8
    add	r1, r4, r3
    movs	r2, #1
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_31
    b	.L_skip_32
.L_skip_31:
    ldr	r0, =0x00004D04
    add	r1, r4, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_33
    b	.L_skip_32
.L_skip_33:
    add	r3, #24
    add	r1, r4, r3
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_34
    b	.L_skip_32
.L_skip_34:
    ldr	r0, =0x00004DD0
    add	r1, r4, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_35
    b	.L_skip_32
.L_skip_35:
    add	r3, #12
    add	r1, r4, r3
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_36
    b	.L_skip_32
.L_skip_36:
    ldr	r0, =0x00004D94
    add	r1, r4, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_37
    b	.L_skip_32
.L_skip_37:
    add	r3, #132
    add	r1, r4, r3
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_38
    b	.L_skip_32
.L_skip_38:
    ldr	r0, =0x00004DAC
    add	r1, r4, r0
    add	r0, r2, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_39
    b	.L_skip_32
.L_skip_39:
    ldr	r2, =0x00004DE8
    add	r1, r4, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_32
    movs	r0, #13
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_32
    movs	r0, #17
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_32
    cmp	r7, #0
    beq	.L_skip_32
    add	r2, sp, #36
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #84
    orr	r0, r1
    strb	r0, [r2, #2]
    ldr	r3, =0x00004CE8
    add	r0, r4, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    add	r4, r2, #0
    cmp	r0, #1
    beq	.L_skip_40
    cmp	r0, #1
    bgt	.L_skip_41
    cmp	r0, #0
    beq	.L_skip_42
    b	.L_skip_43
    .ltorg
.L_skip_41:
    cmp	r0, #2
    beq	.L_skip_44
    b	.L_skip_43
.L_skip_42:
    ldrh	r0, [r4, #2]
    ldr	r1, =0xFFFFF07F
    and	r1, r0
    movs	r2, #160
    lsl	r2, r2, #4
    b	.L_skip_45
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_40:
    ldrh	r0, [r4, #2]
    ldr	r1, =0xFFFFF07F
    and	r1, r0
    movs	r3, #136
    lsl	r3, r3, #4
    add	r0, r3, #0
    b	.L_skip_46
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_44:
    ldrh	r0, [r4, #2]
    ldr	r1, =0xFFFFF07F
    and	r1, r0
    movs	r2, #176
    lsl	r2, r2, #3
.L_skip_45:
    add	r0, r2, #0
.L_skip_46:
    orr	r1, r0
    strh	r1, [r4, #2]
.L_skip_43:
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    movs	r0, #1
    ldrh	r1, [r4, #6]
    and	r0, r1
    ldr	r2, =0x000004EC
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_32
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_32:
    ldr	r1, =BaseMemoryAddr
    ldr	r4, =0x00006124
    add	r0, r1, r4
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    cmp	r0, #1
    bhi	.L_skip_47
    ldr	r2, =0x00006120
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    cmp	r0, #9
    bls	.L_skip_48
.L_skip_47:
    movs	r0, #18
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_48
    ldr	r3, [sp, #64]
    cmp	r3, #1
    bhi	.L_skip_48
    ldr	r4, [sp, #60]
    cmp	r4, #10
    bhi	.L_skip_48
    cmp	r7, #0
    beq	.L_skip_48
    mov	r0, sl
    cmp	r0, #0
    bne	.L_skip_48
    movs	r0, #64
    movs	r1, #71
    movs	r2, #6
    bl	F_080CD7DC
    cmp	r0, #0
    bne	.L_skip_48
    add	r2, sp, #36
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #24
    orr	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r2, #4]
    and	r0, r4
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    ldrb	r0, [r2, #6]
    orr	r1, r0
    strb	r1, [r2, #6]
    movs	r0, #1
    ldrh	r1, [r2, #6]
    and	r0, r1
    ldr	r3, =0x000004F6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_48
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r4, #1
    str	r4, [sp, #68]
    movs	r0, #1
    str	r0, [sp, #56]
.L_skip_48:
    ldr	r0, =BaseMemoryAddr
    ldr	r2, =0x00006160
    add	r1, r0, r2
    movs	r0, #1
    ldrb	r3, [r1, #0]
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_49
    b	.L_skip_50
.L_skip_49:
    ldr	r0, =0x0000FFF8
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_51
    b	.L_skip_50
.L_skip_51:
    movs	r0, #36
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_52
    b	.L_skip_50
.L_skip_52:
    ldr	r4, [sp, #60]
    cmp	r4, #7
    bls	.L_skip_53
    b	.L_skip_50
.L_skip_53:
    movs	r0, #26
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_54
    b	.L_skip_50
.L_skip_54:
    movs	r0, #25
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_55
    b	.L_skip_50
.L_skip_55:
    cmp	r7, #2
    bhi	.L_skip_56
    b	.L_skip_50
.L_skip_56:
    ldr	r0, =0x0000FFFF
    mov	r8, r0
    mov	r6, r8
    movs	r4, #0
    cmp	r4, r7
    bcs	.L_skip_57
    add	r5, sp, #4
.L_loop_4:
    ldrh	r1, [r5, #0]
    lsr	r0, r1, #8
    cmp	r0, #0
    bne	.L_skip_58
    add	r6, r4, #0
    movs	r2, #0
    cmp	r2, r7
    bcs	.L_skip_59
    lsl	r0, r6, #1
    add	r0, sp
    add	r0, #4
    ldrb	r0, [r0, #0]
    mov	r9, r0
    add	r1, sp, #4
.L_loop_3:
    ldrh	r3, [r1, #0]
    lsr	r0, r3, #8
    ldrb	r3, [r1, #0]
    cmp	r9, r3
    bne	.L_skip_60
    cmp	r0, #2
    bne	.L_skip_60
    mov	r8, r2
    b	.L_skip_59
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_60:
    add	r1, #2
    add	r2, #1
    cmp	r2, r7
    bcc	.L_loop_3
.L_skip_59:
    ldr	r0, =0x0000FFFF
    cmp	r8, r0
    bne	.L_skip_57
    mov	r6, r8
.L_skip_58:
    add	r5, #2
    add	r4, #1
    cmp	r4, r7
    bcc	.L_loop_4
.L_skip_57:
    lsl	r0, r6, #1
    mov	r1, sp
    add	r1, r1, r0
    add	r1, #4
    ldrb	r4, [r1, #0]
    ldr	r0, =0x0000FFFF
    cmp	r6, r0
    bne	.L_skip_61
    b	.L_skip_62
.L_skip_61:
    cmp	r8, r0
    bne	.L_skip_63
    b	.L_skip_62
.L_skip_63:
    add	r0, r4, #0
    add	r0, #64
    add	r4, sp, #36
    strh	r0, [r4, #0]
    movs	r0, #3
    ldrh	r1, [r1, #0]
    lsr	r1, r1, #8
    and	r1, r0
    ldrb	r2, [r4, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    movs	r1, #125
    neg	r1, r1
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    movs	r0, #1
    ldrh	r1, [r4, #6]
    and	r0, r1
    ldr	r2, =0x0000050E
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, r4, #0
    bl	F_080E63BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_64
    add	r0, sp, #4
    add	r1, r6, #0
    bl	F_080CF4D8
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    cmp	r6, r8
    bcs	.L_skip_65
    movs	r3, #1
    neg	r3, r3
    add	r8, r3
.L_skip_65:
    movs	r5, #1
    b	.L_skip_66
    .ltorg
.L_skip_64:
    movs	r5, #0
.L_skip_66:
    mov	r1, r8
    lsl	r0, r1, #1
    mov	r1, sp
    add	r1, r1, r0
    add	r1, #4
    ldrb	r0, [r1, #0]
    add	r0, #64
    strh	r0, [r4, #0]
    add	r3, sp, #36
    movs	r0, #3
    ldrh	r1, [r1, #0]
    lsr	r1, r1, #8
    and	r1, r0
    ldrb	r2, [r3, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    movs	r1, #125
    neg	r1, r1
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r3, #2]
    ldrh	r1, [r3, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r3, #2]
    ldrb	r0, [r3, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r3, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r3, #4]
    and	r0, r2
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r3, #4]
    ldrb	r4, [r3, #6]
    orr	r1, r4
    strb	r1, [r3, #6]
    movs	r0, #1
    ldrh	r1, [r3, #6]
    and	r0, r1
    movs	r2, #162
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r3, #6]
    cmp	r5, #1
    bne	.L_skip_62
    add	r0, r3, #0
    bl	F_080E63BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_62
    add	r0, sp, #4
    mov	r1, r8
    bl	F_080CF4D8
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip_62:
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_50:
    ldr	r1, =BaseMemoryAddr
    ldr	r4, =0x00006140
    add	r1, r1, r4
    ldr	r0, =0x0000FFF9
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_67
    movs	r0, #23
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_67
    movs	r0, #33
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #1
    bne	.L_skip_67
    movs	r0, #66
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_67
    cmp	r7, #0
    beq	.L_skip_67
    add	r2, sp, #36
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    ldrb	r3, [r2, #6]
    orr	r1, r3
    strb	r1, [r2, #6]
    add	r0, r4, #0
    ldrh	r4, [r2, #6]
    and	r0, r4
    ldr	r3, =0x0000051C
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_67
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r4, #1
    str	r4, [sp, #56]
.L_skip_67:
    movs	r0, #17
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #4
    ble	.L_skip_68
    movs	r0, #25
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #1
    bne	.L_skip_68
    movs	r0, #24
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_68
    cmp	r7, #0
    beq	.L_skip_68
    movs	r0, #24
    bl	F_080E6A4C
    add	r2, sp, #36
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #192
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    ldrb	r3, [r2, #6]
    orr	r1, r3
    strb	r1, [r2, #6]
    add	r0, r4, #0
    ldrh	r4, [r2, #6]
    and	r0, r4
    ldr	r3, =0x00000534
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_68
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r4, #1
    str	r4, [sp, #56]
.L_skip_68:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00006130
    add	r0, r0, r1
    ldr	r4, =0x0000FFF9
    ldrh	r0, [r0, #0]
    and	r4, r0
    cmp	r4, #1
    bne	.L_skip_69
    ldr	r2, [sp, #60]
    cmp	r2, #6
    bhi	.L_skip_69
    movs	r0, #23
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_69
    cmp	r7, #0
    beq	.L_skip_69
    add	r2, sp, #36
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #68
    orr	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #144
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    ldrb	r3, [r2, #6]
    orr	r1, r3
    strb	r1, [r2, #6]
    ldrh	r0, [r2, #6]
    and	r4, r0
    movs	r1, #167
    lsl	r1, r1, #3
    add	r0, r1, #0
    orr	r4, r0
    strh	r4, [r2, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_69
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r2, #1
    str	r2, [sp, #56]
.L_skip_69:
    ldr	r3, [sp, #60]
    cmp	r3, #9
    bhi	.L_skip_70
    ldr	r4, [sp, #64]
    cmp	r4, #1
    bhi	.L_skip_70
    movs	r0, #28
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_70
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004D34
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_70
    ldr	r1, [sp, #68]
    cmp	r1, #0
    bne	.L_skip_70
    cmp	r7, #0
    beq	.L_skip_70
    movs	r0, #5
    movs	r1, #1
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #6
    movs	r1, #1
    bl	GetDuelStatByType
    mov	sl, r0
    movs	r0, #7
    movs	r1, #1
    bl	GetDuelStatByType
    mov	r9, r0
    movs	r0, #12
    movs	r1, #1
    bl	GetDuelStatByType
    mov	r8, r0
    movs	r0, #13
    movs	r1, #1
    bl	GetDuelStatByType
    add	r6, r0, #0
    movs	r0, #17
    movs	r1, #1
    bl	GetDuelStatByType
    add	r5, r0, #0
    movs	r0, #18
    movs	r1, #1
    bl	GetDuelStatByType
    add	r4, sl
    add	r4, r9
    add	r4, r8
    add	r4, r4, r6
    add	r4, r4, r5
    add	r4, r4, r0
    cmp	r4, #9
    bls	.L_skip_70
    add	r2, sp, #36
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #100
    orr	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #200
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r2, #4]
    and	r0, r4
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    movs	r0, #1
    ldrb	r3, [r2, #6]
    orr	r0, r3
    strb	r0, [r2, #6]
    movs	r0, #1
    ldrh	r4, [r2, #6]
    and	r0, r4
    ldr	r3, =0x00000542
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_70
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r4, #1
    str	r4, [sp, #56]
.L_skip_70:
    movs	r0, #0
    movs	r1, #10
    movs	r2, #16
    bl	F_080CF774
    add	r6, r0, #0
    ldr	r2, =BaseMemoryAddr
    ldr	r0, =0x00003844
    add	r4, r2, r0
    ldr	r1, [r4, #0]
    cmp	r1, r6
    bcc	.L_skip_71
    add	r0, r6, #0
    add	r0, #30
    cmp	r1, r0
    bhi	.L_skip_71
    ldr	r1, =0x00003848
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x000003E7
    cmp	r1, r0
    bhi	.L_skip_71
    movs	r0, #159
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_71
    movs	r0, #112
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_71
    add	r3, sp, #36
    ldrb	r1, [r3, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #36
    orr	r0, r1
    strb	r0, [r3, #2]
    ldrh	r1, [r3, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r3, #2]
    ldrb	r0, [r3, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r3, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r3, #4]
    ldrb	r2, [r3, #6]
    orr	r1, r2
    b	.L_skip_72
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_72:
    strb	r1, [r3, #6]
    movs	r0, #1
    ldrh	r1, [r3, #6]
    and	r0, r1
    movs	r2, #225
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r3, #6]
    ldr	r2, [r4, #0]
    sub	r2, r6, r2
    str	r3, [sp, #0]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r3, #0
    bl	F_080CF620
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_71
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r3, #1
    str	r3, [sp, #56]
    movs	r0, #159
    bl	F_080E6A4C
.L_skip_71:
    movs	r0, #0
    movs	r1, #11
    movs	r2, #2
    bl	F_080CF774
    add	r6, r0, #0
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00003844
    add	r4, r1, r0
    sub	r0, r6, #7
    ldr	r2, [r4, #0]
    cmp	r2, r0
    bls	.L_skip_73
    cmp	r2, r6
    bhi	.L_skip_73
    ldr	r2, =0x00004D34
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_73
    ldr	r3, [sp, #64]
    cmp	r3, #0
    bne	.L_skip_73
    ldr	r0, [sp, #60]
    cmp	r0, #10
    bls	.L_skip_73
    movs	r0, #115
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_73
    movs	r0, #161
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_73
    add	r3, sp, #36
    ldrb	r1, [r3, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #24
    orr	r0, r1
    strb	r0, [r3, #2]
    ldrh	r1, [r3, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #144
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r3, #2]
    ldrb	r0, [r3, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r3, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r3, #4]
    ldrb	r2, [r3, #6]
    orr	r1, r2
    strb	r1, [r3, #6]
    movs	r0, #1
    ldrh	r1, [r3, #6]
    and	r0, r1
    ldr	r2, =0x0000038A
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r3, #6]
    ldr	r2, [r4, #0]
    sub	r2, r6, r2
    str	r3, [sp, #0]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r3, #1
    bl	F_080CF620
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_73
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #161
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_73:
    ldr	r4, [sp, #72]
    cmp	r4, #2
    bhi	.L_skip_74
    ldr	r0, [sp, #64]
    cmp	r0, #0
    bne	.L_skip_74
    movs	r0, #121
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_74
    movs	r0, #162
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_74
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #92
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    movs	r0, #1
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r2, #229
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_75
    str	r4, [sp, #0]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r2, #0
    movs	r3, #1
    bl	F_080CF620
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_74
.L_skip_75:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #162
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_74:
    movs	r0, #7
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #1
    bne	.L_skip_76
    ldr	r4, [sp, #64]
    cmp	r4, #2
    bne	.L_skip_76
    movs	r0, #124
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_76
    movs	r0, #163
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_76
    movs	r0, #35
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_76
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r6, =0xFFFFF07F
    add	r0, r6, #0
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    add	r0, r5, #0
    ldrh	r1, [r4, #6]
    and	r0, r1
    sub	r2, #102
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_77
    ldrh	r0, [r4, #2]
    add	r1, r6, #0
    and	r1, r0
    movs	r3, #128
    lsl	r3, r3, #2
    add	r0, r3, #0
    orr	r1, r0
    strh	r1, [r4, #2]
    str	r4, [sp, #0]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r2, #0
    movs	r3, #1
    bl	F_080CF620
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_76
.L_skip_77:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #163
    bl	F_080E6A4C
    movs	r4, #1
    str	r4, [sp, #56]
.L_skip_76:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x0000617C
    add	r1, r1, r0
    ldr	r0, =0x0000FFF8
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_78
    movs	r0, #13
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_78
    movs	r0, #164
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_78
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    movs	r0, #1
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r2, #231
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_79
    str	r4, [sp, #0]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r2, #0
    movs	r3, #1
    bl	F_080CF620
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_78
.L_skip_79:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #164
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_78:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =0x00004DC4
    add	r1, r4, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_80
    movs	r0, #28
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #1
    bne	.L_skip_80
    movs	r0, #146
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_80
    movs	r0, #129
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_80
    movs	r0, #165
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_80
    ldrb	r4, [r4, #1]
    lsl	r4, r4, #26
    lsr	r4, r4, #27
    ldr	r0, =0x00001296
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_080E5AD4
    cmp	r0, #0
    bne	.L_skip_80
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #52
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    add	r0, r5, #0
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r2, #233
    lsl	r2, r2, #2
    b	.L_skip_81
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_81:
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_82
    str	r4, [sp, #0]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080CF620
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_80
.L_skip_82:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #165
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_80:
    ldr	r1, =BaseMemoryAddr
    ldr	r4, =0x00006124
    add	r1, r1, r4
    ldr	r0, =0x0000FFF8
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_83
    movs	r0, #6
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #4
    ble	.L_skip_83
    movs	r0, #133
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_83
    movs	r0, #166
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_83
    movs	r0, #18
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_83
    ldr	r0, [sp, #68]
    cmp	r0, #0
    bne	.L_skip_83
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #96
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    movs	r0, #1
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r2, #235
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_84
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_84
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_83
.L_skip_84:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #166
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_83:
    ldr	r0, =BaseMemoryAddr
    ldr	r4, =0x00003844
    add	r0, r0, r4
    ldr	r0, [r0, #0]
    cmp	r0, #49
    bls	.L_skip_85
    movs	r0, #134
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_85
    movs	r0, #167
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_85
    add	r4, sp, #36
    ldrb	r0, [r4, #2]
    movs	r1, #125
    neg	r1, r1
    and	r1, r0
    movs	r0, #4
    orr	r1, r0
    strb	r1, [r4, #2]
    movs	r2, #4
    ldr	r0, [sp, #64]
    cmp	r0, #0
    bne	.L_skip_86
    movs	r2, #19
.L_skip_86:
    lsl	r2, r2, #7
    ldrh	r1, [r4, #2]
    ldr	r5, =0xFFFFF07F
    add	r0, r5, #0
    and	r0, r1
    orr	r0, r2
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r2, [r4, #6]
    orr	r1, r2
    strb	r1, [r4, #6]
    movs	r0, #1
    ldrh	r3, [r4, #6]
    and	r0, r3
    ldr	r2, =0x000003AE
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_87
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_87
    ldrh	r0, [r4, #2]
    add	r1, r5, #0
    and	r1, r0
    movs	r3, #128
    lsl	r3, r3, #2
    add	r0, r3, #0
    orr	r1, r0
    strh	r1, [r4, #2]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_85
.L_skip_87:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #167
    bl	F_080E6A4C
    movs	r4, #1
    str	r4, [sp, #56]
.L_skip_85:
    ldr	r0, =BaseMemoryAddr
    ldr	r2, =0x00006128
    add	r1, r0, r2
    movs	r5, #1
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r3, [r1, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_88
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #3
    cmp	r0, #13
    bhi	.L_skip_88
    movs	r0, #135
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_88
    movs	r0, #168
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_88
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #160
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    orr	r0, r5
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r0, r5
    strb	r0, [r4, #6]
    add	r0, r6, #0
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r2, #236
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_89
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_89
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_88
.L_skip_89:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #168
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_88:
    ldr	r0, =BaseMemoryAddr
    ldr	r4, =0x00006160
    add	r1, r0, r4
    movs	r5, #1
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r2, [r1, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_90
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #3
    cmp	r0, #9
    bhi	.L_skip_90
    movs	r0, #25
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_90
    movs	r0, #136
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_90
    movs	r0, #169
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_90
    ldr	r3, [sp, #60]
    cmp	r3, #7
    bls	.L_skip_91
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    orr	r0, r5
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r0, r5
    strb	r0, [r4, #6]
    add	r0, r6, #0
    ldrh	r1, [r4, #6]
    and	r0, r1
    ldr	r2, =0x000003B2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_92
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_92
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_90
.L_skip_92:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #169
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #56]
    b	.L_skip_90
    .ltorg
.L_skip_91:
    movs	r0, #136
    bl	F_080E6A4C
    movs	r0, #169
    bl	F_080E6A4C
.L_skip_90:
    ldr	r0, =BaseMemoryAddr
    ldr	r4, =0x00006140
    add	r1, r0, r4
    movs	r5, #1
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r2, [r1, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_93
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #3
    cmp	r0, #9
    bhi	.L_skip_93
    movs	r0, #66
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_93
    movs	r0, #137
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_93
    movs	r0, #170
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_93
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #4]
    and	r0, r1
    orr	r0, r5
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r0, r5
    strb	r0, [r4, #6]
    add	r0, r6, #0
    ldrh	r2, [r4, #6]
    and	r0, r2
    movs	r3, #237
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_94
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_94
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_93
.L_skip_94:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #170
    bl	F_080E6A4C
    movs	r4, #1
    str	r4, [sp, #56]
.L_skip_93:
    movs	r0, #25
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #1
    bne	.L_skip_95
    movs	r0, #23
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_95
    movs	r0, #139
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_95
    movs	r0, #171
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_95
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #20
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #192
    lsl	r2, r2, #3
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    add	r0, r5, #0
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r2, #238
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_96
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_96
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_95
.L_skip_96:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #171
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_95:
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    ldr	r1, [sp, #76]
    bl	F_080DCA00
    add	r1, sp, #44
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #2
    cmp	r0, r1
    beq	.L_skip_97
    b	.L_skip_98
.L_skip_97:
    ldr	r0, [sp, #44]
    lsl	r0, r0, #16
    lsr	r0, r0, #26
    sub	r0, #5
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #6
    bls	.L_skip_99
    b	.L_skip_98
.L_skip_99:
    movs	r0, #152
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_100
    b	.L_skip_98
.L_skip_100:
    movs	r0, #174
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_101
    b	.L_skip_98
.L_skip_101:
    add	r2, sp, #36
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    ldrb	r3, [r2, #6]
    orr	r1, r3
    strb	r1, [r2, #6]
    ldr	r1, =0x00004CE8
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r3, r0, #30
    add	r4, r2, #0
    cmp	r3, #1
    beq	.L_skip_102
    cmp	r3, #1
    bgt	.L_skip_103
    cmp	r3, #0
    beq	.L_skip_104
    b	.L_skip_105
    .ltorg
.L_skip_103:
    cmp	r3, #2
    beq	.L_skip_106
    b	.L_skip_105
.L_skip_104:
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r4, #2]
    movs	r0, #1
    ldrh	r2, [r4, #6]
    and	r0, r2
    ldr	r3, =0x000003CE
    b	.L_skip_107
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_102:
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r0, [r4, #6]
    and	r3, r0
    movs	r1, #244
    lsl	r1, r1, #2
    add	r0, r1, #0
    orr	r3, r0
    strh	r3, [r4, #6]
    b	.L_skip_105
.L_skip_106:
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #28
    orr	r0, r1
    strb	r0, [r4, #2]
    movs	r0, #1
    ldrh	r2, [r4, #6]
    and	r0, r2
    ldr	r3, =0x000003D2
.L_skip_107:
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r4, #6]
.L_skip_105:
    movs	r5, #0
    cmp	r5, r7
    bcs	.L_skip_108
    add	r0, sp, #4
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    beq	.L_skip_108
    add	r0, sp, #4
.L_loop_5:
    add	r0, #2
    add	r5, #1
    cmp	r5, r7
    bcs	.L_skip_108
    ldrb	r1, [r0, #0]
    cmp	r1, #2
    bne	.L_loop_5
.L_skip_108:
    cmp	r5, r7
    beq	.L_skip_98
    lsl	r0, r5, #1
    mov	r2, sp
    add	r2, r2, r0
    add	r2, #4
    ldrb	r0, [r2, #0]
    add	r0, #64
    strh	r0, [r4, #0]
    add	r0, sp, #36
    movs	r1, #3
    ldrh	r2, [r2, #0]
    lsr	r2, r2, #8
    and	r2, r1
    ldrb	r3, [r0, #2]
    movs	r1, #4
    neg	r1, r1
    and	r1, r3
    orr	r1, r2
    strb	r1, [r0, #2]
    bl	F_080E63BC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_98
    add	r0, sp, #4
    add	r1, r5, #0
    bl	F_080CF4D8
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    movs	r0, #174
    bl	F_080E6A4C
    movs	r2, #1
    str	r2, [sp, #56]
.L_skip_98:
    ldr	r4, =BaseMemoryAddr
    ldr	r3, =0x00003844
    add	r0, r4, r3
    ldr	r0, [r0, #0]
    ldr	r1, [sp, #80]
    bl	F_080DCA00
    add	r1, sp, #48
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #64
    beq	.L_skip_109
    b	.L_skip_110
.L_skip_109:
    ldr	r0, [sp, #48]
    lsl	r0, r0, #16
    lsr	r0, r0, #26
    sub	r0, #25
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #6
    bls	.L_skip_111
    b	.L_skip_110
.L_skip_111:
    movs	r0, #154
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_112
    b	.L_skip_110
.L_skip_112:
    movs	r0, #175
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_113
    b	.L_skip_110
.L_skip_113:
    add	r2, sp, #36
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    ldrb	r3, [r2, #6]
    orr	r1, r3
    strb	r1, [r2, #6]
    ldr	r1, =0x00004CE8
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r3, r0, #30
    add	r4, r2, #0
    cmp	r3, #1
    beq	.L_skip_114
    cmp	r3, #1
    bgt	.L_skip_115
    cmp	r3, #0
    beq	.L_skip_116
    b	.L_skip_117
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_115:
    cmp	r3, #2
    beq	.L_skip_118
    b	.L_skip_117
.L_skip_116:
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #12
    orr	r0, r1
    strb	r0, [r4, #2]
    movs	r0, #1
    ldrh	r2, [r4, #6]
    and	r0, r2
    ldr	r3, =0x000003D6
    b	.L_skip_119
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_114:
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r0, [r4, #6]
    and	r3, r0
    movs	r1, #246
    lsl	r1, r1, #2
    add	r0, r1, #0
    orr	r3, r0
    strh	r3, [r4, #6]
    b	.L_skip_117
.L_skip_118:
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r4, #2]
    movs	r0, #1
    ldrh	r2, [r4, #6]
    and	r0, r2
    ldr	r3, =0x000003DA
.L_skip_119:
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r4, #6]
.L_skip_117:
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_120
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_120
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_110
.L_skip_120:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #175
    bl	F_080E6A4C
    movs	r4, #1
    str	r4, [sp, #56]
.L_skip_110:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, [sp, #84]
    bl	F_080DCA00
    add	r1, sp, #52
    movs	r0, #240
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #128
    bne	.L_skip_121
    ldr	r0, [sp, #52]
    lsl	r0, r0, #16
    lsr	r0, r0, #26
    sub	r0, #25
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #6
    bhi	.L_skip_121
    movs	r0, #56
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #1
    bne	.L_skip_121
    movs	r0, #18
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_122
    movs	r0, #20
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_121
.L_skip_122:
    movs	r0, #176
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_121
    add	r4, sp, #36
    ldrb	r1, [r4, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #24
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r0, [r4, #6]
    orr	r1, r0
    strb	r1, [r4, #6]
    add	r0, r5, #0
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r2, #247
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_123
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #1
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_123
    add	r0, sp, #4
    add	r1, r7, #0
    add	r2, r4, #0
    movs	r3, #2
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_121
.L_skip_123:
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #176
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #56]
.L_skip_121:
    ldr	r0, =BaseMemoryAddr
    ldr	r4, =0x00006148
    add	r5, r0, r4
    ldr	r0, =0x0000FFF8
    ldrh	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_124
    bl	F_080E5740
    movs	r3, #1
    and	r0, r3
    cmp	r0, #0
    bne	.L_skip_124
    add	r2, sp, #36
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r2, #4]
    and	r0, r4
    movs	r4, #1
    orr	r0, r4
    strb	r0, [r2, #4]
    ldrb	r0, [r2, #6]
    orr	r0, r4
    strb	r0, [r2, #6]
    add	r0, r3, #0
    ldrh	r1, [r2, #6]
    and	r0, r1
    movs	r3, #134
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    movs	r3, #1
    bl	F_080CF57C
    add	r2, r0, #0
    cmp	r2, r7
    beq	.L_skip_124
    lsl	r0, r2, #16
    lsr	r7, r0, #16
    movs	r0, #1
    str	r0, [sp, #56]
    movs	r0, #7
    ldrh	r1, [r5, #0]
    and	r0, r1
    movs	r1, #120
    orr	r0, r1
    strh	r0, [r5, #0]
    ldrb	r0, [r5, #0]
    orr	r0, r4
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_124:
    movs	r2, #1
    movs	r6, #0
    ldr	r1, =BaseMemoryAddr
    ldr	r3, =0x00005B04
    add	r0, r1, r3
    ldr	r3, =0x00007FFF
    ldrh	r0, [r0, #0]
    and	r3, r0
    mov	r8, r1
    cmp	r2, r3
    bhi	.L_skip_125
    mov	r9, r3
    mov	r5, r8
    add	r5, #8
.L_loop_6:
    ldr	r4, =0x00004F04
    add	r0, r5, r4
    ldrh	r4, [r0, #0]
    ldr	r1, =0x00004F08
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r3, r0, #28
    sub	r1, #2
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    add	r5, #8
    add	r2, #1
    cmp	r4, #63
    bls	.L_skip_126
    cmp	r4, #68
    bhi	.L_skip_126
    cmp	r0, #3
    beq	.L_skip_126
    cmp	r3, #4
    beq	.L_skip_126
    cmp	r3, #7
    beq	.L_skip_126
    cmp	r3, #8
    beq	.L_skip_126
    cmp	r3, #9
    beq	.L_skip_126
    cmp	r3, #6
    beq	.L_skip_126
    b	.L_skip_127
.L_skip_126:
    cmp	r2, r9
    bls	.L_loop_6
.L_skip_125:
    cmp	r6, #0
    beq	.L_skip_128
    b	.L_skip_127
.L_skip_128:
    ldr	r0, =0x00003844
    add	r0, r8
    ldr	r0, [r0, #0]
    cmp	r0, #6
    bhi	.L_skip_129
    b	.L_skip_127
.L_skip_129:
    b	.L_skip_130
    .ltorg
.L_loop_7:
    ldr	r0, =0x0000012B
    cmp	r6, r0
    bls	.L_skip_130
    b	.L_skip_127
.L_skip_130:
    movs	r4, #0
    bl	F_080E5740
    movs	r1, #36
    bl	BiosMod
    add	r3, r0, #0
    add	r6, #1
    sub	r0, r3, #1
    cmp	r0, #32
    bls	.L_skip_131
    b	.L_case_22
.L_skip_131:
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
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_22
    .word .L_case_22
    .word .L_case_22
    .word .L_case_22
    .word .L_case_22
    .word .L_case_22
    .word .L_case_25
    .word .L_case_26
    .word .L_case_27
.L_case:
    movs	r4, #200
    lsl	r4, r4, #2
    b	.L_skip_132
.L_case_2:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004D04
    add	r1, r1, r2
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_133
    b	.L_skip_134
.L_skip_133:
    ldr	r4, =0x00000326
    b	.L_skip_132
    .ltorg
.L_case_3:
    movs	r4, #203
    lsl	r4, r4, #2
    b	.L_skip_132
.L_case_4:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004D1C
    add	r1, r1, r0
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_135
    b	.L_skip_134
.L_skip_135:
    ldr	r4, =0x00000332
    b	.L_skip_132
    .ltorg
.L_case_5:
    movs	r4, #206
    lsl	r4, r4, #2
    b	.L_skip_132
.L_case_6:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004D34
    add	r1, r1, r2
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_136
    b	.L_skip_134
.L_skip_136:
    ldr	r4, =0x0000033E
    b	.L_skip_132
    .ltorg
.L_case_7:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004D40
    add	r1, r1, r0
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_137
    b	.L_skip_134
.L_skip_137:
    movs	r4, #209
    lsl	r4, r4, #2
    b	.L_skip_132
    .ltorg
.L_case_8:
    ldr	r4, =0x0000034A
    b	.L_skip_132
    .ltorg
.L_case_9:
    movs	r4, #212
    lsl	r4, r4, #2
    b	.L_skip_132
.L_case_10:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004D64
    add	r1, r1, r2
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_138
    b	.L_skip_134
.L_skip_138:
    ldr	r4, =0x00000356
    b	.L_skip_132
    .ltorg
.L_case_11:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004D70
    add	r1, r1, r0
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_139
    b	.L_skip_134
.L_skip_139:
    movs	r4, #215
    lsl	r4, r4, #2
    b	.L_skip_132
    .ltorg
.L_case_12:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004D7C
    add	r1, r1, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_140
    b	.L_skip_134
.L_skip_140:
    ldr	r4, =0x00000362
    b	.L_skip_132
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_13:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004D88
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_141
    b	.L_skip_134
.L_skip_141:
    movs	r4, #218
    lsl	r4, r4, #2
    b	.L_skip_132
    .ltorg
.L_case_14:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004D94
    add	r1, r1, r2
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_142
    b	.L_skip_134
.L_skip_142:
    ldr	r4, =0x0000036E
    b	.L_skip_132
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_15:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004DA0
    add	r1, r1, r0
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_143
    b	.L_skip_134
.L_skip_143:
    movs	r4, #221
    lsl	r4, r4, #2
    b	.L_skip_132
    .ltorg
.L_case_16:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004DAC
    add	r1, r1, r2
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_144
    b	.L_skip_134
.L_skip_144:
    ldr	r4, =0x0000037A
    b	.L_skip_132
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_17:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004DB8
    add	r1, r1, r0
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    beq	.L_skip_145
    b	.L_skip_134
.L_skip_145:
    movs	r4, #224
    lsl	r4, r4, #2
    b	.L_skip_132
    .ltorg
.L_case_18:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004DC4
    add	r1, r1, r2
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_134
    ldr	r4, =0x00000386
    b	.L_skip_132
    .ltorg
.L_case_19:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004DD0
    add	r1, r1, r0
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_134
    movs	r4, #227
    lsl	r4, r4, #2
    b	.L_skip_132
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_20:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004DDC
    add	r1, r1, r2
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_134
    ldr	r4, =0x00000392
    b	.L_skip_132
    .ltorg
.L_case_21:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004DE8
    add	r1, r1, r0
    movs	r0, #5
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #5
    bne	.L_skip_134
    movs	r4, #230
    lsl	r4, r4, #2
    b	.L_skip_132
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_23:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004CE8
    add	r1, r1, r2
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_134
    ldr	r4, =0x0000039E
    b	.L_skip_132
    .ltorg
.L_case_24:
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00004CE8
    add	r1, r1, r0
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_134
    movs	r4, #233
    lsl	r4, r4, #2
    b	.L_skip_132
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_25:
    ldr	r4, =0x000003AA
    b	.L_skip_132
    .ltorg
.L_case_26:
    movs	r4, #236
    lsl	r4, r4, #2
    b	.L_skip_132
.L_case_27:
    ldr	r4, =0x000003B6
    b	.L_skip_132
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_22:
    movs	r4, #0
.L_skip_134:
    cmp	r4, #0
    bne	.L_skip_132
    b	.L_loop_7
.L_skip_132:
    add	r2, sp, #36
    movs	r0, #31
    and	r3, r0
    lsl	r3, r3, #2
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    orr	r0, r3
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r2, #2]
    ldrb	r0, [r2, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #4]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #4]
    ldrb	r3, [r2, #6]
    orr	r1, r3
    strb	r1, [r2, #6]
    lsl	r1, r4, #1
    movs	r0, #1
    ldrh	r4, [r2, #6]
    and	r0, r4
    orr	r0, r1
    strh	r0, [r2, #6]
    add	r0, sp, #4
    add	r1, r7, #0
    bl	F_080CF698
    add	r2, r0, #0
    cmp	r2, r7
    bne	.L_skip_146
    b	.L_loop_7
.L_skip_146:
    movs	r0, #1
    str	r0, [sp, #56]
.L_skip_127:
    ldr	r0, [sp, #56]
    add	sp, #88
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    cmp	r2, #0
    beq	.L_skip_147
    ldr	r0, =0x0203B540
    movs	r1, #228
    bl	FastClearMemory
.L_skip_147:
    ldr	r0, =0x0203B540
    lsl	r1, r4, #1
    add	r0, #6
    add	r1, r1, r0
    strh	r5, [r1, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
