#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"

void F_080AAD88(u32, u32, u32, u32 list, u32 card);
void F_080AAA5C(u32 list);

/* fills one of the two lists with a saved deck's side deck */
void F_080AB528(u16 list, u16 deck) {
    s32 i;

    CardListData.unk_0[list].count = 0;
    CardListData.unk_0[list].unk_70BC_0 = 3;
    for (i = 0; i < SaveData.decks[deck].side_count; i++)
        F_080AAD88(0, 0, 0, list, SaveData.side_decks[deck][i]);
    F_080AAA5C(list);
}
