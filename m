Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725812;
	b=qzH8ubU8eC7LR5g0iGcu+9ZsbBEhJCGuMDgfm5cou9MJA2qk56DXQ7OgfvQnOW7fXkxF
	 0xm+dKLeHtnyVxN1m+osyIoT+71jC60NNCgCJVsXZD6VUDTy4XgPZK2CS5H7QqFE4Zhhq
	 +ruFX07koLJ9iRit+ddnDk16fwqbLOGrtu3/N3U4im0euAlzOZJiNb6laxAbn4LgkUHVd
	 d0Pc/NV3zWbaHfdNGv/91JGOeEI8cMXe4v2yIF12yxTrQTynMVp8j0dE7gLXgxm/ImDxn
	 5giTjbxEaTzVYwNuxG0g4JwB5ff+bQu+EGuDyT+vi8nBjk1r2MXP/fqgI7G23cgQ2ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725812;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gZbfYSmAmqfRwW7conqnowQlc7gO5wijAL7NfTeWBNE=;
	b=jCDOZU7MJVi22ofhF0FWOlxchhGcR/gi0jdgiaYZ+masrYm4YuPKwuQkMdYTBr2pbgn5
	 aoy+Nlhf2jQcvz2IlGC+7V1ETiZ5wmQ80jA07+SqUAL5Ehux1PSs5YDKjy+AFI0KPkUEo
	 lQadE4iVlHgbagE402edAlkzamZu9Ee3NB4Zis+59u1Go2lpyb83eHxvOJldx/ZCW4WhK
	 1ZdLvC6JFJvZJIRai5G3X6Jr83dwMc4vwW899xYmGxG8g9xjldTXcyQtNixLFD0yNAxIs
	 sK5foK+fNjjRyKJWLXK0YEAS8FAWkR+WKpjElGW6Lt5FJZNYJashtG4BFHZkLUexxWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gRFFFVVQ;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED79E606A697
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 14:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED79E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gRFFFVVQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725812; x=1830261812;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=gZbfYSmAmqfRwW7conqnowQlc7gO5wijAL7NfTeWBNE=;
  b=gRFFFVVQOTF83VIMmB4ghvQRjp7XJWYEbe7W1uDygA33CnoEENJJYsJI
   T/s17tUDf3lPOL14SS+l12NmSXnsU4ETQrd+U35iX7g4RbUqM3NDmplQm
   781sw+sW32Ky9/ul79GkmEXMV6VTOjAuaNjZCAl+ajNsk9cUHvKF5Pqbi
   nYXSw76t1a/cqXjulFiQMuaZjLoYz4IodSGI6rJ+eA9ygpLIdX2tmUCCD
   sB0Mz7EWIR8zH39cZeEZHf19+MZC9hQD13EXgTmd6LCBm23FnyMqFyS/2
   hla5h+S1k6Mx1TOOmfTk+JTWekhFQCjj6Uq+1b8I+BuQLzqxZ/nLcZ64b
   A==;
X-CSE-ConnectionGUID: H+pxRGoDQKuqswoM2hFJ8A==
X-CSE-MsgGUID: XAcmrS0oQ3a00eExAqz65g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7542727"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7542727"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:03:32 -0800
X-CSE-ConnectionGUID: 8Twx6nsLTV6i/6TOvZ086g==
X-CSE-MsgGUID: MtgL+2/1RNaV32T+bH09TQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20562228"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 06:03:31 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v5 2/8] Bluetooth: btintel: Validate firmware CSS header and size first
Date: Thu, 31 Dec 2026 15:25:43 +0530
Message-ID: <4426138a5168508b7c93d2d9d239e651538d1a80.1798710844.git.aluvala.sai.teja@intel.com>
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
index 92ecc417ab07..8245bb839b94 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1439,8 +1439,49 @@ static int btintel_download_fw_tlv(struct hci_dev *hdev,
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
@@ -1465,25 +1506,6 @@ static int btintel_download_fw_tlv(struct hci_dev *hdev,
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

