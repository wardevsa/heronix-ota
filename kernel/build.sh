#!/bin/bash
# Build RafitaChan_8890 (branch OneUI9) for herolte (G930F) the way cronos.sh composes configs,
# with Mali forced to r28p0 (EylemROM vendor userspace blob is v1.r28p0) and SELinux always permissive.
set -e
K=/root/src/rafita
O=/root/work/rout
T=/root/src/toolchains
cd $K
C=arch/arm64/configs/s7port_defconfig
cat arch/arm64/configs/exynos8890_defconfig arch/arm64/configs/hero_defconfig arch/arm64/configs/cronos_defconfig > $C
# (cronos.sh does not use exynos8890_hero_defconfig.fragment: it enables WALT/SchedTune which conflicts with HMP)
sed -i -E '/^(# )?CONFIG_MALI_R[0-9]+P0[ =]/d' $C
cat >> $C <<'EOF'
CONFIG_MALI_R28P0=y
CONFIG_ALWAYS_PERMISSIVE=y
# CONFIG_KSU is not set
EOF
rm -rf $O; mkdir -p $O
# cronos.sh does these before building: Android version macros + pick the One UI device-tree base
export ANDROID_MAJOR_VERSION=q PLATFORM_VERSION=10 LOCALVERSION=-s7port
cp arch/arm64/boot/exynos8890_Treble.dtsi arch/arm64/boot/dts/exynos8890.dtsi
export ARCH=arm64 SUBARCH=arm64 CROSS_COMPILE=$T/aarch64-4.9/bin/aarch64-linux-android- CROSS_COMPILE_ARM32=$T/arm-4.9/bin/arm-linux-androideabi-
export KBUILD_BUILD_USER=s7port KBUILD_BUILD_HOST=builder
make -s mrproper >/dev/null 2>&1 || true; cp arch/arm64/boot/exynos8890_Treble.dtsi arch/arm64/boot/dts/exynos8890.dtsi; make -s s7port_defconfig; O=.
grep -E "^CONFIG_MALI_R[0-9]+P0=|CONFIG_ALWAYS_PERMISSIVE|CONFIG_BPF_SYSCALL|CONFIG_MACH_EXYNOS8890_HERO|CONFIG_EXYNOS_DTBH" $O/.config | head
make -j"$(nproc)" -k > /root/work/rbuild.log 2>&1 || true
grep -nE "error:|Error [0-9]|undefined reference" /root/work/rbuild.log | head -25
ls -l $O/arch/arm64/boot/ 2>/dev/null; find $O/arch/arm64/boot/dts -name '*herolte*.dtb' 2>/dev/null | sed 's|.*/||'
strings $O/vmlinux 2>/dev/null | grep -m1 "Linux version"
