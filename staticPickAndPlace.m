function staticPickAndPlace(optns)
%--------------------------------------------
% This a sub-optimal function. Requires manual work to update.
% Will change with new environments. 
%--------------------------------------------
    % yBottle1 is laying down
    % need to turn fingers
     %% Define Object Locations
    disp("Setting object positions...")

    % --- Zone 1 Objects ---
    % gCan1 (on box)
    gCan1    = [ 0  1  0  -0.3628;...
                 1  0  0  -0.0071;...
                 0  0 -1   0.067;...
                 0  0  0   1];

    % rCan1 (upright)
    rCan1    = [ 0  1  0  -0.5024;...
                 1  0  0   0.2653;...
                 0  0 -1  -0.0419;...
                 0  0  0   1];

    % rBottle1 (laying down)
    rBottle1 = [ 0  1  0  -0.6193;...
                 1  0  0   0.32;...
                 0  0 -1  -0.0663;...
                 0  0  0   1];
    rBottle1 = rBottle1*trotz(pi/2);

    % yBottle1 (laying down)
    yBottle1 = [ 0  1  0  -0.5262;...
                 1  0  0  -0.043;...
                 0  0 -1  -0.0665;...
                 0  0  0   1];
    yBottle1 = yBottle1*trotz(pi/2);

    % marker1
    marker1  = [ 0  1  0  -0.65;...
                 1  0  0  -0.02;...
                 0  0 -1  -0.100643;...
                 0  0  0   1];

    % spam1
    spam1    = [ 0  1  0  -0.48;...
                 1  0  0   0.375;...
                 0  0 -1  -0.096883;...
                 0  0  0   1];
    spam1 = spam1*trotz(pi/2);

    % --- Zone 2 Objects ---
    % block9 (red block)
    block9   = [ 0  1  0   0.692985;...
                 1  0  0  -0.081658;...
                 0  0 -1   0.075;...
                 0  0  0   1];

    % block10 (green block)
    block10  = [ 0  1  0   0.692985;...
                 1  0  0  -0.081658;...
                 0  0 -1   0.095;...
                 0  0  0   1];
    block10 = block10*trotz(pi/4);

    % block11 (blue block)
    block11  = [ 0  1  0   0.692985;...
                 1  0  0  -0.081658;...
                 0  0 -1   0.115;...
                 0  0  0   1];

    % block12 (pink block)
    block12  = [ 0  1  0   0.692985;...
                 1  0  0  -0.081658;...
                 0  0 -1   0.14;...
                 0  0  0   1];
    block12 = block12*trotz(pi/4);

    % rCan2 (top can)
    rCan2    = [ 0  1  0   0.665;...
                 1  0  0   0.022;...
                 0  0 -1   0.0748;...
                 0  0  0   1];

    % gCan3 (bottom can)
    gCan3    = [ 0  1  0   0.665;...
                 1  0  0   0.016;...
                 0  0 -1  -0.0416;...
                 0  0  0   1];

    % bBottle1 (upright)
    bBottle1 = [ 0  1  0   0.46;...
                 1  0  0  -0.0702;...
                 0  0 -1  -0.0015;...
                 0  0  0   1];

    % Bin & Home Poses
    HomePose = [0 0 pi/2 -pi/2 0 0];
    GreenBin = [5/8*pi 0 pi/2.3 -pi/2.3 0 0];
    BlueBin  = [-0.8*pi 0 pi/2.3 -pi/2.3 0 0];

    %% =============================================================
    %  ZONE 2 PICK-AND-PLACE
    %  =============================================================
    disp("Sorting Zone 2...")
    goHome('qr', optns);
    StartZone = [-1.8380   -0.0978    1.8084   -1.7105    0    4.4452];
    moveToQ("Custom", optns, StartZone);
    pause(7);

    % bBottle1 (upright -> Blue) -----------------------------------
    disp("Blue Bottle 1")
    hover = lift(bBottle1, 0.3);
    moveTo(hover, optns);

    bBottle1(3,4) = bBottle1(3,4) + 0.24;
    moveTo(bBottle1, optns);
    pause(3);
    doGrip("pick", optns, 0.521);
    pause(3);

    moveTo(hover, optns);
    pause(2);
    moveToQ("Custom", optns, BlueBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, StartZone);

    % rCan2 (top can -> Green) -------------------------------------
    disp("Red Can 2")
    hover = lift(rCan2, 0.3);
    moveTo(hover, optns);

    rCan2(3,4) = rCan2(3,4) + 0.18;
    moveTo(rCan2, optns);
    pause(3);
    doGrip("pick", optns, 0.24);
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, GreenBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, StartZone);

    % gCan3 (bottom can -> Green) ----------------------------------
    disp("Green Can 3")
    hover = lift(gCan3, 0.3);
    moveTo(hover, optns);

    gCan3(3,4) = gCan3(3,4) + 0.18;
    moveTo(gCan3, optns);
    pause(3);
    doGrip("pick", optns, 0.24);
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, GreenBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, StartZone);

    % block12 (pink block -> Green) --------------------------------
    disp("Pink Block")
    hover = lift(block12, 0.3);
    moveTo(hover, optns);

    block12(3,4) = block12(3,4) + 0.15; % <-- Adjust Z-offset if needed
    moveTo(block12, optns);
    pause(3);
    doGrip("pick", optns, 0.40);        % <-- Adjust grip width if needed
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, GreenBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, StartZone);

    % block11 (blue block -> Blue) ---------------------------------
    disp("Blue Block")
    hover = lift(block11, 0.3);
    moveTo(hover, optns);

    block11(3,4) = block11(3,4) + 0.15; % <-- Adjust Z-offset if needed
    moveTo(block11, optns);
    pause(3);
    doGrip("pick", optns, 0.40);        % <-- Adjust grip width if needed
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, BlueBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, StartZone);

    % block10 (green block -> Green) -------------------------------
    disp("Green Block")
    hover = lift(block10, 0.3);
    moveTo(hover, optns);

    block10(3,4) = block10(3,4) + 0.15; % <-- Adjust Z-offset if needed
    moveTo(block10, optns);
    pause(3);
    doGrip("pick", optns, 0.40);        % <-- Adjust grip width if needed
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, GreenBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, StartZone);

    % block9 (red block -> Blue) -----------------------------------
    disp("Red Block")
    hover = lift(block9, 0.3);
    moveTo(hover, optns);

    block9(3,4) = block9(3,4) + 0.15;   % <-- Adjust Z-offset if needed
    moveTo(block9, optns);
    pause(3);
    doGrip("pick", optns, 0.40);        % <-- Adjust grip width if needed
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, BlueBin);
    doGrip("place", optns);
    pause(7);

    %% =============================================================
    %  ZONE 1 PICK-AND-PLACE
    %  =============================================================
    disp("Sorting Zone 1...")
    goHome('qr', optns);
    pause(7);
    StartZone = [0.6482   -0.2317    1.4450   -1.2133    0.0003   -0.9226];
    moveToQ("Custom", optns, StartZone);
    pause(7);

    % marker1 (-> Blue) --------------------------------------------
    disp("Marker 1")
    hover = lift(marker1, 0.3);
    moveTo(hover, optns);

    marker1(3,4) = marker1(3,4) + 0.15; % <-- Adjust Z-offset if needed
    moveTo(marker1, optns);
    pause(3);
    doGrip("pick", optns, 0.60);        % <-- Adjust grip width if needed
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, BlueBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, StartZone);

    % gCan1 (-> Green) ---------------------------------------------
    disp("Green Can 1")
    hover = lift(gCan1, 0.3);
    moveTo(hover, optns);

    gCan1(3,4) = gCan1(3,4) + 0.18;
    moveTo(gCan1, optns);
    pause(3);
    doGrip("pick", optns, 0.24);
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, GreenBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, StartZone);

    % rCan1 (-> Green) ---------------------------------------------
    disp("Red Can 1")
    hover = lift(rCan1, 0.3);
    moveTo(hover, optns);

    rCan1(3,4) = rCan1(3,4) + 0.18;
    moveTo(rCan1, optns);
    pause(3);
    doGrip("pick", optns, 0.24);
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, GreenBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, StartZone);

    % rBottle1 (laying down -> Blue) -------------------------------
    disp("Red Bottle 1")
    hover = lift(rBottle1, 0.3);
    moveTo(hover, optns);

    rBottle1(3,4) = rBottle1(3,4) + 0.14;
    moveTo(rBottle1, optns);
    pause(3);
    doGrip("pick", optns, 0.21);
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, BlueBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, StartZone);

    % yBottle1 (laying down -> Blue) -------------------------------
    disp("Yellow Bottle 1")
    hover = lift(yBottle1, 0.3);
    moveTo(hover, optns);

    yBottle1(3,4) = yBottle1(3,4) + 0.14;
    moveTo(yBottle1, optns);
    pause(3);
    doGrip("pick", optns, 0.21);
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, HomePose);
    pause(2);
    moveToQ("Custom", optns, BlueBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, StartZone);

    % spam1 (-> Green) ---------------------------------------------
    disp("Spam 1")
    hover = lift(spam1, 0.3);
    moveTo(hover, optns);

    spam1(3,4) = spam1(3,4) + 0.15;     % <-- Adjust Z-offset if needed
    moveTo(spam1, optns);
    pause(3);
    doGrip("pick", optns, 0.24);        % <-- Adjust grip width if needed
    pause(5);

    moveTo(hover, optns);
    moveToQ("Custom", optns, GreenBin);
    doGrip("place", optns);
    pause(7);

    moveToQ("Custom", optns, StartZone);

end
