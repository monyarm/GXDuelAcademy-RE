#include "global.h"
#include "structs/CardDetailScreen.h"

void ClearCardDetailScreen(void) {
    FastClearMemory(&CardDetailScreen, sizeof(CardDetailScreen));
}
