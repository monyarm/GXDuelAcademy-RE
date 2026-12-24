#include "global.h"
#include "characters.h"
#include "flags.h"
#include "structs/SaveData.h"
void SetPlayerDormFlags(u32 dorm);
u16 GetFlag(u32 flag);
void UpdateHeadChecksum(void);

/* Jasmine and Mindy are known from rank 2 on, once flag 13 is set */
void SetPlayerRankBits(u32 rank, u16 set_dorm) {
    if (set_dorm == 1 && rank > 10) SetPlayerDormFlags(0);
    if (rank <= 2 && GetFlag(FLAG_BEAT_OBELISK_QUEENS) == 1) {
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
