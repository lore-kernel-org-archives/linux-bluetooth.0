Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561368;
	b=dwk0GN6wd+1ggvIc36UlPmhEL8YaM1zv1SuPSEmJp7fD8UPGrBRcSWwoV0nM/Qv3k+rH
	 xQjjs3L/cw99uvbTVuQnT3r17y20FmZpbu5L57Rnd5F7CAvKvs1NQkefq0VX3gRgy1J00
	 9eQkvNe+96q0BUj8zTSwlo1D69BTMhYn0HsA+ercZJ90DVgHWgVwcv7lBTfL/lgnsmeJ+
	 gCsPLfgBOq+oC+Pxfg9tpFopQEl701G3SGmssP28LSk/AsiEqyRG1z6iOePKmP7/0MBMa
	 yY3cBWgCGluJs60UnqRQO5dF+n4Wn5+v3i7zCmccqutdeRP7qsWE197syJUnneZ11mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=abhCNE9IMUbc2GjqIT0K5FAz6k4Orln+w3uKHUvxjmQ=;
	b=W+BYhf24K2jaRLKiRSB/EcVrll3miHjEkNNcZp+iC1r8f7MCglb56unFIzJGsT+XJL2S
	 gv8DONH2/0nZi89wPaorGvGFYf7zt0ei2m5kFSsAZhoHujmCHblo4pHs6wfsAufaB9YOX
	 SLcnAZjzY7HNqmVgIL+d/WEXv/RuWL+3AB7+5SkI4uqi62pyfkx3T8qqdjVtNZNnDTzLO
	 IjCVKXID4VgCGHLvoy9MhjnpeccfAyXXXh/BG8nDknLshMINP2klcVzZkFyzrclnmFRvW
	 xoYp4ZgTxtTqAAbTZjZLe5XQ/uFexoqR4J/vh6gLlr7BMI5iKvOHlrssHHH2eY7ROEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fZdL73qQ;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3347D606D67B
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 16:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3347D606D67B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fZdL73qQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798561369; x=1830097369;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=abhCNE9IMUbc2GjqIT0K5FAz6k4Orln+w3uKHUvxjmQ=;
  b=fZdL73qQsnOQuleut1XhfeKzysLYdwSjxavP5fuh4sAKGNeq2gqE5HBP
   TZER5YfjMOUcRof4iUAnroQDKZrG8r9xpKrsE2IwOyz9Zdv/WS9B8LOk3
   EBaLeLnZtRxRiaYULtV6ciYpQeNnKLpUBVlSWaGjYPUALyeUH+fw479yK
   wu3Ltcrkv0z0CYaeKmuDshcaqcCjVCFAjNXFOn3PSuPUNe8wnlHgS+W9W
   YaMJUM7BF8U/uy9gkrMD91dnc8Li5EFemOrfSYr02H3LuPMJldNrEt2s7
   O/icNYtcBmIvqhrkNPBoEVG9Hu/h2D6X4z/qHFAJLsN8wW0Eqi4QaooYE
   g==;
X-CSE-ConnectionGUID: juRYkRF1TFS8m3VYCL45/w==
X-CSE-MsgGUID: zmVrTQC2QI+mm22pmKGM6A==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7514136"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7514136"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:22:49 -0800
X-CSE-ConnectionGUID: jFclaz3SQyyaQ/RiriPzkg==
X-CSE-MsgGUID: JfhtUWK+ReKKr9syUz96Hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20257529"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 08:22:47 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v3 6/7] Bluetooth: btintel_pcie: Purge stale RX events before firmware retry
Date: Tue, 29 Dec 2026 17:44:58 +0530
Message-ID: <626f4d9a599dbd38617114e6828baec56369dad6.1798546312.git.aluvala.sai.teja@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798546312.git.aluvala.sai.teja@intel.com>
References: <cover.1798546312.git.aluvala.sai.teja@intel.com>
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
cancel rx_work, waiting for a running instance to finish, and purge the
queued events before resetting the controller. Flushing the work instead
would deliver the stale events rather than drop them.

The FSEQ executed event handled earlier in this series is what makes
this matter: a late one would otherwise be taken for the result of the
next attempt.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel_pcie.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 1721a6b8fac6..4f61d8df4c1d 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -5161,6 +5161,11 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_dump_debug_registers(hdev);
 		btintel_pcie_disable_interrupts(data);
 		btintel_pcie_synchronize_irqs(data);
+		/* Drop events of the failed attempt, e.g. a late FSEQ executed
+		 * event, so they cannot complete the next download.
+		 */
+		cancel_work_sync(&data->rx_work);
+		skb_queue_purge(&data->rx_skb_q);
 		err = btintel_pcie_reset_bt(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to do shr reset: %d", err);
-- 
2.53.0

