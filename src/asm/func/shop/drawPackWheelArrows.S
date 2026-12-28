.file "drawPackWheelArrows.S"
.thumb
DrawPackWheelArrows:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    mov	sl, r5
    ldr	r6, =ShopState
    ldr	r0, [r6, #112]
    ldr	r1, =VRAM + 0x1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =0x00110016
    lsl	r4, r5, #1
    add	r4, #50
    movs	r2, #128
    lsl	r2, r2, #5
    add	r1, r2, #0
    orr	r4, r1
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r1, #64
    add	r2, r4, #0
    bl	AddOamEntry
    ldr	r0, =0x007E0016
    movs	r3, #128
    lsl	r3, r3, #6
    movs	r1, #64
    add	r2, r4, #0
    bl	AddFlippedOamEntry
.L_skip:
    movs	r4, #78
    movs	r3, #100
    mov	r9, r3
    movs	r0, #112
    add	r0, r0, r6
    mov	r8, r0
    movs	r0, #126
    mov	r1, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r7, r6, #6
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    lsl	r0, r3, #16
    orr	r4, r0
    movs	r1, #128
    lsl	r1, r1, #7
    lsl	r2, r5, #1
    add	r2, #112
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r3, #0
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    bl	AddFlippedOamEntry
.L_skip_2:
    movs	r4, #113
    mov	r5, r8
    ldrb	r5, [r5, #0]
    lsl	r2, r5, #25
    lsr	r0, r2, #26
    lsl	r0, r0, #1
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    add	r1, #1
    ldr	r3, =SaveData
    lsr	r0, r2, #26
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r5, =SaveData_packs
    add	r0, r0, r5
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    cmp	r1, r0
    bgt	.L_return
    ldrh	r0, [r6, #4]
    add	r0, #1
    cmp	r0, #99
    bgt	.L_return
    ldr	r1, =pack_headers
    lsr	r0, r2, #26
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldr	r1, [r6, #0]
    ldrh	r0, [r0, #6]
    add	r1, r0, r1
    ldr	r2, =DuelPoints - SaveData
    add	r0, r3, r2
    ldr	r0, [r0, #0]
    cmp	r1, r0
    bhi	.L_return
    mov	r3, r9
    lsl	r0, r3, #16
    orr	r4, r0
    movs	r1, #128
    lsl	r1, r1, #7
    mov	r5, sl
    lsl	r2, r5, #1
    add	r2, #112
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r3, #0
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    bl	AddOamEntry
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
