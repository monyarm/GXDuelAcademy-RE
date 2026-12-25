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

extern const void *const sprites_field_cards_b_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_b_layouts_table[];

#define OBJECT (&DuelFieldState.objects[1])

/* signed, unlike -= on a u16 */
static inline s16 Minus(s16 a, s32 b) {
    return a - b;
}

/* for duel screens 1 and 2; 1 at the end */
s32 ShowCardLeaveLayout0(u8 screen) {
    u32 player = DuelState.screen_from.player;
    u32 zone = DuelState.screen_from.zone;
    u32 index = DuelState.screen_from.index;
    s32 sprite = 26;
    s32 kind;
    u16 x, y;

    if (screen == 1) sprite = 23;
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
    if (kind == 26) x += 8;
    switch (DuelFieldState.step) {
        case 0:
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, sprites_field_cards_b_tiles_table[kind], 16, 4);
            ObjAnimeInit(
                OBJECT, sprites_field_cards_b_layouts_table[kind],
                0x2000000 |
                    (DuelFieldState.scratch == CARD_FRAME_TOKEN ? 0 : (DuelFieldState.scratch & 15) + 1),
                1);
            OBJECT->tiles_2d = 1;
            OBJECT->fixed_wait = 1;
            OBJECT->speed = 4 - SAVE_ANIMATION_SPEED;
            ObjAnimeSetAnim(OBJECT, 0, 0);
            switch (kind) {
                case 23:
                    PlaySfx(7);
                    break;
                case 26:
                    PlaySfx(6);
                    break;
            }
            DuelFieldState.frames = 0;
            DuelFieldState.step++;
            break;
        case 1: {
            u8 frames = DuelFieldState.frames++ / (4 - SAVE_ANIMATION_SPEED);

            if (kind == 26) y = Minus(y, frames * 3 - 12);
            ObjAnimeDraw(OBJECT, x | y << 16, 0, 0);
            if (!(u16)ObjAnimeUpdate(OBJECT)) return 1;
            break;
        }
        default:
            return 1;
    }
    return 0;
}
