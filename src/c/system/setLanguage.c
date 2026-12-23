#include "global.h"
#include "structs/SaveData.h"

#ifdef REGION_JP
void SetLanguage(u16 value) {
    SaveData.cards[0].language = value;
}
#else
void SetLanguage(void) {}
#endif
