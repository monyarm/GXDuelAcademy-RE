.file "_F_08081580.S"
.thumb
F_08081580:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    ldr	r4, =DuelFieldState
    movs	r0, #128
    ldrh	r1, [r4, #4]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =OBJ_VRAM + 0x1180
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, #24
    lsl	r1, r1, #9
    ldr	r2, =sprites_field_hands_c
    add	r1, r1, r2
    movs	r2, #16
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3DA8
    movs	r0, #128
    ldrh	r1, [r4, #4]
    orr	r0, r1
    strh	r0, [r4, #4]
.L_skip:
    movs	r5, #0
    ldr	r6, =TargetSelect + TargetSelect_unk_1E_0
    movs	r2, #1
    mov	r8, r2
    movs	r7, #128
.L_loop:
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #7
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r5, #24
    lsr	r4, r1, #16
    orr	r0, r4
    bl	GetCardAtPlace
    cmp	r0, #255
    beq	.L_skip_2
    movs	r1, #10
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #7
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    orr	r0, r4
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_08080BE8
    lsl	r1, r0, #16
    lsr	r3, r1, #16
    lsr	r2, r0, #16
    movs	r0, #2
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #3
    bne	.L_skip_4
    movs	r2, #135
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #1
    bne	.L_skip_4
    movs	r2, #248
    lsl	r2, r2, #1
.L_skip_4:
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #2
    movs	r0, #3
    and	r1, r0
    cmp	r1, #3
    bne	.L_skip_5
    movs	r1, #1
.L_skip_5:
    sub	r0, r3, #7
    sub	r1, #12
    add	r1, r2, r1
    lsl	r1, r1, #16
    orr	r0, r1
    ldr	r1, =0x00008080
    ldr	r2, =0x0000048C
    bl	AddOamEntry
.L_skip_2:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
