#include "global.h"
#include "structs/SpriteLayout.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/save.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/FieldPosition.h"
#include "structs/FieldView.h"
#include "structs/SaveData.h"

extern const void *const sprites_field_cards_c_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_c_layouts_table[];
u16 PlaceToCursor(u32 place);
u8 ScrollViewToRow(u32 row);

#define OBJECT (&DuelFieldState.objects[1])

#define PLAY_LEAVE_SOUND(kind) \
    switch (kind) {            \
        case 4:                \
            PlaySfx(7);        \
            break;             \
        case 5:                \
            PlaySfx(6);        \
            break;             \
    }

/* for duel screens 1 and 2; 1 at the end */
s32 ShowCardLeaveLayout2(u8 screen) {
    u32 player = DuelState.screen_from.player;
    u32 zone = DuelState.screen_from.zone;
    u32 index = DuelState.screen_from.index;
    s32 sprite = 5;
    s32 kind;
    u16 x, y;

    if (screen == 1) sprite = 4;
    /* in its own block, which the register allocation of the original needs */
    do {
        kind = sprite;
    } while (0);
    x = field_positions_7[player][zone + index].x;
    y = field_positions_7[player][zone + index].y;
    if (player) {
        x -= 32;
        y -= 32;
    }
    if (FieldView.view == FIELD_VIEW_MIDDLE) {
        switch (player) {
            case 0:
                y += 32;
                break;
            case 1:
                y -= 48;
                break;
        }
    }
    switch (DuelFieldState.step) {
        case 0: {
            u8 view = ScrollViewToRow(CURSOR_ROW(PlaceToCursor(PLACE(player, zone, index))));

            if (view) FieldView.view = view;
            LoadTiles2D(OBJ_TILE_ADDRESS(0x200), sprites_field_cards_c_tiles_table[kind], 16, 4);
            ObjAnimeInit(OBJECT, sprites_field_cards_c_layouts_table[kind],
                         FRAME_OBJ_PALETTE(DuelFieldState.scratch) |
                             (kind == 4 ? OBJ_TILE_PALETTE(0x200, 0) : OBJ_TILE_PALETTE(0x1F0, 0)),
                         1);
            OBJECT->tiles_2d = 1;
            OBJECT->fixed_wait = 1;
            OBJECT->speed = 4 - SAVE_ANIMATION_SPEED;
            ObjAnimeSetAnim(OBJECT, 0, 0);
            if (FieldView.moving) DuelFieldState.step = 1;
            else {
                DuelFieldState.step = 2;
                PLAY_LEAVE_SOUND(kind)
            }
            return 0;
        }
        case 1:
            if (!FieldView.moving) {
                PLAY_LEAVE_SOUND(kind)
                DuelFieldState.step++;
            }
            return 0;
        case 2:
            ObjAnimeDraw(OBJECT, POSITION(x, y), 0, 0);
            if ((u16)ObjAnimeUpdate(OBJECT)) return 0;
            break;
    }
    return 1;
}
