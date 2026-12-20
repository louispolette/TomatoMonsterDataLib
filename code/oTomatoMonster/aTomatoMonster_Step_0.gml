/// IMPORT

AI = global.AILevels[ID];

if (CurrentPhase == "Reset" && AI > 0)
{
    if (AI >= 21)
    {
        SpawnTimer = round((300 / (AI + 10)) * random_range(0.75, 1.25));
    }
    else
    {
        SpawnTimer = round((800 / (AI + 10)) * random_range(0.75, 1.25));
    }
    
    Grav = InitialGrav;
    StringCutLeft = false;
    StringCutRight = false;
    HeadIndex = 0;
    StringsCut = 0;
    CurrentPhase = "WaitingForSpawn";
}

if (CurrentPhase == "WaitingForSpawn")
{
    if (SpawnTimer <= 0)
    {
        CurrentPhase = "InOffice";
        KillProgress = 0;
        create_ragdoll();
    }
    else
    {
        SpawnTimer -= 0.016666666666666666;
    }
}

if (CurrentPhase == "InOffice")
{
    var TargetKillProgress = lerp(KillTargetProgressMax, KillTargetProgressMin, AI / 20);
    var Fell = false;
    
    if (AI >= 21)
    {
        TargetKillProgress = 350;
    }
    
    if (StringCutLeft && StringCutRight)
    {
        CurrentPhase = "Falling";
        HeadIndex = 2;
        IsRattling = false;
        Fell = true;

        if (RattleSound != undefined && audio_is_playing(RattleSound))
        {
            audio_stop_sound(RattleSound);
        }
    }
    
    if (KillProgress >= TargetKillProgress && !Fell)
    {
        jumpscare(ID, 0, 0, true);
    }
    else if (DescendDelay <= 0 && !Fell)
    {
        KillProgress += 0.016666666666666666;
        var RattleThreshold = lerp(RattleThresholdMax, RattleThresholdMin, AI / 20);
        
        if (KillProgress >= (TargetKillProgress - RattleThreshold) && !IsRattling)
        {
            IsRattling = true;
            HeadIndex = 1;
            RattleSound = audio_play_sound(SOUND_Rattle, 15, true, 0.5);
        }
    }
}

if (CurrentPhase == "Falling")
{
    Grav += 0.15;
    
    if (ShoulderL.y > 750)
    {
        reverb_sound(SOUND_HitFloor, 0, 0, false, 1);
        block_tokens();
        delete_ragdoll();
        CurrentPhase = "Reset";
    }
}

if (RagdollCreated)
{
    simulate_physics();
}

if (RagdollCreated)
{
    if (DescendDelay <= 0)
    {
        var SwingOffset = dsin(Frame * 1) * 0.5;
        AnchorL.pin_y = lerp(AnchorL.pin_y, DescendedTargetY + RagdollBaseY, DescendSpeed) + SwingOffset;
        AnchorR.pin_y = lerp(AnchorR.pin_y, DescendedTargetY + RagdollBaseY, DescendSpeed) - SwingOffset;
    }
    else
    {
        DescendDelay -= 0.016666666666666666;
    }
    
    if (IsRattling)
    {
        HipL.x += random_range(-RattleMoveStrength, RattleMoveStrength);
        HipL.y += random_range(-RattleMoveStrength, RattleMoveStrength);
        HipR.x += random_range(-RattleMoveStrength, RattleMoveStrength);
        HipR.y += random_range(-RattleMoveStrength, RattleMoveStrength);
        ShoulderL.x += random_range(-RattleMoveStrength, RattleMoveStrength);
        ShoulderL.y += random_range(-RattleMoveStrength, RattleMoveStrength);
        ShoulderR.x += random_range(-RattleMoveStrength, RattleMoveStrength);
        ShoulderR.y += random_range(-RattleMoveStrength, RattleMoveStrength);
    }
}

Frame++;