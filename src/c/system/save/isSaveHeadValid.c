#include "global.h"
#include "strings/debug_strings.h"
#include "structs/SaveData.h"

s32 IsSaveHeadValid(void) {
    if (!StringIsDifferent(str_yugiohgx, SaveData.signature, sizeof SaveData.signature)) {
        if (IsHeadChecksumValid() << 16 != 0) return 1;
    }
    return 0;
}
