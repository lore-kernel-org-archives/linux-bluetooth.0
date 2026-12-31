Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725819;
	b=GQMsgNrK1cRnLhYgZbGiK/kpJBIyNS119+yWHd03jjjwHf0ZHDehujdANh/nn9fLiJ/L
	 TY44nD/YwjaWTDslD73OfLdy2GE6+g/1t04RwaQsLq4Dfg1GyMLXprsHzx8gn9iOyohzG
	 u28Xsfga+6eiOstCsNTQDjvQQetvG8rocEfMbs+8w4JUZGgK01A9x77aqdtNHjQqFez2c
	 M94OAZGJUvi0QAkF+SSiLZT76cnsT3Aw18/Ip3iIxfp7u75BkPslS6XzvdeoDA1DECF8S
	 Y4WHZONh/9KNQbIIkPymO+OOw+R/zr3s+XAQ333bOjbQ8AkatzXn0ZTMLJ1Pz0PxFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725819;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ET5NidXJegH8e5leBaOZcdYhUEeAxl2rHlIroS1BUvY=;
	b=uZJbW5kxBoHgLrzASqYO/Bsoc4AahVAOJp13RIknWWlXa+mb/zl40XGphkSkurMLy3+H
	 QoQBcdiaeCt9ZR8w/10GkvWmwFjG+EJHE0h8WtTMlAATeGJtKVgFUXC5OAepQKegf18QY
	 3VoW7IsBK0g8N9GF1NElM1d673PWV2YeOCCLYHp9wQDAOqGkfjrNdi3Ky+zz1ma66AfLF
	 pfVUweU+qo5KvHy96+Dyuw6SZfnbkSJp693JVEKwHrYc8baW2BHH3HZDIF8u/lSGTpRe8
	 KPMJSFGXDzhYo7QOFjXBd2xtRhlC2MZiHcU1B/Jy+6j5vkVKobHqvE4eaS1hNmp5eSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MT7pSrAg;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34526606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 14:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34526606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MT7pSrAg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725819; x=1830261819;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ET5NidXJegH8e5leBaOZcdYhUEeAxl2rHlIroS1BUvY=;
  b=MT7pSrAguGY9xEAha6euo2e0xfc5eyDDNArfOFGoMYfKfqnlflvtRG2/
   T+dwszbGMnXUKhiEJXWiLVhMrxDqWTNhq94tOO7Y05clffWv2FtRBGVB0
   zIe/LXXqZ3Smon97ztwJHSoinigVyS17piJFlrhvHHtz3ctFAFeGEmCG6
   E1Kue3S3YyF8JMAI//+wIUMWxErE8XVM1qjOpNU++d9yu1IH6bbVHt2kR
   KVKKuXginNwI9zqk7GKI8rR1lDfXKRgNzS4h6G55iAYAu/Xwp98PaH9z3
   nwNrtwCOvBVhbtsGYGBdP2bkplD78RaUVBKwSXfVkThykieTosNpM8DOI
   Q==;
X-CSE-ConnectionGUID: s3tT+7pdRVSUtuRnS0ezBQ==
X-CSE-MsgGUID: iNV3m2rIRi6mQAqTFrSYjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7542737"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7542737"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:03:39 -0800
X-CSE-ConnectionGUID: 9acN472nQ9KwHSmntRAz9g==
X-CSE-MsgGUID: FRmjRzN9R568C6wRB4Ct+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20562252"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 06:03:38 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v5 7/8] Bluetooth: btintel_pcie: Purge stale RX events before firmware retry
Date: Thu, 31 Dec 2026 15:25:48 +0530
Message-ID: <3314f755e5bfd70ad1491c5d805adf3354a3cc14.1798710844.git.aluvala.sai.teja@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798710844.git.aluvala.sai.teja@intel.com>
References: <cover.1798710844.git.aluvala.sai.teja@intel.com>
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

If the firmware download fails, setup resets the controller and tries
again. Events received during the failed attempt may still be queued for
rx_work, for example a late command complete. Commands are matched by
opcode only, so a stale completion of a command that the retry sends
again, such as Read Version, could complete it with data from before the
reset.

Interrupts are already disabled and synchronized at this point, so
nothing new is normally queued. Purge the queued events first, then
cancel rx_work, waiting for a running instance to finish, before
resetting the controller. Purging first means a running rx_work finds
nothing left to deliver; cancelling first would let it drain the queue
and deliver the stale events. Purge once more after the cancel, as an
event queued from a late interrupt in between would otherwise stay
queued with its work cancelled. Flushing the work instead would
deliver the stale events.

A late FSEQ executed event, handled earlier in this series, is already
ignored unless an FSEQ download is waiting for it, so this is a
defensive cleanup of the retry path.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel_pcie.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 1721a6b8fac6..a2a18919f15e 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -5161,6 +5161,15 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_dump_debug_registers(hdev);
 		btintel_pcie_disable_interrupts(data);
 		btintel_pcie_synchronize_irqs(data);
+		/* Drop events of the failed attempt, e.g. a late command
+		 * complete, so they cannot complete a command of the retry.
+		 * Purge first so that a running rx_work finds nothing left to
+		 * deliver once it is waited for, and again afterwards for an
+		 * event queued in between, whose work was just cancelled.
+		 */
+		skb_queue_purge(&data->rx_skb_q);
+		cancel_work_sync(&data->rx_work);
+		skb_queue_purge(&data->rx_skb_q);
 		err = btintel_pcie_reset_bt(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to do shr reset: %d", err);
-- 
2.53.0

