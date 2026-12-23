#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

s32 F_080B72F4(void);
void LoadSortIcons(void);
void F_080AE458(u32, u32);

void F_080D4038(void) {
    struct CardListData *data = &CardListData;
    u32 orders = F_080B72F4();
    u16 *available = &data->unk_E18C;

    *available = orders | MASK_BIT(9) | MASK_BIT(11);
    CardListScreen.unk_1820_10 = data->unk_0[0].unk_70A8[data->unk_0[0].unk_70C0_12];
    LoadSortIcons();
    F_080AE458(3, CardListScreen.unk_1820_10);
}
