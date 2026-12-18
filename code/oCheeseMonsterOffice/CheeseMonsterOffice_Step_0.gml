/// IMPORT

if (!instance_exists(#o("CheeseMonster")))
{
    if (CheeseSound != undefined && audio_is_playing(CheeseSound))
    {
        audio_stop_sound(CheeseSound); // Test if this works
    }

    instance_destroy();
}

AI = global.AILevels[Owner.ID];

if (AI <= 0)
{
    Mode = "Hidden";
}

if (Mode == "Hidden")
{
    image_xscale = 1 * ScaleFactor;
    image_yscale = 1 * ScaleFactor;
    image_index = 0;

    y = 5000;
    exit;
}

if (Mode == "Idle")
{
    var KillProgress = Owner.KillTimer / Owner.TimeToKill;

    y = lerp(SpawnY, FullDownY, KillProgress);

    image_yscale = lerp(image_yscale, ScaleFactor * (1 + (dsin(BreathFrame * 2) * 0.05)), 0.3);
    image_xscale = ScaleFactor * (1 - (dsin(BreathFrame * 2) * 0.05));

    BreathFrame++;

    if (CheeseSound == undefined || !audio_is_playing(CheeseSound))
    {
        CheeseSound = simple_sound(Owner.SOUND_CheeseDescend, Owner.CurrentSide * 2000, -200, true, 0, 15);
    }

    else
    {
        audio_sound_gain(CheeseSound, lerp(0, 1, KillProgress), 0);
    }

    if (!global.CamUp && place_meeting(x, y, o3DMouse) && mouse_check_button(mb_left))
    {
        BeingPulled = true;
        MouseGrabY = o3DMouse.y;
        ReturnFrame = ReturnTotalFrames;
        
        image_yscale = 1 * ScaleFactor;
        image_xscale = 1 * ScaleFactor;

        audio_play_sound(Owner.SOUND_CheeseGrab, 15, false, 2);
        audio_stop_sound(CheeseSound);

        CheeseStretchSound = audio_play_sound(Owner.SOUND_CheeseStretch, 15, true);
        Mode = "Stretched";
    }
}
if (Mode == "Stretched")
{
    if (!global.CamUp && mouse_check_button(mb_left))
    {
        var StretchToughness = lerp(1, 3, AI / 20);

        MouseYDifference = o3DMouse.y - MouseGrabY;
        TargetPullFactor = clamp(MouseYDifference * 0.005, 0, MaxPullFactor);
        CurrentPullFactor = lerp(CurrentPullFactor, TargetPullFactor, 0.016666666666666666 * (1 / (StretchToughness * 0.1)));

        image_yscale = (1 + CurrentPullFactor) * ScaleFactor;
        audio_sound_gain(CheeseStretchSound, lerp(0, 0.75, CurrentPullFactor / MaxPullFactor), 0);

        if (CurrentPullFactor >= (MaxPullFactor * 0.9))
        {
            image_index = 1;
            audio_sound_pitch(CheeseStretchSound, 1.15);
        }
        else
        {
            image_index = 0;
            audio_sound_pitch(CheeseStretchSound, 1);
        }
    }
    else
    {
        if (CurrentPullFactor >= (MaxPullFactor * 0.9))
        {
            audio_play_sound(Owner.SOUND_CheeseRelease, 10, false);
            Mode = "SlingDelay";
            SlingDelayFrame = 0;
            SlingY = y;
            PulledCompletely = true;
        }
        else
        {
            Mode = "Idle";
            ReleaseYScale = image_yscale;
            ReturnFrame = 0;
            image_index = 0;
        }
        audio_stop_sound(CheeseStretchSound);
        CurrentPullFactor = 0;
        BeingPulled = false;
    }
}
if (Mode == "SlingDelay")
{
    if (SlingDelayFrame >= 2)
    {
        Mode = "Sling";
    }
    SlingDelayFrame++;
}
if (Mode == "Sling")
{
    var SlingTotalFrames = 5;

    if (SlingFrame >= SlingTotalFrames)
    {
        SlingFrame = 0;
        Mode = "Splat";
    }
    else
    {
        SlingFrame++;
        y = lerp(SlingY, SlingY - 500, SlingFrame / SlingTotalFrames);
    }
}
