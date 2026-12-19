#ifndef RITUAL_ENTRY_H
#define RITUAL_ENTRY_H

/* table: ritual_table (tools/name_literals.py --masks names the masks of code that loads it) */

/* A ritual monster and its ritual spell (ROM ritual_table, u32 words, sorted, zero word at the
   end; card.json `ritual_spell`); read with masks and shifts on the word */
struct RitualEntry
{
    u32 monster:13;
    u32 ritual_spell:13;
    u32 level:6;            /* the monster's level */
}; /* size 0x4 */

#endif
