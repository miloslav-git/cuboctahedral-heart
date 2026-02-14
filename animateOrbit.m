% animateOrbit.m  -  Full 360 deg horizontal orbit of cubeOcta_Packing.fig
% Output: cubeOcta_Packing_orbit.mp4  (360 frames @ 60 fps = 6 s)
%
% Run this script directly in MATLAB:  >> animateOrbit

%% 1. Open figure — preserve exact saved camera state and aspect ratio
fig = openfig('cubeOcta_Packing.fig', 'invisible');
ax  = findobj(fig, 'Type', 'axes');

fig.Units = 'pixels';
origPos = fig.Position;
origW = origPos(3); origH = origPos(4);
aspect = origH / origW;

% On Retina/HiDPI displays MATLAB doubles the pixel output from getframe.
% Set figure to half the desired output so Retina 2x gives us the target.
% Target: ~3840 wide at the original aspect ratio.
renderW = 1920;
renderH = 2 * round(renderW * aspect / 2);  % even number for video
fig.Position = [100 100 renderW renderH];
fprintf('Original fig: %dx%d  |  Figure set: %dx%d  |  Expected output: ~%dx%d (Retina 2x)\n', ...
    origW, origH, renderW, renderH, renderW*2, renderH*2);

set(fig, 'Color', 'w', 'Renderer', 'opengl');

% Lock all camera properties to match the .fig exactly
ax.CameraPositionMode  = 'manual';
ax.CameraTargetMode    = 'manual';
ax.CameraUpVectorMode  = 'manual';
ax.CameraViewAngleMode = 'manual';
drawnow;

%% 2. Detect actual frame size and create video writer
fig.Visible = 'on';
axis vis3d

% Set up light to follow camera from the very first frame
lt = findobj(ax, 'Type', 'light');
camlight(lt, 'headlight');

% Force the figure to fully settle at the new size before capturing
drawnow;
pause(1);
drawnow;
% Discard a warmup frame — the window manager may not be ready on the first grab
getframe(fig);
drawnow;

testFrame = getframe(fig);
[fH, fW, ~] = size(testFrame.cdata);
fprintf('Actual getframe size: %d x %d\n', fW, fH);

nFrames   = 360;
frameRate = 60;
dTheta    = 360 / nFrames;
outFile   = fullfile(fileparts(mfilename('fullpath')), 'cubeOcta_Packing_orbit.mp4');

vw = VideoWriter(outFile, 'MPEG-4');
vw.FrameRate = frameRate;
vw.Quality   = 75;
open(vw);

%% 3. Render — write frames directly (no resize needed)
tic;
writeVideo(vw, testFrame);  % first frame (light already set to headlight)

for k = 2:nFrames
    camorbit(dTheta, 0, 'camera');
    camlight(lt, 'headlight');   % reposition light to follow camera
    drawnow limitrate;
    writeVideo(vw, getframe(fig));
    if mod(k, 60) == 0
        fprintf('  frame %d / %d  (%.0f s elapsed)\n', k, nFrames, toc);
    end
end

%% 4. Clean up MP4
close(vw);
close(fig);
fprintf('Saved %d frames (%dx%d) at %d fps -> %s  (%.1f s total)\n', ...
    nFrames, fW, fH, frameRate, outFile, toc);

%% 5. Convert MP4 to looped GIF via ffmpeg
gifFile = strrep(outFile, '.mp4', '.gif');
ffmpegCmd = sprintf(['ffmpeg -y -i "%s" -vf "fps=20,scale=480:-1:flags=lanczos,' ...
    'split[s0][s1];[s0]palettegen=max_colors=128:stats_mode=diff[p];' ...
    '[s1][p]paletteuse=dither=sierra2_4a" -loop 0 "%s"'], ...
    outFile, gifFile);

fprintf('Converting to looped GIF...\n');
[status, result] = system(ffmpegCmd);
if status == 0
    d = dir(gifFile);
    fprintf('GIF saved: %s  (%.1f MB)\n', gifFile, d.bytes/1e6);
else
    warning('ffmpeg failed (exit %d):\n%s', status, result);
end
