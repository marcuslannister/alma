#!/bin/zsh
# xcodebuild for a local Debug build. It adds the shared compile cache
# (../Config/Debug.xcconfig, for the packages too) and this tree's own DerivedData:
# ios-native/DerivedData, or $DD, or your own -derivedDataPath. All other
# arguments pass through, and the exit status is xcodebuild's.
#
#   scripts/xcodebuild-debug.sh -project Alma.xcodeproj -scheme Alma … build
ios=${0:A:h:h}
root=$(git -C $ios rev-parse --show-toplevel 2>/dev/null) || root=${ios:h}
if [[ " $* " == *" -configuration Release "* ]]; then
  echo "xcodebuild-debug.sh: Debug builds only (Release: scripts/tf.sh)" >&2
  exit 64
fi
dd=()
(( ${@[(Ie)-derivedDataPath]} )) || dd=(-derivedDataPath ${DD:-$ios/DerivedData})
exec xcodebuild -xcconfig $ios/Config/Debug.xcconfig ALMA_CACHE_ROOT=${root:A} $dd "$@"
