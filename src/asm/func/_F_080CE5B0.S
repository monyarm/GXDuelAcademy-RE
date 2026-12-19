.file "_F_080CE5B0.S"
.thumb
F_080CE5B0:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    movs	r0, #3
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip
    lsl	r0, r1, #26
    lsr	r0, r0, #28
    cmp	r0, #2
    bhi	.L_skip_2
.L_skip:
    ldr	r0, =SysState
    ldr	r1, =SysState_unk_212
    add	r0, r0, r1
    ldr	r1, =0x000004C6
    strh	r1, [r0, #0]
    ldr	r1, =UnkRam_03001800
    ldr	r0, =F_0809FCA0+1
    str	r0, [r1, #0]
.L_skip_2:
    movs	r0, #0
    bx	lr
    .ltorg
