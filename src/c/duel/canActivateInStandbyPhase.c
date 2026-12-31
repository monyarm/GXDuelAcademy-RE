#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
u16 CanActivateOnEvent(u32 player, u32 location, u16 event);

/* of the function's locals */
#define IS_ACTIVE      (face_up && !TestCardFlagAt(location, CARD_FLAG_NEGATED))
#define IS_OWNERS_TURN (owner == DUEL_FIELD->select.turn_player)
#define IS_OTHERS_TURN (owner == 1 - DUEL_FIELD->select.turn_player)

/* the cards whose effect applies in a Standby Phase by itself */
s32 CanActivateInStandbyPhase(u32 player, s32 location) {
    s32 owner = (LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT) >> 7;
    s32 zone = PLACE_ZONE(LOCATION_CARD(location).zone);
    u16 card = LOCATION_CARD(location).card;
    s32 face_up = LOCATION_CARD(location).face_up;
    s32 defense_position = LOCATION_CARD(location).defense_position;
    u16 target = LOCATION_CARD(location).link_target;

    switch (card_number_to_id[card]) {
        case CARD_MASK_OF_THE_ACCURSED:
        case CARD_MASK_OF_DISPEL:
            if ((LOCATION_CARD(location).zone & LOCATION_PLAYER_BIT) >> 7 == DUEL_FIELD->select.turn_player &&
                zone == ZONE_SPELL_TRAP && IS_ACTIVE)
                return 1;
            return 0;
        case CARD_BURNING_LAND:
            if (zone == ZONE_SPELL_TRAP && IS_ACTIVE) return 1;
            return 0;
        case CARD_BLAST_SPHERE:
        case CARD_SNATCH_STEAL:
        case CARD_KISEITAI:
            if (PLACE_ZONE(LOCATION_CARD(target).zone) == ZONE_MONSTER && zone == ZONE_SPELL_TRAP &&
                IS_OTHERS_TURN && IS_ACTIVE)
                return 1;
            return 0;
        case CARD_MINOR_GOBLIN_OFFICIAL:
            if (zone == ZONE_SPELL_TRAP && IS_OTHERS_TURN && IS_ACTIVE) return 1;
            return 0;
        case CARD_AQUA_SPIRIT:
            if (zone != ZONE_MONSTER) return 0;
            if (!IS_OTHERS_TURN) return 0;
            if (!face_up) return 0;
            return CanActivateOnEvent(player, location, STANDBY_PHASE);
        case CARD_SPIRIT_OF_THE_BREEZE:
            if (IS_OWNERS_TURN && zone == ZONE_MONSTER && face_up && !defense_position) return 1;
            return 0;
        case CARD_DANCING_FAIRY:
            if (IS_OWNERS_TURN && zone == ZONE_MONSTER && face_up && defense_position) return 1;
            return 0;
        case CARD_CURE_MERMAID:
        case CARD_LAVA_GOLEM:
        case CARD_LEGENDARY_FIEND:
        case CARD_BALLOON_LIZARD:
        case CARD_BOWGANIAN:
        case CARD_EXODIA_NECROSS:
        case CARD_WHITE_MAGICIAN_PIKERU:
        case CARD_EBON_MAGICIAN_CURRAN:
            if (IS_OWNERS_TURN && zone == ZONE_MONSTER && face_up) return 1;
            return 0;
        case CARD_BLIND_DESTRUCTION:
        case CARD_GRAVEROBBERS_RETRIBUTION:
        case CARD_WAVE_MOTION_CANNON:
        case CARD_NEEDLE_WALL:
        case CARD_NIGHTMARE_WHEEL:
        case CARD_BOTTOMLESS_SHIFTING_SAND:
        case CARD_DARK_SNAKE_SYNDROME:
        case CARD_DANGEROUS_MACHINE_TYPE_6:
            if (zone == ZONE_SPELL_TRAP && IS_OWNERS_TURN && IS_ACTIVE) return 1;
            return 0;
    }
    return 0;
}
