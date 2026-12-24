#include "global.h"
#include "structs/CardTrade.h"

void ClearCardTrade(void) {
    FastClearMemory(&CardTrade, sizeof(CardTrade));
}
