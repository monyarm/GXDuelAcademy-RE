#include "global.h"
#include "structs/CardDetailScreen.h"

void F_08002628(void) {
    FastClearMemory(&CardDetailScreen, sizeof(CardDetailScreen));
}
