Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638876;
	b=PSPqevoW0GHgHzVhKX1KRdbXtqKUW2l205Z3/x834qKZedSUMeJwrLLWM/XiayqDmglA
	 pk3C+JyWhzSh+YYCnh9CBfjvKm2GIRNmtsP768pcGfdEuw7pNtqjIU0qLwXoJKt2E3ATe
	 tHfUOKTU24ZRLp/6E2h/FZGeAphx9aTHwKcNyExQJSQ7VQvoSM7z2keu2PZGy5TbuUImZ
	 yPm3leZvnQ+6N02PV7hMnC1/TVj/1Rvx9MrXVIy6Xyl72g6hnC34vctvpcsa+7mb+XjfC
	 F8NzA5pxcxSpqePy5lbNwrTdT9xemcNdmcrxQmFIyLMinLxav8Hq1bCoqHKO90xHuog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638876;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H8GwFKfKJHYV1e12FpX+bFZVN8bhEBhpKwFgWVj7mKc=;
	b=Wt6fN6iTW3S9y86Skif/u+TGg3K+5Kkq55TwFpRcrASGBW6IbyWLNGnvYstoXVsCvcuE
	 hdstB3Llj4qM1ANpRtC8qebPuU56GtmXcSG1RW2nucsA/JgDlgq2bCK/weRHyv1b6adtO
	 DA/3tty0LnMQQBZqGn6OTSr0TLIyRJZImy5hbNOPoq3eoheDJ4VzP5tiCxIXAuazJm9he
	 nWrAAs6vwsBPZOKce0GKwmd3RRzT/ACAPkXrU2VExEwMJ0JCpm0UBrEsDb+qMidwxcwBp
	 adfetstcUOsBAOvJ0PxU+tzfMJLNM6TV6NJCSdcNyjn1lzu48YcCAPoT8kWYtWHhbSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iuoxkp+P;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DB4606A335
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 13:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DB4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iuoxkp+P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798638876; x=1830174876;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=H8GwFKfKJHYV1e12FpX+bFZVN8bhEBhpKwFgWVj7mKc=;
  b=iuoxkp+PXBX9U85PHNwsX9M2S2EcjEhvgzq8vk8zqUmZ4+oK3KOClzIN
   8g2ZzJiKb7Pp79hPQO2vCwJzcorBujbBHwBqO+nZx5o+q9UPiPJE3ab+p
   zwBeO62JgIV8H9KpZ+D2bvNiNgdayl+aEbqGY6v8PJD7/3dFxYu7la6Ec
   WDGWPDw1o69ihkMiBsz0Li/N1YEj2BU7wxH2lTM2PxQpHk7+HUApUhtSB
   ilFt3N1xlGuEwth0+81kxi0u1xdlsNIKSlGWNIUlNGJjRz+laeueHrFzW
   el1aPngdOKYPnDSohgG/xcuSqLJkt9atBbdhxahdrNcH1kf0Xu4j9O0SY
   A==;
X-CSE-ConnectionGUID: oF0FtC7/TACQAGTyQxvGYA==
X-CSE-MsgGUID: 431wWSh/SjOXLG3BYCp7UA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7463399"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7463399"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:54:36 -0800
X-CSE-ConnectionGUID: NbBESrinSjyMh363HtSeuQ==
X-CSE-MsgGUID: 1eHD+XDVR5qhxwgEKZZtEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21007527"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by fmviesa009.fm.intel.com with ESMTP; 30 Dec 2026 05:54:35 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v4 2/8] Bluetooth: btintel: Validate firmware CSS header and size first
Date: Wed, 30 Dec 2026 15:16:48 +0530
Message-ID: <1eac2ecff6846f00c6046968c07e9102cd5db474.1798594846.git.aluvala.sai.teja@intel.com>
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

btintel_download_fw_tlv() runs the version scan over the image before
it checks the CSS header, and the header handling assumes the image is
long enough to hold the header bytes it sends. The caller only rejects
images shorter than the RSA header, so a truncated image can make the
ECDSA or hybrid paths read past the end of the firmware buffer when
they send their longer headers to the controller.

Move the CSS header checks ahead of the version scan, and reject images
that are not larger than the header bytes the selected download path
consumes.

Fixes: 81ebea5352e5 ("Bluetooth: btintel: Functions to send firmware header / payload")
Fixes: 21b51648f3f4 ("Bluetooth: btintel: Add support for hybrid signature for ScP2 onwards")
Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 62 +++++++++++++++++++++++++------------
 1 file changed, 42 insertions(+), 20 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index ae7046081d25..9ccdeb89c020 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1438,8 +1438,49 @@ static int btintel_download_fw_tlv(struct hci_dev *hdev,
 				   const struct firmware *fw, u32 *boot_param,
 				   u8 hw_variant, u8 sbe_type)
 {
-	int err;
 	u32 css_header_ver;
+	size_t hdr_len;
+	int err;
+
+	/* iBT hardware variants 0x0b, 0x0c, 0x11, 0x12, 0x13, 0x14 support
+	 * only RSA secure boot engine. Hence, the corresponding sfi file will
+	 * have RSA header of 644 bytes followed by Command Buffer.
+	 *
+	 * iBT hardware variants 0x17, 0x18 onwards support both RSA and ECDSA
+	 * secure boot engine. As a result, the corresponding sfi file will
+	 * have RSA header of 644, ECDSA header of 320 bytes followed by
+	 * Command Buffer.
+	 *
+	 * CSS Header byte positions 0x08 to 0x0B represent the CSS Header
+	 * version: RSA(0x00010000) , ECDSA (0x00020000) , HYBRID (0x00069700)
+	 *
+	 * Validate the image before anything parses its contents.
+	 */
+	if (fw->size < CSS_HEADER_OFFSET + sizeof(u32)) {
+		bt_dev_err(hdev, "Firmware too small (%zu bytes)", fw->size);
+		return -EBADF;
+	}
+
+	css_header_ver = get_unaligned_le32(fw->data + CSS_HEADER_OFFSET);
+	if (css_header_ver != BTINTEL_RSA_HEADER_VER &&
+	    css_header_ver != BTINTEL_HYBRID_HEADER_VER) {
+		bt_dev_err(hdev, "Invalid CSS Header version: 0x%8.8x", css_header_ver);
+		return -EINVAL;
+	}
+
+	/* Header bytes consumed by each download path */
+	if (css_header_ver == BTINTEL_HYBRID_HEADER_VER)
+		hdr_len = BTINTEL_CMD_BUFFER_OFFSET;
+	else if (hw_variant <= 0x14)
+		hdr_len = RSA_HEADER_LEN;
+	else
+		hdr_len = RSA_HEADER_LEN + ECDSA_HEADER_LEN;
+
+	if (fw->size <= hdr_len) {
+		bt_dev_err(hdev, "Firmware too small (%zu bytes, need > %zu)",
+			   fw->size, hdr_len);
+		return -EBADF;
+	}
 
 	/* Skip download if firmware has the same version */
 	if (btintel_firmware_version(hdev, ver->min_fw_build_nn,
@@ -1464,25 +1505,6 @@ static int btintel_download_fw_tlv(struct hci_dev *hdev,
 	if (ver->img_type == BTINTEL_IMG_OP)
 		return -EINVAL;
 
-	/* iBT hardware variants 0x0b, 0x0c, 0x11, 0x12, 0x13, 0x14 support
-	 * only RSA secure boot engine. Hence, the corresponding sfi file will
-	 * have RSA header of 644 bytes followed by Command Buffer.
-	 *
-	 * iBT hardware variants 0x17, 0x18 onwards support both RSA and ECDSA
-	 * secure boot engine. As a result, the corresponding sfi file will
-	 * have RSA header of 644, ECDSA header of 320 bytes followed by
-	 * Command Buffer.
-	 *
-	 * CSS Header byte positions 0x08 to 0x0B represent the CSS Header
-	 * version: RSA(0x00010000) , ECDSA (0x00020000) , HYBRID (0x00069700)
-	 */
-	css_header_ver = get_unaligned_le32(fw->data + CSS_HEADER_OFFSET);
-	if (css_header_ver != BTINTEL_RSA_HEADER_VER &&
-	    css_header_ver != BTINTEL_HYBRID_HEADER_VER) {
-		bt_dev_err(hdev, "Invalid CSS Header version: 0x%8.8x", css_header_ver);
-		return -EINVAL;
-	}
-
 	if (hw_variant <= 0x14) {
 		if (sbe_type != 0x00) {
 			bt_dev_err(hdev, "Invalid SBE type for hardware variant (%d)",
-- 
2.53.0

