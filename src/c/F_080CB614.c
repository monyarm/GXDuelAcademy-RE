#include "global.h"
#include "characters.h"
#include "flags.h"
#include "structs/SaveData.h"

s32 GetDuelStatByType(u32 character, u32 kind);
u16 GetFlag(u32);
s32 Mod(s32, s32);
s32 Random(void);

/* the text (text pool id) Brier says, or 0 for none */
u32 F_080CB614(s32 kind) {
    u32 text = 0;

    if (!SaveData.characters[CHARACTER_BRIER].met) text = 313;
    if (text == 0) {
        if (GetDuelStatByType(CHARACTER_BRIER, 1) > 4 && GetDuelStatByType(CHARACTER_BEAUREGARD, 1) > 4 &&
            kind == 2 && SaveData.period == 2 && !GetFlag(FLAG_COWARD_BROTHERS_GOT_SERIOUS)) {
            if (!GetFlag(FLAG_COWARD_BROTHERS_GOT_SERIOUS)) text = 589;
            else if (Mod(Random() & 0xFFFF, 3) == 0) text = 589;
        }
        if (text == 0) {
            if (SaveData.rank <= 2u) text = 400;
            else if (SaveData.rank <= 10u) text = 240;
        }
    }
    return text;
}
