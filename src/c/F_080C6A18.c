#include "global.h"
#include "game/gfx.h"
#include "structs/PdaScreen.h"

void DrawRecordNumber(u16 number, u16 x, u16 y, u16);

/* draws the numbers of the PDA's duel record */
void F_080C6A18(void) {
    s32 y;

    AddOamEntry(32 | 36 << 16, OBJ_16x16, OBJ_TILE(0x34E, 0, 14));
    DrawRecordNumber(PdaScreen.unk_6, 88, 36, 0);
    AddOamEntry(32 | 50 << 16, OBJ_16x16, OBJ_TILE(0x350, 0, 14));
    DrawRecordNumber(PdaScreen.unk_8, 88, 50, 0);
    AddOamEntry(32 | 64 << 16, OBJ_16x16, OBJ_TILE(0x352, 0, 14));
    DrawRecordNumber(PdaScreen.unk_A, 88, 64, 0);
    y = 90;
    if (PdaScreen.unk_C > 999) DrawRecordNumber(100, 72, y, 0);
    else DrawRecordNumber(PdaScreen.unk_C, 72, y, 1);
    AddOamEntry(72 | y << 16, OBJ_16x16, OBJ_TILE(0x354, 0, 14));
    y += 26;
    if (PdaScreen.unk_E > 999) DrawRecordNumber(100, 72, y, 0);
    else DrawRecordNumber(PdaScreen.unk_E, 72, y, 1);
    AddOamEntry(72 | y << 16, OBJ_16x16, OBJ_TILE(0x354, 0, 14));
}
