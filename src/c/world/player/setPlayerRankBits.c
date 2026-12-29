#include "global.h"
#include "characters.h"
#include "flags.h"
#include "structs/SaveData.h"
void SetPlayerDormFlags(enum Dorm dorm);
u16 GetFlag(enum Flag flag);
void UpdateHeadChecksum(void);

/* Jasmine and Mindy are known from rank 2 on, once flag 13 is set */
void SetPlayerRankBits(u32 rank, u16 set_dorm) {
    if (set_dorm == 1 && RANK_BELOW(rank, RANK_AVERAGE_DUELIST)) SetPlayerDormFlags(0);
    if (RANK_AT_LEAST(rank, RANK_PRINCE_OF_GAMES) && GetFlag(FLAG_BEAT_OBELISK_QUEENS) == 1) {
        SaveData.characters[CHARACTER_JASMINE].present = 1;
        SaveData.characters[CHARACTER_MINDY].present = 1;
        SaveData.characters[CHARACTER_JASMINE].met = 1;
        SaveData.characters[CHARACTER_MINDY].met = 1;
    } else {
        SaveData.characters[CHARACTER_JASMINE].present = 0;
        SaveData.characters[CHARACTER_MINDY].present = 0;
        SaveData.characters[CHARACTER_JASMINE].met = 0;
        SaveData.characters[CHARACTER_MINDY].met = 0;
    }
    SaveData.player.rank = rank;
    UpdateHeadChecksum();
}
