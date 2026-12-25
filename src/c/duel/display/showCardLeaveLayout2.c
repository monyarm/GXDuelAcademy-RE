#include "global.h"
#include "game/card_animation.h"
#include "structs/FieldPosition.h"

u16 PlaceToCursor(u32 place);
u8 ScrollViewToRow(u32 row);

/* CARD_ANIMATION_BREAK and CARD_ANIMATION_VANISH; 1 at the end */
s32 ShowCardLeaveLayout2(u8 animation) {
    u32 player = DuelState.screen_from.player;
    u32 zone = DuelState.screen_from.zone;
    u32 index = DuelState.screen_from.index;
    s32 sprite = FIELD_CARDS_C_VANISH;
    s32 kind;
    u16 x, y;

    if (animation == CARD_ANIMATION_BREAK) sprite = FIELD_CARDS_C_BREAK;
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
            LOAD_CARD_OBJECT(c, kind, 4,
                             FRAME_OBJ_PALETTE(DuelFieldState.scratch) |
                                 (kind == 4 ? OBJ_TILE_PALETTE(CARD_TILES, 0) : OBJ_TILE_PALETTE(0x1F0, 0)));
            SET_CARD_OBJECT_SPEED();
            ObjAnimeSetAnim(CARD_OBJECT, 0, 0);
            if (FieldView.moving) DuelFieldState.step = 1;
            else {
                DuelFieldState.step = 2;
                PLAY_CARD_LEAVE_SOUND(kind, FIELD_CARDS_C_BREAK, FIELD_CARDS_C_VANISH)
            }
            return 0;
        }
        case 1:
            if (!FieldView.moving) {
                PLAY_CARD_LEAVE_SOUND(kind, FIELD_CARDS_C_BREAK, FIELD_CARDS_C_VANISH)
                DuelFieldState.step++;
            }
            return 0;
        case 2:
            ObjAnimeDraw(CARD_OBJECT, POSITION(x, y), 0, 0);
            if ((u16)ObjAnimeUpdate(CARD_OBJECT)) return 0;
            break;
    }
    return 1;
}
