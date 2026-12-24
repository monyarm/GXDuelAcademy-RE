#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void ClearCardList(void);
void LoadTrunkIntoList(u16 list);
void F_080AB268(u16 list, u16 deck);
void F_080ABE58(void);
void F_080BA09C(void);

s32 OpenDeckEditor(u16 a) {
    ClearCardList();
    CardListData.deck = SAVE_DECK;
    CardListData.unk_E188_11 = 1;
    LoadTrunkIntoList(0);
    F_080AB268(1, CardListData.deck);
    CardListData.unk_E188_1 = a;
    CardListScreen.unk_1903_0 = SaveData.player.dorm;
    CardListData.unk_E188_15 = 0;
    CardListScreen.unk_180C_1 = 1;
    F_080ABE58();
    F_080BA09C();
    return 1;
}
