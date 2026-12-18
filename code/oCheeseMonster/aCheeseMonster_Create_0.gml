/// IMPORT

SPRITE_OfficeInstanceSprite = skin_sprite(#s("CheeseMonsterOffice"), ID, get_sprite_filenames(1, 2));
SOUND_CheeseDescend = skin_sound(#sfx("CheeseDescend"), ID, "sq_descend");
SOUND_CheeseStretch = skin_sound(#sfx("CheeseStretch"), ID, "sq_stretch");
SOUND_CheeseRelease = skin_sound(#sfx("CheeseRelease"), ID, "sq_release");
SOUND_CheeseGrab = skin_sound(#sfx("CheeseGrab"), ID, "sq_grab");
SOUND_CheeseHit = skin_sound(#sfx("CheeseHit"), ID, "sq_hit");

SpawnTimer = 3;
KillTimer = 0;
TimeToKill = 17;
InOffice = false;
CurrentPhase = "Reset";
RandomXSpawnRange = 30;
SpawnX = [832, 1330, 1856];
CurrentSide = 0;
OfficeInstance = instance_create_layer(0, 0, "InFrontOf_Wall", #o("CheeseMonsterOffice"));

with (OfficeInstance)
{

    DrawDepth = -1;
    sprite_index = other.SPRITE_OfficeInstanceSprite;
    Owner = other;

}