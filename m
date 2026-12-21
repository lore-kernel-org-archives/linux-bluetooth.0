Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858667;
	b=VNBIh/6k5/zZkIoATvVe4dsvtUDm0PaEDnbZdPFI/uX+DDV/ZAkqeJFtWuy9aa9TT8ot
	 e7Vrtb2jjdzuPvP1/r+0hInzlxKXYLfPKl6Ru0nbQvwTDtnXIu9pjiuqiN5wJWci9dLdT
	 wm93OfqEFHXO/hf1/1mHjDOkf3C6sMmlvNC2/BPL5JDfcoysijdphwPOj8JZjBjgVSdPK
	 lvdG2tp6a6Q8RNMRRYZ3sH1MRXbibcRWJn0PiBTUG+1OeTqHwfxQ10cU6i6+vfC54Imu/
	 sF2HXy3iwBr2K7cIw7kVjPeJ2gypCtxFKcBmIuufxkBXYjxaeg6tGcUIC9OzcTcK5WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S5AzFPkchVjSTWSP7zR4vh+dcGrFGfk5009rPB4GrI4=;
	b=2Aee4cCIzQ0B8iBSYXOx1FI8AuaGHtwNsf6nxofN/qrB1+lfL72SNw2vLQgZ8/uUMDUM
	 H1bAnLJHFljgtKHrbS1UlHp1RaLYz2EAQXPMGknsJcmpp/bu28yI11wN8JyCjWREjs3KQ
	 6iE3Bo8QHh8pM+8pnTeaDmAmKnjH82XGqYnf1LC2mnUQsOcq+VIwsMWwszKfChC8MY2sl
	 R4lkEt+8ADvKK6NPcGMJWYPKipRanlU/XmUMBTadaKtpCS6jNay8Z8V3AbfRsOqg0eQp0
	 Esd8swzhKh3eeJrgplbHXynlDZmJ9jatM08fI7jRqJ9F0uoL3hbBTziCVGsE9FkSPHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NrYXsNQA;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3F8606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 13:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NrYXsNQA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797858666; x=1829394666;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=S5AzFPkchVjSTWSP7zR4vh+dcGrFGfk5009rPB4GrI4=;
  b=NrYXsNQAvQJ/6yYLDXFWbQcE8++MDMt2yKbOtODD/R159rsGu07MEemp
   1tMWiTf1W5HQ02Of4LHy16xzfxxicEEChf9kMsbHZwPKi92NcNXgbeAbe
   0AZqanp1AfWclHO7JQf2lu4WfIEm+hKyo3GSa02U21JA5HdWOnHN78zr5
   phAkvHIPvE5U9uksXvz/So1wNk+8eekn70lpq87T7ZlSzk3ZmQi3+o587
   3d2JhQsLQ0fHlr0xSCycZo+XOEVGmdm+/Ejl9/xCZjTdg9acQbfimP2aV
   yAUme/ib3LvfUbbx/fScjTnCOKkxlMB2eKAH2E280/a0QcIrAE0mEPNJo
   g==;
X-CSE-ConnectionGUID: nDHYTgJlQU21UYcm8zFXUA==
X-CSE-MsgGUID: O/fhJ1MAREWAYPRVEq0zpA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6949535"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6949535"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:11:05 -0800
X-CSE-ConnectionGUID: yvSEPT+tQ0m5I9y/al3qpQ==
X-CSE-MsgGUID: Y0Jmvj1fQTGg3bXQXQhGcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18991082"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by fmviesa009.fm.intel.com with ESMTP; 21 Dec 2026 05:11:03 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v2] Bluetooth: btintel: Add FSEQ support to the Intel BT driver
Date: Mon, 21 Dec 2026 14:33:26 +0530
Message-ID: <20261221090326.235024-1-aluvala.sai.teja@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221082445.201586-1-aluvala.sai.teja@intel.com>
References: <20261221082445.201586-1-aluvala.sai.teja@intel.com>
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
loaded. After the IML boots, Read Version tells us whether FSEQ is
required. If it is, load the PCIe FSEQ pack and pick the image whose
CNVi and platform both match the controller, then wait for the FSEQ
download and its execution result before moving on to the operational
firmware. If either step fails, setup stops rather than carrying on with
a half-ready controller. If an earlier attempt left the controller in
IML, run FSEQ before preparing the operational firmware. The FSEQ result
event is awaited for HCI_CMD_TIMEOUT, and FSEQ images bypass the
operational firmware version check so a required download is never
skipped. FSEQ is PCIe only: the FSEQ TLVs are ignored on other buses
whatever their length, so USB setup behaves exactly as before, and
controllers that don't need FSEQ keep the existing flow. Validate
firmware images before they are parsed: reject images shorter than their
CSS header before the version scan runs or any header data is sent to
the controller, and bounds-check the commands walked by the version scan
so a truncated image cannot cause an out-of-bounds read. Log the records
in the pack and the selected image to help diagnose failures.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
v2:
- Latch fseq_exec_result in btintel_wait_fseq_execution() so the logged
  value matches the one that decided the result.
- Flush rx_work and purge rx_skb_q before retrying the firmware download
  in btintel_pcie_setup(), so a late FSEQ executed event from the failed
  attempt cannot complete the next one.

v1: Initial patch.

 drivers/bluetooth/btintel.c      | 355 ++++++++++++++++++++++++++++---
 drivers/bluetooth/btintel.h      |  12 ++
 drivers/bluetooth/btintel_pcie.c |  52 +++++
 3 files changed, 394 insertions(+), 25 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index fc147773c201..31b854bb73d6 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -74,6 +74,17 @@ struct btintel_bpmo {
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
+#define BTINTEL_FSEQ_ENTRY_TYPE			0xf5e9f5e9
+
 enum {
 	DSM_SET_WDISABLE2_DELAY = 1,
 	DSM_SET_RESET_METHOD = 3,
@@ -106,6 +117,17 @@ struct cmd_write_boot_params {
 	u8  fw_build_yy;
 } __packed;
 
+struct btintel_fseq_header {
+	__le32 type;
+	__le32 length;
+	__le32 identity;
+	__le32 cnvr;
+	__le32 version;
+	__le32 digest;
+	__le32 reserved_major;
+	__le32 reserved_minor;
+} __packed;
+
 static struct {
 	const char *driver_name;
 	u8         hw_variant;
@@ -686,6 +708,9 @@ int btintel_parse_version_tlv(struct hci_dev *hdev,
 			      struct intel_version_tlv *version,
 			      struct sk_buff *skb)
 {
+	version->fseq_download_required = BTINTEL_FSEQ_DOWNLOAD_NOT_REQUIRED;
+	version->fseq_platform_id = BTINTEL_FSEQ_PLATFORM_NVL;
+
 	/* Consume Command Complete Status field */
 	if (!skb_pull(skb, 1))
 		return -EINVAL;
@@ -796,6 +821,31 @@ int btintel_parse_version_tlv(struct hci_dev *hdev,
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
+			if (tlv->val[0] > BTINTEL_FSEQ_DOWNLOAD_REQUIRED)
+				return -EINVAL;
+
+			version->fseq_download_required = tlv->val[0];
+			break;
+		case INTEL_TLV_FSEQ_PLATFORM_ID:
+			if (hdev->bus != HCI_PCI)
+				break;
+
+			if (tlv->len < sizeof(u8))
+				return -EINVAL;
+
+			/* Intentionally unchecked so that IDs of future platforms are accepted;
+			 * FSEQ image selection fails if the pack has no matching record.
+			 */
+			version->fseq_platform_id = tlv->val[0];
+			break;
 		default:
 			/* Ignore rest of information */
 			break;
@@ -1334,6 +1384,11 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
 
 	while (fw_ptr - fw->data < fw->size) {
 		struct hci_command_hdr *cmd = (void *)(fw_ptr);
+		size_t remain = fw->size - (fw_ptr - fw->data);
+
+		/* Never read past the end of a truncated image */
+		if (remain < sizeof(*cmd) || cmd->plen > remain - sizeof(*cmd))
+			return false;
 
 		/* Each SKU has a different reset parameter to use in the
 		 * HCI_Intel_Reset command and it is embedded in the firmware
@@ -1343,6 +1398,9 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
 		if (le16_to_cpu(cmd->opcode) == CMD_WRITE_BOOT_PARAMS) {
 			struct cmd_write_boot_params *params;
 
+			if (cmd->plen < sizeof(*params))
+				return false;
+
 			params = (void *)(fw_ptr + sizeof(*cmd));
 
 			*boot_addr = le32_to_cpu(params->boot_addr);
@@ -1416,15 +1474,61 @@ int btintel_download_firmware(struct hci_dev *hdev,
 EXPORT_SYMBOL_GPL(btintel_download_firmware);
 
 static int btintel_download_fw_tlv(struct hci_dev *hdev,
-				   struct intel_version_tlv *ver,
+				   const struct intel_version_tlv *ver,
 				   const struct firmware *fw, u32 *boot_param,
-				   u8 hw_variant, u8 sbe_type)
+				   u8 hw_variant, u8 sbe_type,
+				   bool check_version)
 {
-	int err;
 	u32 css_header_ver;
+	size_t hdr_len;
+	int err;
 
-	/* Skip download if firmware has the same version */
-	if (btintel_firmware_version(hdev, ver->min_fw_build_nn,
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
+
+	/* Skip download if firmware has the same version. The version being
+	 * compared is that of the operational firmware, so it doesn't apply
+	 * to FSEQ images, which must always be downloaded.
+	 */
+	if (check_version &&
+	    btintel_firmware_version(hdev, ver->min_fw_build_nn,
 				     ver->min_fw_build_cw,
 				     ver->min_fw_build_yy,
 				     fw, boot_param)) {
@@ -1446,25 +1550,6 @@ static int btintel_download_fw_tlv(struct hci_dev *hdev,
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
@@ -2632,7 +2717,7 @@ static int btintel_prepare_fw_download_tlv(struct hci_dev *hdev,
 	/* Start firmware downloading and get boot parameter */
 	err = btintel_download_fw_tlv(hdev, ver, fw, boot_param,
 					       INTEL_HW_VARIANT(ver->cnvi_bt),
-					       ver->sbe_type);
+					       ver->sbe_type, true);
 	if (err < 0) {
 		if (err == -EALREADY) {
 			/* Firmware has already been loaded */
@@ -3960,6 +4045,202 @@ static int btintel_try_load_unlocker(struct hci_dev *hdev,
 	return 0;
 }
 
+static int btintel_select_fseq(struct hci_dev *hdev,
+			       const struct firmware *bundle,
+			       const struct intel_version_tlv *ver,
+			       struct firmware *selected)
+{
+	const size_t prefix_len = offsetof(struct btintel_fseq_header, identity);
+	const size_t metadata_len = sizeof(struct btintel_fseq_header) - prefix_len;
+	const u8 *selected_data = NULL;
+	size_t selected_len = 0;
+	size_t offset = 0;
+	u16 cnvi;
+
+	cnvi = INTEL_CNVX_TOP_PACK_SWAB(INTEL_CNVX_TOP_TYPE(ver->cnvi_top),
+					INTEL_CNVX_TOP_STEP(ver->cnvi_top));
+
+	while (offset < bundle->size) {
+		u32 fseq_version, fseq_digest, reserved_major, reserved_minor;
+		size_t remaining = bundle->size - offset;
+		const struct btintel_fseq_header *record;
+		u32 type, length, identity, record_cnvr;
+		u16 record_cnvi, platform_id;
+		size_t sfi_len;
+		const u8 *sfi;
+
+		if (remaining < sizeof(*record)) {
+			bt_dev_err(hdev, "Truncated FSEQ record header at offset %zu",
+				   offset);
+			return -EINVAL;
+		}
+
+		record = (const void *)(bundle->data + offset);
+		type = get_unaligned_le32(&record->type);
+		length = get_unaligned_le32(&record->length);
+		if (type != BTINTEL_FSEQ_ENTRY_TYPE) {
+			bt_dev_err(hdev,
+				   "Invalid FSEQ record marker 0x%08x at offset %zu",
+				   type, offset);
+			return -EINVAL;
+		}
+
+		if (length < metadata_len || length > remaining - prefix_len) {
+			bt_dev_err(hdev,
+				   "Invalid FSEQ record length %u at offset %zu",
+				   length, offset);
+			return -EINVAL;
+		}
+
+		identity = get_unaligned_le32(&record->identity);
+		record_cnvr = get_unaligned_le32(&record->cnvr);
+		fseq_version = get_unaligned_le32(&record->version);
+		fseq_digest = get_unaligned_le32(&record->digest);
+		reserved_major = get_unaligned_le32(&record->reserved_major);
+		reserved_minor = get_unaligned_le32(&record->reserved_minor);
+		record_cnvi = __swab16(identity & 0xffff);
+		platform_id = identity >> 16;
+		sfi_len = length - metadata_len;
+		sfi = (const u8 *)record + sizeof(*record);
+		if (!sfi_len) {
+			bt_dev_err(hdev,
+				   "Empty FSEQ SFI at record offset %zu",
+				   offset);
+			return -EINVAL;
+		}
+
+		bt_dev_dbg(hdev, "FSEQ @%zu type=%08x len=%u id=%08x digest=%08x",
+			   offset, type, length, identity, fseq_digest);
+		bt_dev_info(hdev,
+			    "FSEQ CNVi=%04x platform=%04x CNVr=%08x version=%08x reserved=%08x/%08x",
+			    record_cnvi, platform_id, record_cnvr, fseq_version,
+			    reserved_major, reserved_minor);
+
+		/* The platform ID TLV is optional and defaults to NVL (0) when
+		 * absent. The record must match both the CNVi and the platform
+		 * ID.
+		 */
+		if (!selected_data && record_cnvi == cnvi &&
+		    platform_id == ver->fseq_platform_id) {
+			selected_data = sfi;
+			selected_len = sfi_len;
+		}
+
+		offset += (size_t)length + prefix_len;
+	}
+
+	if (!selected_data) {
+		bt_dev_err(hdev,
+			   "No FSEQ entry for CNVi 0x%04x platform 0x%02x",
+			   cnvi, ver->fseq_platform_id);
+		return -ENOENT;
+	}
+
+	selected->data = selected_data;
+	selected->size = selected_len;
+	bt_dev_info(hdev, "Selected FSEQ SFI: CNVi=0x%04x platform=0x%02x",
+		    cnvi, ver->fseq_platform_id);
+
+	return 0;
+}
+
+static int btintel_wait_fseq_execution(struct hci_dev *hdev)
+{
+	struct btintel_data *data = hci_get_priv(hdev);
+	u8 result;
+	int err;
+
+	err = btintel_wait_on_flag_timeout(hdev, INTEL_FSEQ_EXECUTING,
+					   TASK_INTERRUPTIBLE,
+					   HCI_CMD_TIMEOUT);
+	if (err) {
+		btintel_clear_flag(hdev, INTEL_FSEQ_EXECUTING);
+		bt_dev_err(hdev, "FSEQ execution event timeout or interruption");
+		return err == -EINTR ? err : -ETIMEDOUT;
+	}
+
+	result = READ_ONCE(data->fseq_exec_result);
+	if (result != BTINTEL_FSEQ_EXECUTED_SUCCESS) {
+		bt_dev_err(hdev, "FSEQ execution failed (result 0x%02x)",
+			   result);
+		return -EIO;
+	}
+
+	bt_dev_info(hdev, "FSEQ execution succeeded, version 0x%08x",
+		    READ_ONCE(data->fseq_version));
+
+	return 0;
+}
+
+static int btintel_download_fseq(struct hci_dev *hdev,
+				 const struct intel_version_tlv *ver,
+				 u32 *boot_param)
+{
+	struct btintel_data *data = hci_get_priv(hdev);
+	const struct firmware *bundle;
+	struct firmware selected = {};
+	char fwname[128];
+	ktime_t calltime;
+	u32 cnvi, cnvr;
+	int err;
+
+	cnvi = INTEL_CNVX_TOP_PACK_SWAB(INTEL_CNVX_TOP_TYPE(ver->cnvi_top),
+					INTEL_CNVX_TOP_STEP(ver->cnvi_top));
+	cnvr = INTEL_CNVX_TOP_PACK_SWAB(INTEL_CNVX_TOP_TYPE(ver->cnvr_top),
+					INTEL_CNVX_TOP_STEP(ver->cnvr_top));
+	snprintf(fwname, sizeof(fwname),
+		 "intel/ibt-%04x-%04x-pci-fseq.sfi", cnvi, cnvr);
+
+	err = firmware_request_nowarn(&bundle, fwname, &hdev->dev);
+	if (err) {
+		bt_dev_err(hdev, "Failed to load FSEQ pack %s (%d)",
+			   fwname, err);
+		return err;
+	}
+
+	bt_dev_info(hdev, "Found FSEQ pack: %s", fwname);
+	err = btintel_select_fseq(hdev, bundle, ver, &selected);
+	if (err)
+		goto done;
+
+	/* Enough to read the CSS version; the common download path validates
+	 * the full header length for that version.
+	 */
+	if (selected.size < CSS_HEADER_OFFSET + sizeof(u32)) {
+		bt_dev_err(hdev, "FSEQ SFI is too small (%zu bytes)",
+			   selected.size);
+		err = -EBADF;
+		goto done;
+	}
+
+	WRITE_ONCE(data->fseq_exec_result, BTINTEL_FSEQ_EXECUTED_FAILURE);
+	WRITE_ONCE(data->fseq_version, 0);
+	btintel_clear_flag(hdev, INTEL_FIRMWARE_FAILED);
+	btintel_set_flag(hdev, INTEL_FSEQ_EXECUTING);
+	btintel_set_flag(hdev, INTEL_DOWNLOADING);
+	calltime = ktime_get();
+
+	err = btintel_download_fw_tlv(hdev, ver, &selected, boot_param,
+				      INTEL_HW_VARIANT(ver->cnvi_bt),
+				      ver->sbe_type, false);
+	if (err)
+		goto clear_flags;
+
+	err = btintel_download_wait(hdev, calltime, 5000);
+	if (err)
+		goto clear_flags;
+
+	err = btintel_wait_fseq_execution(hdev);
+	goto done;
+
+clear_flags:
+	btintel_clear_flag(hdev, INTEL_DOWNLOADING);
+	btintel_clear_flag(hdev, INTEL_FSEQ_EXECUTING);
+done:
+	release_firmware(bundle);
+	return err;
+}
+
 int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 				 struct intel_version_tlv *ver)
 {
@@ -4001,6 +4282,17 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	/* Resolve UEFI variable trust before DSBR and SAR consume them */
 	btintel_get_guid_lock_status(hdev);
 
+	/* A previous setup attempt may have failed at the FSEQ stage and left
+	 * the controller in IML. FSEQ must still run before operational
+	 * firmware is prepared, so handle it here for that initial state.
+	 */
+	if (hdev->bus == HCI_PCI && ver->img_type == BTINTEL_IMG_IML &&
+	    ver->fseq_download_required == BTINTEL_FSEQ_DOWNLOAD_REQUIRED) {
+		err = btintel_download_fseq(hdev, ver, &boot_param);
+		if (err)
+			return err;
+	}
+
 	/* Legacy unlocker flow (BlazarI / BlazarIW / BlazarU / Gale Peak):
 	 * Boot ROM -> unlocker.sfi -> IML -> OPFW
 	 *
@@ -4057,6 +4349,19 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 			return err;
 	}
 
+	/* IML download is common to all controllers. Whether FSEQ is required is
+	 * reported only by the Read Version after IML boot, so check it here,
+	 * before downloading operational firmware. FSEQ applies to PCIe only;
+	 * USB setup is unchanged. It was already handled above if setup started
+	 * in IML, in which case the controller is no longer in IML here.
+	 */
+	if (hdev->bus == HCI_PCI && ver->img_type == BTINTEL_IMG_IML &&
+	    ver->fseq_download_required == BTINTEL_FSEQ_DOWNLOAD_REQUIRED) {
+		err = btintel_download_fseq(hdev, ver, &boot_param);
+		if (err)
+			return err;
+	}
+
 	/* Transition to Operational Firmware
 	 * If image type returned is BTINTEL_IMG_IML, then controller supports
 	 * intermediate loader image.
diff --git a/drivers/bluetooth/btintel.h b/drivers/bluetooth/btintel.h
index 750b563d1a7c..8b437992e3e4 100644
--- a/drivers/bluetooth/btintel.h
+++ b/drivers/bluetooth/btintel.h
@@ -46,9 +46,16 @@ enum {
 	INTEL_TLV_FIPS_STS = 0x3b,
 	INTEL_TLV_UNLOCK_POLICY = 0x3c,
 	INTEL_TLV_PLATFORM_ID = 0x3d,
+	INTEL_TLV_FSEQ_DOWNLOAD_REQUIRED = 0x3f,
+	INTEL_TLV_FSEQ_PLATFORM_ID = 0x40,
 	INTEL_TLV_FW_ID = 0x50
 };
 
+enum btintel_fseq_exec_result {
+	BTINTEL_FSEQ_EXECUTED_SUCCESS = 0x00,
+	BTINTEL_FSEQ_EXECUTED_FAILURE = 0x01,
+};
+
 struct intel_tlv {
 	u8 type;
 	u8 len;
@@ -120,6 +127,8 @@ struct intel_version_tlv {
 	bdaddr_t otp_bd_addr;
 	u8	unlock_policy;
 	u8	platform_id[6];
+	u8	fseq_download_required;
+	u8	fseq_platform_id;
 	u8	crc_sts, sec_sts, patch_sts;
 };
 
@@ -268,6 +277,7 @@ enum {
 	INTEL_WAIT_FOR_D0,
 	INTEL_UNLOCKER_LOADED,
 	INTEL_TOP_RESET,
+	INTEL_FSEQ_EXECUTING,
 
 	__INTEL_NUM_FLAGS,
 };
@@ -279,6 +289,8 @@ struct btintel_data {
 	u8	guid_lock_status;
 	u32 boot_addr;	/* PCIe only; 0 if the firmware has no BOOT_ADDR */
 	bool	unlocker;
+	u8	fseq_exec_result;
+	u32	fseq_version;
 };
 
 #define btintel_set_flag(hdev, nr)					\
diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index ee92e889458d..02ebefc7ef98 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -192,6 +192,12 @@ struct btintel_pcie_fwtrigger_evt {
 	__le16	reserved2;
 } __packed;
 
+struct btintel_pcie_fseq_executed_evt {
+	u8	evt_id;
+	u8	result;
+	__le32	version;
+} __packed;
+
 static LIST_HEAD(btintel_pcie_recovery_list);
 static struct workqueue_struct *btintel_pcie_reset_wq;
 static DEFINE_SPINLOCK(btintel_pcie_recovery_lock);
@@ -278,6 +284,8 @@ static const char *btintel_pcie_pm_event_str(u32 event)
 	}
 }
 
+#define BTINTEL_FSEQ_EXECUTED_EVENT	0x07
+
 /* Returns true when firmware traces are routed to the WiFi DBGC. In that
  * mode the host must not allocate DBGC buffers and must not publish their
  * addresses in the context info.
@@ -2994,6 +3002,38 @@ static void btintel_pcie_msix_tx_handle(struct btintel_pcie_data *data)
 	}
 }
 
+static void btintel_fseq_executed(struct hci_dev *hdev, struct sk_buff *skb)
+{
+	const struct btintel_pcie_fseq_executed_evt *evt;
+	struct btintel_data *data = hci_get_priv(hdev);
+	struct hci_event_hdr *hdr = (void *)skb->data;
+	u8 result = BTINTEL_FSEQ_EXECUTED_FAILURE;
+	u32 version = 0;
+
+	evt = (void *)(skb->data + HCI_EVENT_HDR_SIZE);
+
+	if (skb->len != HCI_EVENT_HDR_SIZE + sizeof(*evt) ||
+	    hdr->plen != sizeof(*evt)) {
+		bt_dev_err(hdev, "Invalid FSEQ executed event length %u",
+			   skb->len);
+	} else {
+		result = evt->result;
+		version = le32_to_cpu(evt->version);
+		if (result > BTINTEL_FSEQ_EXECUTED_FAILURE) {
+			bt_dev_err(hdev,
+				   "Invalid FSEQ executed result 0x%02x",
+				   result);
+			result = BTINTEL_FSEQ_EXECUTED_FAILURE;
+		}
+	}
+
+	WRITE_ONCE(data->fseq_exec_result, result);
+	WRITE_ONCE(data->fseq_version, version);
+
+	if (btintel_test_and_clear_flag(hdev, INTEL_FSEQ_EXECUTING))
+		btintel_wake_up_flag(hdev, INTEL_FSEQ_EXECUTING);
+}
+
 static int btintel_pcie_recv_event(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct hci_event_hdr *hdr = (void *)skb->data;
@@ -3006,6 +3046,13 @@ static int btintel_pcie_recv_event(struct hci_dev *hdev, struct sk_buff *skb)
 
 		if (btintel_test_flag(hdev, INTEL_BOOTLOADER)) {
 			switch (skb->data[2]) {
+			case BTINTEL_FSEQ_EXECUTED_EVENT:
+				if (btintel_test_flag(hdev, INTEL_FSEQ_EXECUTING)) {
+					btintel_fseq_executed(hdev, skb);
+					kfree_skb(skb);
+					return 0;
+				}
+				break;
 			case 0x02:
 				/* When switching to the operational firmware
 				 * the device sends a vendor specific event
@@ -5114,6 +5161,11 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_dump_debug_registers(hdev);
 		btintel_pcie_disable_interrupts(data);
 		btintel_pcie_synchronize_irqs(data);
+		/* Drop events of the failed attempt, e.g. a late FSEQ executed
+		 * event, so they cannot complete the next download.
+		 */
+		flush_work(&data->rx_work);
+		skb_queue_purge(&data->rx_skb_q);
 		err = btintel_pcie_reset_bt(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to do shr reset: %d", err);
-- 
2.53.0

