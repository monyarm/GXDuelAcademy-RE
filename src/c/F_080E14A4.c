#include "global.h"
#include "structs/SaveData.h"

#ifdef REGION_JP
void F_080E14A4(u16 value) {
    SaveData.cards[0].language = value;
}
#else
void F_080E14A4(void) {}
#endif
