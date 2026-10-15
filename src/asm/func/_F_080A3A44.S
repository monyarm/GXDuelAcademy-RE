.file "_F_080A3A44.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    ldr	r1, =0x00002710
    ldrh	r2, [r0, #0]
    mul	r1, r2
    ldrh	r0, [r0, #2]
    add	r4, r0, r1
    movs	r7, #0
    ldr	r6, =UnkRam_0203B610
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003848
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r4, r0
    bls	.L_skip
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r5, r0, r2
    movs	r0, #2
    ldrb	r1, [r5, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =str_lost_2_6_d_7_7
    str	r0, [sp, #0]
    add	r0, r6, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080E2048
    add	r0, r6, #0
    movs	r1, #12
    bl	F_0809DBA0
    movs	r0, #2
    ldrb	r2, [r5, #0]
    orr	r0, r2
    strb	r0, [r5, #0]
.L_skip_3:
    bl	F_0809DBB4
    cmp	r0, #5
    bne	.L_skip_4
    add	r0, r4, #0
    bl	DecrementDP
    movs	r7, #1
.L_skip_4:
    add	r0, r7, #0
.L_skip_2:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{lr}
    ldrh	r0, [r0, #0]
    bl	F_0809FEE8
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
    push	{r4, lr}
    ldrh	r2, [r0, #0]
    add	r3, r0, #2
    ldr	r1, =UnkRam_03002EC0
    movs	r4, #36
    ldrsh	r0, [r1, r4]
    cmp	r0, #0
    blt	.L_skip_5
    cmp	r0, r2
    bge	.L_skip_5
    lsl	r0, r0, #1
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_5
    bl	F_0809FEE8
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_5:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
