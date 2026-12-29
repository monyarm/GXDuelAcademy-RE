#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

u32 GetDuelStatByType(u32 character, enum DuelStat kind) {
    if (character > CHARACTER_PROCTOR) character = CHARACTER_PROCTOR;
    switch (kind) {
        case DUEL_STAT_UNUSED_A:
            return SaveData.characters[character].unused_A;
        case DUEL_STAT_WINS:
            return SaveData.characters[character].wins;
        case DUEL_STAT_LOSSES:
            return SaveData.characters[character].losses;
        case DUEL_STAT_DRAWS:
            return SaveData.characters[character].ties;
        case DUEL_STAT_DUELS:
            return SaveData.characters[character].wins + SaveData.characters[character].losses +
                   SaveData.characters[character].ties;
        default:
            return 0;
    }
}
