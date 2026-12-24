#include "global.h"
#include "game/gfx.h"
#include "structs/PdaScreen.h"

void DrawRecordNumber(u16 number, u16 x, u16 y, u16);

/* draws the numbers of the PDA's duel record */
void DrawPdaDuelRecord(void) {
    s32 y;

    AddOamEntry(32 | 36 << 16, OBJ_16x16, OBJ_TILE(0x34E, 0, 14));
    DrawRecordNumber(PdaScreen.wins, 88, 36, 0);
    AddOamEntry(32 | 50 << 16, OBJ_16x16, OBJ_TILE(0x350, 0, 14));
    DrawRecordNumber(PdaScreen.losses, 88, 50, 0);
    AddOamEntry(32 | 64 << 16, OBJ_16x16, OBJ_TILE(0x352, 0, 14));
    DrawRecordNumber(PdaScreen.draws, 88, 64, 0);
    y = 90;
    if (PdaScreen.cards_collected > 999) DrawRecordNumber(100, 72, y, 0);
    else DrawRecordNumber(PdaScreen.cards_collected, 72, y, 1);
    AddOamEntry(72 | y << 16, OBJ_16x16, OBJ_TILE(0x354, 0, 14));
    y += 26;
    if (PdaScreen.timed_duels_cleared > 999) DrawRecordNumber(100, 72, y, 0);
    else DrawRecordNumber(PdaScreen.timed_duels_cleared, 72, y, 1);
    AddOamEntry(72 | y << 16, OBJ_16x16, OBJ_TILE(0x354, 0, 14));
}
