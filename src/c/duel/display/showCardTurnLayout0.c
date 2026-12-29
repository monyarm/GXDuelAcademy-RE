#include "global.h"
#include "game/card_animation.h"
#include "game/card_turn.h"
#include "structs/FieldPosition.h"

u32 GetCardAtPlace(u16 place);
enum CardFrame GetCardFrame(s32 location);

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
    u8 from = from_defense * 2 | from_face_up;
    u8 to = to_defense * 2 | to_face_up;

    switch (DuelState.screen_substep) {
        case 0: {
            u8 frame;

            DuelFieldState.scratch = field_positions_3[player][zone + index].x;
            DuelFieldState.scratch_2 = field_positions_3[player][zone + index].y;
            switch (zone) {
                case ZONE_SPELL_TRAP:
                    switch (player) {
                        case 0:
                            sprite = FIELD_CARDS_B_TURN_SPELL_TRAP_0 + index;
                            rows = 4;
                            break;
                        case 1:
                            sprite = FIELD_CARDS_B_TURN_OPPONENT_SPELL_TRAP_0 - index;
                            rows = 2;
                            break;
                    }
                    break;
                case ZONE_MONSTER:
                    switch (player) {
                        case 0:
                            sprite = FIELD_CARDS_B_TURN_MONSTER_0 + index;
                            rows = 11;
                            if (index > 2) rows = 12;
                            break;
                        case 1:
                            sprite = FIELD_CARDS_B_TURN_OPPONENT_MONSTER_0 - index;
                            rows = 10;
                            if (index == 2 || index == 3) rows = 9;
                            break;
                    }
                    break;
                case ZONE_FIELD:
                    switch (player) {
                        case 0:
                            sprite = FIELD_CARDS_B_TURN_FIELD;
                            rows = 4;
                            break;
                        case 1:
                            sprite = FIELD_CARDS_B_TURN_OPPONENT_FIELD;
                            rows = 2;
                            break;
                    }
                    break;
                default:
                    return 1;
            }
            frame = GetCardFrame(GetCardAtPlace(PLACE(player, zone, index)));
            LOAD_CARD_OBJECT(b, sprite, rows, OBJ_TILE_PALETTE(CARD_TILES, FRAME_OBJ_PALETTE(frame)));
            SET_CARD_OBJECT_SPEED();
            START_CARD_TURN(CARD_OBJECT, from, to);
            ObjAnimeDraw(CARD_OBJECT, POSITION(DuelFieldState.scratch, DuelFieldState.scratch_2), 0, 0);
            DuelFieldState.frames = 0;
            PLAY_CARD_TURN_SOUND(from_face_up, to_face_up);
            DuelState.screen_substep++;
            break;
        }
        case 1:
            ObjAnimeDraw(CARD_OBJECT, POSITION(DuelFieldState.scratch, DuelFieldState.scratch_2), 0, 0);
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
