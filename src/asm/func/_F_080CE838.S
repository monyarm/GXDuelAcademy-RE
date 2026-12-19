.file "_F_080CE838.S"
.thumb
F_080CE838:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    movs	r0, #0
    str	r0, [sp, #12]
    ldr	r0, =BaseMemoryAddr
    ldr	r2, =0x00006170
    add	r1, r0, r2
    ldrh	r1, [r1, #0]
    lsr	r7, r1, #3
    ldr	r3, =0x00006174
    add	r1, r0, r3
    ldrh	r1, [r1, #0]
    lsr	r5, r1, #3
    ldr	r4, =WeekDay - BaseMemoryAddr
    add	r4, r4, r0
    mov	r8, r4
    mov	r4, sp
    b	.L_skip
    .ltorg
.L_loop:
    add	r1, r0, #0
    add	r1, #64
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r2, =0xFFFF0000
    ldr	r0, [sp, #0]
    and	r0, r2
    orr	r0, r1
    ldr	r1, =0xFFFCFFFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #9
    orr	r0, r1
    ldr	r1, =0xF07FFFFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #18
    orr	r0, r1
    movs	r1, #224
    lsl	r1, r1, #23
    orr	r0, r1
    str	r0, [sp, #0]
    movs	r1, #16
    neg	r1, r1
    ldr	r0, [r4, #4]
    and	r0, r1
    movs	r1, #7
    orr	r0, r1
    ldr	r1, =0xFFFF000F
    and	r0, r1
    sub	r1, #16
    and	r0, r1
    str	r0, [r4, #4]
    ldr	r1, =0xFF83FFFF
    ldr	r0, [sp, #0]
    and	r0, r1
    movs	r1, #144
    lsl	r1, r1, #14
    orr	r0, r1
    str	r0, [sp, #0]
    ldr	r1, =0x0001FFFF
    ldr	r0, [r4, #4]
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #13
    orr	r0, r1
    str	r0, [r4, #4]
    mov	r0, sp
    bl	F_080E63BC
    add	r5, #1
    cmp	r5, #12
    bls	.L_skip
    add	r7, #1
    movs	r5, #1
.L_skip:
    add	r0, r7, #0
    add	r1, r5, #0
    movs	r2, #1
    movs	r3, #1
    bl	F_080CE754
    add	r6, r0, #0
    mov	r1, r8
    ldr	r0, [r1, #0]
    sub	r0, r6, r0
    movs	r6, #183
    lsl	r6, r6, #1
    cmp	r0, r6
    bls	.L_loop
    ldr	r4, =BaseMemoryAddr
    ldr	r3, =0x00006170
    add	r2, r4, r3
    lsl	r3, r7, #3
    movs	r1, #7
    add	r0, r1, #0
    ldrh	r7, [r2, #0]
    and	r0, r7
    orr	r0, r3
    strh	r0, [r2, #0]
    ldr	r0, =0x00006174
    add	r2, r4, r0
    lsl	r0, r5, #3
    ldrh	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #0]
    bl	F_080E6EF8
    mov	r1, sp
    ldrb	r0, [r1, #2]
    movs	r2, #3
    orr	r0, r2
    strb	r0, [r1, #2]
    ldrh	r2, [r1, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r2
    movs	r7, #192
    lsl	r7, r7, #2
    add	r2, r7, #0
    orr	r0, r2
    strh	r0, [r1, #2]
    ldrb	r2, [r1, #3]
    movs	r0, #113
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #4]
    and	r0, r2
    movs	r2, #8
    orr	r0, r2
    strb	r0, [r1, #4]
    ldrb	r2, [r1, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #2]
    movs	r0, #1
    ldrh	r3, [r1, #6]
    and	r0, r3
    strh	r0, [r1, #6]
    movs	r0, #15
    ldrh	r7, [r1, #4]
    and	r0, r7
    strh	r0, [r1, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #6]
    and	r0, r2
    strb	r0, [r1, #6]
    movs	r0, #71
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r3, =WeekDay - BaseMemoryAddr
    add	r0, r4, r3
    ldr	r2, [r0, #0]
    movs	r0, #23
    sub	r0, r0, r2
    cmp	r0, r6
    bhi	.L_skip_2
    movs	r0, #87
    sub	r0, r0, r2
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #71
    bl	F_080E6A4C
.L_skip_2:
    movs	r0, #72
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =BaseMemoryAddr
    ldr	r4, =WeekDay - BaseMemoryAddr
    add	r0, r0, r4
    ldr	r2, [r0, #0]
    movs	r0, #51
    sub	r0, r0, r2
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_3
    movs	r0, #115
    sub	r0, r0, r2
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #72
    bl	F_080E6A4C
.L_skip_3:
    movs	r0, #73
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r0, =BaseMemoryAddr
    ldr	r6, =WeekDay - BaseMemoryAddr
    add	r0, r0, r6
    ldr	r2, [r0, #0]
    movs	r0, #114
    sub	r0, r0, r2
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_4
    movs	r0, #178
    sub	r0, r0, r2
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #73
    bl	F_080E6A4C
.L_skip_4:
    movs	r0, #74
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r0, =BaseMemoryAddr
    ldr	r7, =WeekDay - BaseMemoryAddr
    add	r0, r0, r7
    ldr	r2, [r0, #0]
    movs	r0, #142
    sub	r0, r0, r2
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_5
    movs	r0, #206
    sub	r0, r0, r2
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #74
    bl	F_080E6A4C
.L_skip_5:
    movs	r0, #75
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #170
    sub	r0, r0, r2
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_6
    movs	r0, #234
    sub	r0, r0, r2
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #75
    bl	F_080E6A4C
.L_skip_6:
    movs	r0, #76
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_7
    ldr	r0, =BaseMemoryAddr
    ldr	r2, =WeekDay - BaseMemoryAddr
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    movs	r0, #205
    sub	r0, r0, r2
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_7
    ldr	r3, =0x0000010D
    add	r0, r3, #0
    sub	r0, r0, r2
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #76
    bl	F_080E6A4C
.L_skip_7:
    movs	r0, #77
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r0, =BaseMemoryAddr
    ldr	r4, =WeekDay - BaseMemoryAddr
    add	r0, r0, r4
    ldr	r2, [r0, #0]
    movs	r0, #233
    sub	r0, r0, r2
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_8
    ldr	r6, =0x00000129
    add	r0, r6, #0
    sub	r0, r0, r2
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #77
    bl	F_080E6A4C
.L_skip_8:
    movs	r0, #78
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r0, =BaseMemoryAddr
    ldr	r7, =WeekDay - BaseMemoryAddr
    add	r0, r0, r7
    ldr	r2, [r0, #0]
    ldr	r0, =0x00000105
    sub	r0, r0, r2
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_9
    sub	r1, #41
    add	r0, r1, #0
    sub	r0, r0, r2
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #78
    bl	F_080E6A4C
.L_skip_9:
    mov	r1, sp
    ldrb	r0, [r1, #2]
    movs	r2, #3
    orr	r0, r2
    strb	r0, [r1, #2]
    ldrh	r2, [r1, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r2
    movs	r3, #128
    lsl	r3, r3, #2
    add	r2, r3, #0
    orr	r0, r2
    strh	r0, [r1, #2]
    ldrb	r2, [r1, #3]
    movs	r0, #113
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r1, #4]
    and	r0, r4
    movs	r2, #9
    orr	r0, r2
    strb	r0, [r1, #4]
    ldrb	r2, [r1, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r2
    movs	r2, #12
    orr	r0, r2
    strb	r0, [r1, #2]
    movs	r0, #1
    ldrh	r6, [r1, #6]
    and	r0, r6
    strh	r0, [r1, #6]
    movs	r0, #15
    ldrh	r7, [r1, #4]
    and	r0, r7
    strh	r0, [r1, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #6]
    and	r0, r2
    strb	r0, [r1, #6]
    ldr	r1, =BaseMemoryAddr
    movs	r3, #195
    lsl	r3, r3, #7
    add	r0, r1, r3
    ldrh	r0, [r0, #0]
    lsr	r7, r0, #3
    ldr	r4, =WeekDay - BaseMemoryAddr
    add	r4, r4, r1
    mov	r8, r4
    mov	r4, sp
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_2:
    add	r0, #64
    strh	r0, [r4, #0]
    mov	r0, sp
    bl	F_080E63BC
    add	r7, #1
.L_skip_10:
    add	r0, r7, #0
    movs	r1, #10
    movs	r2, #1
    movs	r3, #1
    bl	F_080CE754
    add	r6, r0, #0
    mov	r1, r8
    ldr	r0, [r1, #0]
    sub	r0, r6, r0
    movs	r5, #183
    lsl	r5, r5, #1
    cmp	r0, r5
    bls	.L_loop_2
    ldr	r4, =BaseMemoryAddr
    movs	r3, #195
    lsl	r3, r3, #7
    add	r2, r4, r3
    lsl	r1, r7, #3
    movs	r0, #7
    ldrh	r6, [r2, #0]
    and	r0, r6
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	F_080E6EF8
    movs	r0, #50
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_11
    ldr	r7, =WeekDay - BaseMemoryAddr
    add	r4, r4, r7
    ldr	r0, [r4, #0]
    add	r1, sp, #8
    bl	F_080DC970
    ldr	r0, [sp, #8]
    lsl	r0, r0, #26
    lsr	r0, r0, #26
    add	r0, #1
    movs	r1, #11
    movs	r2, #3
    movs	r3, #5
    bl	F_080CE754
    ldr	r1, [r4, #0]
    sub	r0, r0, r1
    cmp	r0, r5
    bhi	.L_skip_11
    add	r1, r0, #0
    add	r1, #64
    mov	r0, sp
    strh	r1, [r0, #0]
    mov	r1, sp
    ldrb	r2, [r1, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #2]
    ldrh	r2, [r1, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r2
    movs	r3, #128
    lsl	r3, r3, #1
    add	r2, r3, #0
    orr	r0, r2
    strh	r0, [r1, #2]
    ldrb	r0, [r1, #3]
    movs	r2, #112
    orr	r0, r2
    strb	r0, [r1, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r1, #4]
    and	r0, r4
    movs	r2, #1
    orr	r0, r2
    strb	r0, [r1, #4]
    ldrb	r0, [r1, #2]
    movs	r2, #124
    orr	r0, r2
    strb	r0, [r1, #2]
    movs	r0, #1
    ldrh	r6, [r1, #6]
    and	r0, r6
    ldr	r7, =0x00000556
    add	r2, r7, #0
    orr	r0, r2
    strh	r0, [r1, #6]
    movs	r0, #15
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r1, #6]
    and	r0, r3
    strb	r0, [r1, #6]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #50
    bl	F_080E6A4C
    movs	r4, #1
    str	r4, [sp, #12]
.L_skip_11:
    movs	r0, #51
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_12
    movs	r0, #12
    movs	r1, #25
    bl	F_080CE708
    ldr	r1, =BaseMemoryAddr
    ldr	r6, =WeekDay - BaseMemoryAddr
    add	r1, r1, r6
    ldr	r1, [r1, #0]
    sub	r1, r0, r1
    movs	r0, #183
    lsl	r0, r0, #1
    cmp	r1, r0
    bhi	.L_skip_12
    add	r1, #64
    mov	r0, sp
    strh	r1, [r0, #0]
    mov	r1, sp
    ldrb	r2, [r1, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    movs	r3, #1
    orr	r0, r3
    strb	r0, [r1, #2]
    ldrb	r0, [r1, #3]
    movs	r2, #112
    orr	r0, r2
    strb	r0, [r1, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r7, [r1, #4]
    and	r0, r7
    orr	r0, r3
    strb	r0, [r1, #4]
    ldrh	r2, [r1, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r2
    strh	r0, [r1, #2]
    ldrb	r2, [r1, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #2]
    movs	r0, #1
    ldrh	r2, [r1, #6]
    and	r0, r2
    movs	r3, #176
    lsl	r3, r3, #3
    add	r2, r3, #0
    orr	r0, r2
    strh	r0, [r1, #6]
    movs	r0, #15
    ldrh	r4, [r1, #4]
    and	r0, r4
    strh	r0, [r1, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r6, [r1, #6]
    and	r0, r6
    strb	r0, [r1, #6]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #51
    bl	F_080E6A4C
    movs	r7, #1
    str	r7, [sp, #12]
.L_skip_12:
    movs	r0, #52
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_13
    movs	r0, #1
    movs	r1, #1
    bl	F_080CE708
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =WeekDay - BaseMemoryAddr
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    sub	r1, r0, r1
    movs	r0, #183
    lsl	r0, r0, #1
    cmp	r1, r0
    bhi	.L_skip_13
    add	r1, #64
    mov	r0, sp
    strh	r1, [r0, #0]
    mov	r1, sp
    ldrb	r2, [r1, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #2]
    ldrh	r2, [r1, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r2
    strh	r0, [r1, #2]
    ldrb	r0, [r1, #3]
    movs	r2, #112
    orr	r0, r2
    strb	r0, [r1, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #4]
    and	r0, r3
    movs	r2, #1
    orr	r0, r2
    strb	r0, [r1, #4]
    ldrb	r2, [r1, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r2
    movs	r2, #4
    orr	r0, r2
    strb	r0, [r1, #2]
    movs	r0, #1
    ldrh	r4, [r1, #6]
    and	r0, r4
    ldr	r6, =0x0000058C
    add	r2, r6, #0
    orr	r0, r2
    strh	r0, [r1, #6]
    movs	r0, #15
    ldrh	r7, [r1, #4]
    and	r0, r7
    strh	r0, [r1, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #6]
    and	r0, r2
    strb	r0, [r1, #6]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #52
    bl	F_080E6A4C
    movs	r3, #1
    str	r3, [sp, #12]
.L_skip_13:
    movs	r0, #54
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_14
    movs	r0, #2
    movs	r1, #14
    bl	F_080CE708
    add	r4, r0, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r6, =WeekDay - BaseMemoryAddr
    add	r5, r0, r6
    ldr	r0, [r5, #0]
    sub	r0, r4, r0
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_14
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080CE7DC
    ldr	r0, [r5, #0]
    sub	r0, r4, r0
    add	r0, #64
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r2, sp
    ldrb	r1, [r2, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r7, #128
    lsl	r7, r7, #1
    add	r1, r7, #0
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
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #20
    orr	r0, r1
    strb	r0, [r2, #2]
    movs	r0, #1
    ldrh	r3, [r2, #6]
    and	r0, r3
    ldr	r4, =0x000008EC
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #6]
    movs	r0, #15
    ldrh	r6, [r2, #4]
    and	r0, r6
    strh	r0, [r2, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r7, [r2, #6]
    and	r0, r7
    strb	r0, [r2, #6]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #54
    bl	F_080E6A4C
    movs	r0, #1
    str	r0, [sp, #12]
.L_skip_14:
    movs	r0, #55
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_15
    movs	r0, #3
    movs	r1, #14
    bl	F_080CE708
    add	r4, r0, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r5, r0, r1
    ldr	r0, [r5, #0]
    sub	r0, r4, r0
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_15
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080CE7DC
    ldr	r0, [r5, #0]
    sub	r0, r4, r0
    add	r0, #64
    mov	r1, sp
    strh	r0, [r1, #0]
    ldrb	r2, [r1, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #2]
    ldrh	r2, [r1, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r2
    strh	r0, [r1, #2]
    ldrb	r0, [r1, #3]
    movs	r2, #112
    orr	r0, r2
    strb	r0, [r1, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #4]
    and	r0, r2
    movs	r2, #1
    orr	r0, r2
    strb	r0, [r1, #4]
    ldrb	r2, [r1, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r2
    movs	r2, #20
    orr	r0, r2
    strb	r0, [r1, #2]
    movs	r0, #1
    ldrh	r3, [r1, #6]
    and	r0, r3
    ldr	r4, =0x00000952
    add	r2, r4, #0
    orr	r0, r2
    strh	r0, [r1, #6]
    movs	r0, #15
    ldrh	r6, [r1, #4]
    and	r0, r6
    strh	r0, [r1, #4]
    movs	r0, #2
    neg	r0, r0
    ldrb	r7, [r1, #6]
    and	r0, r7
    strb	r0, [r1, #6]
    mov	r0, sp
    bl	F_080E63BC
    movs	r0, #55
    bl	F_080E6A4C
    movs	r0, #1
    str	r0, [sp, #12]
.L_skip_15:
    movs	r0, #18
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_16
    b	.L_skip_17
.L_skip_16:
    movs	r0, #27
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_18
    b	.L_skip_17
.L_skip_18:
    movs	r5, #21
    ldr	r6, =WeekDay
.L_loop_3:
    ldr	r4, [r6, #0]
    add	r0, r4, r5
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    bne	.L_skip_19
    add	r5, #2
.L_skip_19:
    add	r0, r4, r5
    movs	r1, #0
    bl	F_080E6670
    cmp	r0, #0
    beq	.L_skip_20
    add	r5, #1
    b	.L_loop_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    add	r1, r5, #0
    add	r1, #64
    mov	r0, sp
    strh	r1, [r0, #0]
    mov	r1, sp
    ldrb	r2, [r1, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r2
    strb	r0, [r1, #2]
    ldrh	r2, [r1, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r2
    movs	r3, #128
    lsl	r3, r3, #2
    add	r2, r3, #0
    orr	r0, r2
    strh	r0, [r1, #2]
    ldrb	r0, [r1, #3]
    movs	r2, #112
    orr	r0, r2
    strb	r0, [r1, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r1, #4]
    and	r0, r4
    movs	r3, #1
    orr	r0, r3
    strb	r0, [r1, #4]
    ldrb	r0, [r1, #2]
    movs	r2, #124
    orr	r0, r2
    strb	r0, [r1, #2]
    movs	r0, #1
    ldrh	r6, [r1, #6]
    and	r0, r6
    ldr	r7, =0x00000504
    add	r2, r7, #0
    orr	r0, r2
    strh	r0, [r1, #6]
    ldrb	r0, [r1, #6]
    orr	r3, r0
    strb	r3, [r1, #6]
    movs	r0, #15
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    mov	r0, sp
    bl	F_080E63BC
    movs	r5, #15
    ldr	r6, =WeekDay
.L_loop_4:
    ldr	r4, [r6, #0]
    add	r0, r4, r5
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    bne	.L_skip_21
    add	r5, #2
.L_skip_21:
    add	r0, r4, r5
    movs	r1, #2
    bl	F_080E6670
    cmp	r0, #0
    beq	.L_skip_22
    add	r5, #1
    ldr	r0, [r6, #0]
    add	r0, r0, r5
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    bne	.L_loop_4
    add	r5, #2
    b	.L_loop_4
    .ltorg
.L_skip_22:
    add	r1, r5, #0
    add	r1, #64
    mov	r0, sp
    strh	r1, [r0, #0]
    mov	r2, sp
    ldrb	r1, [r2, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #2]
    ldrh	r1, [r2, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #160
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
    ldrb	r4, [r2, #4]
    and	r0, r4
    movs	r3, #1
    orr	r0, r3
    strb	r0, [r2, #4]
    ldrb	r1, [r2, #2]
    movs	r0, #125
    neg	r0, r0
    and	r0, r1
    movs	r1, #100
    orr	r0, r1
    strb	r0, [r2, #2]
    movs	r0, #1
    ldrh	r6, [r2, #6]
    and	r0, r6
    ldr	r7, =0x00000572
    add	r1, r7, #0
    orr	r0, r1
    strh	r0, [r2, #6]
    ldrb	r0, [r2, #6]
    orr	r3, r0
    strb	r3, [r2, #6]
    movs	r0, #15
    ldrh	r1, [r2, #4]
    and	r0, r1
    strh	r0, [r2, #4]
    mov	r0, sp
    bl	F_080E63BC
    movs	r5, #3
    mov	r4, sp
    movs	r2, #1
    mov	r8, r2
    ldr	r3, =WeekDay
    mov	r9, r3
.L_loop_6:
    movs	r6, #0
    mov	r7, r9
    ldr	r0, [r7, #0]
    add	r0, r0, r5
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    bne	.L_skip_23
    add	r5, #2
.L_skip_23:
    ldr	r7, =WeekDay
.L_loop_5:
    ldr	r0, [r7, #0]
    add	r0, r0, r5
    add	r1, r6, #0
    bl	F_080E6670
    cmp	r0, #0
    beq	.L_skip_24
    add	r6, #1
    cmp	r6, #2
    bls	.L_loop_5
.L_loop_7:
    cmp	r6, #3
    bne	.L_skip_25
    add	r5, #1
    b	.L_loop_6
    .ltorg
.L_skip_24:
    add	r0, r5, #0
    add	r0, #64
    strh	r0, [r4, #0]
    movs	r0, #3
    add	r2, r6, #0
    and	r2, r0
    ldrb	r0, [r4, #2]
    movs	r3, #4
    neg	r3, r3
    add	r1, r3, #0
    and	r0, r1
    orr	r0, r2
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r7, =0xFFFFF07F
    add	r0, r7, #0
    and	r1, r0
    movs	r2, #128
    lsl	r2, r2, #2
    add	r0, r2, #0
    orr	r1, r0
    strh	r1, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    sub	r3, #12
    add	r0, r3, #0
    ldrb	r7, [r4, #4]
    and	r0, r7
    mov	r1, r8
    orr	r0, r1
    strb	r0, [r4, #4]
    ldrb	r1, [r4, #2]
    movs	r2, #125
    neg	r2, r2
    add	r0, r2, #0
    and	r1, r0
    movs	r0, #48
    orr	r1, r0
    strb	r1, [r4, #2]
    movs	r0, #1
    ldrh	r3, [r4, #6]
    and	r0, r3
    ldr	r7, =0x000003C6
    add	r1, r7, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    mov	r0, r8
    ldrb	r1, [r4, #6]
    orr	r0, r1
    strb	r0, [r4, #6]
    movs	r0, #15
    ldrh	r2, [r4, #4]
    and	r0, r2
    strh	r0, [r4, #4]
    mov	r0, sp
    bl	F_080E63BC
    b	.L_loop_7
    .ltorg
.L_skip_25:
    movs	r0, #27
    bl	F_080E6A78
    movs	r3, #1
    str	r3, [sp, #12]
.L_skip_17:
    ldr	r0, =BaseMemoryAddr
    ldr	r4, =0x00006164
    add	r1, r0, r4
    ldrh	r1, [r1, #0]
    lsr	r7, r1, #3
    ldr	r6, =0x00006168
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    lsr	r5, r0, #3
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_9:
    add	r4, r6, #0
    sub	r4, #8
    add	r0, r5, #1
    str	r0, [sp, #16]
.L_loop_8:
    add	r0, r4, #0
    movs	r1, #0
    bl	F_080E6670
    cmp	r0, #0
    beq	.L_skip_27
    sub	r4, #1
    b	.L_loop_8
.L_skip_27:
    ldr	r1, =WeekDay
    ldr	r0, [r1, #0]
    sub	r0, r4, r0
    add	r0, #64
    mov	r1, sp
    strh	r0, [r1, #0]
    mov	r4, sp
    ldrb	r1, [r4, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    orr	r0, r2
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r3, #112
    orr	r0, r3
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #4]
    and	r0, r1
    movs	r2, #1
    mov	r8, r2
    mov	r3, r8
    orr	r0, r3
    strb	r0, [r4, #4]
    movs	r0, #15
    ldrh	r1, [r4, #4]
    and	r0, r1
    strh	r0, [r4, #4]
    mov	r0, r8
    ldrb	r2, [r4, #6]
    orr	r0, r2
    strb	r0, [r4, #6]
    ldrb	r1, [r4, #2]
    movs	r3, #125
    neg	r3, r3
    mov	sl, r3
    mov	r0, sl
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #2]
    movs	r0, #1
    mov	r9, r0
    ldrh	r1, [r4, #6]
    and	r0, r1
    ldr	r2, =0x00000306
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    mov	r0, sp
    bl	F_080E63BC
    ldr	r3, =WeekDay
    ldr	r0, [r3, #0]
    sub	r0, r6, r0
    add	r0, #64
    mov	r1, sp
    strh	r0, [r1, #0]
    ldrb	r1, [r4, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r2, #112
    orr	r0, r2
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r4, #4]
    and	r0, r3
    movs	r1, #6
    orr	r0, r1
    strb	r0, [r4, #4]
    movs	r0, #15
    ldrh	r1, [r4, #4]
    and	r0, r1
    strh	r0, [r4, #4]
    sub	r2, #114
    add	r0, r2, #0
    ldrb	r3, [r4, #6]
    and	r0, r3
    strb	r0, [r4, #6]
    ldrb	r1, [r4, #2]
    mov	r0, sl
    and	r0, r1
    movs	r1, #36
    orr	r0, r1
    strb	r0, [r4, #2]
    mov	r0, r9
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r2, #175
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    mov	r0, sp
    bl	F_080E63BC
    ldrb	r1, [r4, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r1
    mov	r3, r8
    orr	r0, r3
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r1, #192
    lsl	r1, r1, #1
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r1, [r4, #2]
    mov	r0, sl
    and	r0, r1
    movs	r2, #12
    orr	r0, r2
    strb	r0, [r4, #2]
    mov	r0, r9
    ldrh	r3, [r4, #6]
    and	r0, r3
    movs	r2, #189
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    mov	r0, sp
    bl	F_080E63BC
    ldrb	r1, [r4, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #192
    lsl	r3, r3, #1
    orr	r0, r3
    strh	r0, [r4, #2]
    ldrb	r1, [r4, #2]
    mov	r0, sl
    and	r0, r1
    movs	r1, #12
    orr	r0, r1
    strb	r0, [r4, #2]
    mov	r0, r9
    ldrh	r2, [r4, #6]
    and	r0, r2
    movs	r3, #180
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    mov	r0, sp
    bl	F_080E63BC
    cmp	r7, #0
    bne	.L_skip_28
    cmp	r5, #10
    bne	.L_skip_28
    ldr	r1, =WeekDay
    ldr	r0, [r1, #0]
    sub	r0, r6, r0
    add	r0, #56
    mov	r1, sp
    strh	r0, [r1, #0]
    ldrb	r1, [r4, #2]
    movs	r0, #4
    neg	r0, r0
    and	r0, r1
    mov	r2, r8
    orr	r0, r2
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r0, =0xFFFFF07F
    and	r0, r1
    movs	r3, #176
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r6, #112
    orr	r0, r6
    strb	r0, [r4, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #4]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r4, #4]
    movs	r0, #15
    ldrh	r2, [r4, #4]
    and	r0, r2
    strh	r0, [r4, #4]
    mov	r0, r8
    ldrb	r3, [r4, #6]
    orr	r0, r3
    strb	r0, [r4, #6]
    ldrb	r1, [r4, #2]
    mov	r0, sl
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r4, #2]
    mov	r0, r9
    ldrh	r6, [r4, #6]
    and	r0, r6
    ldr	r2, =0x00000386
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #6]
    mov	r0, sp
    bl	F_080E63BC
.L_skip_28:
    ldr	r5, [sp, #16]
    cmp	r5, #8
    bne	.L_skip_29
    movs	r5, #9
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    cmp	r5, #12
    bne	.L_skip_26
    add	r7, #1
    movs	r5, #1
.L_skip_26:
    add	r0, r7, #0
    add	r1, r5, #0
    bl	F_080CE7A0
    add	r6, r0, #0
    ldr	r4, =BaseMemoryAddr
    ldr	r3, =WeekDay - BaseMemoryAddr
    add	r0, r4, r3
    ldr	r0, [r0, #0]
    sub	r0, r6, r0
    movs	r1, #183
    lsl	r1, r1, #1
    cmp	r0, r1
    bhi	.L_skip_30
    b	.L_loop_9
.L_skip_30:
    ldr	r6, =0x00006164
    add	r2, r4, r6
    lsl	r3, r7, #3
    movs	r1, #7
    add	r0, r1, #0
    ldrh	r7, [r2, #0]
    and	r0, r7
    orr	r0, r3
    strh	r0, [r2, #0]
    ldr	r0, =0x00006168
    add	r2, r4, r0
    lsl	r0, r5, #3
    ldrh	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #0]
    bl	F_080E6EF8
    ldr	r0, [sp, #12]
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
