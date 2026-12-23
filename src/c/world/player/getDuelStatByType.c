#include "global.h"
#include "structs/SaveData.h"

/* one of the numbers kept about the duels against a character */
u32 GetDuelStatByType(u32 character, u32 kind) {
    if (character > 35) character = 35;
    switch (kind) {
        case 0:
            return SaveData.characters[character].unk_A;
        case 1:
            return SaveData.characters[character].wins;
        case 2:
            return SaveData.characters[character].losses;
        case 3:
            return SaveData.characters[character].ties;
        case 6:
            return SaveData.characters[character].wins + SaveData.characters[character].losses +
                   SaveData.characters[character].ties;
        default:
            return 0;
    }
}
