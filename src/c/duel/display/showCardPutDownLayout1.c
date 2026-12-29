#include "global.h"
#include "game/card_animation.h"
#include "structs/FieldPosition.h"

/* returns a u8 in game/field.h, but this function takes the whole word */
u32 GetCardAtPlace(u16 place);
enum CardFrame GetCardFrame(s32 location);

/* 1 at the end */
s32 ShowCardPutDownLayout1(void) {
    u32 player = DuelState.screen_to.player;
    u32 zone = DuelState.screen_to.zone;
    u32 index = DuelState.screen_to.index;
    u16 x = field_positions_0[player][zone + index].x;
    u16 y = field_positions_0[player][zone + index].y;

    if (player) {
        y -= 32;
        x -= 32;
    }
    switch (DuelState.screen_substep) {
        case 0: {
            u8 frame = GetCardFrame(GetCardAtPlace(PLACE(player, zone, index)));

            LOAD_CARD_OBJECT(a, FIELD_CARDS_A_VANISH, 4,
                             OBJ_TILE_PALETTE(CARD_TILES, FRAME_OBJ_PALETTE(frame)));
            CARD_OBJECT->reverse = 1;
            SET_CARD_OBJECT_SPEED();
            ObjAnimeSetAnim(CARD_OBJECT, 0, 0);
            DuelFieldState.frames = 0;
            DuelState.screen_substep++;
            PlaySfx(SOUND_CARD_ACTIVATE);
            break;
        }
        case 1:
            ObjAnimeDraw(CARD_OBJECT, POSITION(x, y), 0, 0);
            if (!(u16)ObjAnimeUpdate(CARD_OBJECT)) return 1;
            break;
    }
    return 0;
}
