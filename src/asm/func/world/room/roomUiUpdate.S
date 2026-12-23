.file "roomUiUpdate.S"
.thumb
RoomUiUpdate:
    push	{r4, lr}
    ldr	r0, =RoomState
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #8
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =SaveData
    ldr	r2, =SaveData_room
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    add	r2, #1
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #26
    lsr	r1, r1, #30
    bl	F_0809C854
.L_skip:
    movs	r0, #9
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #0
    bl	F_0809C9A8
    ldr	r1, =RoomDialog
    movs	r2, #210
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =0x0009001E
    movs	r1, #0
    bl	F_0809C9FC
.L_skip_2:
    bl	DrawLocationBanner
    bl	F_0809CBF4
    bl	DrawPeriodIcon
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
