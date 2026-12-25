#include "global.h"
#include "audio_ids.h"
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

u32 GetCardAtPlace(u16 place);
u16 GetCardFrame(s32 location);
u16 PlaceToCursor(u16 place);
u8 ScrollViewToRow(u32 row);
extern const void *const sprites_field_cards_c_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_c_layouts_table[];

#define OBJECT (&DuelFieldState.objects[1])

/* first brings the zone into view; 1 at the end */
s32 ShowCardPutDownLayout2(void) {
    u32 player = DuelState.screen_to.player;
    u32 zone = DuelState.screen_to.zone;
    u32 index = DuelState.screen_to.index;
    u16 x = field_positions_7[player][zone + index].x;
    u16 y = field_positions_7[player][zone + index].y;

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
    switch (DuelState.screen_substep) {
        case 0: {
            u16 place = player << 7 | zone | index << 8;
            u8 view = ScrollViewToRow(PlaceToCursor(place) >> 8);
            u8 frame;

            if (view) FieldView.view = view;
            frame = GetCardFrame(GetCardAtPlace(place));
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, sprites_field_cards_c_tiles_table[5], 16, 4);
            ObjAnimeInit(OBJECT, sprites_field_cards_c_layouts_table[5],
                         0x1F00000 | (frame == CARD_FRAME_TOKEN ? 0 : (frame & 15) + 1), 1);
            OBJECT->tiles_2d = 1;
            OBJECT->fixed_wait = 1;
            OBJECT->reverse = 1;
            OBJECT->speed = 4 - SAVE_ANIMATION_SPEED;
            ObjAnimeSetAnim(OBJECT, 0, 0);
            DuelFieldState.frames = 0;
            if (FieldView.moving) DuelState.screen_substep = 1;
            else {
                DuelState.screen_substep = 2;
                PlaySfx(SOUND_CARD_ACTIVATE);
            }
            break;
        }
        case 1:
            if (!FieldView.moving) {
                DuelState.screen_substep++;
                PlaySfx(SOUND_CARD_ACTIVATE);
            }
            break;
        case 2:
            ObjAnimeDraw(OBJECT, x | y << 16, 0, 0);
            if (!(u16)ObjAnimeUpdate(OBJECT)) return 1;
            break;
    }
    return 0;
}
