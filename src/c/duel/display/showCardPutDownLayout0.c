#include "global.h"
#include "structs/SpriteLayout.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/save.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/FieldPosition.h"
#include "structs/SaveData.h"

u32 GetCardAtPlace(u16 place);
u16 GetCardFrame(s32 location);
extern const struct FieldPosition field_positions_3[2][15];
extern const void *const sprites_field_cards_b_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_b_layouts_table[];

#define CARD_FRAME_TOKEN 7
#define OBJECT           (&DuelFieldState.screen_object)

/* a card is put down on its place of the field seen from the side; returns 1 at the end */
s32 ShowCardPutDownLayout0(void) {
    u32 player = DuelState.screen_to.player;
    u32 zone = DuelState.screen_to.zone;
    u32 index = DuelState.screen_to.index;
    u16 x = field_positions_3[player][zone + index].x;
    s16 y = field_positions_3[player][zone + index].y;

    x += 8;

    switch (DuelState.screen_substep) {
        case 0: {
            u8 frame = GetCardFrame(GetCardAtPlace(player << 7 | zone | index << 8));

            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, sprites_field_cards_b_tiles_table[26], 16, 4);
            ObjAnimeInit(OBJECT, sprites_field_cards_b_layouts_table[26],
                         0x2000000 | (frame == CARD_FRAME_TOKEN ? 0 : (frame & 15) + 1), 1);
            OBJECT->tiles_2d = 1;
            OBJECT->fixed_wait = 1;
            OBJECT->reverse = 1;
            OBJECT->speed = 4 - SAVE_ANIMATION_SPEED;
            ObjAnimeSetAnim(OBJECT, 0, 0);
            DuelFieldState.unk_6 = 0;
            DuelState.screen_substep++;
            PlaySfx(13);
            break;
        }
        case 1: {
            u8 frames = DuelFieldState.unk_6++ / (4 - SAVE_ANIMATION_SPEED);
            s32 bounce = frames * 3 + 0xFFF4;
            s32 top = y;

            top += bounce;
            ObjAnimeDraw(OBJECT, x | top << 16, 0, 0);
            if (!ObjAnimeUpdate(OBJECT)) return 1;
            break;
        }
    }
    return 0;
}
