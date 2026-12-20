# Heronix ROM kernel (GPL source)

The Heronix ROM V1.0 boot image uses the RafitaChan_8890 kernel by rafitadev:
https://github.com/rafitadev/RafitaChan_8890 (branch `OneUI9`, commit `3ab70e83`), with these changes:

- `heronix-changes.patch`: accept the `cpuset_v2_mode` cgroup mount option that Android 17 passes.
- `heronix_defconfig`: exynos8890 + hero + cronos defconfigs, Mali r28p0, SELinux permissive.
- `kpatch_big_quad_oc.py`: with 3-4 big cores online allow 2496 MHz instead of 2288 MHz (device tree).
- `build.sh`: how the kernel is built (GCC 4.9 toolchain, `exynos8890_Treble.dtsi` as the device tree base).
