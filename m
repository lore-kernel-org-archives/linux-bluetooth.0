Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719241;
	b=4srBwH3P4+A9eH7ZHG/f4De9iyiUUx3ojKIanYMJdMxzcDrxkfd7l80DWSew8gW/yNZP
	 7gLnmxAuUgIqdBDPtTKaEVT5g+G2P5P+NDxH8/T6e1jcEGw+YDUDQYaCJyKjOPC2Gdqo+
	 edGbgQMB9GS1AWjG7gA/biEfyjodMHzyARIWlYOfT4TcPOj/+nZ09eL35Zna42IDrSTN3
	 tZwR8GHrhaf1DOzPX3ZQAVRqOxiL+6XD2N+hN8pHt6tRAdSqucM9uce+05shL3YVYzrCW
	 tInYv2/xSEyMNXo7+25352Pw5ovKoR14cJW8hN7rl9gufDE7HAjVrj2A3ZOfzWlUhUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719241;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KWCXS8xqZujcmYfZG6dYddfEQwT3bHaoxQCwWbTsH8o=;
	b=IcsbLG/i5hh4VgoDc8eHkLUL5zg8qV9hPDIuIkfHippdgHwuu+D5xL7cWeXMeF02A32M
	 UWNxUs11w1sHqRhW/RqMbS6GoMo6VoWfkK++yX/oH5f9jjrCMKQNlyTa9BH75jAuMoFR+
	 QY8V5SWohCeHKqsMQYb88NU8+ntupEtvqF99Y0XKElHSlh/qojJ0EHYZOSHpQhQ16t/7q
	 Y36KxsiRhxeM55/Ri1oPY3Q1ZbT/Y8tZ8oWBEdWVvmOShE26U8LXCeE4NTmi9WoR8c94q
	 mhjJ+QUEUfLfI3if4v2SW+PPOeJ/grR9TiZ0GspE3AOcC6G1USoUlmOAKh1DOxuw01Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lgl6zQYP;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C980606A687
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 08:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C980606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lgl6zQYP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796719237; x=1828255237;
  h=date:from:to:cc:subject:message-id;
  bh=KWCXS8xqZujcmYfZG6dYddfEQwT3bHaoxQCwWbTsH8o=;
  b=lgl6zQYP+M0O8jrcgEQuT/GZfZgj7lRtl6N7FLAQkVcubm0IZmvoNdx+
   lf3aqMkXtregR1Lg6ztsan8SQbWSgimITPLXbGF3wMzg8Bbr5FDAIT9vy
   dcw3sq7Lgp6/F25a1hmUqseF9FxGWI9w7+BHRmSgg1U3cTk1BLspnQoRW
   xoBMx6z28wFNFBzACmi1wZCpuDn2/bYbD9IoUE7PUtXevilGFV22OFk7V
   AZzDMx21G5RwF/MCIp5ute83tnU9lcf9aSNhZ5zASbKPRiM4YfJQY7trO
   e3/fhFs954bHp49a7KaNRC5zrxTCG8D0eXG3i/KdfitzzYbsQT29rC1M9
   g==;
X-CSE-ConnectionGUID: cN1L/7qIQVCBz+g27/jFVg==
X-CSE-MsgGUID: xOiwRPa8RDyCy04nLkWllA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5761902"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5761902"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:40:36 -0800
X-CSE-ConnectionGUID: qFiA4rtUS6K9/v5v9KGDeA==
X-CSE-MsgGUID: CX0kaRptTLin3OZETpurHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15311426"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 08 Dec 2026 00:40:35 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaqkS-00000001rTp-3OzY;
	Tue, 08 Dec 2026 08:40:32 +0000
Date: Tue, 08 Dec 2026 16:40:28 +0800
From: kernel test robot <lkp@intel.com>
To: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: linux-bluetooth@vger.kernel.org
Subject: [bluetooth-next:master] BUILD SUCCESS
 2892a50b803affec7150e401867f729e9ae17169
Message-ID: <20261208164028.vIGWvtb2-lkp@intel.com>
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
branch HEAD: 2892a50b803affec7150e401867f729e9ae17169  Bluetooth: hci_qca: Wait for baudrate change event on WCN6750/6855/7850

elapsed time: 4445m

configs tested: 263
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261207    gcc-10.5.0
alpha        randconfig-2001-20261207    gcc-10.5.0
alpha        randconfig-2200-20261205    gcc-12.5.0 smatch
alpha        randconfig-2200-20261207    gcc-10.5.0 smatch
alpha       randconfig-r2105-20261207    gcc-10.5.0 cocci
alpha       randconfig-r2110-20261207    gcc-11.5.0 cocci
alpha       randconfig-r2306-20261205    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261205    gcc-14.4.0
arc          randconfig-2000-20261207    gcc-12.5.0
arc          randconfig-2001-20261205    gcc-8.5.0
arc          randconfig-2001-20261207    gcc-12.5.0
arc          randconfig-2002-20261205    gcc-14.4.0
arc          randconfig-2002-20261207    gcc-12.5.0
arc          randconfig-2003-20261205    gcc-12.5.0
arc          randconfig-2003-20261207    gcc-12.5.0
arc          randconfig-2004-20261205    gcc-10.5.0
arc          randconfig-2004-20261207    gcc-12.5.0
arc          randconfig-2005-20261205    gcc-12.5.0
arc          randconfig-2005-20261207    gcc-12.5.0
arc          randconfig-2006-20261207    gcc-16.2.0
arc          randconfig-2007-20261207    gcc-16.2.0
arc          randconfig-2200-20261205    gcc-12.5.0 smatch
arc          randconfig-2200-20261207    gcc-8.5.0  smatch
arc         randconfig-r2111-20261207    gcc-11.5.0 cocci
arm                         defconfig    gcc-16.2.0
arm                 nhk8815_defconfig    clang-24
arm          randconfig-2000-20261205    gcc-12.5.0
arm          randconfig-2000-20261207    clang-24
arm          randconfig-2001-20261205    clang-18
arm          randconfig-2001-20261207    clang-24
arm          randconfig-2002-20261205    gcc-8.5.0
arm          randconfig-2002-20261207    clang-24
arm          randconfig-2003-20261207    gcc-16.2.0
arm          randconfig-2004-20261207    gcc-16.2.0
arm          randconfig-2005-20261207    gcc-16.2.0
arm          randconfig-2006-20261207    gcc-16.2.0
arm          randconfig-2200-20261205    gcc-8.5.0  smatch
arm          randconfig-2200-20261207    clang-24   smatch
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261205    clang-24
arm64        randconfig-2000-20261207    clang-24
arm64        randconfig-2001-20261205    gcc-8.5.0
arm64        randconfig-2001-20261207    clang-24
arm64        randconfig-2002-20261205    clang-24
arm64        randconfig-2002-20261207    clang-24
arm64        randconfig-2003-20261207    gcc-8.5.0
arm64        randconfig-2004-20261207    gcc-8.5.0
arm64        randconfig-2005-20261207    gcc-8.5.0
arm64        randconfig-2006-20261207    gcc-8.5.0
arm64        randconfig-2200-20261207    gcc-8.5.0  smatch
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261205    gcc-16.2.0
csky         randconfig-2000-20261207    clang-17
csky         randconfig-2001-20261205    gcc-16.2.0
csky         randconfig-2001-20261207    clang-17
csky         randconfig-2002-20261207    gcc-8.5.0
csky         randconfig-2003-20261207    gcc-8.5.0
csky         randconfig-2200-20261207    gcc-14.4.0 smatch
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261205    clang-24
hexagon      randconfig-2000-20261207    clang-17
hexagon      randconfig-2001-20261205    clang-17
hexagon      randconfig-2001-20261207    clang-17
hexagon      randconfig-2002-20261207    gcc-8.5.0
hexagon      randconfig-2003-20261207    gcc-8.5.0
hexagon      randconfig-2200-20261205    clang-20   smatch
hexagon      randconfig-2200-20261207    clang-17   smatch
i386                        defconfig    gcc-16.2.0
i386         randconfig-2006-20261207    gcc-14
i386         randconfig-2007-20261207    gcc-14
i386         randconfig-2008-20261207    gcc-14
i386         randconfig-2009-20261207    gcc-14
i386         randconfig-2010-20261207    gcc-14
i386         randconfig-2011-20261207    gcc-14
i386         randconfig-2012-20261207    gcc-14
i386         randconfig-2100-20261207    clang-22   cocci
i386         randconfig-2101-20261207    clang-22   cocci
i386         randconfig-2102-20261207    clang-22   cocci
i386         randconfig-2103-20261207    clang-22   cocci
i386         randconfig-2104-20261207    clang-22   cocci
i386         randconfig-2105-20261207    clang-22   cocci
i386         randconfig-2200-20261207    clang-22   smatch
i386         randconfig-2300-20261207    clang-22   sparse
i386         randconfig-2301-20261207    clang-22   sparse
i386         randconfig-2302-20261207    clang-22   sparse
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261207    gcc-16.2.0
loongarch    randconfig-2001-20261207    gcc-16.2.0
loongarch    randconfig-2002-20261207    gcc-8.5.0
loongarch    randconfig-2003-20261207    gcc-8.5.0
loongarch    randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch    randconfig-2200-20261207    clang-24   smatch
m68k                        defconfig    clang-24
m68k         randconfig-2000-20261207    gcc-10.5.0
m68k         randconfig-2001-20261207    gcc-10.5.0
m68k         randconfig-2200-20261207    gcc-11.5.0 smatch
m68k        randconfig-r2102-20261205    gcc-10.5.0 cocci
m68k        randconfig-r2102-20261207    gcc-10.5.0 cocci
m68k        randconfig-r2103-20261207    gcc-10.5.0 cocci
m68k        randconfig-r2104-20261205    gcc-10.5.0 cocci
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261207    gcc-10.5.0
microblaze   randconfig-2001-20261207    gcc-10.5.0
mips                   ci20_defconfig    clang-24
mips                 cobalt_defconfig    clang-24
mips         randconfig-2000-20261205    clang-24
mips         randconfig-2000-20261207    gcc-16.2.0
mips         randconfig-2001-20261205    clang-20
mips         randconfig-2001-20261207    gcc-16.2.0
mips         randconfig-2002-20261205    gcc-12.5.0
mips         randconfig-2002-20261207    gcc-16.2.0
mips         randconfig-2200-20261205    clang-17   smatch
mips         randconfig-2200-20261207    gcc-8.5.0  smatch
mips        randconfig-r2100-20261205    clang-21   cocci
mips        randconfig-r2101-20261207    gcc-10.5.0 cocci
mips        randconfig-r2106-20261207    gcc-11.5.0 cocci
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261207    gcc-16.2.0
nios2        randconfig-2001-20261207    gcc-16.2.0
nios2        randconfig-2002-20261207    gcc-8.5.0
nios2        randconfig-2003-20261207    gcc-8.5.0
nios2        randconfig-2200-20261205    gcc-8.5.0  smatch
nios2        randconfig-2200-20261207    gcc-8.5.0  smatch
openrisc     randconfig-2000-20261205    gcc-16.2.0
openrisc     randconfig-2000-20261207    gcc-16.2.0
openrisc     randconfig-2001-20261205    gcc-16.2.0
openrisc     randconfig-2001-20261207    gcc-16.2.0
openrisc     randconfig-2002-20261205    gcc-14.4.0
openrisc     randconfig-2002-20261207    gcc-16.2.0
openrisc     randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc               virt_defconfig    clang-24
parisc       randconfig-2000-20261207    gcc-16.2.0
parisc       randconfig-2001-20261207    gcc-16.2.0
parisc       randconfig-2002-20261207    gcc-14.4.0
parisc       randconfig-2003-20261207    gcc-14.4.0
parisc       randconfig-2200-20261207    gcc-16.2.0 smatch
parisc64                    defconfig    clang-24
powerpc           bluestone_defconfig    clang-24
powerpc      randconfig-2000-20261205    gcc-15.3.0
powerpc      randconfig-2000-20261207    gcc-8.5.0
powerpc      randconfig-2001-20261205    gcc-8.5.0
powerpc      randconfig-2001-20261207    gcc-8.5.0
powerpc      randconfig-2002-20261205    clang-20
powerpc      randconfig-2002-20261207    gcc-8.5.0
powerpc      randconfig-2003-20261207    gcc-14.4.0
powerpc      randconfig-2004-20261207    gcc-14.4.0
powerpc      randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64    randconfig-2000-20261205    gcc-10.5.0
powerpc64    randconfig-2000-20261207    gcc-8.5.0
powerpc64    randconfig-2001-20261205    clang-24
powerpc64    randconfig-2001-20261207    gcc-8.5.0
powerpc64    randconfig-2002-20261205    gcc-13.5.0
powerpc64    randconfig-2002-20261207    gcc-8.5.0
powerpc64    randconfig-2003-20261207    gcc-14.4.0
powerpc64    randconfig-2004-20261207    gcc-14.4.0
powerpc64    randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64   randconfig-r2107-20261207    gcc-11.5.0 cocci
powerpc64   randconfig-r2309-20261205    clang-24   sparse
riscv        randconfig-2006-20261208    gcc-11.5.0
riscv        randconfig-2007-20261208    gcc-11.5.0
riscv        randconfig-2200-20261207    gcc-8.5.0  smatch
s390         randconfig-2000-20261207    gcc-8.5.0
s390         randconfig-2001-20261207    gcc-8.5.0
s390         randconfig-2002-20261207    gcc-8.5.0
s390         randconfig-2003-20261207    gcc-8.5.0
s390         randconfig-2004-20261207    gcc-8.5.0
s390         randconfig-2005-20261207    gcc-8.5.0
s390         randconfig-2006-20261208    gcc-11.5.0
s390         randconfig-2007-20261208    gcc-11.5.0
s390         randconfig-2200-20261207    gcc-11.5.0 smatch
s390        randconfig-r2101-20261205    clang-24   cocci
s390        randconfig-r2105-20261205    clang-24   cocci
s390        randconfig-r2109-20261207    gcc-11.5.0 cocci
sh                          defconfig    gcc-14
sh           randconfig-2000-20261205    gcc-10.5.0
sh           randconfig-2000-20261207    gcc-16.2.0
sh           randconfig-2001-20261205    gcc-16.2.0
sh           randconfig-2001-20261207    gcc-16.2.0
sh           randconfig-2002-20261205    gcc-10.5.0
sh           randconfig-2002-20261207    gcc-16.2.0
sh           randconfig-2003-20261205    gcc-12.5.0
sh           randconfig-2003-20261207    gcc-16.2.0
sh           randconfig-2004-20261205    gcc-16.2.0
sh           randconfig-2004-20261207    gcc-16.2.0
sh           randconfig-2005-20261205    gcc-16.2.0
sh           randconfig-2005-20261207    gcc-16.2.0
sh           randconfig-2006-20261208    gcc-11.5.0
sh           randconfig-2007-20261208    gcc-11.5.0
sh           randconfig-2200-20261205    gcc-16.2.0 smatch
sh          randconfig-r2108-20261207    gcc-11.5.0 cocci
sh          randconfig-r2308-20261205    gcc-12.5.0 sparse
sh          sh7785lcr_32bit_defconfig    clang-24
sparc        randconfig-2000-20261205    gcc-8.5.0
sparc        randconfig-2000-20261207    gcc-14
sparc        randconfig-2001-20261205    gcc-16.2.0
sparc        randconfig-2001-20261207    gcc-14
sparc        randconfig-2002-20261207    gcc-16.2.0
sparc        randconfig-2003-20261207    gcc-16.2.0
sparc        randconfig-2200-20261207    gcc-14.4.0 smatch
sparc64                  alldefconfig    clang-24
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261205    clang-24
sparc64      randconfig-2000-20261207    gcc-14
sparc64      randconfig-2001-20261205    gcc-13.5.0
sparc64      randconfig-2001-20261207    gcc-14
sparc64      randconfig-2002-20261207    gcc-16.2.0
sparc64      randconfig-2003-20261207    gcc-16.2.0
sparc64      randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64     randconfig-r2310-20261205    gcc-10.5.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261205    clang-24
um           randconfig-2000-20261207    gcc-14
um           randconfig-2001-20261205    clang-22
um           randconfig-2001-20261207    gcc-14
um           randconfig-2002-20261207    gcc-16.2.0
um           randconfig-2003-20261207    gcc-16.2.0
um           randconfig-2200-20261207    clang-24   smatch
um          randconfig-r2100-20261207    gcc-10.5.0 cocci
um          randconfig-r2103-20261205    clang-24   cocci
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261208    clang-22
x86_64       randconfig-2001-20261208    clang-22
x86_64       randconfig-2002-20261208    clang-22
x86_64       randconfig-2003-20261208    clang-22
x86_64       randconfig-2004-20261208    clang-22
x86_64       randconfig-2005-20261208    clang-22
x86_64       randconfig-2006-20261207    gcc-12
x86_64       randconfig-2007-20261207    gcc-12
x86_64       randconfig-2008-20261207    gcc-12
x86_64       randconfig-2009-20261207    gcc-12
x86_64       randconfig-2010-20261207    gcc-12
x86_64       randconfig-2011-20261207    gcc-12
x86_64       randconfig-2100-20261207    gcc-13     cocci
x86_64       randconfig-2101-20261207    gcc-13     cocci
x86_64       randconfig-2102-20261207    gcc-13     cocci
x86_64       randconfig-2103-20261207    gcc-13     cocci
x86_64       randconfig-2104-20261207    gcc-13     cocci
x86_64       randconfig-2105-20261207    gcc-13     cocci
x86_64       randconfig-2200-20261207    gcc-14     smatch
x86_64       randconfig-2300-20261207    clang-22   sparse
x86_64       randconfig-2301-20261207    clang-22   sparse
x86_64       randconfig-2302-20261207    clang-22   sparse
x86_64      randconfig-r2104-20261207    gcc-10.5.0 cocci
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261205    gcc-16.2.0
xtensa       randconfig-2000-20261207    clang-17
xtensa       randconfig-2001-20261205    gcc-14.4.0
xtensa       randconfig-2001-20261207    clang-17
xtensa       randconfig-2002-20261207    gcc-16.2.0
xtensa       randconfig-2003-20261207    gcc-16.2.0
xtensa       randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa       randconfig-2200-20261207    gcc-16.2.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
