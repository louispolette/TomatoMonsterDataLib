/// IMPORT

if (OfficeInstance != undefined)
{
    instance_destroy(OfficeInstance);
}

sprite_delete(SPRITE_OfficeInstanceSprite);
skin_sound_delete_array([SOUND_CheeseDescend, SOUND_CheeseStretch, SOUND_CheeseRelease, SOUND_CheeseGrab, SOUND_CheeseHit]);
