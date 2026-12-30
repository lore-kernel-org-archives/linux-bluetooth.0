Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638879;
	b=niFxrUI2ikYNf6zOSnViM8V24xFjt22Oo9pn6DTtp4yk5BMnW1EIO2hGRZqvbYFdZaQZ
	 Ip3/K/KrzSfI3g/P/ImMenzN8mAxvb57dNx9BW0AwIzazE0LxWvaEFicnq0utC2KBSSth
	 GUUTSZ9aOg4Fkaa+T0PHb7dLt7t7OOCFuk59E9nxzuXh3DGHCVNMKL4suSoH7oGAI7SyE
	 JB2Jj93487DKjbdlG1b1DBI2biX1keBMo0wQywGIkAS4dNTNRwOBrSx/1jZC+GOhaW0di
	 ST65AWe2OGQklosk26diBoz6gGDLIhKKnOpAs1RPhQNFkixGzo1fOfvUZAcD8c4FCSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638879;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/z1avyf2lXcJnxmez/GSI3OWV0EPvVE6Bf02lQ/yKA=;
	b=yU0mwjQM9TlQADEFKNg5FAjLFaOAt5IipLgjSPtqY4AQxB81vCqcB1OcaQ7qY5CHAciW
	 3CWKo4k48LaFmtKjYDZO1wkpW42pZA8atBdbtN3lDGSkoqqJa0NTl2QiNJMhc6h+aXnDZ
	 mFWTyTh0jivQsqzpnHsTox2qcf99C5h0GOsmFJ5GGX74Y9rEuAw6I1Ea952APvInUD0wA
	 ZI5GGMHPhaA2yJGX1TEFv46JeaFY5+A82gX2LN/Arvb7lxlMVvEbAH2d1Lp0q55V6jdVe
	 Rgly22bdOqIysNJ4laPNi/4nFqZLyZh6DlqD0y1AV/q7sSti7qINnsQ666eArmLRxjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MTZFnfwO;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABCE606A683
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 13:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABCE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MTZFnfwO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798638879; x=1830174879;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=N/z1avyf2lXcJnxmez/GSI3OWV0EPvVE6Bf02lQ/yKA=;
  b=MTZFnfwOfTas10fcUnE8RjI/xIK2J9u9yOa/byADKwyNACMvLJmWMphH
   55gL5as2O89+y67K1vYlIiXQBrg1W2e27+F0wJWejlHsPdXAjsis+ezFF
   qUflA3JWd5D+uigtNPjXaP4tzVlYYFXCPWiyNkaEqErMOYGEKq/oHqBLP
   W4hnsYLU+7oNo6tYFhNAKq2jXVqS02pN7Gch9DSMSmweX53v9NKii9VzY
   wPl/67qnU5CcAIT5ZQcyH83jhYaz2YQWWl0uzP60AWQ6tuySEiTZd1lxY
   D4cvMEhv9T43Di4SrXdkAQOACMEnf+0jIQjrsFd9qu5SxRtiWRng3uNoM
   g==;
X-CSE-ConnectionGUID: 5PxZofprSUCttZkeA+G4Sg==
X-CSE-MsgGUID: 7cDfwox2R+eh1CCw1rh7DQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7463403"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7463403"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:54:39 -0800
X-CSE-ConnectionGUID: gRJ/aOpuTP2rFtzhR24Ngw==
X-CSE-MsgGUID: 39L45UprRm2OP41qgzWVQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21007539"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by fmviesa009.fm.intel.com with ESMTP; 30 Dec 2026 05:54:38 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v4 4/8] Bluetooth: btintel: Parse FSEQ TLVs from Read Version
Date: Wed, 30 Dec 2026 15:16:50 +0530
Message-ID: <5e0f325da53882658efd41dd92f27996ad722067.1798594846.git.aluvala.sai.teja@intel.com>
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
index cd07ba9023af..0bbfd0c76067 100644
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

