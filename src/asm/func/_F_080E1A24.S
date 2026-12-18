.file "_F_080E1A24.S"
.thumb
F_080E1A24:
    push	{r4, r5, r6, lr}
    sub	sp, #4
    movs	r4, #0
    str	r4, [sp, #0]
    ldr	r5, =REG_DMA3SAD
    mov	r0, sp
    str	r0, [r5, #0]
    movs	r0, #128
    lsl	r0, r0, #18
    str	r0, [r5, #4]
    ldr	r0, =0x85010000
    str	r0, [r5, #8]
    ldr	r0, [r5, #8]
    str	r4, [sp, #0]
    mov	r1, sp
    str	r1, [r5, #0]
    movs	r0, #192
    lsl	r0, r0, #18
    str	r0, [r5, #4]
    ldr	r0, =0x85001D80
    str	r0, [r5, #8]
    ldr	r0, [r5, #8]
    ldr	r6, =SysState
    movs	r1, #139
    lsl	r1, r1, #2
    add	r0, r6, #0
    bl	FastClearMemory
    bl	JustReturns_080E83F4
    ldr	r0, =str_start_initialize_n
    bl	Adds4RegistersInStackAndReturns
    bl	JustReturnsToo
    ldr	r0, =IrqHandlerTable
    str	r4, [r0, #0]
    str	r4, [r0, #4]
    ldr	r1, =F_080E1884+1
    str	r1, [r0, #8]
    str	r4, [r0, #12]
    str	r4, [r0, #16]
    str	r4, [r0, #20]
    str	r4, [r0, #24]
    str	r4, [r0, #28]
    str	r4, [r0, #32]
    str	r4, [r0, #36]
    str	r4, [r0, #40]
    str	r4, [r0, #44]
    str	r4, [r0, #48]
    ldr	r1, =F_080E1884 + 0xAD
    str	r1, [r0, #52]
    str	r4, [r0, #56]
    str	r4, [r0, #60]
    ldr	r1, =IrqHandler
    str	r1, [r5, #0]
    add	r6, #4
    str	r6, [r5, #4]
    ldr	r0, =IrqHandler + 0x124
    sub	r0, r0, r1
    add	r0, #16
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r1, #128
    lsl	r1, r1, #24
    orr	r0, r1
    str	r0, [r5, #8]
    ldr	r0, [r5, #8]
.L_loop:
    ldr	r0, [r5, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
    ldr	r0, =INTR_VECTOR
    ldr	r4, =UnkRam_03000044
    str	r4, [r0, #0]
    ldr	r2, =REG_IME
    movs	r0, #0
    strh	r0, [r2, #0]
    ldr	r1, =REG_IE
    ldr	r3, =0x00002601
    add	r0, r3, #0
    strh	r0, [r1, #0]
    ldr	r1, =REG_DISPSTAT
    movs	r0, #24
    strh	r0, [r1, #0]
    movs	r0, #1
    strh	r0, [r2, #0]
    ldr	r1, =REG_WAITCNT
    ldr	r2, =0x00004014
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r3, #238
    lsl	r3, r3, #1
    add	r1, r4, r3
    ldr	r0, =F_08001328+1
    str	r0, [r1, #0]
    bl	CleanWRAMC1b2To1a3
    movs	r0, #166
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #240
    strh	r0, [r1, #0]
    movs	r1, #167
    lsl	r1, r1, #1
    add	r2, r4, r1
    ldr	r0, =0xFFFFFC1F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r3, #160
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	BiosChecksumUnsigned
    movs	r1, #255
    lsl	r1, r1, #1
    add	r2, r4, r1
    movs	r1, #1
    and	r1, r0
    lsl	r1, r1, #2
    movs	r0, #5
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =UnkRam_03000024
    add	r1, r0, #4
    ldr	r2, =UnkRam_020061C0
    bl	F_080EF234
    movs	r0, #184
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #1
    strh	r0, [r1, #0]
    add	sp, #4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
