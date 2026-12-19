.file "showDormChangeNotification.S"
.thumb
ShowDormChangeNotification:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldrh	r1, [r0, #0]
    add	r7, r1, #0
    movs	r0, #0
    mov	r8, r0
    ldr	r6, =UnkRam_0203B610
    ldr	r0, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r5, r0, r2
    movs	r0, #2
    ldrb	r2, [r5, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r4, =str_your_dorm_is_now_5_s_7
    add	r0, r1, #0
    bl	GetDormText
    add	r2, r0, #0
    add	r0, r6, #0
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    add	r0, r6, #0
    movs	r1, #12
    bl	F_0809DBA0
    movs	r0, #2
    ldrb	r1, [r5, #0]
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip:
    bl	F_0809DBB4
    cmp	r0, #5
    bne	.L_skip_2
    add	r0, r7, #0
    bl	SetPlayerDormFlags
    movs	r2, #1
    mov	r8, r2
.L_skip_2:
    mov	r0, r8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
