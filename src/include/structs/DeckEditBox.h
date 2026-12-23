#ifndef DECK_EDIT_BOX_H
#define DECK_EDIT_BOX_H

/* a box around a column of the deck editor (tools/format_deck_edit_boxes.py) */
struct DeckEditBox
{
    u8 count:4;
    u8 unk_0_4:4;
    u8 unk_1[3];
    struct
    {
        u32 tile:8;
        u32 x:4;
        u32 y:4;
        u32 shape:16;
    } pieces[4];
};

extern const struct DeckEditBox deck_edit_boxes[];
extern const u16 deck_edit_card_columns[] asm("deck_edit_columns+4");

#endif
