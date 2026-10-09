.file "_F_080CC45C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    movs	r7, #0
    movs	r0, #0
    mov	sl, r0
    bl	F_080CAE2C
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =0x03001800
    ldr	r0, =F_0809FCA0+1
    str	r0, [r1, #0]
    bl	F_080CCC62
    .ltorg
.L_skip:
    bl	F_080E6564
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_skip_2
    b	.L_case_5
.L_skip_2:
    ldr	r1, =BaseMemoryAddr
    lsl	r2, r4, #3
    add	r0, r2, r1
    ldr	r3, =0x00004F08
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    sub	r0, #1
    add	r5, r1, #0
    add	r6, r2, #0
    cmp	r0, #6
    bls	.L_skip_3
    b	.L_case_5
.L_skip_3:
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
    .word .L_case
    .word .L_case_6
.L_case:
    ldr	r2, =0x03000040
    add	r1, r6, r5
    ldr	r3, =0x00004F0A
    add	r0, r1, r3
    ldrh	r3, [r0, #0]
    lsr	r0, r3, #1
    ldr	r3, =0x00000212
    add	r2, r2, r3
    strh	r0, [r2, #0]
    ldr	r0, =0x00004F06
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #20
    lsr	r0, r1, #27
    cmp	r0, #0
    bne	.L_skip_4
    bl	F_0809E29C
    ldr	r1, =0x0000384C
    add	r2, r5, r1
    ldr	r3, =0x00000FFF
    add	r1, r3, #0
    and	r0, r1
    ldr	r1, =0xFFFFF000
    ldrh	r5, [r2, #0]
    and	r1, r5
    orr	r1, r0
    strh	r1, [r2, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =0x0000384C
    add	r2, r5, r0
    lsr	r1, r1, #27
    ldr	r0, =0xFFFFF000
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_5:
    ldr	r1, =0x03001800
    ldr	r0, =F_0809FCA0+1
    str	r0, [r1, #0]
    movs	r7, #1
    add	r0, r4, #0
    bl	F_080CE474
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    ldr	r1, =BaseMemoryAddr
    add	r1, r6, r1
    ldr	r4, =0x00004F07
    add	r2, r1, r4
    movs	r0, #128
    ldrb	r5, [r2, #0]
    orr	r0, r5
    strb	r0, [r2, #0]
    ldr	r0, =0x00004F0A
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #1
    bl	F_080CF400
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    add	r0, r4, #0
    bl	F_080CE5A8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    ldr	r5, =BaseMemoryAddr
    add	r4, r6, r5
    ldr	r1, =0x00004F06
    add	r0, r4, r1
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #20
    lsr	r3, r1, #27
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r6, r0, #27
    add	r1, r3, #0
    cmp	r1, #0
    bne	.L_skip_8
    bl	F_0809E29C
    add	r3, r0, #0
.L_skip_8:
    lsl	r1, r3, #2
    add	r1, r1, r5
    ldr	r2, =0x00004F0A
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #1
    ldr	r4, =0x00004E9E
    add	r0, r1, r4
    strh	r2, [r0, #0]
    ldr	r0, =0x00004E9C
    add	r1, r1, r0
    lsl	r2, r6, #2
    movs	r0, #3
    ldrb	r4, [r1, #0]
    and	r0, r4
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =0x0000384C
    add	r1, r5, r0
    ldr	r0, =0xFFFFF000
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    add	r0, r3, #0
    bl	F_080CC324
    ldr	r1, =0x03000040
    ldr	r3, =0x00000222
    add	r1, r1, r3
    movs	r0, #32
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    add	r0, r4, #0
    bl	F_080CE5AC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_7
.L_skip_9:
    ldr	r5, =BaseMemoryAddr
    add	r6, r6, r5
    mov	r8, r6
    ldr	r0, =0x00004F06
    add	r0, r8
    ldrh	r1, [r0, #0]
    lsl	r6, r1, #20
    lsr	r6, r6, #27
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #25
    lsr	r4, r4, #27
    add	r0, r4, #0
    add	r1, r6, #0
    bl	F_080CD9F0
    mov	r9, r0
    lsl	r1, r6, #2
    add	r1, r1, r5
    ldr	r2, =0x00004E9C
    add	r1, r1, r2
    lsl	r4, r4, #2
    movs	r0, #3
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r4
    strb	r0, [r1, #0]
    ldr	r4, =0x0000384C
    add	r5, r5, r4
    ldr	r0, =0xFFFFF000
    ldrh	r1, [r5, #0]
    and	r0, r1
    strh	r0, [r5, #0]
    add	r0, r6, #0
    bl	F_080CC324
    ldr	r1, =0x03000040
    ldr	r2, =0x00000222
    add	r1, r1, r2
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    ldr	r4, =0x00004F0A
    add	r8, r4
    mov	r5, r9
    lsl	r5, r5, #1
    movs	r0, #1
    mov	r1, r8
    ldrh	r1, [r1, #0]
    and	r0, r1
    orr	r0, r5
    mov	r2, r8
    strh	r0, [r2, #0]
    bl	F_080E6EF8
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r1, =0x03000040
    add	r2, r6, r5
    ldr	r3, =0x00004F0A
    add	r0, r2, r3
    ldrh	r3, [r0, #0]
    lsr	r0, r3, #1
    ldr	r3, =0x00000212
    add	r1, r1, r3
    strh	r0, [r1, #0]
    ldr	r1, =0x00004F06
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #20
    ldr	r0, =0x0000384C
    add	r3, r5, r0
    lsr	r1, r1, #27
    ldr	r0, =0xFFFFF000
    ldrh	r5, [r3, #0]
    and	r0, r5
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r1, =0x03001800
    ldr	r0, =F_0809FCA0+1
    str	r0, [r1, #0]
    ldr	r0, =0x00004F07
    add	r2, r2, r0
    movs	r0, #128
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r0, r4, #0
    bl	F_080CE5B0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r3, =0x0000384C
    add	r2, r5, r3
    ldr	r0, =0xFFFFF000
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #6
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =0x03001800
    ldr	r0, =F_0809FE48+1
    str	r0, [r1, #0]
    add	r1, r6, r5
    ldr	r2, =0x00004F07
    add	r1, r1, r2
    movs	r0, #128
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    add	r0, r4, #0
    bl	F_080CE5F8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    cmp	r0, #0
    bne	.L_case_5
    ldr	r4, =0x00003844
    add	r4, r4, r5
    mov	r9, r4
    ldr	r0, [r4, #0]
    movs	r1, #7
    bl	FastModulo
    cmp	r0, #2
    bne	.L_skip_7
    ldr	r0, =0x0000384D
    add	r1, r5, r0
    movs	r0, #48
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    movs	r4, #7
    add	r1, sp, #4
    mov	r8, r1
    add	r7, sp, #8
    add	r6, sp, #12
    mov	r5, r9
.L_loop:
    ldr	r0, [r5, #0]
    add	r0, r0, r4
    mov	r1, sp
    mov	r2, r8
    add	r3, r7, #0
    bl	F_080DC970
    ldr	r1, [sp, #4]
    cmp	r1, #12
    bne	.L_skip_10
    ldr	r0, [sp, #8]
    cmp	r0, #25
    beq	.L_skip_11
.L_skip_10:
    cmp	r1, #1
    bne	.L_skip_12
    ldr	r0, [sp, #8]
    cmp	r0, #1
    beq	.L_skip_11
.L_skip_12:
    cmp	r1, #2
    bne	.L_skip_13
    ldr	r0, [sp, #8]
    cmp	r0, #14
    beq	.L_skip_11
.L_skip_13:
    cmp	r1, #3
    bne	.L_skip_14
    ldr	r0, [sp, #8]
    cmp	r0, #14
    beq	.L_skip_11
.L_skip_14:
    ldr	r0, [r5, #0]
    add	r0, r0, r4
    movs	r1, #0
    bl	F_080E6670
    cmp	r0, #0
    beq	.L_skip_15
.L_skip_11:
    add	r4, #7
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    add	r1, r4, #0
    add	r1, #64
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r2, =0xFFFF0000
    ldr	r0, [sp, #12]
    and	r0, r2
    orr	r0, r1
    ldr	r1, =0xFFFCFFFF
    and	r0, r1
    ldr	r1, =0xFF83FFFF
    and	r0, r1
    ldr	r1, =0xF07FFFFF
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #18
    orr	r0, r1
    movs	r1, #224
    lsl	r1, r1, #23
    orr	r0, r1
    str	r0, [sp, #12]
    movs	r1, #16
    neg	r1, r1
    ldr	r0, [r6, #4]
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    ldr	r1, =0xFFFF000F
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    orr	r0, r1
    ldr	r1, =0x0001FFFF
    and	r0, r1
    str	r0, [r6, #4]
    add	r0, r6, #0
    bl	F_080E63BC
.L_skip_7:
    movs	r7, #1
.L_case_5:
    mov	r2, sl
    cmp	r2, #1
    bne	.L_skip_16
    bl	F_080E67A4
    ldr	r2, =0x03000040
    ldr	r3, =0x0000021E
    add	r1, r2, r3
    ldrh	r4, [r1, #0]
    add	r0, r4, r0
    strh	r0, [r1, #0]
    ldr	r1, =BaseMemoryAddr
    ldr	r5, =0x0000384C
    add	r1, r1, r5
    ldr	r0, =0xFFFFF000
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    movs	r4, #249
    lsl	r4, r4, #1
    add	r3, r2, r4
    ldr	r1, =0xFFFFC03F
    add	r0, r1, #0
    ldrh	r5, [r3, #0]
    and	r0, r5
    strh	r0, [r3, #0]
    ldr	r0, =0x000001F3
    add	r3, r2, r0
    movs	r0, #63
    ldrb	r4, [r3, #0]
    and	r0, r4
    strb	r0, [r3, #0]
    movs	r5, #250
    lsl	r5, r5, #1
    add	r2, r2, r5
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldrh	r4, [r2, #0]
    and	r1, r4
    strh	r1, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_17
    .ltorg
.L_skip_16:
    .hword 0x2F00
    beq	.L_skip_18
    b	F_080CCC62
.L_skip_18:
    ldr	r0, =BaseMemoryAddr
    ldr	r5, =0x0000384C
    add	r4, r0, r5
    ldr	r5, =0x00000FFF
    add	r0, r5, #0
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    b	F_080CCC62
.L_skip_19:
    ldr	r1, =0x03000040
    ldr	r2, =0x00000222
    add	r1, r1, r2
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_20
    b	.L_skip_21
.L_skip_20:
    bl	F_080CC2AC
    bl	F_080CC2D8
    bl	F_080CC2F8
    movs	r0, #2
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_22
    bl	F_0809E29C
    and	r0, r5
    ldr	r1, =0xFFFFF000
    ldrh	r3, [r4, #0]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r4, #0]
    b	.L_skip_23
    .ltorg
.L_skip_22:
    movs	r7, #0
    movs	r6, #0
    ldr	r0, =0x03001800
    movs	r1, #0
    add	r0, #40
.L_loop_2:
    strh	r1, [r0, #0]
    add	r0, #2
    add	r6, #1
    cmp	r6, #35
    bls	.L_loop_2
    movs	r6, #1
    ldr	r0, =BaseMemoryAddr
    ldr	r5, =0x00004EA2
    add	r4, r0, r5
.L_loop_3:
    add	r0, r6, #0
    bl	F_080CBDA0
    strh	r0, [r4, #0]
    add	r4, #4
    add	r6, #1
    cmp	r6, #25
    bls	.L_loop_3
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	FastModulo
    cmp	r0, #6
    bne	.L_skip_24
    ldr	r2, =0x0000384D
    add	r0, r4, r2
    movs	r1, #48
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_25
    cmp	r1, #16
    bne	.L_skip_24
.L_skip_25:
    ldr	r0, =0x03001800
    add	r0, #106
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r3, =0x00004EB6
    add	r0, r4, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_24
    ldr	r5, =0x00004E78
    add	r2, r4, r5
    ldr	r0, =0xFFFFFE07
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #48
    orr	r0, r1
    strh	r0, [r2, #0]
    sub	r3, #2
    add	r2, r4, r3
    movs	r0, #3
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #132
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #33
    movs	r1, #6
    bl	F_080CB938
.L_skip_24:
    ldr	r0, =BaseMemoryAddr
    ldr	r5, =0x00004CE8
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip_26
    cmp	r0, #1
    bgt	.L_skip_27
    cmp	r0, #0
    beq	.L_skip_28
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    cmp	r0, #2
    beq	.L_skip_30
    b	.L_skip_29
.L_skip_28:
    movs	r0, #65
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    movs	r7, #3
    cmp	r0, #0
    bne	.L_skip_29
    movs	r7, #0
    b	.L_skip_29
.L_skip_26:
    movs	r7, #1
    b	.L_skip_29
.L_skip_30:
    movs	r7, #2
.L_skip_29:
    ldr	r5, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	FastModulo
    movs	r1, #6
    eor	r0, r1
    neg	r4, r0
    orr	r4, r0
    lsr	r4, r4, #31
    bl	F_080E5740
    add	r1, r0, #0
    ldr	r0, =0x0000FFFF
    and	r0, r1
    movs	r1, #4
    bl	BiosMod
    add	r6, r0, #0
    ldr	r2, =0x097D7504
    ldr	r3, =0x0000384D
    add	r5, r5, r3
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #26
    lsr	r1, r1, #30
    lsl	r1, r1, #2
    add	r1, r6, r1
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #2
    add	r1, r1, r0
    lsl	r0, r7, #1
    add	r0, r0, r7
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    mov	sl, r1
    movs	r6, #1
    ldr	r4, =0x03001828
    mov	r9, r4
    movs	r7, #12
    ldr	r5, =0x093F6020
    mov	r8, r5
.L_loop_4:
    lsl	r0, r6, #1
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_31
    mov	r1, sl
    lsl	r0, r1, #3
    add	r0, sl
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r0, r8
    ldrb	r4, [r0, #0]
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r4, #2
    add	r2, r0, r1
    ldr	r3, =0x00004E9E
    add	r0, r2, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_31
    add	r0, r7, r1
    ldr	r5, =0x00004CEC
    add	r3, r0, r5
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #31
    cmp	r0, #0
    beq	.L_skip_32
    movs	r0, #63
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #3
    ldr	r5, =0xFFFFFE07
    add	r0, r5, #0
    ldrh	r5, [r3, #0]
    and	r0, r5
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =0x00004E9C
    add	r2, r2, r0
    lsl	r1, r6, #2
    movs	r0, #3
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080CB938
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    ldr	r4, =0x00004E9C
    add	r1, r2, r4
    movs	r0, #3
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
.L_skip_31:
    add	r7, #12
    add	r6, #1
    cmp	r6, #35
    bls	.L_loop_4
    movs	r6, #1
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004EA2
    add	r4, r0, r1
.L_loop_5:
    ldrh	r0, [r4, #0]
    cmp	r0, #0
    bne	.L_skip_33
    add	r0, r6, #0
    bl	F_080CC144
    strh	r0, [r4, #0]
.L_skip_33:
    add	r4, #4
    add	r6, #1
    cmp	r6, #25
    bls	.L_loop_5
.L_skip_23:
    ldr	r1, =0x03000040
    ldr	r2, =0x00000222
    add	r1, r1, r2
    movs	r0, #32
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    bl	F_080E6EF8
.L_skip_21:
    ldr	r4, =BaseMemoryAddr
    ldr	r5, =0x0000384D
    add	r0, r4, r5
    movs	r1, #48
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #32
    bne	.L_skip_34
    ldr	r0, =0x00004EBC
    add	r1, r4, r0
    movs	r5, #2
    ldrb	r0, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    ldr	r2, =0x00004EB4
    add	r1, r4, r2
    ldrb	r0, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    movs	r0, #14
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	F_080CCC62
    ldr	r3, =0x00004EB8
    add	r1, r4, r3
    ldrb	r0, [r1, #0]
    orr	r0, r5
    b	.L_skip_35
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    cmp	r1, #16
    bne	.L_skip_36
    ldr	r5, =0x00004EBC
    add	r2, r4, r5
    movs	r1, #3
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    sub	r5, #8
    add	r0, r4, r5
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r0, #14
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	F_080CCC62
    ldr	r3, =0x00004EB8
    add	r1, r4, r3
    movs	r0, #2
    ldrb	r4, [r1, #0]
    orr	r0, r4
    b	.L_skip_35
    .ltorg
.L_skip_36:
    ldr	r5, =0x00004EBC
    add	r1, r4, r5
    movs	r5, #3
    neg	r5, r5
    add	r0, r5, #0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x00004EB4
    add	r1, r4, r3
    add	r0, r5, #0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #14
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	F_080CCC62
    ldr	r3, =0x00004EB8
    add	r1, r4, r3
    add	r0, r5, #0
    ldrb	r4, [r1, #0]
    and	r0, r4
.L_skip_35:
    strb	r0, [r1, #0]
F_080CCC62:
    movs	r0, #1
.L_skip_17:
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
F_080CCC80:
    push	{r4, r5, lr}
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	FastModulo
    cmp	r0, #6
    beq	.L_skip_37
    cmp	r0, #0
    bne	.L_skip_38
.L_skip_37:
    movs	r5, #0
    b	.L_skip_39
    .ltorg
.L_skip_38:
    movs	r5, #1
.L_skip_39:
    ldr	r0, =0x03001800
    ldr	r1, [r0, #0]
    ldr	r0, =F_0809FE48+1
    cmp	r1, r0
    beq	.L_skip_40
    ldr	r0, =0x0000384C
    add	r1, r4, r0
    ldr	r0, =0x00000FFF
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_40
    movs	r0, #2
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_41
.L_skip_40:
    add	r0, r5, #0
    bl	F_080E6DAC
.L_skip_41:
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
