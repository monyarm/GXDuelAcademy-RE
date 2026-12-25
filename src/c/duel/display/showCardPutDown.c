#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/save.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/FieldPosition.h"
#include "structs/SaveData.h"
#include "structs/SpriteLayout.h"

/* returns a u8 in game/field.h, but this function takes the whole word */
u32 GetCardAtPlace(u16 place);
u16 GetCardFrame(s32 location);

extern const void *const sprites_field_cards_a_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_a_layouts_table[];

#define OBJECT (&DuelFieldState.objects[1])

/* 1 at the end */
s32 ShowCardPutDown(void) {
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

            LoadTiles2D(OBJ_TILE_ADDRESS(0x200), sprites_field_cards_a_tiles_table[5], 16, 4);
            ObjAnimeInit(OBJECT, sprites_field_cards_a_layouts_table[5],
                         OBJ_TILE_PALETTE(0x200, FRAME_OBJ_PALETTE(frame)), 1);
            OBJECT->tiles_2d = 1;
            OBJECT->fixed_wait = 1;
            OBJECT->reverse = 1;
            OBJECT->speed = 4 - SAVE_ANIMATION_SPEED;
            ObjAnimeSetAnim(OBJECT, 0, 0);
            DuelFieldState.frames = 0;
            DuelState.screen_substep++;
            PlaySfx(13);
            break;
        }
        case 1:
            ObjAnimeDraw(OBJECT, POSITION(x, y), 0, 0);
            if (!(u16)ObjAnimeUpdate(OBJECT)) return 1;
            break;
    }
    return 0;
}
