#include "global.h"
#include "game/card_animation.h"
#include "game/card_turn.h"
#include "structs/FieldPosition.h"

u32 GetCardAtPlace(u16 place);
s32 GetCardFrame(s32 location);
u16 PlaceToCursor(u16 place);
u8 ScrollViewToRow(u8 row);
u32 ScrollFieldView(void);

/* first brings the card into view; 1 at the end */
s32 ShowCardTurnLayout2(void) {
    u32 from_player = DuelState.screen_from.player;
    u32 from_zone = DuelState.screen_from.zone;
    u32 from_index = DuelState.screen_from.index;
    u32 from_face_up = DuelState.screen_from.face_up;
    u32 from_defense = DuelState.screen_from.defense_position;
    u32 player = DuelState.screen_to.player;
    s32 zone = DuelState.screen_to.zone;
    s32 index = DuelState.screen_to.index;
    u32 to_face_up = DuelState.screen_to.face_up;
    u32 to_defense = DuelState.screen_to.defense_position;
    u8 from = from_defense << 1 | from_face_up;
    u8 to = to_defense << 1 | to_face_up;
    u8 flips = player ? 3 : 0;

    switch (DuelState.screen_substep) {
        case 0: {
            u8 view = ScrollViewToRow(PlaceToCursor((from_player << 7 & LOCATION_PLAYER_BIT) |
                                                    (from_zone & 127) | from_index << 8) >>
                                      8);

            if (view) FieldView.view = view;
            if (FieldView.moving) DuelState.screen_substep = 1;
            else DuelState.screen_substep = 2;
            return 0;
        }
        case 1:
            if (ScrollFieldView()) DuelState.screen_substep++;
            return 0;
        case 2: {
            u8 location;

            DuelFieldState.scratch = field_positions_7[player][zone + index].x;
            DuelFieldState.scratch_2 = field_positions_7[player][zone + index].y;
            location = GetCardAtPlace(PLACE(player, zone, index));
            if (FieldView.view == FIELD_VIEW_MIDDLE) {
                switch (zone) {
                    case ZONE_MONSTER:
                    case ZONE_FIELD:
                        if (player) DuelFieldState.scratch_2 -= 48;
                        else DuelFieldState.scratch_2 += 32;
                        break;
                }
            }
            switch (zone) {
                case ZONE_MONSTER:
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                    break;
                default:
                    return 1;
            }
            LOAD_CARD_OBJECT(c, 1, 14,
                             OBJ_TILE_PALETTE(CARD_TILES, GetCardFrame(location) == CARD_FRAME_TOKEN
                                                              ? 0
                                                              : ((u16)GetCardFrame(location) & 15) + 1));
            SET_CARD_OBJECT_SPEED();
            START_CARD_TURN(CARD_OBJECT, from, to);
            ObjAnimeDrawFlipped(CARD_OBJECT, POSITION(DuelFieldState.scratch, DuelFieldState.scratch_2),
                                flips, 0);
            DuelFieldState.frames = 0;
            PLAY_CARD_TURN_SOUND(from_face_up, to_face_up);
            DuelState.screen_substep++;
            return 0;
        }
        case 3:
            ObjAnimeDrawFlipped(CARD_OBJECT, POSITION(DuelFieldState.scratch, DuelFieldState.scratch_2),
                                flips, 0);
            if (!(u16)ObjAnimeUpdate(CARD_OBJECT)) {
                DuelFieldState.frames = 0;
                DuelState.screen_substep++;
            }
            return 0;
    }
    return 1;
}
