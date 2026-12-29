#include "global.h"
#include "flags.h"
#include "packs.h"
#include "structs/SaveData.h"
u16 GetFlag(enum Flag flag);
u32 GetOwnedShareOfPack(u32 pack); /* in tenths of a percent */

/* at rank 8, for changing the dorm, for owning 90% of a simpler pack */
s32 IsExpertPackForSale(u16 pack) {
    switch (pack) { EXPERT_PACK_SALE_CASES }
    return 0;
}
