#include "global.h"

void BeginFrame(void) {
    UploadOam();
    KeyHandling();
    StartSong();
    Random();
}
