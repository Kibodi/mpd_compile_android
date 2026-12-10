#!/usr/bin/env bash
cd /data
export JAVA_HOME=$(readlink -f /usr/bin/java | sed "s:/bin/java::")
export ANDROID_HOME=/opt/android-sdk
git clone https://github.com/MusicPlayerDaemon/MPD.git
cd MPD
git checkout $MPD_COMMIT
mkdir -p output/android
cd output/android
../../android/build.py /opt/android-sdk /opt/android-sdk/ndk/27.3.13750724 arm64-v8a \
  --buildtype=debugoptimized -Db_ndebug=true \
  -Dwrap_mode=forcefallback \
  -Dandroid_debug_keystore=$HOME/.android/debug.keystore
cd ../../android
./gradlew clean
./gradlew assemblearm64-v8aDebug
