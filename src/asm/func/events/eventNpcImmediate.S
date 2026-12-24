.file "eventNpcImmediate.S"
.thumb
EventNpcImmediate:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldrh	r3, [r0, #0]
    lsl	r2, r3, #16
    lsr	r1, r2, #30
    sub	r7, r1, #1
    lsr	r2, r2, #24
    mov	r8, r2
    movs	r1, #15
    and	r2, r1
    mov	r8, r2
    movs	r1, #255
    add	r2, r1, #0
    and	r2, r3
    ldrh	r0, [r0, #2]
    lsr	r3, r0, #8
    and	r1, r0
    sub	r1, #1
    lsl	r0, r7, #16
    mov	sl, r0
    mov	r9, sl
    lsl	r6, r2, #16
    lsl	r5, r3, #16
    lsl	r4, r1, #16
.L_loop:
    movs	r0, #0
    str	r0, [sp, #0]
    mov	r1, r9
    lsr	r0, r1, #16
    lsr	r1, r6, #16
    lsr	r2, r5, #16
    lsr	r3, r4, #16
    bl	F_08001518
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop
    ldr	r1, =RoomNpcs
    lsl	r0, r7, #2
    add	r0, r0, r7
    lsl	r0, r0, #2
    add	r3, r0, r1
    ldr	r1, =table_17D6F8C
    mov	r2, r8
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r2, #220
    lsl	r2, r2, #1
    add	r0, r3, r2
    strh	r1, [r0, #0]
    movs	r0, #221
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #88
    strh	r0, [r1, #0]
    add	r2, #16
    add	r1, r3, r2
    sub	r0, #93
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    mov	r0, sl
    lsr	r4, r0, #16
    add	r0, r4, #0
    movs	r1, #1
    bl	SetLayerBlinking
    add	r0, r4, #0
    movs	r1, #1
    bl	SetLayerPriority
    movs	r0, #1
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
