Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561360;
	b=rPeiixipiaQegGF9yUuauDGqgaixG0ti3AKBoAkIxmKWPNUu73+8/P+4Vq1BP4nyF95J
	 fREDkzz1bigzVX6KDC8yUn2r8KGrRtQ2x8F+KZVCxAhxRlMTthJ2R/Woy19tsbXnME60Y
	 KZINXKo4XHk2QHTK3uq6dIaFFlAmXTpLMo4TdB8jieKNMq4jfquSN+PaU/b5HzumZADck
	 4HMJwPkPUaA+WM5LqZ20YkHktIy7LcyPiA4MYlHuVjckbmb7xYiEzZccPsAte35nPeE48
	 GIEUrPtl4LMqsgES/ESZAenlJH0We+FgIyboxtTw6XCXbBOGB12BqH9tORo8UF5lH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bhab+buvEcN3D/fQ+fTwO1P3KbtnKSC8HHKRcFWnx4Q=;
	b=HszMIz4nvS258lbeONZZxI1t8ITQEsiu4MA1mbx++NUO4ohchzaIWoE1gUSE5o5hjx1/
	 JkvEGn5LwkXqzfEq0hFfGgZEilLuoI6aXEuu4LjQhgtDXWVkLiN+eUsgaVFe3IgVPvKOy
	 w5addvEQtGB8yMqDUwC0t//B6WxA8NMPG58dETzCKi4uUP4em+fNfX2Kr4cb3vmQ4RYKC
	 FoIe5ow+v2/7GWLtbMXylLIlB9tQbcMxY8HEmLlsSjMn4i5HIFe9ttNVHB9m1Nh1Eeha7
	 Pl6G9P1J6hdarZIH7aRP42X6jmPC9pa2aIDhrNEPAJyunOOXUNzoNjtbkU/pCRSxJfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l6RMwA5w;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672FF606A525
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 16:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672FF606A525
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l6RMwA5w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798561361; x=1830097361;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bhab+buvEcN3D/fQ+fTwO1P3KbtnKSC8HHKRcFWnx4Q=;
  b=l6RMwA5wQwldK2wG0N+fg9pE689Ra5Xrt6aOTdARBILewQSX+aNV7Z0o
   wTKSp9WHDKW9MwCx1uctxz371b4vQ4liRj31C2kbs0Npif6tKqrtkPLCk
   cHoEj6DJXLsvnHhueoL9XBaW13fM0u91SUKL0tL1ctjdsogiipic2IIjl
   fn/ICWvpMOOsQm+F7py9QYc8aSJmhBHCl2KnU8gVHynm8Qp1D+xiXo7oW
   OKxKVJ+sJtXGjLA4OMEjPVBjL9psu+LiQ9ROTyaC7wm5ROCnU8nhK44xA
   fyAV6tX47lCRBGB3LEGYxbVQlnoPe8kvLKPIpyZzCLG7zSIk6RWGoDFDL
   Q==;
X-CSE-ConnectionGUID: VpIy92v6Rie3sxC1hP2W/Q==
X-CSE-MsgGUID: qG93nOpgSUubL1x4sWjpDg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7514129"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7514129"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:22:41 -0800
X-CSE-ConnectionGUID: PQlCela/TdKAthbEiznm8w==
X-CSE-MsgGUID: 8EAjS5bQSJmhJhjQYF+2tQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20257436"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 08:22:39 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v3 1/7] Bluetooth: btintel: Bounds-check commands in firmware version scan
Date: Tue, 29 Dec 2026 17:44:53 +0530
Message-ID: <d2f92934be391de83e3898a45f6a7f1f34870aca.1798546312.git.aluvala.sai.teja@intel.com>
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

