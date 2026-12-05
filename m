Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434352;
	b=Hi2TcNt2WpTM4c22ULqFYNFMi82ZsbQMarB4tvyzjMALOR8vcIiXUr687jjrJ0fKrpUz
	 tvvSGY634/Vjeup9CUnKxgGOuJpKW5clB4wo6cnbICbmgV1JmDVXtoEItDTFWL8bZ8bbv
	 6r0HZVK7zf+0ds9LCue0Ysxo6M9UG07+UaIyEYktiUECaj1o4yjSh+ngtVQ2dZIq/XpXO
	 rVf2mMXis+2s1VdeoLKYu7hjbGmmBGU512+/osMiku6NBD6g1pIYed6u7+5qfawZvCCml
	 2lxxM3X0qOvemb2IhZm3+uUf3nd5+FI5XoLbH1GXfRggJtGhSi49rm2yMe+cL/yeqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434352;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PIgamTI4/EBzpbFirB3IuWw0lgSVeudMDrAUAx9CVL4=;
	b=gnRK8uk0xfPpbz4WKaB3Z7ugl1eYNAYYPV5Kwj9tvTUyOqssdkrJtn4vGgqYDiEB0GRi
	 ZbwbtcACe14HixXXf9xGBQ0TEOjrztU8ewrjpoHQ1PeCSkfVy+lUmZXHGqkZnOWXGRbkf
	 wX+r7FLOyfe4Tpsn5fDuruqa1iche0pXSt7m0Uot0PQrzG7gc6HP0BRDSvuhFz6jXSRcA
	 J4VTUA6C0se6GJA/D5DS/Y2D3emwGwJu+oahqvKa4zX+0hLQE8GCF3RIzw62vY+XxTg7U
	 8cqbAEvbx1e1CUd5aT++Fz//Gw5tJcoCS0+b4rwhbiqKJj0B6N6ur3JXBg3uCiJACWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VZ5hFfjg;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA156606A337
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 01:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA156606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VZ5hFfjg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796434347; x=1827970347;
  h=date:from:to:cc:subject:message-id;
  bh=PIgamTI4/EBzpbFirB3IuWw0lgSVeudMDrAUAx9CVL4=;
  b=VZ5hFfjgOy4b1BzBmzgU8HtMz/piWkVNbjdOMRgV5GFuaYRZB1/EcRQf
   xPm3+wVRFksUTpTnj62iK7Qh+7OSxgKFbiKSJTOQ2bEDpsGu2cZ9bj4Qo
   91AZwkL7IKMR2MYrpRmjQsC2zaYopGT3rgCSxWIOLwpdMkh5+7QcF2NEp
   GCKrzh7Xh0U0rWiU9JKFvOzkuOJBmPxMYpmES+SoU0hRFaduDBjSNsLk0
   M1PJ3J/tkuLsIc/ki1wnN7rbSSaHhn6SEMXCxeiBeILoIes7+2WUkoT5z
   sFzUZ+4+vL8EE4ubys9P47VWTmCpfd8J2IqjJoW0qnXhmQHLwvRuDh1Ym
   w==;
X-CSE-ConnectionGUID: vnImCH0hQ0q91jiG9QQRVA==
X-CSE-MsgGUID: 7wNNZ7euSw+4XQohi6ABTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5342721"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5342721"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:32:26 -0800
X-CSE-ConnectionGUID: Id5S7SBXS9yCkqrmpeZFcg==
X-CSE-MsgGUID: s18MLyRxRyKe0juKE2rLMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14329502"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 04 Dec 2026 17:32:25 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZedS-00000001lR1-3CgU;
	Sat, 05 Dec 2026 01:32:22 +0000
Date: Sat, 05 Dec 2026 09:31:33 +0800
From: kernel test robot <lkp@intel.com>
To: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: linux-bluetooth@vger.kernel.org
Subject: [bluetooth-next:master] BUILD SUCCESS WITH UNVERIFIED
 WARNING 738af1958d2e7205008ca818352199ae8e454509
Message-ID: <20261205093133.kNFPoM9h-lkp@intel.com>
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
branch HEAD: 738af1958d2e7205008ca818352199ae8e454509  Bluetooth: btintel_pcie: Dispatch yoyo triggers at timepoints

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261124042330.XroCvlEs-lkp@intel.com

    drivers/bluetooth/btintel_pcie.c:1089:3-13: second lock on line 1089

Warning ids grouped by kconfigs:

recent_errors
`-- i386-randconfig-2104-20261203
    `-- drivers-bluetooth-btintel_pcie.c:second-lock-on-line

elapsed time: 2927m

configs tested: 197
configs skipped: 0

tested configs:
alpha        randconfig-2000-20261203    gcc-12.5.0
alpha        randconfig-2001-20261203    gcc-8.5.0
alpha        randconfig-2200-20261203    gcc-8.5.0  smatch
alpha       randconfig-r2103-20261203    gcc-14.4.0 cocci
arc          randconfig-2000-20261203    gcc-12.5.0
arc          randconfig-2000-20261204    gcc-15.3.0
arc          randconfig-2001-20261203    gcc-14.4.0
arc          randconfig-2001-20261204    gcc-15.3.0
arc          randconfig-2002-20261203    gcc-8.5.0
arc          randconfig-2002-20261204    gcc-15.3.0
arc          randconfig-2003-20261203    gcc-14.4.0
arc          randconfig-2003-20261204    gcc-15.3.0
arc          randconfig-2004-20261203    gcc-16.2.0
arc          randconfig-2004-20261204    gcc-15.3.0
arc          randconfig-2005-20261203    gcc-14.4.0
arc          randconfig-2005-20261204    gcc-15.3.0
arc          randconfig-2200-20261203    gcc-8.5.0  smatch
arc         randconfig-r2107-20261203    gcc-8.5.0  cocci
arm          randconfig-2000-20261203    gcc-10.5.0
arm          randconfig-2001-20261203    clang-24
arm          randconfig-2002-20261203    gcc-14.4.0
arm          randconfig-2200-20261204    gcc-8.5.0  smatch
arm64        randconfig-2000-20261203    gcc-8.5.0
arm64        randconfig-2001-20261203    gcc-13.5.0
arm64        randconfig-2002-20261203    clang-24
arm64        randconfig-2200-20261204    gcc-14.4.0 smatch
arm64       randconfig-r2109-20261204    gcc-12.5.0 cocci
csky         randconfig-2000-20261203    gcc-16.2.0
csky         randconfig-2001-20261203    gcc-14.4.0
csky         randconfig-2200-20261203    gcc-10.5.0 smatch
csky         randconfig-2200-20261204    gcc-16.2.0 smatch
csky        randconfig-r2101-20261204    gcc-16.2.0 cocci
csky        randconfig-r2303-20261204    gcc-9.5.0  sparse
hexagon      randconfig-2000-20261203    clang-24
hexagon      randconfig-2001-20261203    clang-24
hexagon      randconfig-2200-20261203    clang-17   smatch
hexagon      randconfig-2200-20261204    clang-17   smatch
hexagon     randconfig-r2100-20261204    gcc-16.2.0 cocci
hexagon     randconfig-r2107-20261204    gcc-12.5.0 cocci
hexagon     randconfig-r2111-20261203    clang-17   cocci
i386         randconfig-2000-20261203    clang-22
i386         randconfig-2001-20261203    gcc-14
i386         randconfig-2002-20261203    gcc-12
i386         randconfig-2003-20261203    gcc-14
i386         randconfig-2004-20261203    gcc-14
i386         randconfig-2005-20261203    clang-22
i386         randconfig-2100-20261203    clang-22   cocci
i386         randconfig-2100-20261204    gcc-14     cocci
i386         randconfig-2101-20261203    gcc-14     cocci
i386         randconfig-2101-20261204    gcc-14     cocci
i386         randconfig-2102-20261203    gcc-14     cocci
i386         randconfig-2102-20261204    gcc-14     cocci
i386         randconfig-2103-20261203    clang-22   cocci
i386         randconfig-2103-20261204    gcc-14     cocci
i386         randconfig-2104-20261203    clang-22   cocci
i386         randconfig-2104-20261204    gcc-14     cocci
i386         randconfig-2105-20261203    gcc-14     cocci
i386         randconfig-2105-20261204    gcc-14     cocci
i386         randconfig-2200-20261203    gcc-14     smatch
i386        randconfig-r2300-20261203    clang-22   sparse
loongarch    randconfig-2000-20261203    gcc-16.2.0
loongarch    randconfig-2000-20261204    clang-24
loongarch    randconfig-2001-20261203    gcc-16.2.0
loongarch    randconfig-2001-20261204    clang-24
loongarch    randconfig-2200-20261203    clang-24   smatch
loongarch    randconfig-2200-20261204    clang-18   smatch
loongarch   randconfig-r2304-20261203    gcc-16.2.0 sparse
m68k         randconfig-2000-20261203    gcc-13.5.0
m68k         randconfig-2001-20261203    gcc-15.3.0
m68k         randconfig-2200-20261203    gcc-11.5.0 smatch
m68k         randconfig-2200-20261204    gcc-16.2.0 smatch
m68k        randconfig-r2102-20261203    gcc-12.5.0 cocci
m68k        randconfig-r2110-20261203    gcc-15.3.0 cocci
microblaze   randconfig-2000-20261203    gcc-16.2.0
microblaze   randconfig-2001-20261203    gcc-10.5.0
microblaze   randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze  randconfig-r2103-20261204    gcc-16.2.0 cocci
microblaze  randconfig-r2305-20261204    gcc-9.5.0  sparse
mips         randconfig-2000-20261203    clang-18
mips         randconfig-2001-20261203    gcc-16.2.0
mips         randconfig-2002-20261203    gcc-14.4.0
mips         randconfig-2200-20261203    clang-17   smatch
mips         randconfig-2200-20261204    gcc-11.5.0 smatch
mips        randconfig-r2104-20261203    gcc-8.5.0  cocci
mips        randconfig-r2105-20261204    gcc-16.2.0 cocci
mips        randconfig-r2106-20261203    gcc-15.3.0 cocci
mips        randconfig-r2108-20261203    gcc-11.5.0 cocci
nios2        randconfig-2000-20261203    gcc-11.5.0
nios2        randconfig-2000-20261204    clang-24
nios2        randconfig-2001-20261203    gcc-8.5.0
nios2        randconfig-2001-20261204    clang-24
nios2        randconfig-2200-20261203    gcc-10.5.0 smatch
nios2        randconfig-2200-20261204    gcc-8.5.0  smatch
openrisc     randconfig-2000-20261203    gcc-16.2.0
openrisc     randconfig-2001-20261203    gcc-16.2.0
openrisc     randconfig-2002-20261203    gcc-12.5.0
openrisc     randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261204    gcc-9.5.0  smatch
parisc       randconfig-2000-20261203    gcc-14.4.0
parisc       randconfig-2000-20261204    clang-24
parisc       randconfig-2001-20261203    gcc-12.5.0
parisc       randconfig-2001-20261204    clang-24
parisc       randconfig-2200-20261203    gcc-16.2.0 smatch
parisc      randconfig-r2100-20261203    gcc-13.5.0 cocci
parisc      randconfig-r2106-20261204    gcc-12.5.0 cocci
parisc      randconfig-r2109-20261203    gcc-8.5.0  cocci
parisc      randconfig-r2301-20261203    gcc-13.5.0 sparse
parisc      randconfig-r2302-20261204    gcc-9.5.0  sparse
parisc      randconfig-r2303-20261203    gcc-9.5.0  sparse
powerpc      randconfig-2000-20261204    clang-17
powerpc      randconfig-2001-20261204    clang-17
powerpc      randconfig-2002-20261204    clang-17
powerpc      randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc      randconfig-2200-20261204    clang-24   smatch
powerpc64    randconfig-2000-20261204    clang-17
powerpc64    randconfig-2001-20261204    clang-17
powerpc64    randconfig-2002-20261204    clang-17
powerpc64    randconfig-2200-20261203    gcc-8.5.0  smatch
riscv        randconfig-2000-20261203    gcc-8.5.0
riscv        randconfig-2001-20261203    gcc-15.3.0
riscv        randconfig-2002-20261203    clang-24
riscv        randconfig-2003-20261203    clang-17
riscv        randconfig-2004-20261203    clang-22
riscv        randconfig-2005-20261203    gcc-8.5.0
riscv        randconfig-2200-20261203    gcc-8.5.0  smatch
riscv       randconfig-r2102-20261204    gcc-16.2.0 cocci
riscv       randconfig-r2108-20261204    gcc-12.5.0 cocci
s390         randconfig-2000-20261203    clang-22
s390         randconfig-2001-20261203    clang-24
s390         randconfig-2002-20261203    clang-22
s390         randconfig-2003-20261203    gcc-11.5.0
s390         randconfig-2004-20261203    gcc-9.5.0
s390         randconfig-2005-20261203    clang-17
s390         randconfig-2200-20261203    clang-17   smatch
s390         randconfig-2200-20261204    gcc-8.5.0  smatch
s390        randconfig-r2301-20261204    gcc-9.5.0  sparse
sh           randconfig-2000-20261203    gcc-12.5.0
sh           randconfig-2001-20261203    gcc-10.5.0
sh           randconfig-2002-20261203    gcc-16.2.0
sh           randconfig-2003-20261203    gcc-10.5.0
sh           randconfig-2004-20261203    gcc-12.5.0
sh           randconfig-2005-20261203    gcc-10.5.0
sh           randconfig-2200-20261203    gcc-10.5.0 smatch
sh          randconfig-r2104-20261204    gcc-16.2.0 cocci
sh          randconfig-r2300-20261204    gcc-9.5.0  sparse
sparc        randconfig-2000-20261203    gcc-12.5.0
sparc        randconfig-2000-20261204    gcc-14
sparc        randconfig-2001-20261203    gcc-8.5.0
sparc        randconfig-2001-20261204    gcc-14
sparc        randconfig-2200-20261203    gcc-14.4.0 smatch
sparc        randconfig-2200-20261204    gcc-16.2.0 smatch
sparc       randconfig-r2101-20261203    gcc-8.5.0  cocci
sparc64      randconfig-2000-20261203    clang-20
sparc64      randconfig-2000-20261204    gcc-14
sparc64      randconfig-2001-20261203    gcc-11.5.0
sparc64      randconfig-2001-20261204    gcc-14
sparc64      randconfig-2200-20261203    clang-24   smatch
sparc64      randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64     randconfig-r2305-20261203    gcc-9.5.0  sparse
um           randconfig-2000-20261203    gcc-14
um           randconfig-2000-20261204    gcc-14
um           randconfig-2001-20261203    clang-24
um           randconfig-2001-20261204    gcc-14
um           randconfig-2200-20261203    clang-18   smatch
um           randconfig-2200-20261204    clang-21   smatch
um          randconfig-r2302-20261203    gcc-14     sparse
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261203    clang-22
x86_64       randconfig-2001-20261203    gcc-14
x86_64       randconfig-2002-20261203    gcc-14
x86_64       randconfig-2003-20261203    clang-22
x86_64       randconfig-2004-20261203    clang-22
x86_64       randconfig-2005-20261203    gcc-12
x86_64       randconfig-2100-20261203    clang-22   cocci
x86_64       randconfig-2101-20261203    gcc-14     cocci
x86_64       randconfig-2102-20261203    clang-22   cocci
x86_64       randconfig-2103-20261203    clang-22   cocci
x86_64       randconfig-2104-20261203    clang-22   cocci
x86_64       randconfig-2105-20261203    gcc-14     cocci
x86_64       randconfig-2200-20261203    gcc-14     smatch
x86_64       randconfig-2200-20261204    clang-22   smatch
x86_64      randconfig-r2105-20261203    clang-22   cocci
x86_64      randconfig-r2111-20261204    gcc-12.5.0 cocci
x86_64      randconfig-r2304-20261204    gcc-9.5.0  sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261203    gcc-14.4.0
xtensa       randconfig-2001-20261203    gcc-8.5.0
xtensa       randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa       randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa      randconfig-r2110-20261204    gcc-12.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
