#include "global.h"
#include "characters.h"
#include "flags.h"
#include "packs.h"
#include "structs/SaveData.h"

s32 GetDuelStatByType(u32 character, enum DuelStat kind);
u16 GetFlag(enum Flag flag);

#define HAS_DUELED(character) \
    (GetDuelStatByType(character, DUEL_STAT_UNUSED_A) + GetDuelStatByType(character, DUEL_STAT_DUELS) != 0)

s32 IsThemePackForSale(u16 pack) {
    switch (pack) { THEME_PACK_SALE_CASES }
    return 0;
}
