#include "global.h"
#include "game/name_entry.h"

extern const u16 keyboard_jp_0[][10], keyboard_jp_1[][10], keyboard_jp_3[][10], keyboard_jp_4[][10],
    keyboard_jp_5[][10];
extern const u8 keyboard_jp_2[][20];

const char *GetNameEntryWord(u16 list, u32 place);
s32 AddDakuten(u16 *letter);
s32 AddHandakuten(u16 *letter);

#define DAKUTEN_KEY    0x814A
#define HANDAKUTEN_KEY 0x814B

/* the letter or word under the cursor; a voicing mark changes the last letter instead if it can.
   Returns 0 when it does not fit. */
s32 AddJapaneseLetterToName(void) {
    const u16 *letter;

    if (!IS_WIDE_LETTER_PAGE(NAME_ENTRY_SCREEN->page)) {
        if (NAME_ENTRY_SCREEN->length >= NAME_LENGTH) goto full;
        letter = (const u16 *)&keyboard_jp_2[NAME_ENTRY_SCREEN->row][NAME_ENTRY_SCREEN->column];
        NAME_ENTRY_SCREEN->name[NAME_ENTRY_SCREEN->length++] = *letter;
    } else if (IS_WORD_PAGE(NAME_ENTRY_SCREEN->page)) {
        u16 length = NAME_ENTRY_SCREEN->length;
        const char *word = GetNameEntryWord(NAME_ENTRY_SCREEN->page - 6,
                                            NAME_ENTRY_SCREEN->row * 2 + NAME_ENTRY_SCREEN->column);

        while (length < NAME_LENGTH) {
            if (*word == 0) break;
            if (*(s8 *)word < 0) {
                if (length >= NAME_LENGTH - 1) break;
                NAME_ENTRY_SCREEN->name[length++] = *word++;
                NAME_ENTRY_SCREEN->name[length++] = *word++;
            } else {
                NAME_ENTRY_SCREEN->name[length++] = *word++;
            }
        }
        if (NAME_ENTRY_SCREEN->length == length) goto full;
        NAME_ENTRY_SCREEN->length = length;
    } else {
        s32 changed = 0;

        switch (NAME_ENTRY_SCREEN->page) {
            case 0:
                letter = keyboard_jp_0[0];
                break;
            case 1:
                letter = keyboard_jp_1[0];
                break;
            case 2:
                letter = keyboard_jp_3[0];
                break;
            case 4:
                letter = keyboard_jp_4[0];
                break;
            case 5:
                letter = keyboard_jp_5[0];
                break;
            default:
                goto full;
        }
        letter += NAME_ENTRY_SCREEN->row * 10 + NAME_ENTRY_SCREEN->column;
        if (NAME_ENTRY_SCREEN->length >= 2 && (*letter == DAKUTEN_KEY || *letter == HANDAKUTEN_KEY)) {
            u16 place = NAME_ENTRY_SCREEN->length - 2;
            s32 next = place + 1;
            u8 *second = &NAME_ENTRY_SCREEN->name[next];
            u8 *first = &NAME_ENTRY_SCREEN->name[place];
            u16 last = HALFWORD(*second, *first);

            if (*letter == DAKUTEN_KEY) {
                if (AddDakuten(&last)) {
                    *first = last >> 8;
                    *second = last;
                    goto added;
                }
            } else if (*letter == HANDAKUTEN_KEY) {
                if (AddHandakuten(&last)) {
                    *first = last >> 8;
                    *second = last;
                    changed = 1;
                }
            }
        }
        if (!changed) {
            if (NAME_ENTRY_SCREEN->length >= NAME_LENGTH - 1) {
            full:
                PlaySfx(SOUND_ERROR);
                return 0;
            }
            NAME_ENTRY_SCREEN->name[NAME_ENTRY_SCREEN->length] = HIGH_BYTE(*letter);
            NAME_ENTRY_SCREEN->name[NAME_ENTRY_SCREEN->length + 1] = *letter;
            NAME_ENTRY_SCREEN->length += 2;
        }
    }
added:
    UpdateNameEntryLetterPlace();
    DrawEnteredName();
    PlaySfx(SOUND_CONFIRM);
    return 1;
}
