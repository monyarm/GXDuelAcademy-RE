#include "global.h"
#include "game/gfx.h"
#include "structs/PdaScreen.h"

void DrawRecordNumber(u16 number, u16 x, u16 y, u16);

void DrawPdaDuelRecord(void) {
    s32 y;

    AddOamEntry(POSITION(32, 36), OBJ_16x16, OBJ_TILE(0x34E, 0, 14));
    DrawRecordNumber(PdaScreen.wins, 88, 36, 0);
    AddOamEntry(POSITION(32, 50), OBJ_16x16, OBJ_TILE(0x350, 0, 14));
    DrawRecordNumber(PdaScreen.losses, 88, 50, 0);
    AddOamEntry(POSITION(32, 64), OBJ_16x16, OBJ_TILE(0x352, 0, 14));
    DrawRecordNumber(PdaScreen.draws, 88, 64, 0);
    y = 90;
    if (PdaScreen.cards_collected > 999) DrawRecordNumber(100, 72, y, 0);
    else DrawRecordNumber(PdaScreen.cards_collected, 72, y, 1);
    AddOamEntry(POSITION(72, y), OBJ_16x16, OBJ_TILE(0x354, 0, 14));
    y += 26;
    if (PdaScreen.exam_questions_right > 999) DrawRecordNumber(100, 72, y, 0);
    else DrawRecordNumber(PdaScreen.exam_questions_right, 72, y, 1);
    AddOamEntry(POSITION(72, y), OBJ_16x16, OBJ_TILE(0x354, 0, 14));
}
