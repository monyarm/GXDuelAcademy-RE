#ifndef DECK_SCREEN_RECORD_H
#define DECK_SCREEN_RECORD_H

/* A deck-screen menu entry (ROM deck_screen_records, src/asm/data/rom/D_097EF8AC.S) */
struct DeckScreenRecord
{
    u8 flags;
    char name[67];          /* Shift-JIS, zero-padded */
    void *handler;
}; /* size 0x48 */

extern const struct DeckScreenRecord deck_screen_records[];

#endif
