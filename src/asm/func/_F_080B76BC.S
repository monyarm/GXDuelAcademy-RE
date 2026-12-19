.file "_F_080B76BC.S"
.thumb
F_080B76BC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    mov	r8, r0
    movs	r0, #72
    mov	r9, r0
    movs	r1, #0
    movs	r4, #0
    ldr	r0, =CardListData + 0xE18C
    ldrh	r2, [r0, #0]
    movs	r3, #1
.L_loop:
    add	r0, r2, #0
    asr	r0, r4
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip:
    add	r4, #1
    cmp	r4, #11
    ble	.L_loop
    sub	r4, r1, #1
    mov	r0, r8
    mul	r0, r4
    add	r6, r0, #0
    add	r6, #24
    add	r0, #40
    mov	r5, r9
    sub	r5, #8
    lsl	r1, r5, #16
    orr	r0, r1
    ldr	r1, =0x00008040
    ldr	r2, =0x0000442B
    bl	AddOamEntry
    lsl	r4, r4, #16
    lsr	r7, r4, #16
    movs	r4, #11
    ldr	r1, =CardListData + 0xE18C
    mov	sl, r1
.L_loop_2:
    mov	r3, sl
    ldrh	r0, [r3, #0]
    asr	r0, r4
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    mov	r1, r9
    lsl	r0, r1, #16
    orr	r0, r6
    lsl	r2, r7, #1
    add	r2, #160
    movs	r3, #208
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    lsl	r0, r5, #16
    orr	r0, r6
    ldr	r1, =0x00008080
    ldr	r2, =0x00004421
    bl	AddOamEntry
    mov	r0, r8
    sub	r6, r6, r0
    sub	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip_2:
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_2
    lsl	r0, r5, #16
    movs	r1, #16
    orr	r0, r1
    ldr	r1, =0x00008040
    ldr	r2, =0x00004420
    bl	AddOamEntry
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
