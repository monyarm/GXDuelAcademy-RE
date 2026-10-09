.file "getCardNameFromOrdId.S"
.thumb
GetCardNameFromOrdId:
    add	r2, r0, #0
    ldr	r0, =0x080000AE
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    ldr	r1, =BaseMemoryAddr
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =card_name_offsets_jp
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =card_names_jp
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r1, =0x08F2A68C
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =card_names
.L_skip_2:
    add	r0, r0, r1
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
