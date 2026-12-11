Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014747;
	b=CO9UnGlSwvlObCklnvPED5JzmLtcl1liB2NS56IvEZdSYRsNDI1rXg2gFbov6mPzWT7r
	 OTEST0IKxVL83xkm2VH+jutBcswlkwuZvzOx/oiw+i3rDnbxV+4nldFwiFlibAhmqeh+l
	 727otBtv2R2Ky56MAf9VoOekX+5fQiKpgLKElcUlCh/xEmxfWqGXSuTa2hZzRaCa/C3kB
	 zt4m7T5d9FV/HTXydQTmgWxSNTdvyNQC1ZZPRYri/P4eJ9uSdoD/dMaeVzCoeExa6GK/y
	 CgpuPoFjUNknkyHkWbkTmt72CbH5TJEiz22CODFZJl0reaOe/IliseQjTmfV6beIotQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014747;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=S7Iv3KOebfpOnt0Q0jj+6ZwUYAFZNRsrPKDBHzYKhp0=;
	b=KdBsuvFqv2iSWmGfJyFnFnwCqqg2H0Gl7Qx1vMXaDh/Uv11SO2JbU7mK3iWhQTGaG6Lr
	 +6iltxNsuKUIrj573xBxl45JfzL+uHW8c/bP22u7bY8dNPNij8dxUwMyEw8/DR9n5brX2
	 5pgQWeA3QSpG6xju6ibddAoD4leBDwBWgs/m4UBKsNZsT28mPurIqhcd7+7+7pNQzzsCd
	 uhIQc85u4F+PRRmOmkcU5tYHDAM1yYE+WEg8jMvvK6OnUM5CwpfhtLVwRgEZeMxQy4TQD
	 z5lzx0B1EbGGrWbQUIs4MML9LoSJX2pIPWKbCzqNcGTBkY3PWHhhdrAbgR29plW0dlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d6dmR3iV;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70325606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70325606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d6dmR3iV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797014746; x=1828550746;
  h=date:from:to:cc:subject:message-id;
  bh=S7Iv3KOebfpOnt0Q0jj+6ZwUYAFZNRsrPKDBHzYKhp0=;
  b=d6dmR3iV6Fwot+Ko8I4V4659jvb1nm3Rcy3AKGLzhFxM8GMjv6aY4xLo
   Ruqiks0fWn3xxUYpCk+csrrmUbuc3kH3EvDvCQzCINZNHdilIIoooGvys
   Qv4YtUBlUKEmG/b4wgdermduASEPe94770sx3J/4d1EO8q1msM3QViJih
   AS111tgLQn/R79zsu7zSzSxx0zbYkKJW2ReOn1F5FKgaB0PxAtMhHsh+W
   1QiE0VGDU65CZoxWTVykjdbKaVxuBflXBS9MfWTY/t8Ar8yOBnayTDC08
   7QVESMknxR/9Vusf/3GnA7l9kO7+XkgFBJzIqqRTbcFU5qGSwNug3l+kG
   g==;
X-CSE-ConnectionGUID: wMzu3MG1QT6csjcMw8QtMw==
X-CSE-MsgGUID: hFUeBo+kQgygVzUpuGIOoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5952994"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5952994"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:45:46 -0800
X-CSE-ConnectionGUID: WZuH2aPsSraCesXf+Vmr/w==
X-CSE-MsgGUID: DvT1DsJNRiCCV+xAwpithA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7443224"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 11 Dec 2026 10:45:44 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc5ck-00000000Aoh-1lLj;
	Fri, 11 Dec 2026 18:45:42 +0000
Date: Sat, 12 Dec 2026 02:45:03 +0800
From: kernel test robot <lkp@intel.com>
To: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: linux-bluetooth@vger.kernel.org
Subject: [bluetooth-next:master] BUILD SUCCESS
 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
Message-ID: <20261212024503.rusMICFH-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git master
branch HEAD: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845  Bluetooth: L2CAP: Keep credits from completing security upgrades

elapsed time: 2962m

configs tested: 234
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261210    gcc-12.5.0
alpha        randconfig-2001-20261210    gcc-12.5.0
alpha        randconfig-2200-20261209    gcc-8.5.0  smatch
alpha       randconfig-r2304-20261209    gcc-14     sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261209    gcc-8.5.0
arc          randconfig-2001-20261209    gcc-8.5.0
arc          randconfig-2002-20261209    gcc-8.5.0
arc          randconfig-2003-20261209    gcc-8.5.0
arc          randconfig-2004-20261209    gcc-8.5.0
arc          randconfig-2005-20261209    gcc-8.5.0
arc          randconfig-2006-20261209    gcc-8.5.0
arc          randconfig-2007-20261209    gcc-8.5.0
arc          randconfig-2200-20261209    gcc-8.5.0  smatch
arm                 axm55xx_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm          randconfig-2000-20261209    clang-24
arm          randconfig-2001-20261209    clang-24
arm          randconfig-2002-20261209    clang-24
arm          randconfig-2003-20261209    gcc-8.5.0
arm          randconfig-2004-20261209    gcc-8.5.0
arm          randconfig-2005-20261209    gcc-8.5.0
arm          randconfig-2006-20261209    gcc-8.5.0
arm          randconfig-2200-20261209    gcc-10.5.0 smatch
arm                   u8500_defconfig    gcc-16.2.0
arm                vexpress_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261209    clang-24
arm64        randconfig-2001-20261209    clang-24
arm64        randconfig-2002-20261209    clang-24
arm64        randconfig-2003-20261209    gcc-11.5.0
arm64        randconfig-2004-20261209    gcc-11.5.0
arm64        randconfig-2005-20261209    gcc-11.5.0
arm64        randconfig-2006-20261209    gcc-11.5.0
arm64        randconfig-2200-20261209    clang-24   smatch
arm64       randconfig-r2306-20261209    gcc-14     sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261209    clang-24
csky         randconfig-2001-20261209    clang-24
csky         randconfig-2002-20261209    gcc-11.5.0
csky         randconfig-2003-20261209    gcc-11.5.0
csky         randconfig-2200-20261209    gcc-12.5.0 smatch
csky        randconfig-r2102-20261209    gcc-8.5.0  cocci
csky        randconfig-r2105-20261209    gcc-8.5.0  cocci
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261209    clang-24
hexagon      randconfig-2001-20261209    clang-24
hexagon      randconfig-2002-20261209    gcc-11.5.0
hexagon      randconfig-2003-20261209    gcc-11.5.0
hexagon      randconfig-2200-20261209    clang-24   smatch
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261209    clang-22
i386         randconfig-2001-20261209    clang-22
i386         randconfig-2002-20261209    clang-22
i386         randconfig-2003-20261209    clang-22
i386         randconfig-2004-20261209    clang-22
i386         randconfig-2005-20261209    clang-22
i386         randconfig-2006-20261209    gcc-14
i386         randconfig-2007-20261209    gcc-14
i386         randconfig-2008-20261209    gcc-14
i386         randconfig-2009-20261209    gcc-14
i386         randconfig-2010-20261209    gcc-14
i386         randconfig-2011-20261209    gcc-14
i386         randconfig-2012-20261209    gcc-14
i386         randconfig-2100-20261209    clang-22   cocci
i386         randconfig-2101-20261209    clang-22   cocci
i386         randconfig-2102-20261209    clang-22   cocci
i386         randconfig-2103-20261209    clang-22   cocci
i386         randconfig-2104-20261209    clang-22   cocci
i386         randconfig-2105-20261209    clang-22   cocci
i386         randconfig-2200-20261209    gcc-14     smatch
i386         randconfig-2300-20261209    clang-22   sparse
i386         randconfig-2301-20261209    clang-22   sparse
i386         randconfig-2302-20261209    clang-22   sparse
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261209    clang-19
loongarch    randconfig-2001-20261209    clang-19
loongarch    randconfig-2002-20261209    gcc-11.5.0
loongarch    randconfig-2003-20261209    gcc-11.5.0
loongarch    randconfig-2200-20261209    gcc-15.3.0 smatch
m68k                        defconfig    clang-24
m68k         randconfig-2000-20261210    gcc-12.5.0
m68k         randconfig-2001-20261210    gcc-12.5.0
m68k         randconfig-2200-20261209    gcc-8.5.0  smatch
m68k        randconfig-r2107-20261209    gcc-8.5.0  cocci
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261210    gcc-12.5.0
microblaze   randconfig-2001-20261210    gcc-12.5.0
microblaze   randconfig-2200-20261209    gcc-12.5.0 smatch
mips         randconfig-2000-20261209    gcc-10.5.0
mips         randconfig-2001-20261209    gcc-10.5.0
mips         randconfig-2002-20261209    gcc-10.5.0
mips         randconfig-2200-20261209    clang-17   smatch
mips        randconfig-r2109-20261209    gcc-8.5.0  cocci
mips        randconfig-r2309-20261209    gcc-14     sparse
mips        randconfig-r2310-20261209    gcc-14     sparse
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261209    clang-19
nios2        randconfig-2001-20261209    clang-19
nios2        randconfig-2002-20261209    gcc-11.5.0
nios2        randconfig-2003-20261209    gcc-11.5.0
nios2        randconfig-2200-20261209    gcc-8.5.0  smatch
nios2       randconfig-r2106-20261209    gcc-8.5.0  cocci
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261209    gcc-10.5.0
openrisc     randconfig-2001-20261209    gcc-10.5.0
openrisc     randconfig-2002-20261209    gcc-10.5.0
openrisc     randconfig-2200-20261209    gcc-12.5.0 smatch
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261209    clang-19
parisc       randconfig-2001-20261209    clang-19
parisc       randconfig-2002-20261209    gcc-12.5.0
parisc       randconfig-2003-20261209    gcc-12.5.0
parisc       randconfig-2200-20261209    gcc-8.5.0  smatch
parisc      randconfig-r2100-20261209    gcc-8.5.0  cocci
parisc      randconfig-r2101-20261209    gcc-8.5.0  cocci
parisc      randconfig-r2110-20261209    gcc-8.5.0  cocci
parisc64                    defconfig    clang-24
powerpc              cm5200_defconfig    gcc-16.2.0
powerpc          mpc866_ads_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261209    gcc-13.5.0
powerpc      randconfig-2001-20261209    gcc-13.5.0
powerpc      randconfig-2002-20261209    gcc-13.5.0
powerpc      randconfig-2003-20261209    gcc-12.5.0
powerpc      randconfig-2004-20261209    gcc-12.5.0
powerpc      randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc     randconfig-r2104-20261209    gcc-8.5.0  cocci
powerpc64    randconfig-2000-20261209    gcc-13.5.0
powerpc64    randconfig-2001-20261209    gcc-13.5.0
powerpc64    randconfig-2002-20261209    gcc-13.5.0
powerpc64    randconfig-2003-20261209    gcc-12.5.0
powerpc64    randconfig-2004-20261209    gcc-12.5.0
powerpc64    randconfig-2200-20261209    clang-24   smatch
powerpc64   randconfig-r2103-20261209    gcc-8.5.0  cocci
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261209    clang-24
riscv        randconfig-2001-20261209    clang-24
riscv        randconfig-2002-20261209    clang-24
riscv        randconfig-2003-20261209    clang-24
riscv        randconfig-2004-20261209    clang-24
riscv        randconfig-2005-20261209    clang-24
riscv        randconfig-2006-20261209    gcc-16.2.0
riscv        randconfig-2007-20261209    gcc-16.2.0
riscv        randconfig-2200-20261209    clang-17   smatch
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261209    gcc-13.5.0
s390         randconfig-2001-20261209    gcc-13.5.0
s390         randconfig-2002-20261209    gcc-13.5.0
s390         randconfig-2003-20261209    gcc-13.5.0
s390         randconfig-2004-20261209    gcc-13.5.0
s390         randconfig-2005-20261209    gcc-13.5.0
s390         randconfig-2006-20261209    gcc-16.2.0
s390         randconfig-2007-20261209    gcc-16.2.0
s390         randconfig-2200-20261209    clang-24   smatch
s390        randconfig-r2111-20261209    gcc-8.5.0  cocci
sh                          defconfig    gcc-14
sh           randconfig-2000-20261209    gcc-14.4.0
sh           randconfig-2001-20261209    gcc-14.4.0
sh           randconfig-2002-20261209    gcc-14.4.0
sh           randconfig-2003-20261209    gcc-14.4.0
sh           randconfig-2004-20261209    gcc-14.4.0
sh           randconfig-2005-20261209    gcc-14.4.0
sh           randconfig-2006-20261209    gcc-16.2.0
sh           randconfig-2007-20261209    gcc-16.2.0
sh           randconfig-2200-20261209    gcc-12.5.0 smatch
sh           rts7751r2dplus_defconfig    gcc-16.2.0
sh                sh7785lcr_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261209    gcc-14
sparc        randconfig-2001-20261209    gcc-14
sparc        randconfig-2002-20261209    gcc-10.5.0
sparc        randconfig-2003-20261209    gcc-10.5.0
sparc        randconfig-2200-20261209    gcc-8.5.0  smatch
sparc       randconfig-r2300-20261209    gcc-14     sparse
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261209    gcc-14
sparc64      randconfig-2001-20261209    gcc-14
sparc64      randconfig-2002-20261209    gcc-10.5.0
sparc64      randconfig-2003-20261209    gcc-10.5.0
sparc64      randconfig-2200-20261209    clang-20   smatch
sparc64     randconfig-r2307-20261209    gcc-14     sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261209    gcc-14
um           randconfig-2001-20261209    gcc-14
um           randconfig-2002-20261209    gcc-10.5.0
um           randconfig-2003-20261209    gcc-10.5.0
um           randconfig-2200-20261209    gcc-14     smatch
um          randconfig-r2303-20261209    gcc-14     sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261209    gcc-14
x86_64       randconfig-2001-20261209    gcc-14
x86_64       randconfig-2002-20261209    gcc-14
x86_64       randconfig-2003-20261209    gcc-14
x86_64       randconfig-2004-20261209    gcc-14
x86_64       randconfig-2005-20261209    gcc-14
x86_64       randconfig-2006-20261209    gcc-12
x86_64       randconfig-2007-20261209    gcc-12
x86_64       randconfig-2008-20261209    gcc-12
x86_64       randconfig-2009-20261209    gcc-12
x86_64       randconfig-2010-20261209    gcc-12
x86_64       randconfig-2011-20261209    gcc-12
x86_64       randconfig-2100-20261209    gcc-13     cocci
x86_64       randconfig-2101-20261209    gcc-13     cocci
x86_64       randconfig-2102-20261209    gcc-13     cocci
x86_64       randconfig-2103-20261209    gcc-13     cocci
x86_64       randconfig-2104-20261209    gcc-13     cocci
x86_64       randconfig-2105-20261209    gcc-13     cocci
x86_64       randconfig-2200-20261209    gcc-14     smatch
x86_64       randconfig-2300-20261209    clang-22   sparse
x86_64       randconfig-2301-20261209    clang-22   sparse
x86_64       randconfig-2302-20261209    clang-22   sparse
x86_64      randconfig-r2311-20261209    gcc-14     sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-22
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-22
x86_64                  rhel-9.4-rust    clang-23
xtensa       randconfig-2000-20261209    clang-24
xtensa       randconfig-2001-20261209    clang-24
xtensa       randconfig-2002-20261209    gcc-10.5.0
xtensa       randconfig-2003-20261209    gcc-10.5.0
xtensa       randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa      randconfig-r2108-20261209    gcc-8.5.0  cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
