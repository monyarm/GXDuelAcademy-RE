#include "global.h"
#include "structs/CardListScreen.h"

void F_080B3788(u16 rows);
void F_080B37DC(u16 rows);

void F_080B3850(u16 rows) {
    if (CardListScreen.unk_180C_1 == 1) F_080B37DC(rows);
    else F_080B3788(rows);
}
