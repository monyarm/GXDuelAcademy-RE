#include "global.h"
#include "structs/TextState.h"

s32 GetSjisGlyphWidth(void) {
    return TextState.large * 2 + 10;
}
