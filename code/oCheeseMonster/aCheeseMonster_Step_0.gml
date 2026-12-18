/// IMPORT

if (keyboard_check(vk_shift) && keyboard_check(vk_numpad0)) // DEBUG
{
    SpawnTimer = 0;
}

AI = global.AILevels[ID];
if (CurrentPhase == "Reset")
{

    if (AI == 80)
    {
        SpawnTimer = round((500 / (AI + 10)) * random_range(0.75, 1.25));
    }
    else
    {
        SpawnTimer = round((1000 / (AI + 10)) * random_range(0.75, 1.25));
    }

    OfficeInstance.PulledCompletely = false;
    CurrentPhase = "Wait";
}
if (CurrentPhase == "Wait")
{
    if (SpawnTimer <= 0)
    {
        CurrentPhase = "InOffice";
        OfficeInstance.Mode = "Idle";

        var SpawnRandomOffset = random_range(-RandomXSpawnRange, RandomXSpawnRange);
        CurrentSide = irandom_range(-1, 1);

        if (character_active(24))
        {
            if (CurrentSide == oNightmarionne.Side)
            {
                CurrentSide = !CurrentSide;
            }
        }

        OfficeInstance.x = SpawnX[CurrentSide + 1] + SpawnRandomOffset;
    }
    if (AI > 0)
    {
        SpawnTimer -= 0.016666666666666666;
    }
}
if (CurrentPhase == "InOffice")
{
    if (OfficeInstance.Mode == "Splat")
    {
        reverb_sound(SOUND_CheeseHit, 500 * CurrentSide, 100, false, 1);
        block_tokens();
        CurrentPhase = "Reset";
        OfficeInstance.Mode = "Hidden";
        KillTimer = 0;
    }
    else if (KillTimer >= TimeToKill && OfficeInstance.Mode == "Idle")
    {
        jumpscare(ID, 0, 0, true);
    }
    else if (OfficeInstance.Mode == "Idle")
    {
        KillTimer += 0.016666666666666666;
    }
}
