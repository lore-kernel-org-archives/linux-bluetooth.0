Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839834;
	b=loyWG0CAdFAzq4S0IkxKebjN4GCkm47ka/m4S3jaX9bGICzu6u3ufoe4CU4St7NuPc+S
	 lCoElpkxgHB2eOtGtOk3ru3IQNAIz7FeU6F+5SFx7akJ5ECRgl/Ko/vKCJlRGfxPWcit6
	 5MH3ThHZpQkmc5n8MuWdu0pRLehZIrdCfxrYFUh4S3Auti+b2IH1D8Vi2T4niqZ/sdeQc
	 Yj+t9B0A8Hc2i4RtyNvSh8kji7JI8CvJrf/pOSuZHXlCuqzCTDvGimrZVjwMX5LZ78ZHt
	 ARCgNmLC/yTDZ3Ag67Pmfk4iSmxbCtNvEqZm+zdxVHBEIBt4zC1Km6c1IR2LkTX+nsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839834;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BdwiJIdO9oTxVa0e6sbGPmK4ta3AY8Xaj2YQMZeAktY=;
	b=Rn/zYnJei2Kld36MbOzi5Howdv7+wcZ5dzt5fp7fjacO0yLAsjiCloB0KfoqZ322m5XB
	 Nr9ar8QIB5OZzjK2wcH2+swKCc4qZ4IGvczMvDmuXbQg+Tg+owdkIbVmSTqDS6eNLvG2k
	 IxCaENbRB4gWcVhDmEmbWV++mW5cwxvOuDgdNy3V4PJELz9K+DHEMnOrsJ1KnjgqUhOrh
	 5UVXydX4uZzcM8MESOO6NY/sZAakIh3iIiJjUpb5SZwCzmn8FP1Bh+MjdsQ1GmteEpEER
	 +5MMdMa8J3Ed45Mgbje8PTGoLEEfCX22suAZw/c7CiFgOyOZ3oVrYDdyneVngvY7HCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i8tWNQvV;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA6E606A335
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 07:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA6E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i8tWNQvV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797839833; x=1829375833;
  h=date:from:to:cc:subject:message-id;
  bh=BdwiJIdO9oTxVa0e6sbGPmK4ta3AY8Xaj2YQMZeAktY=;
  b=i8tWNQvVYeqwaMra3RouMQl3iJRix2q1NDdXwKDrlogsvXYAAcEUdrja
   PRQxXO9gohTrQzc+Mm8rrA5MCP3M3aVs4tZFRpQm7HvtaAyz93DQ5AJ7b
   8AOrQz5w1Rxfc+ED+zCZyqdLDOuU3IlEuJqmQLkbd7mBvSqbVeGCuusgZ
   BbYiSPy0omgWBU4leqv6eIHcJ7Rwpgt5njzTFuIsKBpxSi7HHVsoBgsEh
   8Z7KdQ3EcOXYSbYlrDdxP2+06FuNjhw+m0y9dShdnweiF60szwHl0gMm/
   rGX7zqIq8l+4R0C8HoDumFBOgfI/9vYI90htaoRl260Xk80raT20wBGmU
   w==;
X-CSE-ConnectionGUID: 3R/nY0lbQ0GjDPZdSG4e0A==
X-CSE-MsgGUID: gKmE5DGHT2GwscHGp4M14g==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6940140"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6940140"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:57:12 -0800
X-CSE-ConnectionGUID: PM1BFza6RQ+VoNsjk+cx2A==
X-CSE-MsgGUID: SajNY3noQTWHuUepRpVCYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18545734"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 20 Dec 2026 23:57:11 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfYGa-000000001fn-3GTE;
	Mon, 21 Dec 2026 07:57:08 +0000
Date: Mon, 21 Dec 2026 15:56:17 +0800
From: kernel test robot <lkp@intel.com>
To: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: linux-bluetooth@vger.kernel.org
Subject: [bluetooth-next:master] BUILD SUCCESS
 0c7c851510a20a7151e0df64861ed380f17e07dc
Message-ID: <20261221155617.aG7nEuSt-lkp@intel.com>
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
branch HEAD: 0c7c851510a20a7151e0df64861ed380f17e07dc  Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851

elapsed time: 3818m

configs tested: 235
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                        allnoconfig    gcc-16.2.0
alpha                          defconfig    clang-22
alpha           randconfig-2000-20261221    gcc-11.5.0
alpha           randconfig-2001-20261221    gcc-11.5.0
alpha           randconfig-2200-20261221    gcc-11.5.0 smatch
alpha          randconfig-r2111-20261221    clang-23   cocci
arc                          allnoconfig    gcc-16.2.0
arc                            defconfig    clang-22
arc             randconfig-2000-20261221    gcc-8.5.0
arc             randconfig-2001-20261221    gcc-8.5.0
arc             randconfig-2002-20261221    gcc-8.5.0
arc             randconfig-2003-20261221    gcc-8.5.0
arc             randconfig-2004-20261221    gcc-8.5.0
arc             randconfig-2005-20261221    gcc-8.5.0
arc             randconfig-2006-20261221    gcc-8.5.0
arc             randconfig-2007-20261221    gcc-8.5.0
arc             randconfig-2200-20261221    gcc-11.5.0 smatch
arm                          allnoconfig    gcc-16.2.0
arm                            defconfig    clang-22
arm                  omap2plus_defconfig    gcc-16.2.0
arm                    orion5x_defconfig    gcc-16.2.0
arm             randconfig-2000-20261221    clang-24
arm             randconfig-2001-20261221    clang-24
arm             randconfig-2002-20261221    clang-24
arm             randconfig-2003-20261221    gcc-8.5.0
arm             randconfig-2004-20261221    gcc-8.5.0
arm             randconfig-2005-20261221    gcc-8.5.0
arm             randconfig-2006-20261221    gcc-8.5.0
arm             randconfig-2200-20261221    clang-24   smatch
arm            randconfig-r2108-20261221    clang-23   cocci
arm            randconfig-r2110-20261221    clang-23   cocci
arm            randconfig-r2111-20261221    gcc-11.5.0 cocci
arm                   spear6xx_defconfig    gcc-16.2.0
arm64                        allnoconfig    gcc-16.2.0
arm64                          defconfig    clang-22
arm64           randconfig-2000-20261221    clang-24
arm64           randconfig-2001-20261221    clang-24
arm64           randconfig-2002-20261221    clang-24
arm64           randconfig-2003-20261221    gcc-15.3.0
arm64           randconfig-2004-20261221    gcc-15.3.0
arm64           randconfig-2005-20261221    gcc-15.3.0
arm64           randconfig-2006-20261221    gcc-15.3.0
arm64           randconfig-2200-20261221    gcc-12.5.0 smatch
arm64          randconfig-r2103-20261218    gcc-11.5.0 cocci
csky                         allnoconfig    gcc-16.2.0
csky                           defconfig    clang-22
csky            randconfig-2000-20261221    gcc-8.5.0
csky            randconfig-2001-20261221    gcc-8.5.0
csky            randconfig-2002-20261221    gcc-15.3.0
csky            randconfig-2003-20261221    gcc-15.3.0
csky            randconfig-2200-20261221    gcc-11.5.0 smatch
hexagon                      allnoconfig    gcc-16.2.0
hexagon                        defconfig    clang-22
hexagon         randconfig-2000-20261221    gcc-8.5.0
hexagon         randconfig-2001-20261221    gcc-8.5.0
hexagon         randconfig-2002-20261221    gcc-11.5.0
hexagon         randconfig-2003-20261221    gcc-11.5.0
hexagon         randconfig-2200-20261221    clang-24   smatch
i386                         allnoconfig    gcc-16.2.0
i386                           defconfig    clang-22
i386            randconfig-2000-20261221    gcc-14
i386            randconfig-2001-20261221    gcc-14
i386            randconfig-2002-20261221    gcc-14
i386            randconfig-2003-20261221    gcc-14
i386            randconfig-2004-20261221    gcc-14
i386            randconfig-2005-20261221    gcc-14
i386            randconfig-2006-20261221    gcc-14
i386            randconfig-2007-20261221    gcc-14
i386            randconfig-2008-20261221    gcc-14
i386            randconfig-2009-20261221    gcc-14
i386            randconfig-2010-20261221    gcc-14
i386            randconfig-2011-20261221    gcc-14
i386            randconfig-2012-20261221    gcc-14
i386            randconfig-2100-20261221    gcc-14     cocci
i386            randconfig-2101-20261221    gcc-14     cocci
i386            randconfig-2102-20261221    gcc-14     cocci
i386            randconfig-2103-20261221    gcc-14     cocci
i386            randconfig-2104-20261221    gcc-14     cocci
i386            randconfig-2105-20261221    gcc-14     cocci
i386            randconfig-2200-20261221    clang-23   smatch
loongarch                    allnoconfig    gcc-16.2.0
loongarch                      defconfig    gcc-16.2.0
loongarch       randconfig-2000-20261221    gcc-8.5.0
loongarch       randconfig-2001-20261221    gcc-8.5.0
loongarch       randconfig-2002-20261221    gcc-11.5.0
loongarch       randconfig-2003-20261221    gcc-11.5.0
loongarch       randconfig-2200-20261221    clang-24   smatch
loongarch      randconfig-r2106-20261221    gcc-11.5.0 cocci
loongarch      randconfig-r2107-20261221    gcc-11.5.0 cocci
m68k                         allnoconfig    gcc-16.2.0
m68k                           defconfig    gcc-16.2.0
m68k                     multi_defconfig    gcc-16.2.0
m68k            randconfig-2000-20261221    gcc-11.5.0
m68k            randconfig-2001-20261221    gcc-11.5.0
m68k            randconfig-2200-20261221    gcc-10.5.0 smatch
m68k           randconfig-r2108-20261221    gcc-11.5.0 cocci
microblaze                   allnoconfig    gcc-16.2.0
microblaze                     defconfig    gcc-16.2.0
microblaze      randconfig-2000-20261221    gcc-11.5.0
microblaze      randconfig-2001-20261221    gcc-11.5.0
microblaze      randconfig-2200-20261221    gcc-15.3.0 smatch
microblaze     randconfig-r2107-20261221    clang-23   cocci
mips                         allnoconfig    gcc-16.2.0
mips            randconfig-2000-20261221    gcc-13.5.0
mips            randconfig-2001-20261221    gcc-13.5.0
mips            randconfig-2002-20261221    gcc-13.5.0
mips            randconfig-2200-20261221    gcc-9.5.0  smatch
nios2                    10m50_defconfig    gcc-16.2.0
nios2                          defconfig    gcc-16.2.0
nios2           randconfig-2000-20261221    gcc-8.5.0
nios2           randconfig-2001-20261221    gcc-8.5.0
nios2           randconfig-2002-20261221    gcc-11.5.0
nios2           randconfig-2003-20261221    gcc-11.5.0
nios2           randconfig-2200-20261221    gcc-8.5.0  smatch
openrisc    de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                       defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261221    gcc-13.5.0
openrisc        randconfig-2001-20261221    gcc-13.5.0
openrisc        randconfig-2002-20261221    gcc-13.5.0
openrisc        randconfig-2200-20261221    gcc-15.3.0 smatch
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261221    gcc-8.5.0
parisc          randconfig-2001-20261221    gcc-8.5.0
parisc          randconfig-2002-20261221    clang-24
parisc          randconfig-2003-20261221    clang-24
parisc          randconfig-2200-20261221    gcc-9.5.0  smatch
parisc         randconfig-r2105-20261218    gcc-9.5.0  cocci
parisc         randconfig-r2109-20261221    gcc-11.5.0 cocci
parisc         randconfig-r2110-20261221    gcc-11.5.0 cocci
parisc64                       defconfig    gcc-16.2.0
powerpc                 mgcoge_defconfig    gcc-16.2.0
powerpc              microwatt_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261221    gcc-8.5.0
powerpc         randconfig-2001-20261221    gcc-8.5.0
powerpc         randconfig-2002-20261221    gcc-8.5.0
powerpc         randconfig-2003-20261221    clang-24
powerpc         randconfig-2004-20261221    clang-24
powerpc         randconfig-2200-20261221    clang-17   smatch
powerpc        randconfig-r2102-20261218    clang-24   cocci
powerpc64       randconfig-2000-20261221    gcc-8.5.0
powerpc64       randconfig-2001-20261221    gcc-8.5.0
powerpc64       randconfig-2002-20261221    gcc-8.5.0
powerpc64       randconfig-2003-20261221    clang-24
powerpc64       randconfig-2004-20261221    clang-24
powerpc64       randconfig-2200-20261221    gcc-16.2.0 smatch
powerpc64      randconfig-r2101-20261218    gcc-10.5.0 cocci
powerpc64      randconfig-r2109-20261221    clang-23   cocci
riscv                          defconfig    gcc-16.2.0
riscv               nommu_k210_defconfig    gcc-16.2.0
riscv           randconfig-2000-20261221    clang-17
riscv           randconfig-2001-20261221    clang-17
riscv           randconfig-2002-20261221    clang-17
riscv           randconfig-2003-20261221    clang-17
riscv           randconfig-2004-20261221    clang-17
riscv           randconfig-2005-20261221    clang-17
riscv           randconfig-2006-20261221    gcc-16.2.0
riscv           randconfig-2007-20261221    gcc-16.2.0
riscv           randconfig-2200-20261221    gcc-8.5.0  smatch
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261221    clang-17
s390            randconfig-2001-20261221    clang-17
s390            randconfig-2002-20261221    clang-17
s390            randconfig-2003-20261221    clang-17
s390            randconfig-2004-20261221    clang-17
s390            randconfig-2005-20261221    clang-17
s390            randconfig-2006-20261221    gcc-16.2.0
s390            randconfig-2007-20261221    gcc-16.2.0
s390            randconfig-2200-20261221    clang-17   smatch
sh                             defconfig    clang-24
sh                   edosk7705_defconfig    gcc-16.2.0
sh              randconfig-2000-20261218    gcc-10.5.0
sh              randconfig-2000-20261221    gcc-16.2.0
sh              randconfig-2001-20261218    gcc-12.5.0
sh              randconfig-2001-20261221    gcc-16.2.0
sh              randconfig-2002-20261218    gcc-14.4.0
sh              randconfig-2002-20261221    gcc-16.2.0
sh              randconfig-2003-20261218    gcc-12.5.0
sh              randconfig-2003-20261221    gcc-16.2.0
sh              randconfig-2004-20261218    gcc-10.5.0
sh              randconfig-2004-20261221    gcc-16.2.0
sh              randconfig-2005-20261218    gcc-16.2.0
sh              randconfig-2005-20261221    gcc-16.2.0
sh              randconfig-2006-20261221    gcc-16.2.0
sh              randconfig-2007-20261221    gcc-16.2.0
sh              randconfig-2200-20261221    gcc-16.2.0 smatch
sh                     sdk7780_defconfig    gcc-16.2.0
sh                     sdk7786_defconfig    gcc-16.2.0
sh                      se7705_defconfig    gcc-16.2.0
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261221    gcc-14
sparc           randconfig-2001-20261221    gcc-14
sparc           randconfig-2002-20261221    gcc-8.5.0
sparc           randconfig-2003-20261221    gcc-8.5.0
sparc           randconfig-2200-20261221    gcc-11.5.0 smatch
sparc          randconfig-r2104-20261218    gcc-14.4.0 cocci
sparc64                        defconfig    clang-24
sparc64         randconfig-2000-20261221    gcc-14
sparc64         randconfig-2001-20261221    gcc-14
sparc64         randconfig-2002-20261221    gcc-8.5.0
sparc64         randconfig-2003-20261221    gcc-8.5.0
sparc64         randconfig-2200-20261221    clang-21   smatch
sparc64        randconfig-r2106-20261221    clang-23   cocci
um                          alldefconfig    gcc-16.2.0
um                             defconfig    clang-24
um                        i386_defconfig    clang-24
um              randconfig-2000-20261221    gcc-14
um              randconfig-2001-20261221    gcc-14
um              randconfig-2002-20261221    gcc-8.5.0
um              randconfig-2003-20261221    gcc-8.5.0
um              randconfig-2200-20261221    clang-24   smatch
um             randconfig-r2100-20261218    clang-24   cocci
um                      x86_64_defconfig    clang-24
x86_64                         defconfig    clang-24
x86_64                             kexec    gcc-14
x86_64          randconfig-2000-20261221    clang-23
x86_64          randconfig-2001-20261221    clang-23
x86_64          randconfig-2002-20261221    clang-23
x86_64          randconfig-2003-20261221    clang-23
x86_64          randconfig-2004-20261221    clang-23
x86_64          randconfig-2005-20261221    clang-23
x86_64          randconfig-2200-20261221    clang-23   smatch
x86_64                          rhel-9.4    gcc-14
x86_64                      rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-func    gcc-14
x86_64               rhel-9.4-kselftests    gcc-14
x86_64                    rhel-9.4-kunit    clang-23
x86_64                      rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-rust    clang-23
xtensa           generic_kc705_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261221    gcc-8.5.0
xtensa          randconfig-2001-20261221    gcc-8.5.0
xtensa          randconfig-2002-20261221    gcc-8.5.0
xtensa          randconfig-2003-20261221    gcc-8.5.0
xtensa          randconfig-2200-20261221    gcc-13.5.0 smatch
xtensa               xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
