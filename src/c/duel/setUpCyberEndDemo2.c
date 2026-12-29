#include "global.h"
#include "structs/DeckPool.h"

extern const struct DeckCard demo_cyber_end_setup_2[];

void LoadDemoDuelSetup(const struct DeckCard *cards, s32 count);

void SetUpCyberEndDemo2(void) {
    LoadDemoDuelSetup(demo_cyber_end_setup_2, 18);
}
