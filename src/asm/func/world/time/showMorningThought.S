.file "showMorningThought.S"
.thumb
ShowMorningThought:
    push	{r4, lr}
    sub	sp, #4
    ldr	r1, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    beq	.L_skip_2
    cmp	r0, #0
    bne	.L_skip_3
.L_skip_2:
    movs	r0, #0
    bl	F_080E6DAC
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #1
    bl	F_080E6DAC
.L_skip_4:
    bl	F_0809E2D8
    ldr	r1, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r4, [r0, #0]
    add	r0, r4, #0
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #0
    beq	.L_skip_5
    cmp	r0, #6
    bne	.L_skip_6
.L_skip_5:
    mov	r1, sp
    movs	r0, #53
    b	.L_skip_7
    .ltorg
.L_skip_6:
    cmp	r4, #1
    bls	.L_skip_8
    mov	r1, sp
    movs	r0, #54
    b	.L_skip_7
.L_skip_8:
    mov	r1, sp
    movs	r0, #59
.L_skip_7:
    strh	r0, [r1, #0]
    mov	r1, sp
    movs	r0, #0
    strh	r0, [r1, #2]
    mov	r0, sp
    bl	DialogShowWithDuelistPortrait
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_9
    movs	r0, #0
    b	.L_skip_10
.L_skip_9:
    bl	F_0809E334
    movs	r0, #1
.L_skip_10:
    add	sp, #4
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
