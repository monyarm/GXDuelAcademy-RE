.macro CARD_DESC code
    .incbin "card/\code/description.bin"
.endm

.macro CARD_NAME code
    .incbin "card/\code/name.bin"
.endm
