#include "global.h"
#include "game/card_animation.h"
#include "game/card_turn.h"
#include "structs/FieldPosition.h"

u32 GetCardAtPlace(u16 place);
enum CardFrame GetCardFrame(s32 location);

/* 1 at the end */
s32 ShowCardTurnLayout1(void) {
    u32 from_face_up = DuelState.screen_from.face_up;
    u32 from_defense = DuelState.screen_from.defense_position;
    u32 player = DuelState.screen_to.player;
    s32 zone = DuelState.screen_to.zone;
    s32 index = DuelState.screen_to.index;
    u32 to_face_up = DuelState.screen_to.face_up;
    u32 to_defense = DuelState.screen_to.defense_position;
    u8 from = from_defense * 2 | from_face_up;
    u8 to = to_defense * 2 | to_face_up;
    u8 flips = player ? 3 : 0;

    switch (DuelState.screen_substep) {
        case 0: {
            u8 location;

            DuelFieldState.scratch = field_positions_0[player][zone + index].x;
            DuelFieldState.scratch_2 = field_positions_0[player][zone + index].y;
            location = GetCardAtPlace(PLACE(player, zone, index));
            RETURN_UNLESS_ON_FIELD(zone)
            LOAD_CARD_OBJECT(a, FIELD_CARDS_A_TURN, 10,
                             OBJ_TILE_PALETTE(CARD_TILES, TURNING_CARD_PALETTE(location)));
            SET_CARD_OBJECT_SPEED();
            START_CARD_TURN(CARD_OBJECT, from, to);
            DRAW_TURNING_CARD(flips);
            DuelFieldState.frames = 0;
            PLAY_CARD_TURN_SOUND(from_face_up, to_face_up);
            DuelState.screen_substep++;
            break;
        }
        case 1:
            DRAW_TURNING_CARD(flips);
            if (!(u16)ObjAnimeUpdate(CARD_OBJECT)) {
                DuelFieldState.frames = 0;
                DuelState.screen_substep++;
            }
            break;
        default:
            return 1;
    }
    return 0;
}
