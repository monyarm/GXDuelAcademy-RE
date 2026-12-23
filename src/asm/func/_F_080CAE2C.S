.file "_F_080CAE2C.S"
.thumb
F_080CAE2C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #24
    movs	r0, #0
    str	r0, [sp, #8]
    movs	r0, #1
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #3
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r1, #3
    str	r1, [sp, #8]
    ldr	r0, =SaveData
    ldr	r2, =SaveData_room
    add	r0, r0, r2
    ldr	r1, =~SaveData_room_MASK
    ldrh	r3, [r0, #0]
    and	r1, r3
    movs	r2, #5
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r4, #4
    str	r4, [sp, #8]
    ldr	r3, =SaveData
    ldr	r5, =SaveData_room
    add	r2, r3, r5
    ldr	r0, =~SaveData_room_MASK
    ldrh	r7, [r2, #0]
    and	r0, r7
    movs	r1, #5
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0x00004EA0
    add	r2, r3, r0
    movs	r1, #1
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r4, =0x00004EA4
    add	r2, r3, r4
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r5, =0x00004EA8
    add	r2, r3, r5
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r7, =0x00004EAC
    add	r2, r3, r7
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0x00004EB0
    add	r2, r3, r0
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r4, #16
    add	r2, r3, r4
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r5, #20
    add	r3, r3, r5
    ldrb	r7, [r3, #0]
    orr	r1, r7
    strb	r1, [r3, #0]
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #4
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_3
.L_skip_4:
    movs	r0, #5
    str	r0, [sp, #8]
    ldr	r2, =SaveData
    ldr	r1, =SaveData_room
    add	r3, r2, r1
    ldr	r0, =~SaveData_room_MASK
    ldrh	r4, [r3, #0]
    and	r0, r4
    movs	r1, #19
    orr	r0, r1
    strh	r0, [r3, #0]
    ldr	r5, =SaveData_room + 0x1
    add	r3, r2, r5
    movs	r0, #49
    neg	r0, r0
    ldrb	r7, [r3, #0]
    and	r0, r7
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, =0x00004EC0
    add	r1, r2, r0
    movs	r6, #1
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    ldr	r3, =0x00004ECC
    add	r1, r2, r3
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    ldr	r4, =0x00004ED8
    add	r1, r2, r4
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    ldr	r5, =0x00004EE4
    add	r1, r2, r5
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    ldr	r7, =0x00004EE8
    add	r1, r2, r7
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    ldr	r0, =0x00004EEC
    add	r1, r2, r0
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    add	r3, #36
    add	r1, r2, r3
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    add	r4, #28
    add	r1, r2, r4
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    sub	r5, #48
    add	r1, r2, r5
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    add	r7, #16
    add	r1, r2, r7
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    ldr	r0, =0x00004EFC
    add	r1, r2, r0
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    add	r3, #16
    add	r1, r2, r3
    ldrb	r0, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    ldr	r4, =SaveData + SaveData_characters + 0xC
    ldrb	r0, [r4, #0]
    orr	r0, r6
    ldr	r5, =SaveData + SaveData_characters + 0x18
    ldrb	r1, [r5, #0]
    orr	r1, r6
    ldr	r7, =SaveData + SaveData_characters + 0x24
    ldrb	r3, [r7, #0]
    orr	r3, r6
    ldr	r5, =SaveData + SaveData_characters + 0x3C
    ldrb	r4, [r5, #0]
    orr	r4, r6
    ldr	r7, =SaveData + SaveData_characters + 0x60
    ldrb	r5, [r7, #0]
    orr	r5, r6
    str	r5, [sp, #20]
    ldr	r7, =SaveData + SaveData_characters + 0x6C
    ldrb	r5, [r7, #0]
    orr	r5, r6
    mov	r8, r5
    ldr	r7, =SaveData + SaveData_characters + 0x180
    ldrb	r5, [r7, #0]
    orr	r5, r6
    mov	r9, r5
    ldr	r7, =SaveData + SaveData_characters + 0x18C
    ldrb	r5, [r7, #0]
    orr	r5, r6
    mov	sl, r5
    ldr	r7, =0x00004E90
    add	r2, r2, r7
    ldrb	r5, [r2, #0]
    orr	r5, r6
    mov	ip, r5
    movs	r7, #4
    orr	r0, r7
    ldr	r5, =SaveData + SaveData_characters + 0xC
    strb	r0, [r5, #0]
    orr	r1, r7
    ldr	r0, =SaveData + SaveData_characters + 0x18
    strb	r1, [r0, #0]
    orr	r3, r7
    ldr	r1, =SaveData + SaveData_characters + 0x24
    strb	r3, [r1, #0]
    orr	r4, r7
    ldr	r3, =SaveData + SaveData_characters + 0x3C
    strb	r4, [r3, #0]
    ldr	r4, [sp, #20]
    orr	r4, r7
    ldr	r5, =SaveData + SaveData_characters + 0x60
    strb	r4, [r5, #0]
    mov	r0, r8
    orr	r0, r7
    ldr	r1, =SaveData + SaveData_characters + 0x6C
    strb	r0, [r1, #0]
    mov	r3, r9
    orr	r3, r7
    ldr	r4, =SaveData + SaveData_characters + 0x180
    strb	r3, [r4, #0]
    mov	r5, sl
    orr	r5, r7
    ldr	r0, =SaveData + SaveData_characters + 0x18C
    strb	r5, [r0, #0]
    mov	r1, ip
    orr	r1, r7
    strb	r1, [r2, #0]
    ldr	r1, =0xFFFF0000
    ldr	r0, [sp, #0]
    and	r0, r1
    movs	r1, #65
    orr	r0, r1
    ldr	r1, =0xFFFCFFFF
    and	r0, r1
    ldr	r1, =0xF07FFFFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #18
    orr	r0, r1
    movs	r1, #224
    lsl	r1, r1, #23
    orr	r0, r1
    movs	r2, #16
    neg	r2, r2
    mov	r8, r2
    mov	r4, sp
    ldr	r1, [sp, #4]
    and	r1, r2
    movs	r3, #1
    mov	r9, r3
    orr	r1, r3
    ldr	r2, =0xFFFF000F
    and	r1, r2
    movs	r2, #128
    lsl	r2, r2, #9
    orr	r1, r2
    ldr	r2, =0xFF83FFFF
    and	r0, r2
    movs	r2, #160
    lsl	r2, r2, #13
    orr	r0, r2
    str	r0, [sp, #0]
    ldr	r0, =0x0001FFFF
    and	r1, r0
    movs	r0, #192
    lsl	r0, r0, #12
    orr	r1, r0
    str	r1, [sp, #4]
    mov	r0, sp
    bl	F_080E63BC
    ldrb	r1, [r4, #2]
    movs	r3, #4
    neg	r3, r3
    add	r0, r3, #0
    and	r0, r1
    orr	r0, r6
    strb	r0, [r4, #2]
    ldrh	r1, [r4, #2]
    ldr	r5, =0xFFFFF07F
    add	r0, r5, #0
    and	r0, r1
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #2]
    ldrb	r1, [r4, #2]
    movs	r2, #125
    neg	r2, r2
    add	r0, r2, #0
    and	r0, r1
    movs	r1, #36
    orr	r0, r1
    strb	r0, [r4, #2]
    mov	r0, r9
    ldrh	r1, [r4, #6]
    and	r0, r1
    movs	r1, #14
    orr	r0, r1
    strh	r0, [r4, #6]
    mov	r0, sp
    str	r2, [sp, #12]
    str	r3, [sp, #16]
    bl	F_080E63BC
    movs	r1, #66
    mov	r0, sp
    strh	r1, [r0, #0]
    ldrb	r0, [r4, #2]
    ldr	r3, [sp, #16]
    and	r3, r0
    strb	r3, [r4, #2]
    ldrh	r0, [r4, #2]
    and	r5, r0
    movs	r3, #192
    lsl	r3, r3, #2
    add	r0, r3, #0
    orr	r5, r0
    strh	r5, [r4, #2]
    ldrb	r0, [r4, #3]
    movs	r1, #112
    orr	r0, r1
    strb	r0, [r4, #3]
    ldrb	r5, [r4, #4]
    mov	r0, r8
    and	r5, r0
    orr	r5, r6
    strb	r5, [r4, #4]
    movs	r0, #15
    ldrh	r1, [r4, #4]
    and	r0, r1
    strh	r0, [r4, #4]
    ldrb	r3, [r4, #6]
    orr	r6, r3
    strb	r6, [r4, #6]
    ldrb	r0, [r4, #2]
    ldr	r2, [sp, #12]
    and	r2, r0
    orr	r2, r7
    strb	r2, [r4, #2]
    ldrh	r5, [r4, #6]
    mov	r7, r9
    and	r5, r7
    movs	r0, #18
    orr	r5, r0
    strh	r5, [r4, #6]
    mov	r0, sp
    bl	F_080E63BC
.L_skip_3:
    ldr	r0, [sp, #8]
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =SysState
    ldr	r1, =SysState_unk_212
    add	r0, r0, r1
    mov	r2, sp
    ldrh	r2, [r2, #8]
    strh	r2, [r0, #0]
.L_skip_5:
    ldr	r0, [sp, #8]
    add	sp, #24
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
