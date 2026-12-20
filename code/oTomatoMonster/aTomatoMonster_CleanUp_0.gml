/// IMPORT

if (RattleSound != undefined && audio_is_playing(RattleSound))
{
    audio_stop_sound(RattleSound);
}

sprite_delete(SPRITE_Body);
sprite_delete(SPRITE_Head);
sprite_delete(SPRITE_Arm);
sprite_delete(SPRITE_Leg);
skin_sound_delete_array([SOUND_StringCut1, SOUND_StringCut2, SOUND_Rattle, SOUND_HitFloor]);

//skin_sound_delete_array(SOUND_Laugh);
//skin_sound_delete_array(SOUND_Agh);
//skin_sound_delete_array([SOUND_Slash, SOUND_Rattle, SOUND_HitFloor]);

if (surface_exists(Surf))
{
    surface_free(Surf);
}
