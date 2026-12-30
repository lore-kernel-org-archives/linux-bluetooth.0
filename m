Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638875;
	b=SdHgmTY0uJdC+yAgHFdJ9KtSdI7yFLyXnw5YoojEo9stctzeAv6kD9CTExjUYo0+WW6B
	 rvFP/QhJtAvLfkINLN2AVSy7J3a2Om9X8ap+47jtKU/10wC6S3jVVD7uxVNxtld8lVZPz
	 YUytb07zomnwsxAdDD///4Ei5+SHRAwhYriuqb1Py/iM31EVEnbULlreNpgElSAUespKW
	 114HTxVsdQB/3efmCL2tjijlM3UjLGiRXn5fC3Fzj9SBqH2jTgsswYEATolO4DSQBHQPa
	 QYe9chf9rXdG4FO6nVFi1hyr5n47GY4QqyxdW2EU7ycsjqjcenUCZDdJhoNNBnMZEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638875;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bhab+buvEcN3D/fQ+fTwO1P3KbtnKSC8HHKRcFWnx4Q=;
	b=Sr1qv76UvR5RO/KTM2pEGMihCNXUVxRlaIzFs8TI25ncCDS81R+tmFexxY4gG+klDdi9
	 5mH4V5wdLiSAsGK+P5BPU9Z4uHfUvGe4Poz3zUFRxUBE94R/qs/SyexM1F52032J5SEXD
	 3RKL3+p/OU/+NMCHjLMsbYFn2uioM1cKZT0ZJZIhWYe8GdxCbwR8ugG/KF+NgVNVUh0do
	 Xxm3JTZ/FScMFf0Is3D7qJcfBcVv1VHkFzskozOvsJawFEM5Z00rDAk38Cyj25x39fzn6
	 ZOkZwEnUAdG/v/pg3GuR2bOt/L3rwZ6CeJkesKMZSxpBlo0naVl8Gsb4VfZMFlqUwOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fH8MuzCD;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79E8606A684
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 13:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79E8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fH8MuzCD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798638875; x=1830174875;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bhab+buvEcN3D/fQ+fTwO1P3KbtnKSC8HHKRcFWnx4Q=;
  b=fH8MuzCDR2SmxfGfn2bhuVHXYWUX2RjohwWgrzQTQ2XTfz69MRcRGJAb
   jNPLWEq7YgJe5sUc/PywhKS4mDOsL2aSaq+aGmtmIG28fsosS6+Qah7xl
   z53Q/1qLBoqtCgfJ4H5ltf6I5bOKp2hRnPo79D18w1NSuA2qcw4yI5Fpf
   78G+udO+TsFtQjwqREk999m/0NAMq4FDsOssiDQm/pO4SobpXbSqyMALA
   /rgFTLp3tYwOQ+t4l1Ruqc8Z3gpFrnGsbCKZHENHXxm7rez9J/b2hxfHH
   6rO0csuxRhhCrrsNg/Ywa5EWazh3mUPmo3Z0VI5nRqSR9QthS5b6Zy+ES
   g==;
X-CSE-ConnectionGUID: OXF6S/mYTUi9FPXCUPIz2A==
X-CSE-MsgGUID: SRvKR9gdQr+bloS+dVlaqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7463396"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7463396"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:54:34 -0800
X-CSE-ConnectionGUID: OTuZvCJeQfyWXjO8UXS4Pw==
X-CSE-MsgGUID: qslCzF6iRhWXHbPpCWBwqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21007522"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by fmviesa009.fm.intel.com with ESMTP; 30 Dec 2026 05:54:33 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v4 1/8] Bluetooth: btintel: Bounds-check commands in firmware version scan
Date: Wed, 30 Dec 2026 15:16:47 +0530
Message-ID: <d2f92934be391de83e3898a45f6a7f1f34870aca.1798594846.git.aluvala.sai.teja@intel.com>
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

btintel_firmware_version() walks the commands of a firmware image and
trusts the length of each one. A truncated or corrupt image makes it
read past the end of the firmware buffer.

Check that every command header and its parameters fit in the remaining
data before using them, and that a Write Boot Params command is large
enough for its parameters. The scan starts at the beginning of the image,
so it can legitimately run off the end while stepping through the header
without reaching any command. Stop the scan in that case, as it already
did, and leave the validation of the payload to the download, which walks
the commands from the real command offset.

Fixes: ac0565462e33 ("Bluetooth: btintel: Check firmware version before download")
Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index fc147773c201..ae7046081d25 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1334,6 +1334,18 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
 
 	while (fw_ptr - fw->data < fw->size) {
 		struct hci_command_hdr *cmd = (void *)(fw_ptr);
+		size_t remain = fw->size - (fw_ptr - fw->data);
+
+		/* The scan starts in the image header, so it can run off the
+		 * end without reaching a command. That is not an error: stop
+		 * here and never read past the end. The payload download
+		 * validates every command from the real command offset.
+		 */
+		if (remain < sizeof(*cmd) || cmd->plen > remain - sizeof(*cmd)) {
+			bt_dev_dbg(hdev, "Version scan stopped at offset %zu",
+				   (size_t)(fw_ptr - fw->data));
+			break;
+		}
 
 		/* Each SKU has a different reset parameter to use in the
 		 * HCI_Intel_Reset command and it is embedded in the firmware
@@ -1343,6 +1355,12 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
 		if (le16_to_cpu(cmd->opcode) == CMD_WRITE_BOOT_PARAMS) {
 			struct cmd_write_boot_params *params;
 
+			if (cmd->plen < sizeof(*params)) {
+				bt_dev_dbg(hdev, "Short Write Boot Params at offset %zu",
+					   (size_t)(fw_ptr - fw->data));
+				break;
+			}
+
 			params = (void *)(fw_ptr + sizeof(*cmd));
 
 			*boot_addr = le32_to_cpu(params->boot_addr);
-- 
2.53.0

