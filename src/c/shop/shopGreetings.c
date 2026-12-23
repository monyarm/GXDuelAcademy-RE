#include "global.h"
#include "structs/MapMenu.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"

extern const char text_500[], text_501[], text_514[];
s32 GetFourthFriday(u32 year, u32 month);
void ShopDialogueShow(const char *text, u32, u32);

/* the Tuesday of the week of a month's fourth Friday, when new packs arrive */
#define IS_NEW_PACK_DAY(year, month) (SaveData.week_day == GetFourthFriday(year, month) - 3)

void ShopGreetings(void) {
    const char *text;

    if (ShopState.unk_D8_0) text = text_501;
    else if (IS_NEW_PACK_DAY(0, 10) || IS_NEW_PACK_DAY(0, 11) || IS_NEW_PACK_DAY(1, 1) ||
             IS_NEW_PACK_DAY(1, 2) || IS_NEW_PACK_DAY(1, 3) || IS_NEW_PACK_DAY(1, 4) ||
             IS_NEW_PACK_DAY(1, 5) || IS_NEW_PACK_DAY(1, 6))
        text = text_514;
    else text = text_500;
    ShopDialogueShow(text, 1, 1);
}
