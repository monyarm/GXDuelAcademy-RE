.file "_F_080D7CBC.S"
.thumb
F_080D7CBC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r7, #0
    ldr	r5, =ShopState
    add	r0, r5, #0
    movs	r1, #228
    bl	FastClearMemory
    movs	r4, #0
    ldr	r0, =SaveData
    ldr	r1, =WeekDay - SaveData
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    bne	.L_skip
    movs	r4, #1
.L_skip:
    add	r1, r5, #0
    add	r1, #216
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    orr	r0, r4
    strb	r0, [r1, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #1
    bne	.L_skip_2
    movs	r0, #3
    bl	PlayMusic
.L_skip_2:
    movs	r4, #0
    ldr	r5, =ShopState
    movs	r0, #216
    add	r0, r0, r5
    mov	r8, r0
    movs	r6, #1
.L_loop:
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    bl	F_080BE2F4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    mov	r1, r8
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_4
    cmp	r0, #1
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r0, r4, #0
    bl	F_080BDD4C
    cmp	r0, #3
    beq	.L_skip_3
    b	.L_skip_6
.L_skip_5:
    cmp	r4, #PACK_DOROTHY_S_GIFT
    beq	.L_skip_3
    add	r0, r4, #0
    sub	r0, #PACK_POWER_DESTRUCTIONS
    cmp	r0, #PACK_TRAP_SPECIAL_2 - PACK_POWER_DESTRUCTIONS
    bls	.L_skip_3
.L_skip_6:
    cmp	r4, #31
    ble	.L_skip_7
    add	r0, r4, #0
    sub	r0, #32
    add	r1, r6, #0
    lsl	r1, r0
    ldr	r0, [r5, #108]
    orr	r0, r1
    str	r0, [r5, #108]
    b	.L_skip_8
.L_skip_7:
    add	r1, r6, #0
    lsl	r1, r4
    ldr	r0, [r5, #104]
    orr	r0, r1
    str	r0, [r5, #104]
.L_skip_8:
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip_3:
    add	r4, #1
    cmp	r4, #PACK_COUNT - 1
    ble	.L_loop
    cmp	r7, #1
    bne	.L_skip_9
    ldr	r1, =ShopState
    add	r1, #112
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_9:
    ldr	r3, =REG_IME
    movs	r0, #0
    strh	r0, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =IrqHandlerTable
    ldr	r0, =F_080D941C+1
    str	r0, [r1, #4]
    movs	r0, #1
    strh	r0, [r3, #0]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
