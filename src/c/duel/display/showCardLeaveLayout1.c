#include "global.h"
#include "game/card_animation.h"
#include "structs/FieldPosition.h"

/* CARD_ANIMATION_BREAK and CARD_ANIMATION_VANISH; 1 at the end */
s32 ShowCardLeaveLayout1(u8 animation) {
    u32 player = DuelState.screen_from.player;
    u32 zone = DuelState.screen_from.zone;
    u32 index = DuelState.screen_from.index;
    s32 sprite = FIELD_CARDS_A_VANISH;
    s32 kind;
    u16 x, y;

    if (animation == CARD_ANIMATION_BREAK) sprite = FIELD_CARDS_A_BREAK;
    kind = sprite;
    x = field_positions_0[player][zone + index].x;
    y = field_positions_0[player][zone + index].y;
    if (player) {
        y -= 32;
        x -= 32;
    }
    switch (DuelFieldState.step) {
        case 0:
            LOAD_CARD_OBJECT(a, kind, 4,
                             OBJ_TILE_PALETTE(CARD_TILES, FRAME_OBJ_PALETTE(DuelFieldState.scratch)));
            SET_CARD_OBJECT_SPEED();
            ObjAnimeSetAnim(CARD_OBJECT, 0, 0);
            PLAY_CARD_LEAVE_SOUND(kind, FIELD_CARDS_A_BREAK, FIELD_CARDS_A_VANISH)
            DuelFieldState.step++;
            break;
        case 1:
            ObjAnimeDraw(CARD_OBJECT, POSITION(x, y), 0, 0);
            if (!ObjAnimeUpdate(CARD_OBJECT)) return 1;
            break;
        default:
            return 1;
    }
    return 0;
}
