#ifndef DECK_SCREEN_RECORD_H
#define DECK_SCREEN_RECORD_H

/* A deck-screen menu entry (ROM deck_screen_records, src/data/misc/card_list_sorts.json) */
struct DeckScreenRecord
{
    u8 flags;
    char name[67]; /* Shift-JIS, zero-padded */
    void *handler;
};
ASSERT_SIZE(DeckScreenRecord, 0x48);

extern const struct DeckScreenRecord deck_screen_records[];

#endif
