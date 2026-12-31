Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725815;
	b=uGU1Cjei8NwUmH+gK10PDpadbluPTCRHmGHG+G88ojazZ2VDTcfj+SsCoHHO/mWQUGPs
	 H45llFUuzO+niTZNBMmbAz4A1qwW1MxL8XBU5AmJses/isObqduN0yzJVUNzNloH1YXJx
	 EHtOz3Bnmv7x4GgUiF2f+fWz/dRkprIdu4MHmXAWNqXfQv7w64WK1CL3p0fPXflQ7a362
	 F4WtPvgI6hDrPAWI5GGOqixD9bgPQf81iZBQlu74UimHdTGLMjeehDIfFprPAvliHXhet
	 W5xGEEOUGr7vw92qaUmu0XppGB3eqC+h94ka67cnR0YchbaQDHOb22pvkNqsBJv0VYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725815;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FdOnNNWzMxVYa8ItDmWyD+S3uBkV2snFbmJPAzmSeCI=;
	b=pvWG3fM66TdSJkbIrxtBTe8l9vjbOrvz+qWgyQthzz4jinhDCv8WozO66pnaTUbp5O3Q
	 OsmGm/YEH0u0ZsSQdqBj4TShE3p4odafU0cXTLAMjwUvY170Pgs7t2YV44X58raxZtDZ2
	 8N90xjvSr4sVojaaZtAUTGnBgsOBAev6BhQ9PzkS7BaS8I5jpAAO2g5K5rwNgag2MbBmZ
	 QEydRlQHo3TtJBxbMWLGDkJNiQRlnQF4Z3N80mXLne5A6U+xKsn1Qpi1AVGGbBD6+Econ
	 QKmbIidq+RuIzbxKgn0iaKd5yoeKeQEty3+6sbcZjO+vEQOzbcJQAmNno9Mexama3RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RBecOUmC;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8AE606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 14:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RBecOUmC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725815; x=1830261815;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=FdOnNNWzMxVYa8ItDmWyD+S3uBkV2snFbmJPAzmSeCI=;
  b=RBecOUmCgEx1MgvZqUFlIyJQXJntSVrO9OA0Rpelbw3uomAKsLEIZKTm
   NUAhNRQ9AoyNzLOvZ3IhoTNcC94er+zi4UbnWPH2gDXHP2T2I8i/VxXoz
   WFP2GWprjHwOPjaxPZK4LsQeSRxxrUBp/vpxWdZ8e+Xjnecv9mxsmYNpc
   KfKnL11OJYMGg6OLm4cZ2OGvneoddeFCIVlUXTLB/72JBQLWx8wesrEtc
   3dmXZbkztr100tGCi/gpQcsARGg5m/TI7UGCUfk2l7ScEWvfEqnzj70Wl
   awRIZoEjdkDcSeHgPFukLL7GqjOax8xmrtYcE8NAGYgjzcxIPBocYJ9ge
   Q==;
X-CSE-ConnectionGUID: /COuhYGaTYaGqV+PykYk7g==
X-CSE-MsgGUID: CxIzsQJVQJqAWx34WWfXew==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7542732"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7542732"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:03:35 -0800
X-CSE-ConnectionGUID: tL5qqUEfST6Bb3NyfiaFug==
X-CSE-MsgGUID: BoYELJRHSyGEMvX4OsEh7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20562240"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 06:03:34 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v5 4/8] Bluetooth: btintel: Parse FSEQ TLVs from Read Version
Date: Thu, 31 Dec 2026 15:25:45 +0530
Message-ID: <678a87a222c04e27efa8ddddfd5a27cefdb3f0ad.1798710844.git.aluvala.sai.teja@intel.com>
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

Some controllers need FSEQ to run before the operational firmware is
loaded. The Read Version response reports whether a download is required
(TLV 0x3f) and which platform's FSEQ image to use (TLV 0x40).

Parse both TLVs and store them in struct intel_version_tlv. Default to
"not required" so controllers that don't report the TLVs keep the
existing flow. The host downloads FSEQ only on PCIe, so the TLVs are
ignored on other buses whatever their length and USB setup behaves
exactly as before. On PCIe a TLV too short to hold its value, including
an empty one, fails the Read Version parse, as for the other TLVs that
carry a value.

A download-required value other than 1 means FSEQ is not required.

The platform TLV is optional and defaults to NVL (0) when absent. The
ID is deliberately not range checked so IDs of future platforms are
accepted; image selection fails later if no record matches.

Nothing consumes the parsed values yet.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 43 +++++++++++++++++++++++++++++++++++++
 drivers/bluetooth/btintel.h |  4 ++++
 2 files changed, 47 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 2d58e1e3f182..a63df6f504e5 100644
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
@@ -796,6 +808,37 @@ int btintel_parse_version_tlv(struct hci_dev *hdev,
 			memcpy(version->platform_id, tlv->val,
 			       sizeof(version->platform_id));
 			break;
+		case INTEL_TLV_FSEQ_DOWNLOAD_REQUIRED:
+			/* The host downloads FSEQ only on PCIe; ignore the TLV on
+			 * other buses
+			 */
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

