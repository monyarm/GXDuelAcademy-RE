#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"

DEFINE_CHECKSUM(ComputeSaveChecksum, 0x5847, SaveData.checksum)
