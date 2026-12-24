#include "global.h"
#include "structs/SaveData.h"

/* one of the numbers kept about the duels against a character */
u32 GetDuelStatByType(u32 character, u32 kind) {
    if (character > 35) character = 35;
    switch (kind) {
        case DUEL_STAT_UNK_A:
            return SaveData.characters[character].unk_A;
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
