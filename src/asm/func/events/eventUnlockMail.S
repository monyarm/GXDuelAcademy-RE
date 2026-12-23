.file "eventUnlockMail.S"
.thumb
EventUnlockMail:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    movs	r1, #0
    mov	r8, r1
    ldrh	r3, [r0, #0]
    ldr	r7, =MessageText
    ldr	r0, =RoomState
    movs	r1, #170
    lsl	r1, r1, #1
    add	r5, r0, r1
    movs	r6, #2
    movs	r0, #2
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =SaveData
    lsl	r1, r3, #1
    add	r1, r1, r3
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, =0x00004CEC
    add	r1, r1, r0
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #30
    cmp	r0, #0
    bge	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    add	r0, r2, #0
    orr	r0, r6
    strb	r0, [r1, #0]
    ldr	r4, =str_can_now_send_mail_to
    add	r0, r3, #0
    bl	LoadDuelistFullName
    add	r2, r0, #0
    add	r0, r7, #0
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    add	r0, r7, #0
    movs	r1, #12
    bl	StartMessage
    ldrb	r0, [r5, #0]
    orr	r0, r6
    strb	r0, [r5, #0]
.L_skip:
    bl	RunMessage
    cmp	r0, #5
    bne	.L_skip_3
    bl	UpdateHeadChecksum
    movs	r1, #1
    mov	r8, r1
.L_skip_3:
    mov	r0, r8
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
