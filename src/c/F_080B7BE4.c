#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080AE458(u32, u32);
void PlaySfx(u32);

/* sorts the list in the order chosen, if it can take it */
s32 F_080B7BE4(u16 order) {
    if ((CardListData.unk_E18C >> order) & 1) {
        if (CardListScreen.unk_1820_10 != order) {
            CardListScreen.unk_1820_10 = order;
            F_080AE458(3, CardListScreen.unk_1820_10);
            PlaySfx(0);
        }
        return 1;
    }
    return 0;
}
