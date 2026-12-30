Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638874;
	b=r3xLXCga6YjzYyElUJ+UN9AHy66qL5ZYPvgvx6FmIlFtgYmi1U//D0u2/OemRKwqvIKx
	 MHjec6fJFVpwOgWlihULqCUNu82Xnd1cAxhITSoS1YV75cfannBz1oSIg38tINnqzTshl
	 rUJPKCsVjQwEnnV6U+e4mj/SvAfdw0Epij/7LojxrCDqOlaSLnGc/p4psXy7ASCspQcTW
	 y9xk1FPrn8f5G5y6qA+wxUenlsyO/ayRLfPsCjZ7IAfIeu6DKHT1lq87MtJ/eO1mwh9WF
	 /Q0Q5QvVzW1EN4D0kWVY3AFz8tkvTOyvpG5o3HoWpseVCWaY0X2IJmduoN5S5tOA3OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638874;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zxmBwKAQ2yjZwLHFsN4t0XIkxLCax6SZobXiF52FQtQ=;
	b=IYhjOkt/n90sOfTdnL7jW5VQ8+IMobVtx8CQt0aFT2664XubaH49krCLcxd9A61c5tEU
	 l3NUF8NMWgsB8NenxTALs6LFm1FgvdcRP4QzgNlTPUd+Lg70HSnu0FuQDH0WpODMpvXr+
	 +0Xd57bG79fYiokOMw8QXK5s2rN1oPqLzVESDHtDmEZfeK2l62znur2IIIAXXraM0l1ED
	 kWygFcBrIy9x0p/mBLRx+uLHXSEyn5Wo3gKfE5iEpC7PvBmUn+509ygsai1geQhtnA8IB
	 4c644/bSltLiica9GDhYSdHLTNPqsI/vaaHUtNaDhQBFxoWYT8suCJaGXtqIWQ7j/Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WT8f6suw;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7616606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 13:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7616606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WT8f6suw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798638874; x=1830174874;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=zxmBwKAQ2yjZwLHFsN4t0XIkxLCax6SZobXiF52FQtQ=;
  b=WT8f6suwyjHfJjkBbQC49aSv6LCd892PVbkiD9toWw76RKqQQzK7iNs8
   aZrEuq80qqYV+5jIeyoIAS9pzKpDciNqce5z1rh5OolmwfH2qlTt0j7HI
   IQmuef+FwLHSp0h0QphDweCggxQ0wuCRHBIIGvVBYTbuE03eyJlqzrn7w
   3X9PcvggRFCF5fGQKeDP+jcAle+bps1GkXmwBsYMjSzJrQNrc8EmIlvFQ
   6wO+cVJEd6sKTyJkdc/bhc2hUwGIBRcHtyHkSlmlvRRtRil2+OSHZKPmB
   ytG9J9fxBCbd7uF3U8iAMtTwQrDSN4MxBUqAG1jQoPwOLIb7jojLPuH2d
   A==;
X-CSE-ConnectionGUID: WB4jtijrSMyw5VsTrZVOpQ==
X-CSE-MsgGUID: p/tXzviaTn6pZzLCLkTqgw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7463394"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7463394"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:54:33 -0800
X-CSE-ConnectionGUID: fQ8QAjC6TtKYV2MA3d3vhQ==
X-CSE-MsgGUID: 7SP7jymMTmSePDNKabNh2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21007518"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by fmviesa009.fm.intel.com with ESMTP; 30 Dec 2026 05:54:32 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v4 0/8] Bluetooth: btintel: Add FSEQ support to the Intel BT driver
Date: Wed, 30 Dec 2026 15:16:46 +0530
Message-ID: <cover.1798594846.git.aluvala.sai.teja@intel.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Some Intel controllers need an FSEQ image to be downloaded and executed
before the operational firmware is loaded. This series adds that flow for
PCIe controllers, along with fixes found while working on it.

Patch 1 bounds-checks the commands walked by the firmware version scan.

Patch 2 validates the firmware CSS header and size before the image is
parsed or sent to the controller.

Patch 3 runs the unlocker check after the IML boot only while the
controller is in IML. It fixes the unlocker flow and is independent of
FSEQ.

Patch 4 parses the FSEQ TLVs from Read Version.

Patch 5 handles the FSEQ executed event in btintel_pcie.

Patch 6 runs FSEQ before the operational firmware: it selects the image
from the FSEQ pack, downloads it and waits for its execution. An image is
matched on CNVi and platform ID.

Patch 7 purges stale RX events before a firmware retry.

Patch 8 runs FSEQ when setup starts in IML. The unlocker is loaded
before FSEQ whenever it is required and not already loaded.

Changes in v4:
- Based on the Sashiko review of v3.
- Patch 1: stop the version scan, instead of failing, when it runs off
  the end of the image or meets a short Write Boot Params command. The
  scan starts in the image header, so this is not an error; it only
  avoids reading past the end. The function returns a bool again.
- New patch 3: load the unlocker after the IML boots only while the
  controller is in IML, not when it is already running the operational
  firmware. Split out of the IML patch as it fixes the existing flow.
- Patch 7 (was 6): purge the RX queue before cancelling the RX work, so a
  running instance has nothing left to deliver.
- Patch 8 (was 7): correct the comment and message about which state
  drops the unlocker.

Previous versions and their Sashiko reviews:
v3: https://lore.kernel.org/linux-bluetooth/cover.1798014685.git.aluvala.sai.teja@intel.com/
    https://lore.kernel.org/linux-bluetooth/d2f92934be391de83e3898a45f6a7f1f34870aca.1798546312.git.aluvala.sai.teja@intel.com/
    https://sashiko.dev/#/patchset/d2f92934be391de83e3898a45f6a7f1f34870aca.1798546312.git.aluvala.sai.teja%40intel.com
v2: https://lore.kernel.org/linux-bluetooth/20261221090326.235024-1-aluvala.sai.teja@intel.com/
    https://sashiko.dev/#/patchset/20261221090326.235024-1-aluvala.sai.teja%40intel.com
v1: https://lore.kernel.org/linux-bluetooth/20261221082445.201586-1-aluvala.sai.teja@intel.com/
    https://sashiko.dev/#/patchset/20261221082445.201586-1-aluvala.sai.teja%40intel.com

Changes in v3:
- Split the single patch into a series of 7 logical patches.
- Bounds-check the commands walked by the firmware version scan.
- Validate the firmware CSS header and size before parsing.
- Cancel the RX work and purge stale events before a firmware retry.
- Load the unlocker before FSEQ on a retry if it is not already loaded,
  and don't load it again after the IML boots.
- Add Fixes tags to patches 1 and 2.

Changes in v2:
- Latch fseq_exec_result in btintel_wait_fseq_execution() so the logged
  value matches the one that decided the result.
- Flush rx_work and purge rx_skb_q before retrying the firmware download
  in btintel_pcie_setup(), so a late FSEQ executed event from the failed
  attempt cannot complete the next one.

v1: Initial patch.




Sai Teja Aluvala (8):
  Bluetooth: btintel: Bounds-check commands in firmware version scan
  Bluetooth: btintel: Validate firmware CSS header and size first
  Bluetooth: btintel: Load the unlocker only while in IML
  Bluetooth: btintel: Parse FSEQ TLVs from Read Version
  Bluetooth: btintel_pcie: Handle FSEQ executed event
  Bluetooth: btintel: Run FSEQ before the operational firmware
  Bluetooth: btintel_pcie: Purge stale RX events before firmware retry
  Bluetooth: btintel: Run FSEQ when setup starts in IML

 drivers/bluetooth/btintel.c      | 399 ++++++++++++++++++++++++++++---
 drivers/bluetooth/btintel.h      |  12 +
 drivers/bluetooth/btintel_pcie.c |  54 +++++
 3 files changed, 438 insertions(+), 27 deletions(-)

-- 
2.53.0

