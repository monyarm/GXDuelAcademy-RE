#include "global.h"
#include "game/card_turn.h"
#include "structs/SpriteLayout.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/save.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/FieldPosition.h"
#include "structs/SaveData.h"

u32 GetCardAtPlace(u16 place);
s32 GetCardFrame(s32 location);

#define OBJECT (&DuelFieldState.objects[1])

extern const void *const sprites_field_cards_b_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_b_layouts_table[];

/* 1 at the end */
s32 ShowCardTurnLayout0(void) {
    u32 from_face_up = DuelState.screen_from.face_up;
    u32 from_defense = DuelState.screen_from.defense_position;
    u32 player = DuelState.screen_to.player;
    s32 zone = DuelState.screen_to.zone;
    s32 index = DuelState.screen_to.index;
    u32 to_face_up = DuelState.screen_to.face_up;
    u32 to_defense = DuelState.screen_to.defense_position;
    u8 sprite = 0;
    u8 rows = 0;
    u8 from = from_defense << 1 | from_face_up;
    u8 to = to_defense << 1 | to_face_up;

    switch (DuelState.screen_substep) {
        case 0: {
            u8 frame;

            DuelFieldState.scratch = field_positions_3[player][zone + index].x;
            DuelFieldState.scratch_2 = field_positions_3[player][zone + index].y;
            switch (zone) {
                case ZONE_SPELL_TRAP:
                    switch (player) {
                        case 0:
                            sprite = index + 16;
                            rows = 4;
                            break;
                        case 1:
                            sprite = 5 - index;
                            rows = 2;
                            break;
                    }
                    break;
                case ZONE_MONSTER:
                    switch (player) {
                        case 0:
                            sprite = index + 11;
                            rows = 11;
                            if (index > 2) rows = 12;
                            break;
                        case 1:
                            sprite = 10 - index;
                            rows = 10;
                            if (index == 2 || index == 3) rows = 9;
                            break;
                    }
                    break;
                case ZONE_FIELD:
                    switch (player) {
                        case 0:
                            sprite = 25;
                            rows = 4;
                            break;
                        case 1:
                            sprite = 24;
                            rows = 2;
                            break;
                    }
                    break;
                default:
                    return 1;
            }
            frame = GetCardFrame(GetCardAtPlace(player << 7 | zone | index << 8));
            LoadTiles2D((u8 *)&OBJ_VRAM + 0x4000, sprites_field_cards_b_tiles_table[sprite], 16, rows);
            ObjAnimeInit(OBJECT, sprites_field_cards_b_layouts_table[sprite],
                         0x2000000 | (frame == CARD_FRAME_TOKEN ? 0 : (frame & 15) + 1), 1);
            OBJECT->tiles_2d = 1;
            OBJECT->fixed_wait = 1;
            OBJECT->speed = 4 - SAVE_ANIMATION_SPEED;
            START_CARD_TURN(OBJECT, from, to);
            ObjAnimeDraw(OBJECT, DuelFieldState.scratch | DuelFieldState.scratch_2 << 16, 0, 0);
            DuelFieldState.frames = 0;
            PLAY_CARD_TURN_SOUND(from_face_up, to_face_up);
            DuelState.screen_substep++;
            break;
        }
        case 1:
            ObjAnimeDraw(OBJECT, DuelFieldState.scratch | DuelFieldState.scratch_2 << 16, 0, 0);
            if (!(u16)ObjAnimeUpdate(OBJECT)) {
                DuelFieldState.frames = 0;
                DuelState.screen_substep++;
            }
            break;
        default:
            return 1;
    }
    return 0;
}
