#include "global.h"
#include "game/card_animation.h"
#include "structs/FieldPosition.h"

/* signed, unlike -= on a u16 */
static inline s16 Minus(s16 a, s32 b) {
    return a - b;
}

/* CARD_ANIMATION_BREAK and CARD_ANIMATION_VANISH; 1 at the end */
s32 ShowCardLeaveLayout0(u8 animation) {
    u32 player = DuelState.screen_from.player;
    enum Zone zone = DuelState.screen_from.zone;
    u32 index = DuelState.screen_from.index;
    s32 sprite = FIELD_CARDS_B_VANISH;
    enum FieldCardsB kind;
    u16 x, y;

    if (animation == CARD_ANIMATION_BREAK) sprite = FIELD_CARDS_B_BREAK;
    kind = sprite;
    x = field_positions_3[player][zone + index].x;
    y = field_positions_3[player][zone + index].y;
    switch (zone) {
        case ZONE_SPELL_TRAP:
            switch (player) {
                case 0:
                    if (index == 2) y += 4;
                    else y -= 4;
                    break;
                case 1:
                    x -= 8;
                    y -= 8;
                    break;
            }
            break;
        case ZONE_FIELD:
            x = Minus(x, player * 2 + 4);
            y = Minus(y, player * 2 + 12);
            break;
    }
    if (kind == FIELD_CARDS_B_VANISH) x += 8;
    switch (DuelFieldState.step) {
        case 0:
            LOAD_CARD_OBJECT(b, kind, 4,
                             OBJ_TILE_PALETTE(CARD_TILES, FRAME_OBJ_PALETTE(DuelFieldState.scratch)));
            SET_CARD_OBJECT_SPEED();
            ObjAnimeSetAnim(CARD_OBJECT, 0, 0);
            PLAY_CARD_LEAVE_SOUND(kind, FIELD_CARDS_B_BREAK, FIELD_CARDS_B_VANISH)
            DuelFieldState.frames = 0;
            DuelFieldState.step++;
            break;
        case 1: {
            u8 frames = DuelFieldState.frames++ / (4 - SAVE_ANIMATION_SPEED);

            if (kind == FIELD_CARDS_B_VANISH) y = Minus(y, frames * 3 - 12);
            ObjAnimeDraw(CARD_OBJECT, POSITION(x, y), 0, 0);
            if (!(u16)ObjAnimeUpdate(CARD_OBJECT)) return 1;
            break;
        }
        default:
            return 1;
    }
    return 0;
}
