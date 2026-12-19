.file "_F_08071BA0.S"
.thumb
F_08071BA0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #48
    add	r7, r0, #0
    movs	r6, #0
    add	r0, sp, #20
    mov	r8, r0
    mov	r1, sp
    add	r1, #28
    str	r1, [sp, #40]
    ldr	r2, =PlayerDuelData
    mov	r9, r2
.L_loop:
    ldr	r0, =UnkRam_0202786B - PlayerDuelData
    add	r0, r9
    add	r0, r6, r0
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r9
    add	r5, r1, #0
    add	r5, #51
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #26
    cmp	r0, #0
    bge	.L_skip_2
    add	r0, r4, #0
    bl	F_08015A90
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #16
    ldrb	r1, [r5, #0]
    orr	r0, r1
    movs	r2, #33
    neg	r2, r2
    add	r1, r2, #0
    and	r0, r1
    strb	r0, [r5, #0]
.L_skip_2:
    add	r0, r4, #0
    movs	r1, #12
    bl	F_0800E194
    add	r0, r4, #0
    bl	F_0801FC5C
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    movs	r1, #10
    bl	F_0800E178
.L_skip:
    add	r6, #1
    cmp	r6, #4
    ble	.L_loop
    movs	r3, #0
    str	r3, [sp, #36]
    add	r0, r7, #0
    movs	r1, #12
    bl	FastClearMemory
    mov	r4, r8
    ldr	r5, =PlayerDuelData
    movs	r0, #127
    mov	r9, r0
    movs	r6, #128
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	sl, r1
.L_loop_2:
    add	r0, r4, #0
    bl	F_08071A68
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r2, #1
    str	r2, [sp, #36]
    mov	r3, r8
    ldrb	r0, [r3, #0]
    movs	r1, #10
    bl	F_0800E194
    mov	r1, r8
    ldrb	r0, [r1, #0]
    movs	r1, #12
    bl	F_0800E178
    ldrb	r2, [r7, #3]
    lsr	r1, r2, #5
    add	r0, r7, #4
    add	r0, r0, r1
    mov	r3, r8
    ldrb	r1, [r3, #0]
    strb	r1, [r0, #0]
    ldrb	r2, [r7, #3]
    lsr	r1, r2, #5
    add	r1, #1
    lsl	r1, r1, #5
    movs	r0, #31
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #3]
    ldr	r3, [r7, #0]
    lsl	r2, r3, #9
    asr	r2, r2, #9
    mov	ip, r2
    mov	r0, r8
    ldrh	r1, [r0, #2]
    lsr	r1, r1, #3
    str	r1, [sp, #44]
    ldrb	r1, [r0, #4]
    lsl	r0, r1, #13
    ldr	r2, [sp, #44]
    orr	r0, r2
    lsl	r0, r0, #11
    asr	r0, r0, #11
    mov	r1, ip
    add	r2, r1, r0
    ldr	r0, =0x007FFFFF
    and	r2, r0
    ldr	r0, =0xFF800000
    and	r0, r3
    orr	r0, r2
    str	r0, [r7, #0]
    mov	r2, r8
    ldrb	r0, [r2, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    ldr	r3, [sp, #36]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r2, [r4, #1]
    mov	r0, r9
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r3, [r1, #50]
    lsl	r0, r3, #20
    lsr	r0, r0, #24
    mov	r2, r9
    and	r2, r0
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #11
    mul	r0, r1
    add	r2, r2, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r0, r5, r1
    add	r2, r2, r0
    movs	r0, #255
    strb	r0, [r2, #0]
    ldrb	r1, [r4, #1]
    mov	r0, r9
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r2, r2, r0
    add	r2, r2, r5
    ldr	r1, [r2, #48]
    ldr	r0, =0xFFF00FFF
    and	r1, r0
    movs	r0, #208
    lsl	r0, r0, #8
    orr	r1, r0
    str	r1, [r2, #48]
    ldrh	r2, [r7, #2]
    lsl	r0, r2, #22
    lsr	r0, r0, #29
    add	r0, #1
    movs	r1, #7
    and	r0, r1
    lsl	r0, r0, #7
    ldr	r3, =0xFFFFFC7F
    add	r1, r3, #0
    and	r2, r1
    orr	r2, r0
    strh	r2, [r7, #2]
.L_skip_5:
    ldrb	r0, [r4, #2]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    movs	r1, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r2, [r4, #0]
    mov	r0, r9
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r6, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r3, [r1, #50]
    lsl	r0, r3, #20
    lsr	r0, r0, #24
    mov	r2, r9
    and	r2, r0
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    movs	r1, #11
    mul	r0, r1
    add	r2, r2, r0
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r0, r5, r1
    add	r2, r2, r0
    movs	r0, #255
    strb	r0, [r2, #0]
    ldrb	r1, [r4, #0]
    mov	r0, r9
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r2, r2, r0
    add	r2, r2, r5
    ldr	r1, [r2, #48]
    ldr	r0, =0xFFF00FFF
    and	r1, r0
    movs	r0, #208
    lsl	r0, r0, #8
    orr	r1, r0
    str	r1, [r2, #48]
    ldrb	r2, [r7, #3]
    lsl	r0, r2, #27
    lsr	r0, r0, #29
    add	r0, #1
    movs	r1, #7
    and	r0, r1
    lsl	r0, r0, #2
    movs	r3, #29
    neg	r3, r3
    add	r1, r3, #0
    and	r2, r1
    orr	r2, r0
    strb	r2, [r7, #3]
.L_skip_6:
    movs	r0, #1
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_loop_2
.L_skip_4:
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldr	r2, [sp, #40]
    mov	ip, r2
    ldr	r3, =TargetSelect - PlayerDuelData
    add	r3, r9
    mov	sl, r3
.L_loop_4:
    lsl	r2, r6, #2
    mov	r0, ip
    add	r1, r2, r0
    movs	r0, #0
    str	r0, [r1, #0]
    add	r1, r6, #1
    mov	r8, r1
    add	r7, r2, #0
    movs	r0, #11
    mul	r0, r6
    mov	r2, sl
    add	r4, r0, r2
    movs	r5, #4
.L_loop_3:
    ldrb	r2, [r4, #0]
    cmp	r2, #255
    beq	.L_skip_7
    mov	r0, ip
    add	r3, r7, r0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, r9
    add	r0, #40
    add	r1, r1, r0
    ldr	r0, [r3, #0]
    ldr	r1, [r1, #0]
    cmp	r0, r1
    bcs	.L_skip_7
    str	r1, [r3, #0]
.L_skip_7:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_3
    mov	r6, r8
    cmp	r6, #1
    ble	.L_loop_4
    ldr	r1, [sp, #28]
    ldr	r2, [sp, #40]
    ldr	r0, [r2, #4]
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, [sp, #36]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_skip_9:
    add	sp, #48
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
