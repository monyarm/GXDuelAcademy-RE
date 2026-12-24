#include "global.h"
#include "structs/CardListData.h"
#include "structs/PackOpening.h"

void StartOpenedCardList(void);
void SetCardMotion(u32);
void F_080D50C4(void);

void F_080D2B94(void) {
    if (CardListData.unk_0[0].unk_12C0[CardListData.unk_0[0].unk_70C0_12] == 0) StartOpenedCardList();
    else {
        PackOpening.unk_17A4_9 = 0;
        SetCardMotion(5);
        F_080D50C4();
    }
}
