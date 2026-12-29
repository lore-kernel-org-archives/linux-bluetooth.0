Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561363;
	b=DJuAPXj+2u9Y4uDBKq8vNWyrIIEIIexy2CBqM9+1+RiIhaHKq0VskfgtQl2TTMchgL2f
	 EFclP7T/E85PeXoKRGCThNLlKK086A+Tp+cXtPlvgHLwxRXsexTtugAzFw9x7dyNHxqjY
	 miARSUY9mipDl5jjeEwRmg2E14C/DYV7LbqGhZVsu0fhWcTOqaiS7G6SokLPvjPHCr5I4
	 7e1lE3DWdFnWp6Ccl0YklPeXvgs0xVUi6KDCBejpZ9KjPc7qBoehPAQbUvohXL8yx0vO1
	 DeAh6NfnmdHILUVc/dwo206Bvn1sNAjZRa3JmTVy01UgzO5kytCAf2eJnAiGsg5CttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561363;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R3i2NhTB1rpNMPAie3V78RUYPJC5gShYcjSW0PcEGBM=;
	b=w6bMnIYt2GL6mGwdO3TaSjYqvsk12jEW/SBep+eVkZ4NDiZ/SHUp8WvZ3JJye/30e4iZ
	 7NsFU/J5CmgYmgucqW82Blcd3lc3ZaAO/FYfghwx8IlDaYr0j4LIOGqi7xwiVx+NMKlmW
	 akKcmPcgYSbdvuqcbauchPYlWKuj4IUOxjp+lXkaH5sx1xPQEyiu62CTfP+gSLlcHXq2t
	 YyXZL27INxF/k6BYCn62zjulN9YchY5Q5LA0ywcF4UDukIwNrmG4HeUrIh2wP7JIXxq8M
	 H+mCaE6tJBsq5TSnNjyWFZlo5+GG1I/vHPvfnGf7bv1uSSlDz6MjE0oLkJ+FK/c5GWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eKt3yDkc;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54380606A6AE
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 16:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54380606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eKt3yDkc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798561364; x=1830097364;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=R3i2NhTB1rpNMPAie3V78RUYPJC5gShYcjSW0PcEGBM=;
  b=eKt3yDkcjV8Ckn4IZ1/9cOPtVGLXPJCAl9pkoa1qmhKy/CdV6N8Ax/u0
   jFNbLGVBq6E8hC5oY7oJ0fpYHXrsN5Dw6Y18pO5nvhaR4p7q6V0h4zQZ/
   DHty9FPsRP9WIKqnnKkOztbfHiezjwbCzf5I/SXwWaAyid3m6Y75FIYop
   os6H4IQbBnpz8jepduNe8IG4i5Tpql+7hdbyrkAdZUB7EVgg16glJDUFt
   2GaRH0frhD0mVhR3tKdzXMPtgs+lHX5lN7XIPE3spBOWoeEDflW8zQXm+
   eqMw+3dhRPGWvj3lKZG1JIQka0uE/q6mjMh6fJR8Pk3eomb0UttiB7/sD
   A==;
X-CSE-ConnectionGUID: StQJ9+SZREC+wdxQhoOT/g==
X-CSE-MsgGUID: pcWEPE0tTtKV+YUKsevVAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7514131"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7514131"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:22:44 -0800
X-CSE-ConnectionGUID: 10gF2zhHSnaAunftkBS0OA==
X-CSE-MsgGUID: +yvyJx4yT/id68g5SffjZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20257468"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 08:22:42 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v3 3/7] Bluetooth: btintel: Parse FSEQ TLVs from Read Version
Date: Tue, 29 Dec 2026 17:44:55 +0530
Message-ID: <a20374598f19024f8d26c29d185da5ff9d2038a8.1798546312.git.aluvala.sai.teja@intel.com>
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

Some controllers need FSEQ to run before the operational firmware is
loaded. The Read Version response reports whether a download is required
(TLV 0x3f) and which platform's FSEQ image to use (TLV 0x40).

Parse both TLVs and store them in struct intel_version_tlv. Default to
"not required" so controllers that don't report the TLVs keep the
existing flow. FSEQ is PCIe only, so the TLVs are ignored on other buses
whatever their length and USB setup behaves exactly as before.

A download-required value other than 1 means FSEQ is not required.

The platform TLV is optional and defaults to NVL (0) when absent. The
ID is deliberately not range checked so IDs of future platforms are
accepted; image selection fails later if no record matches.

Nothing consumes the parsed values yet.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 41 +++++++++++++++++++++++++++++++++++++
 drivers/bluetooth/btintel.h |  4 ++++
 2 files changed, 45 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 9ccdeb89c020..f985684810b4 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -74,6 +74,15 @@ struct btintel_bpmo {
 	u8	chain_b[BTINTEL_BPMO_NUM_MODULATIONS];
 } __packed;
 
+enum btintel_fseq_download {
+	BTINTEL_FSEQ_DOWNLOAD_NOT_REQUIRED = 0x00,
+	BTINTEL_FSEQ_DOWNLOAD_REQUIRED = 0x01,
+};
+
+enum btintel_fseq_platform {
+	BTINTEL_FSEQ_PLATFORM_NVL = 0x00,
+};
+
 enum {
 	DSM_SET_WDISABLE2_DELAY = 1,
 	DSM_SET_RESET_METHOD = 3,
@@ -686,6 +695,9 @@ int btintel_parse_version_tlv(struct hci_dev *hdev,
 			      struct intel_version_tlv *version,
 			      struct sk_buff *skb)
 {
+	version->fseq_download_required = BTINTEL_FSEQ_DOWNLOAD_NOT_REQUIRED;
+	version->fseq_platform_id = BTINTEL_FSEQ_PLATFORM_NVL;
+
 	/* Consume Command Complete Status field */
 	if (!skb_pull(skb, 1))
 		return -EINVAL;
@@ -796,6 +808,35 @@ int btintel_parse_version_tlv(struct hci_dev *hdev,
 			memcpy(version->platform_id, tlv->val,
 			       sizeof(version->platform_id));
 			break;
+		case INTEL_TLV_FSEQ_DOWNLOAD_REQUIRED:
+			/* FSEQ is PCIe only; ignore the TLV on other buses */
+			if (hdev->bus != HCI_PCI)
+				break;
+
+			if (tlv->len < sizeof(u8))
+				return -EINVAL;
+
+			/* Only 1 means required; treat any other value as not
+			 * required rather than failing Read Version.
+			 */
+			version->fseq_download_required =
+				tlv->val[0] == BTINTEL_FSEQ_DOWNLOAD_REQUIRED ?
+				BTINTEL_FSEQ_DOWNLOAD_REQUIRED :
+				BTINTEL_FSEQ_DOWNLOAD_NOT_REQUIRED;
+			break;
+		case INTEL_TLV_FSEQ_PLATFORM_ID:
+			if (hdev->bus != HCI_PCI)
+				break;
+
+			if (tlv->len < sizeof(u8))
+				return -EINVAL;
+
+			/* Intentionally unchecked so that IDs of future platforms
+			 * are accepted; FSEQ image selection fails if the pack has
+			 * no matching record.
+			 */
+			version->fseq_platform_id = tlv->val[0];
+			break;
 		default:
 			/* Ignore rest of information */
 			break;
diff --git a/drivers/bluetooth/btintel.h b/drivers/bluetooth/btintel.h
index 750b563d1a7c..f2feec861626 100644
--- a/drivers/bluetooth/btintel.h
+++ b/drivers/bluetooth/btintel.h
@@ -46,6 +46,8 @@ enum {
 	INTEL_TLV_FIPS_STS = 0x3b,
 	INTEL_TLV_UNLOCK_POLICY = 0x3c,
 	INTEL_TLV_PLATFORM_ID = 0x3d,
+	INTEL_TLV_FSEQ_DOWNLOAD_REQUIRED = 0x3f,
+	INTEL_TLV_FSEQ_PLATFORM_ID = 0x40,
 	INTEL_TLV_FW_ID = 0x50
 };
 
@@ -120,6 +122,8 @@ struct intel_version_tlv {
 	bdaddr_t otp_bd_addr;
 	u8	unlock_policy;
 	u8	platform_id[6];
+	u8	fseq_download_required;
+	u8	fseq_platform_id;
 	u8	crc_sts, sec_sts, patch_sts;
 };
 
-- 
2.53.0

