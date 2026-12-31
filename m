Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725810;
	b=o8OwxStFCrz9dPadgsdW1mxItCYtQaaRnMaCXhjUVSna1sGDAn60H78azPSjfPhhmVuz
	 gN/yhY9I7Xd1qJS+SDyKPlAcFtp8n5ZY4VNaF+02U8cJCk9SqXDPTGRwrk8F0B058mYzu
	 ckOn0MdmDtJK2jgwHzTKA4+dds6gF/ePzV5zhJv90e/JZNutH/BbHHOb8JkoaMP7z94Bj
	 dhVIDLyUW8q9NbTT9MFppqacpmYXjsfBoRIgu72NESpsvU+dMXCqFzf/6x66kUjRER+Mu
	 9rynI/HkjGKtzE/i64sqNeOWyDr8RFxQKy/izbU2Htcc7tpy4lTwQ0acBhpH91d3iQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725810;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zhwHXvgJvXM2YcOjIW+MPT2pJxQbqXXz8YMXh47fC1k=;
	b=rdsa2yb7loZcCNIGOJIFQdLFdv2zfi/wjYf8AMpnLP40KhhwVKMkqUqIi5Aw1C5DflEL
	 hdk0ka1r9QDl4TW/1cfrA4VaBsAp88gzUrA1vZwrYBnqv1YE3bMoMQvSZ2nTsbURdbSPq
	 I3Z7pgTgUUIh/l9QmAC5JUJM/JWIe6tM15d0cH30wncfO3IV0hwD33/vVlxig1UbJcyTG
	 2HySFehQdSAFjsHSrImi4+BPGb33PsovQzeI7lODYzoBE1kD3C9Q1b4OIzI7K+cU12IHx
	 rK2/Kc/3TEGELj1qGNOaOdXO056A2uKhW6uGzGNZYzSDrodXNj7SikYYxLPjz8R2TKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fLpt8jga;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845EE606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 14:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fLpt8jga
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725809; x=1830261809;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=zhwHXvgJvXM2YcOjIW+MPT2pJxQbqXXz8YMXh47fC1k=;
  b=fLpt8jga82oEkozNyzwnW41qsgR2jqP/Xm2o4+0IFJNe+Xh4Oc9v/Kjg
   M9chyXF9LMf8tVmRc6nYgAw2ku92pQi9MM/oTbSmGuVgNNx9/RqQ2xeHm
   mZIILzdazTy0isnqPLDlN5dSzTrBe/86q1A7T6YgQMLLLBqTvOHMRZoqj
   xUhgrbvrkTXgG6xzzvTqBMhxXRM1Weir8VBLPPg6E6Pr0pRMwOM9+dDs+
   n6ZE968DddLrK+psTD9dBJC2k6PiXpn+pSH5BfmWrTiozM3C3UKrJ9kMu
   ghhtQ+L+/VtFY7wdKekkiDHtPGgdPLewuITZCq4ICz9vD6QdNrf9+uyRn
   A==;
X-CSE-ConnectionGUID: ov+lpJQ+QPGf9WI0FakUrQ==
X-CSE-MsgGUID: DbDgSq7FRcyIpiGymF22Wg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7542724"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7542724"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:03:29 -0800
X-CSE-ConnectionGUID: zJ1ZM9OJTKSNE0QElKrQgA==
X-CSE-MsgGUID: Hrl1j07/RHypXJExLSvhVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20562221"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 06:03:28 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v5 0/8] Bluetooth: btintel: Add FSEQ support to the Intel BT driver
Date: Thu, 31 Dec 2026 15:25:41 +0530
Message-ID: <cover.1798710844.git.aluvala.sai.teja@intel.com>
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

Changes in v5:
- Based on the Sashiko reviews of v4 (sashiko.dev and netdev-ai).
- Patch 1: reword the version scan comment and commit message, the
  download checks that commands fit, not their contents.
- Patch 4: reword the comment, only the host download of FSEQ is PCIe
  only; document in the commit message that a too short FSEQ TLV fails
  Read Version on PCIe.
- Patch 6: reword the comment on the version check that FSEQ bypasses.
- Patch 7: purge the RX queue once more after cancelling the RX work, as
  an event queued by a late interrupt in between would otherwise stay
  queued with its work cancelled.
- Patch 7: describe the change as a defensive cleanup of the retry path,
  a stale command complete being what it guards against.
- Patch 8: correct the comment and commit message, the unlocker flag is
  kept only while the controller is in IML and cleared in any other state;
  limit the unlocker statements to the Scorpius Peak and newer flow.

Previous versions and their Sashiko reviews:
v4: https://lore.kernel.org/linux-bluetooth/cover.1798594846.git.aluvala.sai.teja@intel.com/
    https://sashiko.dev/#/patchset/cover.1798594846.git.aluvala.sai.teja%40intel.com
    https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1798594846.git.aluvala.sai.teja%40intel.com
v3: https://lore.kernel.org/linux-bluetooth/cover.1798014685.git.aluvala.sai.teja@intel.com/
    https://lore.kernel.org/linux-bluetooth/d2f92934be391de83e3898a45f6a7f1f34870aca.1798546312.git.aluvala.sai.teja@intel.com/
    https://sashiko.dev/#/patchset/d2f92934be391de83e3898a45f6a7f1f34870aca.1798546312.git.aluvala.sai.teja%40intel.com
v2: https://lore.kernel.org/linux-bluetooth/20261221090326.235024-1-aluvala.sai.teja@intel.com/
    https://sashiko.dev/#/patchset/20261221090326.235024-1-aluvala.sai.teja%40intel.com
v1: https://lore.kernel.org/linux-bluetooth/20261221082445.201586-1-aluvala.sai.teja@intel.com/
    https://sashiko.dev/#/patchset/20261221082445.201586-1-aluvala.sai.teja%40intel.com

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

 drivers/bluetooth/btintel.c      | 402 ++++++++++++++++++++++++++++---
 drivers/bluetooth/btintel.h      |  12 +
 drivers/bluetooth/btintel_pcie.c |  56 +++++
 3 files changed, 443 insertions(+), 27 deletions(-)

-- 
2.53.0

