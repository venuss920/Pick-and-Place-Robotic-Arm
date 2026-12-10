function [theta1, theta2] = inverse_kinematics(x, y, z, cfg)
%INVERSE_KINEMATICS Convert Cartesian coordinates (mm) to joint angles.
%
% [theta1, theta2] = inverse_kinematics(x, y, z, cfg)
%
% The link dimensions and vertical geometry are based on the original
% Inverse_Kinematics.m. atan2d is used instead of atand(y/x) so that
% coordinates on the axes and in all quadrants are handled consistently.

arguments
    x (1,1) double
    y (1,1) double
    z (1,1) double
    cfg struct
end

l1 = cfg.links.l1;
l2 = cfg.links.l2;
l3 = cfg.links.l3;
l4 = cfg.links.l4;
baseHeight = cfg.robotBaseHeight;

if z >= 187.175
    theta2 = asind((z - baseHeight - l1 - (l2 * sind(45)) + l4) / l3) + 45;
else
    theta2 = 45 - asind((baseHeight + l1 + (l2 * sind(45)) - z - l4) / l3);
end

% Explicit domain check prevents complex joint angles for unreachable z.
if ~isreal(theta2) || ~isfinite(theta2)
    error("PickPlace:UnreachableHeight", ...
        "The requested z coordinate (%.3f mm) is outside the kinematic range.", z);
end

theta1 = atan2d(y, x);
end
