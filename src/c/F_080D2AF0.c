#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

void F_080AF904(u32);
void F_080B8B58(u32);
void F_080D4984(void);

/* starts the list of the opened pack's cards at its first row */
void F_080D2AF0(void) {
    struct CardListData *list = &CardListData;

    PackOpening.unk_17A4_9 = 9;
    CardListScreen.scroll[list->unk_E188_15].top = 0;
    CardListScreen.scroll[list->unk_E188_15].cursor = 2;
    list->unk_0[0].unk_70C0_0 = 0xFFF;
    F_080AF904(0);
    F_080B8B58(4);
    F_080D4984();
}
