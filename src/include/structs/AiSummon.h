#ifndef AI_SUMMON_H
#define AI_SUMMON_H

/* a summon the AI makes or tries out (PrepareAiSummon) */
struct AiSummon
{
    u8 kind; /* AddAiSummon's */
    u8 location;
    u8 target; /* the card whose effect summons it, 0xFF none */
    u8 zone:3; /* the column of the monster zone it goes to */
    u8 material_count:4;
    u8 unused_3_7:1;
    u16 materials[16]; /* AI_MATERIAL */
};
ASSERT_SIZE(AiSummon, 0x24);

/* a card at `location` that is sent to `zone` (enum Zone) for the summon */
#define AI_MATERIAL(location, zone) ((location) | (zone) << 8)

/* in a switch on the id of the card at `at`: it is material n of `summon`, bit n of `found` */
#define AI_MATERIAL_CASE(card, n, at, zone)           \
    case card:                                        \
        found |= MASK_BIT(n);                         \
        summon->materials[n] = AI_MATERIAL(at, zone); \
        break;

#endif
