.file "getBanlistEntry.S"
.thumb
GetBanlistEntry:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #62
    bgt	.L_skip
    lsl	r0, r0, #3
    ldr	r1, =banlist
    add	r0, r0, r1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
