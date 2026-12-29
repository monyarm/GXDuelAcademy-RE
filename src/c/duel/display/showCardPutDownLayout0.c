#include "global.h"
#include "game/card_animation.h"
#include "structs/FieldPosition.h"

u32 GetCardAtPlace(u16 place);
enum CardFrame GetCardFrame(s32 location);

/* the field seen from the side; 1 at the end */
s32 ShowCardPutDownLayout0(void) {
    u32 player = DuelState.screen_to.player;
    u32 zone = DuelState.screen_to.zone;
    u32 index = DuelState.screen_to.index;
    u16 x = field_positions_3[player][zone + index].x;
    s16 y = field_positions_3[player][zone + index].y;

    x += 8;

    switch (DuelState.screen_substep) {
        case 0: {
            u8 frame = GetCardFrame(GetCardAtPlace(PLACE(player, zone, index)));

            LOAD_CARD_OBJECT(b, FIELD_CARDS_B_VANISH, 4,
                             OBJ_TILE_PALETTE(CARD_TILES, FRAME_OBJ_PALETTE(frame)));
            CARD_OBJECT->reverse = 1;
            SET_CARD_OBJECT_SPEED();
            ObjAnimeSetAnim(CARD_OBJECT, 0, 0);
            DuelFieldState.frames = 0;
            DuelState.screen_substep++;
            PlaySfx(SOUND_CARD_ACTIVATE);
            break;
        }
        case 1: {
            u8 frames = DuelFieldState.frames++ / (4 - SAVE_ANIMATION_SPEED);
            s32 bounce = frames * 3 + 0xFFF4;
            s32 top = y;

            top += bounce;
            ObjAnimeDraw(CARD_OBJECT, POSITION(x, top), 0, 0);
            if (!ObjAnimeUpdate(CARD_OBJECT)) return 1;
            break;
        }
    }
    return 0;
}
