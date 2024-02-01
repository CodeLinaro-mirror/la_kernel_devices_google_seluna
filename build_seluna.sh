#!/bin/bash
# SPDX-License-Identifier: GPL-2.0
#
# Generate GKI kernel and Seluna-specific kernel binaries

DEVICE_KERNEL_BUILD_CONFIG="private/devices/google/seluna/build.config.seluna" \
  DEVICE_BAZELRC_FILE="private/devices/google/seluna/device.bazelrc" \
  DEVICE_BAZEL_BUILD_PARAMETERS="--config=seluna" \
  DEVICE_BAZEL_DIST_TARGET="//private/devices/google/seluna:sw5100_seluna_dist" \
  BUILD_KERNEL=${BUILD_KERNEL:-0} \
  private/google-modules/soc/msm/scripts/build_mixed.sh "$@"
