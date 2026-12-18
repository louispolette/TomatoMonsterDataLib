/// IMPORT

SPRITE_Body = skin_sprite(#s("TomatoMonster_body"), ID, get_sprite_filenames(1, 2));
SPRITE_Head = skin_sprite(#s("TomatoMonster_head"), ID, get_sprite_filenames(3, 5));

/*
SOUND_EnterDoorway = skin_sound(#sfx(""), ID, "");

SOUND_Laugh = skin_sound(#voc(""), ID, "");
SOUND_Agh = skin_sound(#voc(""), ID, "");

SOUND_Slash = skin_sound(#sfx(""), ID, "");
SOUND_Rattle = skin_sound(#sfx(""), ID, "");
SOUND_HitFloor = skin_sound(#sfx(""), ID, "");
*/

SpawnTimer = 3;

KillProgress = 0;

KillTargetProgressMin = 500;
KillTargetProgressMax = 700;

RattleThreshold = 120;

CurrentPhase = "Reset";

SpawnX = [832, 1856];
CurrentSide = 0;