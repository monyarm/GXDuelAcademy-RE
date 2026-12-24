#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
u16 F_080B8454(void);
void SetCardMotion(u32);
void F_080AF904(u32);
void F_080B986C(void);
void LoadListButton(u32, u32 sort);

void F_080B88E8(void) {
    s32 sort = CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_12;

    if (!CardListScreen.unk_180C_0) {
        if (F_080B8454()) {
            switch (sort) {
                case 4:
                case 5:
                case 6:
                    sort += 6;
            }
        }
        SetCardMotion(4);
        F_080AF904(0);
        CardListScreen.unk_1818_1 = 1;
        F_080B986C();
        LoadListButton(0, sort);
    }
}
