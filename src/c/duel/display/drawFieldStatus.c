#include "global.h"
#include "game/duel_tiles.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelProgress.h"
#include "structs/SysState.h"

void DrawFieldNumber(u32 position, u16 number, u8 digits, u16 palette, u16 padded, u8 priority);
void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);
s32 IsTimeWarningOn(s32 player, u32 time);
void DrawHandCount(u8 player);
void MoveFirstSpritesToBack(void);

#define DIGIT(number) OBJ_TILE((number) % 10 + DUEL_TILE_SMALL_DIGITS, 0, palette)

/* what lies around the field: the turn's number, the phase, whose turn it is, the timers and the numbers of cards in
   the hands */
void DrawFieldStatus(void) {
    if (!(u16)(DuelFieldState.flags & FIELD_COVERED)) {
        u16 turn = DUEL_FIELD->select.turn + 1;
        s32 i, j;

        if (turn > 999) turn = 999;
        DrawFieldNumber(SCREEN_POSITION(13, 36), turn, 3, 3, 0, 1);
        if (DuelProgress.phase_step > DUEL_STEP_OPENING && DUEL_FIELD->select.phase <= (u32)PHASE_END) {
            AddOamEntry(SCREEN_POSITION(0, DUEL_FIELD->select.phase * 8 + 48), OBJ_16x8,
                        (DUEL_FIELD->select.phase * 32 + DUEL_TILE_PHASE_LIT) |
                            (DUEL_FIELD->select.turn_player ? OBJ_TILE(0, 1, 6) : OBJ_TILE(0, 1, 4)));
        }
        for (i = 0; i < 2; i++)
            AddOamEntry(SCREEN_POSITION(0, i * 32 + 32), OBJ_16x32,
                        (i * 128 + DUEL_TILE_PHASE_BOARD) | OBJ_TILE(0, 1, 0));
        AddOamEntry(SCREEN_POSITION(16, 32), OBJ_8x16, OBJ_TILE(DUEL_TILE_PHASE_BOARD + 2, 1, 0));
        /* the arrows to the two players */
        AddFlippedOamEntry(SCREEN_POSITION(11, 72), OBJ_8x16,
                           DUEL_FIELD->select.turn_player ? OBJ_TILE(DUEL_TILE_TURN_POINTER, 1, 2)
                                                          : OBJ_TILE(DUEL_TILE_TURN_POINTER, 1, 0),
                           OBJ_ATTR1_VFLIP);
        AddOamEntry(SCREEN_POSITION(11, 55), OBJ_8x16,
                    DUEL_FIELD->select.turn_player ? OBJ_TILE(DUEL_TILE_TURN_POINTER, 1, 1)
                                                   : OBJ_TILE(DUEL_TILE_TURN_POINTER, 1, 2));
        for (i = 0; i < 2; i++) {
            u16 warning = IsTimeWarningOn(i, Duelist[i].timer);

            if ((SysState.keys_held & KEY_SELECT || SysState.duel_kind == DUEL_KIND_POOL || warning) &&
                !(DuelFieldState.flags & FIELD_MARKS_HIDDEN)) {
                u32 time = Duelist[i].timer;
                u16 hours = time / 3600;
                u16 minutes = time / 60 - hours * 60;
                u16 seconds = time % 60;
                s32 palette = 1;

                if (warning && HAS_BIT(SysState.frame_count, 2)) palette = 4;
                for (j = 0; j < 2; j++) {
                    if (j == 0) {
                        AddOamEntry(i == 1 ? SCREEN_POSITION(15, 20) : SCREEN_POSITION(15, 108), OBJ_8x8,
                                    OBJ_TILE(hours + DUEL_TILE_SMALL_DIGITS, 0, palette));
                    }
                    AddOamEntry(POSITION(27 - j * 5, i == 1 ? 20 : 108), OBJ_8x8, DIGIT(minutes));
                    AddOamEntry(POSITION(39 - j * 5, i == 1 ? 20 : 108), OBJ_8x8, DIGIT(seconds));
                    minutes /= 10;
                    seconds /= 10;
                }
                AddOamEntry(i == 1 ? SCREEN_POSITION(0, 16) : SCREEN_POSITION(0, 104), OBJ_32x16,
                            OBJ_TILE(DUEL_TILE_TIME, 1, 0));
                AddOamEntry(i == 1 ? SCREEN_POSITION(32, 16) : SCREEN_POSITION(32, 104), OBJ_32x16,
                            OBJ_TILE(DUEL_TILE_TIME_RIGHT, 1, 0));
            } else {
                AddOamEntry(i == 1 ? SCREEN_POSITION(0, 16) : SCREEN_POSITION(0, 104), OBJ_32x16,
                            OBJ_TILE(DUEL_TILE_TIME_BUTTON, 1, 0));
            }
        }
        for (i = 0; i < 2; i++) {
            s32 x = 224;

            if (DuelFieldState.cursor_row == 0 || DuelFieldState.cursor_row == 5) {
                x = 208;
                DrawHandCount(i);
            }
            AddOamEntry(POSITION(x, i == 1 ? 8 : 112), OBJ_32x16, OBJ_TILE(DUEL_TILE_HAND_COUNT, 1, 0));
        }
        if (DuelFieldState.flags & FIELD_CARD_AT_BACK) MoveFirstSpritesToBack();
    }
}
