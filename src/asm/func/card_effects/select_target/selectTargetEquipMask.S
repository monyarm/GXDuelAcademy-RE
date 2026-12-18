.file "selectTargetEquipMask.S"
.thumb
SelectTargetEquipMask:
@ name: low confidence, shared by Mask of Brutality; Mask of the Accursed
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip_6
    ldrb	r1, [r2, #1]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #6
    bgt	.L_skip_6
    cmp	r0, #5
    blt	.L_skip_6
    movs	r0, #1
    b	.L_return_2
.L_skip_6:
    add	r0, r2, #0
    add	r1, r3, #0
    bl	SelectTargetEquip
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return_2:
    pop	{r1}
    bx	r1
