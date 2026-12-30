Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638884;
	b=zFQaxUdMF8kmH4B+wV2PYrdip8zDrZBrILIhP62q32fKTV5OqJ3D1dEY+viCpald3gu0
	 c+R4mKzuhv91wZGrsfcEcuD45OvRe70juc6FOJLD46GhE883n1rUxK+Cld0UVwrbuNOIh
	 mdjpDZ5vqHyU7J8VJxcyTgJXE5CCCcQH/q85CfhlmGRVtaltYKikzxEQXN5/OhMtRmdzo
	 FQWqk56DXEz1Ap8sOT9oDiknW51Y+0N/V6CV5R0RwRaIEAUr8fqVLIVRvJbeFS7kFAWTh
	 f6SURJ+Osquy8H0qKjb1N/sn65Rnmb+UKFaB/GGh/eEjLOsAnudjSCiIEBoQmMgPvng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638884;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ydrYe0mD28J4YHA+yA3yVxuk26Hl3TzDJZTFyG090YY=;
	b=FEqNLFyKjmXOHY95uFm5clCxQANXZycGMN+pHJxnrpIQ0vbH8tOYDpW+yfs0fLxlLCdf
	 EZtwBg+MgaIm0LcMBPvQzsMaXJtiTNmteks6HbIgZroQmzKZ1MZv0tyI0c+eyA1bNEO0/
	 oC3kKQLN5ZQEv7Hk8WB71dpI0UzYuZPC4GARq9A9Zx/ClkyjnoyiPasCLt5G3TLxbX13J
	 1CVOwN6q/HG3nM2lqstGsh5xu2KiUfo3lKeLgYJyJq8Qu4V9jiVBjzUzBx7Hx0/3WMEma
	 tSlqC+jiy7ePW1MLtakuUWKlEoUDjhG5WzgfZHbTAEtREX4OMFy8tgVmBG+aGrXM4xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IECGbbws;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B9A606A335
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 13:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B9A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IECGbbws
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798638884; x=1830174884;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ydrYe0mD28J4YHA+yA3yVxuk26Hl3TzDJZTFyG090YY=;
  b=IECGbbwswJcJk+8ITRvV1dBgzQCu5keoCZSpic5LYIrAq18t1EzQ1rWM
   BgzldQSD6duKVhD+b+lGDuWHnrXdj+DJ7a34StdDldZGU7JqIG9/Ho4zD
   LY8803fxIiCk/MF/61tjhvegTjkhLzLiSPOQc0q+bZl9JwP2GFg62caTO
   jZLVxlRRtkK/y41+ztNKKG/RwDuAHXBHygbwigg8MZPKxmXwS1xJzmmp+
   lJ8PbMDZtW4qsdsDajm1A9ubosLbWxAMWZaZPR6L/DfLXGyOhmBFoUo+d
   w3lnb93yeUY/gqIbMvSUpv0e08xb8f76gFEgX+nVvjTwCy94kZQYPZwR2
   g==;
X-CSE-ConnectionGUID: 8yXMVs4/SF+xGLynHspfOw==
X-CSE-MsgGUID: pc+hMg9mTRWf7SL51LV8kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7463408"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7463408"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:54:43 -0800
X-CSE-ConnectionGUID: r2YZUJxzTaq046EPXB4zog==
X-CSE-MsgGUID: 6XsitaL+RiiA1GFckhoQhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21007584"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by fmviesa009.fm.intel.com with ESMTP; 30 Dec 2026 05:54:42 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v4 7/8] Bluetooth: btintel_pcie: Purge stale RX events before firmware retry
Date: Wed, 30 Dec 2026 15:16:53 +0530
Message-ID: <57323bc1d3dc5016509a1b13efe5591d0fe94ce8.1798594846.git.aluvala.sai.teja@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798594846.git.aluvala.sai.teja@intel.com>
References: <cover.1798594846.git.aluvala.sai.teja@intel.com>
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
rx_work, for example a late FSEQ executed event. If they are processed
after the reset they can complete the next download with a stale result.

Interrupts are already disabled and synchronized at this point, so
nothing new is queued. Purge the queued events first, then cancel
rx_work, waiting for a running instance to finish, before resetting the
controller. Purging first means a running rx_work finds nothing left to
deliver; cancelling first would let it drain the queue and deliver the
stale events. Flushing the work instead would do the same.

The FSEQ executed event handled earlier in this series is what makes
this matter: a late one would otherwise be taken for the result of the
next attempt.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel_pcie.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 1721a6b8fac6..a745a31edee3 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -5161,6 +5161,13 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_dump_debug_registers(hdev);
 		btintel_pcie_disable_interrupts(data);
 		btintel_pcie_synchronize_irqs(data);
+		/* Drop events of the failed attempt, e.g. a late FSEQ executed
+		 * event, so they cannot complete the next download. Purge
+		 * first so that a running rx_work finds nothing left to
+		 * deliver once it is waited for.
+		 */
+		skb_queue_purge(&data->rx_skb_q);
+		cancel_work_sync(&data->rx_work);
 		err = btintel_pcie_reset_bt(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to do shr reset: %d", err);
-- 
2.53.0

