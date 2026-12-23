#include "global.h"
#include "structs/TextState.h"
#include "game/event.h"
#include "game/random.h"
#include "structs/SaveData.h"

s32 Mod(s32, s32);
u32 F_080E6CAC(u32 id, s32 count);
void UpdateHeadChecksum(void);

/* 0: draws a number 0..6 (the first seven times in order) and saves it; 1: gives the saved one */
s32 EventRoll7(const u16 *args) {
    u32 number;

    switch (*args) {
        case 0:
            number = SaveData.card_counts[1].count;
            if (number <= 6) {
                UnkRam_03002EC0.result = number;
                F_080E6CAC(1, 1);
            } else number = Mod(Random() & 0xFFFF, 7);
            UnkRam_03002EC0.result = number;
            SaveData.unk_5B06 = number;
            UpdateHeadChecksum();
            break;
        case 1:
            UnkRam_03002EC0.result = SaveData.unk_5B06;
            break;
    }
    return 1;
}
