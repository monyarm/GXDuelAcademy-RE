.file "_F_0807E5E8.S"
.thumb
F_0807E5E8:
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
    ldr	r2, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r2, r2, r1
    movs	r1, #2
    ldrb	r2, [r2, #0]
    and	r1, r2
    add	r1, #44
    lsl	r1, r1, #9
    ldr	r2, =sprites_field_hands
    add	r1, r1, r2
    movs	r2, #16
.L_loop_2:
    str	r2, [sp, #0]
    movs	r2, #2
    movs	r3, #2
    bl	F_080E3DA8
    movs	r0, #128
    ldrh	r2, [r4, #4]
    orr	r0, r2
    strh	r0, [r4, #4]
.L_skip:
    movs	r5, #0
    ldr	r7, =TargetSelect + TargetSelect_unk_1E_0
    movs	r0, #1
    mov	r8, r0
    movs	r6, #128
.L_loop:
    ldrb	r2, [r7, #0]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #7
    and	r0, r6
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
    ldrb	r0, [r7, #0]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #7
    and	r0, r6
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    orr	r0, r4
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetPlacePoint
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    lsr	r3, r0, #16
    ldr	r0, =SysState
    movs	r2, #253
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #2
    movs	r0, #3
    and	r2, r0
    cmp	r2, #3
    bne	.L_skip_3
    movs	r2, #1
.L_skip_3:
    add	r0, r2, #0
    sub	r0, #12
    add	r0, r3, r0
    lsl	r0, r0, #16
    orr	r1, r0
    add	r0, r1, #0
    movs	r1, #64
    movs	r2, #140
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
