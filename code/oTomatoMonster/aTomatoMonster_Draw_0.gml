/// IMPORT

if (!surface_exists(Surf))
{
    Surf = surface_create(SurfSize, SurfSize);
}

surface_set_target(Surf);
draw_clear_alpha(c_white, 0);

if (RagdollCreated)
{
    handle_cutting(-1);
    handle_cutting(1);
    var BodyCenterX = (ShoulderL.x + ShoulderR.x + HipL.x + HipR.x) / 4;
    var BodyCenterY = (ShoulderL.y + ShoulderR.y + HipL.y + HipR.y) / 4;
    var BodyAngle = point_direction(ShoulderL.x, ShoulderL.y, ShoulderR.x, ShoulderR.y);
    var HeadX = BodyCenterX + rot_x(0, HeadOffset, BodyAngle);
    var HeadY = BodyCenterY + rot_y(0, HeadOffset, BodyAngle);
    var CutLeftThisFrame = StringCutLeftTime == global.RunTime;
    
    if (!StringCutLeft || CutLeftThisFrame)
    {
        if (!StringCutLeft)
        {
            draw_set_color(CutLeftThisFrame ? c_lime : c_black);
            draw_line_width(HandL.x, HandL.y, SurfSize / 2, AnchorL.y, StringWidth + StringOutlineWidth);
        }
        
        draw_set_color(CutLeftThisFrame ? c_lime : c_white);
        draw_line_width(HandL.x, HandL.y, SurfSize / 2, AnchorL.y, StringWidth);
    }
    
    var CutRightThisFrame = StringCutRightTime == global.RunTime;
    
    if (!StringCutRight || CutRightThisFrame)
    {
        if (!StringCutRight)
        {
            draw_set_color(CutRightThisFrame ? c_lime : c_black);
            draw_line_width(HandR.x, HandR.y, SurfSize / 2, AnchorR.y, StringWidth + StringOutlineWidth);
        }
        
        draw_set_color(CutRightThisFrame ? c_lime : c_white);
        draw_line_width(HandR.x, HandR.y, SurfSize / 2, AnchorR.y, StringWidth);
    }
    
    var startIndex = 8;
    
    for (var i = startIndex; i < array_length(Limbs); i++)
    {
        var currentLimb = Limbs[i];
        var limbAngle = point_direction(currentLimb.A.x, currentLimb.A.y, currentLimb.B.x, currentLimb.B.y);
        var sprite = undefined;
        var xScale = 1;
        var yScale = 1;
        var subImg = 0;
        
        if (i == startIndex || i == (startIndex + 1))
        {
            sprite = SPRITE_Leg;
            var StringCut = (i == startIndex) ? StringCutLeft : StringCutRight
            subImg = StringCut ? 1 : 0;
            
            if (i == startIndex)
            {
                xScale *= -1;
            }
            else
            {
                xScale *= 1;
            }
            
            limbAngle += 90;
        }
        else
        {
            sprite = SPRITE_Arm;
            var StringCut = (i == (startIndex + 2)) ? StringCutLeft : StringCutRight;
            var InAltSpriteAngleRange = (i == (startIndex + 2)) ? (limbAngle > 180 && limbAngle < 360) : (limbAngle < 360 && limbAngle > 150);
            var UseAltSprite = StringCut && InAltSpriteAngleRange;
            subImg = UseAltSprite ? 1 : 0;
            var AngleOffset = UseAltSprite ? -35 : 0;
            
            if (i == (startIndex + 2))
            {
                xScale *= -1;
                limbAngle += (215 + AngleOffset);
            }
            else
            {
                xScale *= 1;
                limbAngle += (325 - AngleOffset);
            }
        }
        
        draw_sprite_ext(sprite, subImg, currentLimb.A.x, currentLimb.A.y, xScale, yScale, limbAngle, c_white, 1);
    }
    
    var HeadAngle = BodyAngle;
    
    if (IsRattling)
    {
        var RattleAngleOffset = dsin(Frame * 60) * 7.5;
        HeadAngle += RattleAngleOffset;
    }
    
    draw_sprite_ext(SPRITE_Body, 0, BodyCenterX, BodyCenterY, 1, 1, BodyAngle, c_white, 1);
    draw_sprite_ext(SPRITE_Head, HeadIndex, HeadX, HeadY, 1, 1, HeadAngle, c_white, 1);
    
    if (DrawVerletDebug)
    {
        for (var i = 0; i < array_length(Limbs); i++)
        {
            var currentLimb = Limbs[i];
            
            if (!currentLimb.enabled)
            {
                continue;
            }
            
            draw_set_color(c_white);
            draw_line_width(currentLimb.A.x, currentLimb.A.y, currentLimb.B.x, currentLimb.B.y, 3);
        }
        
        for (var i = 0; i < array_length(Points); i++)
        {
            var p = Points[i];
            draw_set_color(p.pinned ? c_red : c_yellow);
            draw_circle(p.x, p.y, 4, false);
        }
    }
}

surface_reset_target();
var ScaleSize = SurfScaleMult;
var _x = oCamera.x + lengthdir_y(Distance, Angle);
var _y = oCamera.y + lengthdir_x(Distance, Angle);
var x1 = _x + ((SurfSize / 2) * dcos(Angle) * ScaleSize);
var y1 = _y + ((SurfSize / 2) * dsin(Angle) * ScaleSize);
var x2 = _x - ((SurfSize / 2) * dcos(Angle) * ScaleSize);
var y2 = _y - ((SurfSize / 2) * dsin(Angle) * ScaleSize);
var zBottom = Height + (256 * ScaleSize);
var zTop = Height - (256 * ScaleSize);
var TextureX = 0;
var TextureWidth = 1;
var Texture = surface_get_texture(Surf);
VertexBuffer = vertex_create_buffer();
vertex_begin(VertexBuffer, global.VertexFormat);
vertex_set_point(VertexBuffer, x1, y1, zTop, TextureX, 0);
vertex_set_point(VertexBuffer, x2, y2, zBottom, TextureWidth, 1);
vertex_set_point(VertexBuffer, x1, y1, zBottom, TextureX, 1);
vertex_set_point(VertexBuffer, x1, y1, zTop, TextureX, 0);
vertex_set_point(VertexBuffer, x2, y2, zBottom, TextureWidth, 1);
vertex_set_point(VertexBuffer, x2, y2, zTop, TextureWidth, 0);
vertex_end(VertexBuffer);
vertex_submit(VertexBuffer, pr_trianglelist, Texture);
vertex_delete_buffer(VertexBuffer);
shader_reset();