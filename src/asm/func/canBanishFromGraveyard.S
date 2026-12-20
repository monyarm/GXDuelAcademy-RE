.file "canBanishFromGraveyard.S"
.thumb
CanBanishFromGraveyard:
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    ldr	r5, =Duelist
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r1, r0
    ldr	r7, =card_number_to_id
    movs	r6, #164
    lsl	r6, r6, #5
    ldr	r2, =TargetSelect - Duelist
    add	r0, r5, r2
    add	r3, r1, r0
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r2, r0, r5
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    cmp	r0, r6
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r3, #1
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
