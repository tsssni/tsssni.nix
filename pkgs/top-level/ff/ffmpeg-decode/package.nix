{
  ffmpeg,
}:
(ffmpeg.override {
  withAom = false;
  withBluray = false;
  withGmp = false;
  withMp3lame = false;
  withOpenapv = false;
  withOpencl = false;
  withOpenjpeg = false;
  withOpenmpt = false;
  withRist = false;
  withRubberband = false;
  withSpeex = false;
  withSrt = false;
  withSsh = false;
  withSvtav1 = false;
  withTheora = false;
  withVidStab = false;
  withVpx = false;
  withWebp = false;
  withX264 = false;
  withX265 = false;
  withXvid = false;
  withZvbi = false;
}).overrideAttrs
  (prev: {
    configureFlags = prev.configureFlags ++ [
      "--disable-encoders"
      "--enable-encoder=mjpeg,png"
      "--disable-muxers"
    ];
    doCheck = false;
  })
