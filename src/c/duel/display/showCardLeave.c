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

extern const struct FieldPosition field_positions_0[2][15];
extern const void *const sprites_field_cards_a_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_a_layouts_table[];

#define CARD_FRAME_TOKEN 7
#define OBJECT           (&DuelFieldState.screen_object)

/* a card leaves its place of the field, for duel screens 1 and 2; returns 1 at the end */
s32 ShowCardLeave(u8 screen) {
    u32 player = DuelState.screen_from.player;
    u32 zone = DuelState.screen_from.zone;
    u32 index = DuelState.screen_from.index;
    s32 sprite = 5;
    s32 kind;
    u16 x, y;

    if (screen == 1) sprite = 4;
    kind = sprite;
    x = field_positions_0[player][zone + index].x;
    y = field_positions_0[player][zone + index].y;
    if (player) {
        y -= 32;
        x -= 32;
    }
    switch (DuelFieldState.step) {
        case 0:
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, sprites_field_cards_a_tiles_table[kind], 16, 4);
            ObjAnimeInit(OBJECT, sprites_field_cards_a_layouts_table[kind],
                         0x2000000 |
                             (DuelFieldState.unk_A == CARD_FRAME_TOKEN ? 0 : (DuelFieldState.unk_A & 15) + 1),
                         1);
            OBJECT->tiles_2d = 1;
            OBJECT->fixed_wait = 1;
            OBJECT->speed = 4 - SAVE_ANIMATION_SPEED;
            ObjAnimeSetAnim(OBJECT, 0, 0);
            switch (kind) {
                case 4:
                    PlaySfx(7);
                    break;
                case 5:
                    PlaySfx(6);
                    break;
            }
            DuelFieldState.step++;
            break;
        case 1:
            ObjAnimeDraw(OBJECT, x | y << 16, 0, 0);
            if (!ObjAnimeUpdate(OBJECT)) return 1;
            break;
        default:
            return 1;
    }
    return 0;
}
