.file "_F_080CBDA0.S"
.thumb
F_080CBDA0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #12
    add	r5, r0, #0
    movs	r6, #0
    ldr	r2, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r4, r1, #30
    lsl	r0, r0, #26
    lsr	r7, r0, #28
    ldr	r3, =WeekDay - BaseMemoryAddr
    add	r2, r2, r3
    ldr	r0, [r2, #0]
    add	r2, sp, #4
    add	r3, sp, #8
    mov	r1, sp
    bl	F_080DC970
    sub	r0, r5, #2
    cmp	r0, #22
    bls	.L_skip
    b	.L_case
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
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_4
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_5
    .word .L_case
    .word .L_case
    .word .L_case_6
    .word .L_case_7
.L_case_2:
    movs	r0, #22
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_case
.L_skip_2:
    movs	r0, #19
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_case
.L_skip_3:
    ldr	r4, =UnkRam_03001800
    ldrh	r0, [r4, #48]
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_case
.L_skip_4:
    ldr	r6, =0x000002A6
    ldr	r3, =BaseMemoryAddr
    ldr	r7, =0x00004D1C
    add	r2, r3, r7
    movs	r0, #63
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r0, =0xFFFFFE07
    ldrh	r7, [r2, #0]
    and	r0, r7
    orr	r0, r1
    strh	r0, [r2, #0]
    strh	r6, [r4, #48]
    lsl	r1, r5, #2
    add	r1, r1, r3
    ldr	r2, =0x00004E9E
    add	r0, r1, r2
    strh	r6, [r0, #0]
    ldr	r3, =0x00004E9C
    add	r1, r1, r3
    movs	r0, #3
    ldrb	r7, [r1, #0]
    and	r0, r7
    movs	r2, #16
    b	.L_skip_5
    .ltorg
.L_case_3:
    movs	r0, #13
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_6
    b	.L_case
.L_skip_6:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r4, r0
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #32
    beq	.L_skip_7
    b	.L_case
.L_skip_7:
    movs	r0, #57
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_8
    b	.L_case
.L_skip_8:
    movs	r0, #58
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_9
    b	.L_case
.L_skip_9:
    movs	r0, #59
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_10
    b	.L_case
.L_skip_10:
    ldr	r0, =UnkRam_03001800
    add	r3, r0, #0
    add	r3, #90
    ldrh	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_skip_11
    b	.L_case
.L_skip_11:
    ldr	r6, =0x00000271
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r0, #10
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_13
    b	.L_case
.L_skip_13:
    movs	r0, #66
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_14
    b	.L_case
.L_skip_14:
    cmp	r7, #6
    bls	.L_skip_15
    b	.L_case
.L_skip_15:
    ldr	r0, =BaseMemoryAddr
    mov	r8, r0
    ldr	r0, =UnkRam_0200384D - BaseMemoryAddr
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #30
    cmp	r0, #1
    bls	.L_skip_16
    b	.L_case
.L_skip_16:
    movs	r0, #22
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_17
    b	.L_case
.L_skip_17:
    ldr	r4, =UnkRam_03001800
    movs	r1, #78
    add	r1, r1, r4
    mov	ip, r1
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_case
.L_skip_18:
    ldrh	r0, [r4, #54]
    cmp	r0, #0
    beq	.L_skip_19
    b	.L_case
.L_skip_19:
    ldr	r6, =0x00000293
    ldr	r3, =0x00004DD0
    add	r3, r8
    movs	r0, #63
    add	r2, r5, #0
    and	r2, r0
    lsl	r2, r2, #3
    ldr	r1, =0xFFFFFE07
    add	r0, r1, #0
    ldrh	r7, [r3, #0]
    and	r0, r7
    orr	r0, r2
    strh	r0, [r3, #0]
    ldr	r0, =0x00004D40
    add	r0, r8
    ldrh	r3, [r0, #0]
    and	r1, r3
    orr	r1, r2
    strh	r1, [r0, #0]
    mov	r7, ip
    strh	r6, [r7, #0]
    strh	r6, [r4, #54]
    lsl	r1, r5, #2
    add	r1, r8
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    cmp	r4, #0
    beq	.L_skip_21
    b	.L_case
.L_skip_21:
    ldr	r3, =BaseMemoryAddr
    ldr	r0, =0x0000613C
    add	r1, r3, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_22
    b	.L_case
.L_skip_22:
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #3
    cmp	r0, #8
    bhi	.L_skip_23
    b	.L_case
.L_skip_23:
    ldr	r4, =UnkRam_03001800
    ldrh	r0, [r4, #46]
    cmp	r0, #0
    beq	.L_skip_24
    b	.L_case
.L_skip_24:
    ldr	r6, =0x00000216
    ldr	r7, =UnkRam_02004D10 - BaseMemoryAddr
    add	r2, r3, r7
    movs	r0, #63
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r0, =0xFFFFFE07
    ldrh	r7, [r2, #0]
    and	r0, r7
    orr	r0, r1
    strh	r0, [r2, #0]
    strh	r6, [r4, #46]
    lsl	r1, r5, #2
    add	r1, r1, r3
    b	.L_skip_20
    .ltorg
.L_case_6:
    cmp	r6, #0
    bne	.L_case
    movs	r0, #13
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_case
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r4, r0
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #32
    bne	.L_case
    movs	r0, #57
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_case
    movs	r0, #58
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_case
    ldr	r0, =UnkRam_03001800
    add	r3, r0, #0
    add	r3, #90
    ldrh	r0, [r3, #0]
    cmp	r0, #0
    bne	.L_case
    movs	r6, #155
    lsl	r6, r6, #2
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    cmp	r6, #0
    bne	.L_case
    movs	r0, #13
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_case
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =UnkRam_0200384D - BaseMemoryAddr
    add	r1, r4, r0
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #32
    bne	.L_case
    movs	r0, #57
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_case
    ldr	r0, =UnkRam_03001800
    add	r3, r0, #0
    add	r3, #90
    ldrh	r0, [r3, #0]
    cmp	r0, #0
    bne	.L_case
    ldr	r6, =0x00000267
.L_skip_12:
    ldr	r1, =0x00004E18
    add	r2, r4, r1
    movs	r0, #63
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r0, =0xFFFFFE07
    ldrh	r7, [r2, #0]
    and	r0, r7
    orr	r0, r1
    strh	r0, [r2, #0]
    strh	r6, [r3, #0]
    lsl	r1, r5, #2
    add	r1, r1, r4
.L_skip_20:
    ldr	r2, =0x00004E9E
    add	r0, r1, r2
    strh	r6, [r0, #0]
    ldr	r3, =0x00004E9C
    add	r1, r1, r3
    movs	r0, #3
    ldrb	r7, [r1, #0]
    and	r0, r7
    movs	r2, #144
.L_skip_5:
    orr	r0, r2
    strb	r0, [r1, #0]
.L_case:
    add	r0, r6, #0
    add	sp, #12
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
