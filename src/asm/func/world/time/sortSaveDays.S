.file "sortSaveDays.S"
.thumb
SortSaveDays:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r1, =SaveData + SaveData_days + 0x8
    movs	r3, #1
    ldr	r0, =0xFFFFB0F4
    add	r0, r0, r1
    mov	r8, r0
.L_loop_3:
    add	r2, r1, #0
    sub	r2, #8
    ldr	r4, [r1, #0]
    ldr	r5, [r1, #4]
    ldrh	r0, [r1, #0]
    add	r1, #8
    mov	ip, r1
    add	r7, r3, #1
    ldrh	r1, [r2, #0]
    cmp	r1, r0
    bcs	.L_skip
    add	r3, r0, #0
.L_loop:
    ldr	r0, [r2, #0]
    ldr	r1, [r2, #4]
    str	r0, [r2, #8]
    str	r1, [r2, #12]
    sub	r2, #8
    ldrh	r0, [r2, #0]
    cmp	r0, r3
    bcc	.L_loop
.L_skip:
    ldrh	r3, [r2, #0]
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    cmp	r3, r0
    bne	.L_skip_2
    ldrb	r0, [r2, #2]
    lsl	r1, r0, #30
    lsl	r6, r4, #14
    lsr	r1, r1, #30
    lsr	r0, r6, #30
    cmp	r1, r0
    bcs	.L_skip_2
.L_loop_2:
    ldr	r0, [r2, #0]
    ldr	r1, [r2, #4]
    str	r0, [r2, #8]
    str	r1, [r2, #12]
    sub	r2, #8
    ldrh	r1, [r2, #0]
    cmp	r1, r3
    bne	.L_skip_2
    ldrb	r1, [r2, #2]
    lsl	r0, r1, #30
    lsr	r0, r0, #30
    lsr	r1, r6, #30
    cmp	r0, r1
    bcc	.L_loop_2
.L_skip_2:
    str	r4, [r2, #8]
    str	r5, [r2, #12]
    mov	r1, ip
    add	r3, r7, #0
    ldr	r0, =0x0000017F
    cmp	r3, r0
    bls	.L_loop_3
    ldr	r1, =0x00005B04
    add	r1, r8
    ldr	r0, =0x00007FFF
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    bl	UpdateHeadChecksum
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
