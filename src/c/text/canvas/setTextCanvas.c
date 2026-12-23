#include "global.h"
#include "structs/TextState.h"

void *SetTextCanvas(void *pixels) {
    TextState.pixels = pixels;
    return pixels;
}
