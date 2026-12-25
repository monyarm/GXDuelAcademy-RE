#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

#define CARD          Duelist[player].cards[slot]
#define IN_MASK(pick) (mask & (pick) << owner * 16)

s32 LocationMatchesPickMask(s32 location, u32 mask) {
    s32 player = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    s32 where = CARD.zone;
    s32 owner = LOCATION_PLAYER(where);
    s32 zone = LOCATION_SLOT(where);
    u32 card = CARD.card;
    s32 face, position;

    if (location < 0) return 0;
    switch (zone) {
        case ZONE_HAND:
            if (IN_MASK(PICK_HAND)) return 1;
            return 0;
        case ZONE_MONSTER:
            if (!IN_MASK(PICK_MONSTER)) return 0;
            face = 0;
            position = 0;
            if (IN_MASK(PICK_FACE_UP)) face = CARD.face_up;
            if (IN_MASK(PICK_FACE_DOWN) && !CARD.face_up) face = 1;
            if (IN_MASK(PICK_DEFENSE) && CARD.defense_position) position = 1;
            if (IN_MASK(PICK_ATTACK) && !CARD.defense_position) position = 1;
            if (position && face) return 1;
            return 0;
        case ZONE_SPELL_TRAP:
        case ZONE_FIELD:
            if (!IN_MASK(PICK_SPELL_TRAP)) return 0;
            if (!CARD.face_up) {
                if (IN_MASK(PICK_FACE_DOWN_SPELL_TRAP)) return 1;
                return 0;
            }
            if (IN_MASK(PICK_SPELL_TRAP) == PICK_FACE_DOWN_SPELL_TRAP << owner * 16) return 0;
            switch (CARD_STATS_RACE(card_stats[card])) {
                case TYPE_SPELL:
                    if (IN_MASK(PICK_FACE_UP_SPELL)) return 1;
                    return 0;
                case TYPE_TRAP:
                    if (IN_MASK(PICK_FACE_UP_TRAP)) return 1;
                    return 0;
                default:
                    if (IN_MASK(PICK_FACE_UP_SPELL)) return 1;
                    return 0;
            }
    }
    return 0;
}
