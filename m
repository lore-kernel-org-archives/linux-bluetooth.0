Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725811;
	b=CToT9XxfsuG8S6uWHDrLun2cSbZu7Wf2b7SX1meLZkcC/VYgtF8qULs9JiHTZB+Ee4m5
	 ZP+gbOOoXlVbIgn1mUTU17u2O8MN30g6A75JHkd2X1xVpApGmO9m2W3IOV4pC8U6pKEon
	 u+P1Yp05ilPDYqtiLhgim/gjH9ISlHzNQu6S1P2oZCqdoE74na4Oqmj0Isyp4DFSyqDiS
	 9oGLDAWrEcYuX9PN3hluPgKezQUHyo3EH9TZvgmJlurZKjkBy63h1wp0eC4MxVHk+aDJ+
	 4eN35c/tsj2rjG/4DQou1bQZvkWYLsrD+AH7mp0W9YtEq8Rmcztgb2yhZLmVV9s2SIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725811;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=609sJ6KY44clCkYIPl9myoU9n/QL12fuEVl0yP7Ph6M=;
	b=ruCHm0ZlFFDHZ3M+lVYLH+7Sh49U+WLnpTF/kKEBjG8WVJvjJArW/l9jwaLPoZwZuWeB
	 oI0LlKbaNK6fuG6guGz3eJmFFq1z6zHweVunG/u9PHfha1NTJ0nLTG7KBoBDfi4xbk3lp
	 OWwEvQvz7CH1mMflwcO/JY4KQUDGdrskYlluNZF0pZKTlk5WIx0KisLp+IRP7Imru9Gsn
	 pclJFfCh42I3S5RdBr9ALOY7PrtEfg/iwsnAvKl16r6m5YPbuOE/n5nKt4OyK50mNfZZi
	 VfgZovzL3LjyFhmMJ9O2i/wU/JBM5Npastcm2KW6C5RM/zQh0j8b3IWG4PdMIUjtURw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IEdIXmT4;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BBD606A685
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 14:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98BBD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IEdIXmT4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725810; x=1830261810;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=609sJ6KY44clCkYIPl9myoU9n/QL12fuEVl0yP7Ph6M=;
  b=IEdIXmT4LiZ9VtbQcvxhil0NtPYXtgUOnambIvrq0MU6H6Jy9l+JebO6
   NLWj6woZMWxOWeX1TqW01dx7hwZVkq7JHIo2lXnP1xzlxXctQBB6uLvgV
   KFwx95LBMQJX2Zt0Ezr2pVfVWlHXl+/QscqCc+2gli+T+rcTKjVvgU5XJ
   KcCcXyA68qIaFfE05vOLp0cZ6hYT5TaEZw5lWfQdDSgkveKZUu9U0W2tF
   hF2cXEDUynflBhIGr4feO3YVZN4haGfLeUonxdsTV7Xalxsa4xadJcfje
   UrmSFZTxknA5f3NP92G7HLjKNxQD4tf/AQaWYaVzE3/Nr7GiJkfyWGyCi
   A==;
X-CSE-ConnectionGUID: 4U31jrwRRDWYAlQQo2L8NA==
X-CSE-MsgGUID: Wr0D6vG8SKaglSgdKDG9hA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7542725"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7542725"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:03:30 -0800
X-CSE-ConnectionGUID: Skc2yXp1QgecF3OqZNHjQw==
X-CSE-MsgGUID: MXHgNor8QRKEo6DNKlEkgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20562225"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 06:03:29 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v5 1/8] Bluetooth: btintel: Bounds-check commands in firmware version scan
Date: Thu, 31 Dec 2026 15:25:42 +0530
Message-ID: <082cd03d3514ab5f8d2a9b408b584598094020cf.1798710844.git.aluvala.sai.teja@intel.com>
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

btintel_firmware_version() walks the commands of a firmware image and
trusts the length of each one. A truncated or corrupt image makes it
read past the end of the firmware buffer.

Check that every command header and its parameters fit in the remaining
data before using them, and that a Write Boot Params command is large
enough for its parameters. The scan starts at the beginning of the image,
so it can legitimately run off the end while stepping through the header
without reaching any command. Stop the scan in that case, as it already
did, and leave the bounds checks of the payload to the download, which
walks the commands from the real command offset.

Fixes: ac0565462e33 ("Bluetooth: btintel: Check firmware version before download")
Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index fc147773c201..92ecc417ab07 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1334,6 +1334,19 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
 
 	while (fw_ptr - fw->data < fw->size) {
 		struct hci_command_hdr *cmd = (void *)(fw_ptr);
+		size_t remain = fw->size - (fw_ptr - fw->data);
+
+		/* The scan starts in the image header, so it can run off the
+		 * end without reaching a command. That is not an error: stop
+		 * here and never read past the end. The payload download
+		 * checks that every command fits, from the real command
+		 * offset.
+		 */
+		if (remain < sizeof(*cmd) || cmd->plen > remain - sizeof(*cmd)) {
+			bt_dev_dbg(hdev, "Version scan stopped at offset %zu",
+				   (size_t)(fw_ptr - fw->data));
+			break;
+		}
 
 		/* Each SKU has a different reset parameter to use in the
 		 * HCI_Intel_Reset command and it is embedded in the firmware
@@ -1343,6 +1356,12 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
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

