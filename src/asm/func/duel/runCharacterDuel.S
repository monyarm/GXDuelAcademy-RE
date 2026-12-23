.file "runCharacterDuel.S"
.thumb
RunCharacterDuel:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r2, =character_duel_steps
    ldr	r5, =SysState
    movs	r0, #138
    lsl	r0, r0, #2
    add	r4, r5, r0
    ldr	r0, [r4, #0]
    lsl	r1, r0, #14
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r2, =0x0000022A
    add	r1, r5, r2
    ldr	r0, =0xFFFFFC03
    ldrh	r4, [r1, #0]
    and	r0, r4
    strh	r0, [r1, #0]
.L_skip_2:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r3, =SaveData
    ldr	r6, =SaveData_dorm
    add	r7, r3, r6
    ldrh	r4, [r7, #0]
    lsl	r6, r4, #23
    lsr	r1, r6, #29
    ldr	r2, =Duelist
    ldrb	r0, [r2, #20]
    lsl	r5, r0, #25
    lsr	r0, r5, #25
    add	r1, r1, r0
    mov	ip, r3
    mov	r8, r2
    cmp	r1, #4
    ble	.L_skip_3
    ldr	r0, =0xFFFFFE3F
    and	r0, r4
    movs	r2, #160
    lsl	r2, r2, #1
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r7, #0]
    ldr	r2, [r7, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r0, #1
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r7, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    lsr	r1, r6, #29
    lsr	r0, r5, #25
    add	r1, r1, r0
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFFE3F
    and	r0, r4
    orr	r0, r1
    strh	r0, [r7, #0]
.L_skip_4:
    movs	r7, #64
    add	r0, r7, #0
    mov	r4, r8
    ldrb	r4, [r4, #25]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r0, #2
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_5:
    mov	r0, r8
    ldrb	r6, [r0, #25]
    movs	r0, #128
    and	r0, r6
    add	r4, r6, #0
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r0, #4
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_6:
    movs	r0, #4
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r0, #8
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_7:
    mov	r1, r8
    ldrb	r4, [r1, #26]
    movs	r0, #1
    and	r0, r4
    add	r5, r4, #0
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r0, #16
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_8:
    movs	r0, #2
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r0, #32
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_9:
    add	r0, r7, #0
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r0, #64
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_10:
    ldr	r5, =SaveData_unk_4CE9
    add	r5, ip
    ldrb	r2, [r5, #0]
    lsl	r4, r2, #28
    lsr	r0, r4, #29
    lsl	r3, r6, #26
    lsr	r1, r3, #29
    add	r0, r0, r1
    cmp	r0, #4
    ble	.L_skip_11
    movs	r0, #15
    neg	r0, r0
    and	r0, r2
    movs	r1, #10
    orr	r0, r1
    strb	r0, [r5, #0]
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r0, #128
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_12
    .ltorg
.L_skip_11:
    lsr	r1, r4, #29
    lsr	r0, r3, #29
    add	r1, r1, r0
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #15
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_12:
    movs	r0, #4
    mov	r2, r8
    ldrb	r2, [r2, #26]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r4, #128
    lsl	r4, r4, #1
    add	r0, r4, #0
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_13:
    ldr	r5, =SaveData_unk_4CE9
    add	r5, ip
    ldrb	r2, [r5, #0]
    lsl	r4, r2, #25
    lsr	r0, r4, #29
    mov	r6, r8
    ldrb	r6, [r6, #26]
    lsl	r3, r6, #26
    lsr	r1, r3, #29
    add	r0, r0, r1
    cmp	r0, #4
    ble	.L_skip_14
    movs	r0, #113
    neg	r0, r0
    and	r0, r2
    movs	r1, #80
    orr	r0, r1
    strb	r0, [r5, #0]
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r4, #128
    lsl	r4, r4, #2
    add	r0, r4, #0
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_15
    .ltorg
.L_skip_14:
    lsr	r1, r4, #29
    lsr	r0, r3, #29
    add	r1, r1, r0
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #4
    movs	r0, #113
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
.L_skip_15:
    movs	r0, #128
    mov	r6, r8
    ldrb	r6, [r6, #26]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_16
    ldr	r3, =SaveData_dorm
    add	r3, ip
    ldr	r2, [r3, #0]
    lsl	r1, r2, #6
    lsr	r1, r1, #21
    movs	r4, #128
    lsl	r4, r4, #3
    add	r0, r4, #0
    orr	r1, r0
    lsl	r1, r1, #15
    ldr	r0, =0xFC007FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
.L_skip_16:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
