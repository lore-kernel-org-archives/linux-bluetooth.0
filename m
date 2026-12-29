Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561367;
	b=Fs82W4zLzZJWUWiOmVBUlr570AuiZb0DQTG9GyBJxTKnZebI4oEGfWhTmXFfGiKkGHU/
	 eV+p70FDFACrriVq2oxxREnTALnlKcMlxKFvO1gg0/7I6XgK5cCItyX1X3ODnnir9yy44
	 xAfaJ0ap6xDv24sELoZC34TxP2y7Kj46vy3+W+QujsPuYYvidCJclk5VPAMzw9pYkmnrK
	 SV+qKzJhnF92KZ1rZFI+vUmdnd6dxGW3+YyLiCPEmLVCSKdWTjzsCcHG37c/uu/dAdihv
	 Uejclhd9aA7tqxzJqOcH1iSNp33Adw4grulyAyCSdAaTOb18pSk7kR/AZMLorPNLCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561367;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oGcYiabR9H72Dgb4jpvSmLmLQuxBFPsnUayZqiXAhlY=;
	b=DxdT0bGzsurhAVZQ4Sz4nH+n7sr4lPQN5udSGoS168tO9isS952OYEPwwOtsDUcRqo6U
	 aW0Fe5fJspvXSRJxfN67ImQDUXY4qcHeFDeZt78xVRVlFR6tzOAA8gKnOHVrMdyldJiua
	 anL8GhVBH8ykDoSQXcdB7fvioTK/GbqJEQLgvX9pxtsQmzIFo+T/LHvdAXE+1253N+zBs
	 QEnsalJwjUL3PuAPnzzQ3W2RJ3IBxSsve9AxKTtRjeA3t9nrx/P7kxD1cWsf8OFY+A/DQ
	 hS1I7FP1h8x47iSSfvA5W3dSp1dU5+qoNQWe3wbr6Jgl+zBMCwoLh+YAWtkwLbcMLYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KTgvBmAy;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0B0606B228
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 16:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0B0606B228
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KTgvBmAy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798561367; x=1830097367;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=oGcYiabR9H72Dgb4jpvSmLmLQuxBFPsnUayZqiXAhlY=;
  b=KTgvBmAyxU2HRLWKxOiB4aoO2zTAyQ02IayvfFjmFMy5pfAKX50fTy10
   /QfJy8cINpEcezVDeFzwf9FXc3lC8YzRbRSSsPzqPm1LZiWXwlkyx0Ndr
   JaOJ5WyPjCDANFjllvalvSoc0VoaY+BWY4WBDQ6yxz1qKLZb/wpbqnza3
   +tpRdHMJBXnKr9aaR9qPUCjTvUybtEOtwoxti63VzX7H2HdjJbJLuqD2T
   1V55MgJ75YdNQ2gUpPDNhs3ayKz8yxHQBihi8WBtPV+sr1FkJL2IH15cq
   sHutZa49Y1BS/aX2w1czCbpSzoKtOPG7VxcS7BJ2G42+IcXgjwMd7kMT8
   g==;
X-CSE-ConnectionGUID: grpbSZ5XTWuxYhzthKALGg==
X-CSE-MsgGUID: 0C2/Ri6rSaOFQIU6ZhvC6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7514135"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7514135"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:22:47 -0800
X-CSE-ConnectionGUID: fy4dEGvDRmK+nZxFEuxc9A==
X-CSE-MsgGUID: MwaARhkyTsW7oMH4M1eAkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20257521"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 08:22:46 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v3 5/7] Bluetooth: btintel: Run FSEQ before the operational firmware
Date: Tue, 29 Dec 2026 17:44:57 +0530
Message-ID: <2d389790fa89f7f947044cc6112e88b576b95f7a.1798546312.git.aluvala.sai.teja@intel.com>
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

Some PCIe controllers need an FSEQ image to be downloaded and executed
before the operational firmware is loaded. Whether it is required is
reported only by the Read Version after the IML boots, so check it
there, before the operational firmware is downloaded. If it is required,
download the FSEQ image and wait for its execution; if either step
fails, setup stops.

The FSEQ pack holds one image per CNVi and platform. Walk the pack and
pick the image for the controller: the record must match both the
controller's CNVi and its platform ID. Every record header is validated
against the remaining pack size before it is used, so a truncated or
corrupt pack is rejected rather than read past its end. The records in
the pack are logged at debug level and the selected image at info level
to help diagnose failures.

Download the selected image and wait for the FSEQ executed event for
HCI_CMD_TIMEOUT. A missing pack, an unusable image, a failed download or
a failed or missing result all fail the setup, so it stops rather than
carries on with a half-ready controller. The result is latched into a
local variable first so a late event cannot change what is reported.
FSEQ images bypass the operational firmware version check, via a new
check_version argument to btintel_download_fw_tlv(), so a required
download is never skipped. The argument is also made const as the
function doesn't modify it.

FSEQ applies to PCIe only. Controllers that don't need FSEQ, and all
non-PCIe controllers, keep the existing flow, so USB setup behaves as
before.

Signed-off-by: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
---
 drivers/bluetooth/btintel.c | 228 +++++++++++++++++++++++++++++++++++-
 1 file changed, 223 insertions(+), 5 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index f985684810b4..9714b0da3a3b 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -83,6 +83,8 @@ enum btintel_fseq_platform {
 	BTINTEL_FSEQ_PLATFORM_NVL = 0x00,
 };
 
+#define BTINTEL_FSEQ_ENTRY_TYPE			0xf5e9f5e9
+
 enum {
 	DSM_SET_WDISABLE2_DELAY = 1,
 	DSM_SET_RESET_METHOD = 3,
@@ -115,6 +117,17 @@ struct cmd_write_boot_params {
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
@@ -1475,9 +1488,10 @@ int btintel_download_firmware(struct hci_dev *hdev,
 EXPORT_SYMBOL_GPL(btintel_download_firmware);
 
 static int btintel_download_fw_tlv(struct hci_dev *hdev,
-				   struct intel_version_tlv *ver,
+				   const struct intel_version_tlv *ver,
 				   const struct firmware *fw, u32 *boot_param,
-				   u8 hw_variant, u8 sbe_type)
+				   u8 hw_variant, u8 sbe_type,
+				   bool check_version)
 {
 	u32 css_header_ver;
 	size_t hdr_len;
@@ -1523,8 +1537,12 @@ static int btintel_download_fw_tlv(struct hci_dev *hdev,
 		return -EBADF;
 	}
 
-	/* Skip download if firmware has the same version */
-	if (btintel_firmware_version(hdev, ver->min_fw_build_nn,
+	/* Skip download if firmware has the same version. The version being
+	 * compared is that of the operational firmware, so it doesn't apply
+	 * to FSEQ images, which must always be downloaded.
+	 */
+	if (check_version &&
+	    btintel_firmware_version(hdev, ver->min_fw_build_nn,
 				     ver->min_fw_build_cw,
 				     ver->min_fw_build_yy,
 				     fw, boot_param)) {
@@ -2713,7 +2731,7 @@ static int btintel_prepare_fw_download_tlv(struct hci_dev *hdev,
 	/* Start firmware downloading and get boot parameter */
 	err = btintel_download_fw_tlv(hdev, ver, fw, boot_param,
 					       INTEL_HW_VARIANT(ver->cnvi_bt),
-					       ver->sbe_type);
+					       ver->sbe_type, true);
 	if (err < 0) {
 		if (err == -EALREADY) {
 			/* Firmware has already been loaded */
@@ -4041,6 +4059,194 @@ static int btintel_try_load_unlocker(struct hci_dev *hdev,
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
+		/* Platform IDs are 8 bits; the pack keeps them in a 16-bit
+		 * field whose upper byte is zero.
+		 */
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
+		bt_dev_dbg(hdev,
+			   "FSEQ CNVi=%04x platform=0x%02x CNVr=%08x version=%08x reserved=%08x/%08x",
+			   record_cnvi, platform_id, record_cnvr, fseq_version,
+			   reserved_major, reserved_minor);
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
+				 const struct intel_version_tlv *ver)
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
+	WRITE_ONCE(data->fseq_exec_result, BTINTEL_FSEQ_EXECUTED_FAILURE);
+	WRITE_ONCE(data->fseq_version, 0);
+	btintel_clear_flag(hdev, INTEL_FIRMWARE_FAILED);
+	btintel_set_flag(hdev, INTEL_FSEQ_EXECUTING);
+	btintel_set_flag(hdev, INTEL_DOWNLOADING);
+	calltime = ktime_get();
+
+	err = btintel_download_fw_tlv(hdev, ver, &selected, NULL,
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
@@ -4138,6 +4344,18 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 			return err;
 	}
 
+	/* IML download is common to all controllers. Whether FSEQ is required is
+	 * reported only by the Read Version after IML boot, so check it here,
+	 * before downloading operational firmware. FSEQ applies to PCIe only;
+	 * USB setup is unchanged.
+	 */
+	if (hdev->bus == HCI_PCI && ver->img_type == BTINTEL_IMG_IML &&
+	    ver->fseq_download_required == BTINTEL_FSEQ_DOWNLOAD_REQUIRED) {
+		err = btintel_download_fseq(hdev, ver);
+		if (err)
+			return err;
+	}
+
 	/* Transition to Operational Firmware
 	 * If image type returned is BTINTEL_IMG_IML, then controller supports
 	 * intermediate loader image.
-- 
2.53.0

