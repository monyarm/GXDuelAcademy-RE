.file "_F_080BFA24.S"
.thumb
F_080BFA24:
    push	{r4, r5, r6, lr}
    ldr	r3, =CardListData
    ldr	r0, =CardListData_unk_70C0_0
    add	r6, r3, r0
    ldr	r0, [r6, #0]
    lsl	r4, r0, #12
    lsr	r0, r4, #24
    lsl	r0, r0, #1
    movs	r1, #150
    lsl	r1, r1, #5
    add	r5, r3, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    cmp	r0, #4
    bhi	.L_skip
    ldr	r4, =CardListScreen
    ldr	r0, =CardListData_unk_E188_0
    add	r3, r3, r0
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r0, [r3, #0]
    lsl	r3, r0, #13
    lsr	r0, r3, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, =0x00001806
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #22
    ldr	r0, [r6, #0]
    lsl	r2, r0, #12
    lsr	r0, r2, #24
    lsl	r0, r0, #1
    add	r0, r0, r5
    lsr	r1, r1, #24
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcc	.L_return
    lsr	r1, r3, #28
    lsl	r1, r1, #2
    add	r1, r1, r4
    lsr	r0, r2, #24
    lsl	r0, r0, #1
    add	r0, r0, r5
    ldrh	r2, [r0, #0]
    sub	r2, #1
    ldr	r3, =0x00001806
    add	r1, r1, r3
    movs	r0, #255
    and	r2, r0
    lsl	r2, r2, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    bl	F_080C195C
    b	.L_return
    .ltorg
.L_skip:
    ldr	r6, =CardListScreen
    ldr	r1, =0x0000E188
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    lsl	r2, r0, #13
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    lsr	r0, r4, #24
    lsl	r0, r0, #1
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    sub	r0, #5
    cmp	r1, r0
    ble	.L_return
    lsr	r2, r2, #28
    lsl	r2, r2, #2
    add	r2, r2, r6
    lsr	r0, r4, #24
    lsl	r0, r0, #1
    add	r0, r0, r5
    ldrh	r3, [r0, #0]
    sub	r3, #5
    ldr	r0, =0x00001804
    add	r2, r2, r0
    lsl	r3, r3, #20
    lsr	r3, r3, #14
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC003F
    and	r0, r1
    orr	r0, r3
    str	r0, [r2, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
