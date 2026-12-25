#ifndef DECK_SCREEN_RECORD_H
#define DECK_SCREEN_RECORD_H

#include "structs/SysState.h"

/* A deck-screen menu entry (ROM deck_screen_records, src/data/misc/card_list_sorts.json) */
struct DeckScreenRecord
{
    u8 number_count; /* the numbers one can choose for it; 0 if it takes none */
    char name[67];   /* Shift-JIS, zero-padded */
    ScreenFunc screen;
};
ASSERT_SIZE(DeckScreenRecord, 0x48);

/* the chosen entry of the debug menu */
struct CurrentDeckScreen
{
    u16 row;
    u8 number;
};

extern const struct DeckScreenRecord deck_screen_records[];
extern struct CurrentDeckScreen CurrentDeckScreen;

#endif
