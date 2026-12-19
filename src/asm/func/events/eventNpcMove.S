.file "eventNpcMove.S"
.thumb
EventNpcMove:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #16
    lsr	r3, r1, #31
    mov	r9, r3
    lsr	r3, r1, #24
    movs	r1, #127
    and	r3, r1
    movs	r7, #255
    and	r7, r2
    ldrh	r0, [r0, #2]
    str	r0, [sp, #0]
    movs	r6, #0
    ldr	r2, =RoomState
    movs	r5, #170
    lsl	r5, r5, #1
    add	r1, r2, r5
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r6, #1
    movs	r4, #0
    ldr	r0, =UnkRam_03002EF0
    mov	ip, r0
    ldr	r1, =table_17D6F8C
    lsl	r0, r3, #1
    add	r0, r0, r1
    mov	r8, r0
    mov	r3, ip
    movs	r2, #228
    lsl	r2, r2, #1
    movs	r0, #3
    neg	r0, r0
    mov	sl, r0
.L_loop:
    movs	r0, #172
    mul	r0, r4
    add	r0, ip
    ldrh	r0, [r0, #12]
    cmp	r0, r7
    bne	.L_skip_2
    movs	r1, #226
    lsl	r1, r1, #1
    add	r0, r3, r1
    mov	r5, sp
    ldrh	r5, [r5, #0]
    strh	r5, [r0, #0]
    add	r1, #2
    add	r0, r3, r1
    mov	r5, sp
    ldrh	r5, [r5, #0]
    strh	r5, [r0, #0]
    sub	r1, #14
    add	r0, r3, r1
    ldrh	r1, [r0, #0]
    movs	r5, #222
    lsl	r5, r5, #1
    add	r0, r3, r5
    strh	r1, [r0, #0]
    movs	r1, #221
    lsl	r1, r1, #1
    add	r0, r3, r1
    ldrh	r0, [r0, #0]
    add	r5, #2
    add	r1, r3, r5
    strh	r0, [r1, #0]
    mov	r0, r8
    ldrh	r1, [r0, #0]
    add	r5, #2
    add	r0, r3, r5
    strh	r1, [r0, #0]
    movs	r0, #225
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #88
    strh	r0, [r1, #0]
    mov	r1, r9
    cmp	r1, #0
    bne	.L_skip_3
    add	r1, r3, r2
    movs	r0, #2
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r1, r3, r2
    mov	r0, sl
    ldrb	r5, [r1, #0]
    and	r0, r5
    strb	r0, [r1, #0]
    movs	r6, #0
.L_skip_2:
    add	r3, #20
    add	r4, #1
    cmp	r4, #1
    bls	.L_loop
    cmp	r6, #1
    bne	.L_skip_4
    movs	r0, #1
    b	.L_skip_5
.L_skip_4:
    ldr	r0, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #2
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
.L_skip:
    movs	r4, #0
    ldr	r5, =UnkRam_03002EF0
.L_loop_2:
    movs	r0, #172
    mul	r0, r4
    add	r0, r0, r5
    ldrh	r0, [r0, #12]
    cmp	r0, r7
    bne	.L_skip_6
    add	r0, r4, #0
    bl	F_0809BE78
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_6:
    add	r4, #1
    cmp	r4, #1
    bls	.L_loop_2
    add	r0, r6, #0
.L_skip_5:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
