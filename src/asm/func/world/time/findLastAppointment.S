.file "findLastAppointment.S"
.thumb
FindLastAppointment:
    push	{r4, r5, r6, r7, lr}
    mov	ip, r0
    add	r6, r1, #0
    add	r5, r2, #0
    ldr	r2, =SaveData
    ldr	r1, =SaveData_day_count
    add	r0, r2, r1
    ldr	r4, =0x00007FFF
    ldrh	r0, [r0, #0]
    and	r4, r0
    cmp	r4, #0
    bne	.L_skip
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    add	r0, r2, #0
    b	.L_return
.L_skip:
    lsl	r1, r4, #3
    add	r0, r1, #0
    add	r0, #8
    add	r3, r0, r2
    add	r1, r1, r2
.L_loop_2:
    add	r2, r4, #0
    ldr	r7, =0x00004F04
    add	r0, r1, r7
    ldrh	r0, [r0, #0]
    sub	r3, #8
    sub	r1, #8
    sub	r4, #1
    cmp	r0, ip
    bcc	.L_skip_3
    cmp	r0, r6
    bhi	.L_skip_3
    add	r7, #4
    add	r0, r3, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #3
    bne	.L_skip_3
    sub	r7, #2
    add	r0, r3, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #27
    cmp	r0, r5
    bne	.L_skip_3
    add	r7, #1
    add	r0, r3, r7
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #7
    cmp	r0, #1
    bne	.L_loop
.L_skip_3:
    cmp	r4, #0
    bne	.L_loop_2
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
