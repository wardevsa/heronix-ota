#!/usr/bin/env python3
# Moderate big-cluster OC: with 3-4 Mongoose cores online allow idx 5 (2496 MHz) instead of idx 7 (2288 MHz).
# 1-2 cores keep idx 0 (top of the ASV table, 2704 MHz on this chip). Thermal throttling still applies.
import re
p = '/root/src/rafita/arch/arm64/boot/dts/exynos8890.dtsi'
s = open(p).read()
m = re.search(r'cl1_max_support_idx_table = <.*?core is 4 \*/', s, re.S)
blk = m.group(0)
new = re.sub(r'(\n\s*)7(\s*/\* Number of online core is 3 \*/)', r'\g<1>5\2', blk)
new = re.sub(r'(\n\s*)7(\s*>; /\* Number of online core is 4 \*/)', r'\g<1>5\2', new)
s = s.replace(blk, new); open(p, 'w').write(s)
print(new)
