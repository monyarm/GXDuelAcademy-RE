.file "_F_0808BE1C.S"
.thumb
F_0808BE1C:
    push	{r4, r5, r6, r7, lr}
    movs	r6, #0
    movs	r5, #144
.L_loop:
    lsl	r4, r6, #2
    movs	r0, #160
    lsl	r0, r0, #2
    add	r4, r4, r0
    movs	r1, #224
    lsl	r1, r1, #7
    add	r0, r1, #0
    orr	r4, r0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    add	r0, r5, #0
    movs	r1, #145
    lsl	r1, r1, #7
    add	r2, r4, #0
    bl	AddOamEntry
    add	r0, r5, #0
    movs	r1, #129
    lsl	r1, r1, #7
    add	r2, r4, #0
    bl	AddOamEntry
    add	r5, #32
    add	r6, #1
    cmp	r6, #2
    ble	.L_loop
    movs	r0, #224
    lsl	r0, r0, #15
    ldr	r2, =0x0000B2C0
    movs	r1, #192
    bl	AddOamEntry
    ldr	r0, =0x007C0004
    movs	r2, #178
    lsl	r2, r2, #1
    movs	r1, #128
    bl	AddOamEntry8bpp
    ldr	r0, =0x00780030
    ldr	r1, =0x00004040
    ldr	r2, =0x00007388
    bl	AddOamEntry
    ldr	r0, =0x00900050
    ldr	r2, =0x0000E348
    movs	r1, #64
    bl	AddOamEntry
    ldr	r0, =0x00900060
    ldr	r2, =0x0000F34A
    movs	r1, #64
    bl	AddOamEntry
    ldr	r1, =ScreenWork
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	CheckDuelPhaseValid
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =Duelist
    ldr	r0, [r0, #4]
    bl	DrawTimeLeft
.L_skip:
    ldr	r0, =ScreenWork
    ldrb	r0, [r0, #0]
    cmp	r0, #4
    bls	.L_skip_2
    b	.L_return
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    movs	r6, #0
    ldr	r5, =ScreenWork
    movs	r7, #252
    lsl	r7, r7, #17
.L_loop_2:
    ldrb	r2, [r5, #4]
    lsl	r0, r2, #28
    lsr	r0, r0, #28
    ldrh	r1, [r5, #2]
    sub	r0, r1, r0
    add	r4, r0, r6
    cmp	r4, #0
    bge	.L_skip_3
    bl	GetActivationSettingCount
    add	r4, r4, r0
    b	.L_skip_4
    .ltorg
.L_skip_3:
    bl	GetActivationSettingCount
    cmp	r4, r0
    blt	.L_skip_4
    bl	GetActivationSettingCount
    sub	r4, r4, r0
.L_skip_4:
    ldr	r0, =activation_setting_events
    lsl	r1, r4, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    lsl	r0, r1
    ldr	r1, [r5, #16]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r7, #0
    movs	r1, #64
    movs	r2, #174
    lsl	r2, r2, #8
    bl	AddOamEntry
.L_skip_5:
    movs	r2, #128
    lsl	r2, r2, #14
    add	r7, r7, r2
    add	r6, #1
    cmp	r6, #5
    ble	.L_loop_2
    b	.L_return
    .ltorg
.L_case_2:
    movs	r6, #0
    ldr	r5, =ScreenWork
    movs	r7, #252
    lsl	r7, r7, #17
.L_loop_3:
    ldrb	r1, [r5, #4]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    ldrh	r2, [r5, #2]
    sub	r0, r2, r0
    add	r4, r0, r6
    add	r4, #1
    cmp	r4, #0
    bge	.L_skip_6
    bl	GetActivationSettingCount
    add	r4, r4, r0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    bl	GetActivationSettingCount
    cmp	r4, r0
    blt	.L_skip_7
    bl	GetActivationSettingCount
    sub	r4, r4, r0
.L_skip_7:
    ldr	r0, =activation_setting_events
    lsl	r1, r4, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    lsl	r0, r1
    ldr	r1, [r5, #16]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    add	r0, r7, #0
    movs	r1, #64
    movs	r2, #174
    lsl	r2, r2, #8
    bl	AddOamEntry
.L_skip_8:
    movs	r0, #128
    lsl	r0, r0, #14
    add	r7, r7, r0
    add	r6, #1
    cmp	r6, #5
    ble	.L_loop_3
    ldr	r3, =REG_WIN0V
    ldr	r2, =ScreenWork
    ldrb	r0, [r2, #4]
    lsl	r1, r0, #28
    lsr	r0, r1, #23
    sub	r0, #32
    add	r0, #48
    ldrh	r2, [r2, #24]
    lsl	r2, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsr	r1, r1, #23
    sub	r1, #16
    sub	r1, r1, r2
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r6, #0
    ldr	r5, =ScreenWork
    movs	r7, #252
    lsl	r7, r7, #17
.L_loop_4:
    ldrb	r1, [r5, #4]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    ldrh	r2, [r5, #2]
    sub	r0, r2, r0
    add	r4, r0, r6
    sub	r4, #1
    cmp	r4, #0
    bge	.L_skip_10
    bl	GetActivationSettingCount
    add	r4, r4, r0
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    bl	GetActivationSettingCount
    cmp	r4, r0
    blt	.L_skip_11
    bl	GetActivationSettingCount
    sub	r4, r4, r0
.L_skip_11:
    ldr	r0, =activation_setting_events
    lsl	r1, r4, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    lsl	r0, r1
    ldr	r1, [r5, #16]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    add	r0, r7, #0
    movs	r1, #64
    movs	r2, #174
    lsl	r2, r2, #8
    bl	AddOamEntry
.L_skip_12:
    movs	r0, #128
    lsl	r0, r0, #14
    add	r7, r7, r0
    add	r6, #1
    cmp	r6, #5
    ble	.L_loop_4
    ldr	r3, =REG_WIN0V
    ldr	r2, =ScreenWork
    ldrb	r0, [r2, #4]
    lsl	r1, r0, #28
    lsr	r0, r1, #23
    sub	r0, #32
    add	r0, #48
    ldrh	r2, [r2, #24]
    lsl	r2, r2, #3
    add	r0, r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsr	r1, r1, #23
    sub	r1, #16
    add	r1, r1, r2
.L_skip_9:
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r6, #0
.L_loop_5:
    ldr	r0, =ScreenWork
    ldrh	r1, [r0, #2]
    add	r1, #1
    ldrb	r0, [r0, #4]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    sub	r1, r1, r0
    add	r4, r1, r6
    cmp	r4, #0
    bge	.L_skip_13
    bl	GetActivationSettingCount
    add	r4, r4, r0
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    bl	GetActivationSettingCount
    cmp	r4, r0
    blt	.L_skip_14
    bl	GetActivationSettingCount
    sub	r4, r4, r0
.L_skip_14:
    ldr	r1, =activation_setting_events
    lsl	r0, r4, #1
    add	r0, r0, r1
    movs	r1, #1
    ldrh	r0, [r0, #0]
    lsl	r1, r0
    ldr	r2, =ScreenWork
    ldr	r0, [r2, #16]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_15
    lsl	r0, r6, #5
    ldrh	r2, [r2, #24]
    lsl	r1, r2, #3
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r1, r2
    add	r0, r0, r1
    lsl	r0, r0, #16
    movs	r1, #64
    movs	r2, #174
    lsl	r2, r2, #8
    bl	AddOamEntry
.L_skip_15:
    add	r6, #1
    cmp	r6, #5
    ble	.L_loop_5
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    movs	r6, #0
.L_loop_6:
    ldr	r0, =ScreenWork
    ldrh	r1, [r0, #2]
    sub	r1, #1
    ldrb	r0, [r0, #4]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    sub	r1, r1, r0
    add	r4, r1, r6
    cmp	r4, #0
    bge	.L_skip_16
    bl	GetActivationSettingCount
    add	r4, r4, r0
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    bl	GetActivationSettingCount
    cmp	r4, r0
    blt	.L_skip_17
    bl	GetActivationSettingCount
    sub	r4, r4, r0
.L_skip_17:
    ldr	r1, =activation_setting_events
    lsl	r0, r4, #1
    add	r0, r0, r1
    movs	r1, #1
    ldrh	r0, [r0, #0]
    lsl	r1, r0
    ldr	r2, =ScreenWork
    ldr	r0, [r2, #16]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_18
    lsl	r0, r6, #5
    ldrh	r2, [r2, #24]
    lsl	r1, r2, #3
    ldr	r2, =0xFFFFFE10
    add	r1, r1, r2
    sub	r0, r0, r1
    lsl	r0, r0, #16
    movs	r1, #64
    movs	r2, #174
    lsl	r2, r2, #8
    bl	AddOamEntry
.L_skip_18:
    add	r6, #1
    cmp	r6, #5
    ble	.L_loop_6
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
