#include "global.h"
#include "game/clamp.h"
#include "structs/SaveData.h"

#define COUNT_UP(count, max) \
    count++;                 \
    count = CLAMP(count, 0, max)

/* for the character's record and for the player's own, number 0 */
void CountDuelResult(u32 character, enum DuelStat result) {
    character = CLAMP(character, 1, 35);
    switch (result) {
        case DUEL_STAT_UNUSED_A:
            COUNT_UP(SaveData.characters[character].unused_A, 9999);
            COUNT_UP(SaveData.characters[0].unused_A, 49999);
            break;
        case DUEL_STAT_WINS:
            COUNT_UP(SaveData.characters[character].wins, 9999);
            COUNT_UP(SaveData.characters[0].wins, 49999);
            break;
        case DUEL_STAT_LOSSES:
            COUNT_UP(SaveData.characters[character].losses, 9999);
            COUNT_UP(SaveData.characters[0].losses, 49999);
            break;
        case DUEL_STAT_DRAWS:
            COUNT_UP(SaveData.characters[character].ties, 9999);
            COUNT_UP(SaveData.characters[0].ties, 49999);
            break;
    }
}
