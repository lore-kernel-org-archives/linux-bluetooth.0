Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725818;
	b=2lfUfnj1OkEFtiUWXs4jS4gkAgc5rfb9vTEKVYrduKlepf2XEnUufhxdFCUHrTmvbI35
	 XC5NMr7W+agdpTD2qUjYA3EAncUKcstMbq0xylyMSm6M59u1cPr89uHLDf1ZHjC9uYReA
	 yViAA47qmGAlQAqAi9ZHhQaOwQth/YF9+yYOA9QzkgW/XqjqsW36E1MOYbOsuHtf1Ao3K
	 VzHdicShZvNcJab1XzM9C9tXmU89vYyztLTlcdkjmcos19brn39lrXcsjodO6EPi+hGrS
	 PFixsw0z7XQ5uxi7Iq0E3HUbwUxgJqvE3punLBxRZM/6wCCpSV2QdV5U5C0dGEHjJeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725818;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TPnHwbOrplE52qML5NEFQzi9ITA5/tPr9Yev2RJOhTk=;
	b=Bxf4dHfOZDAZpGkLRcjAIFPWXbHoUPfhvSeO2UI2tqiumxnd4bX/3hnfAF9GO7FO+Tsb
	 X5Ct3xGa+ldHd3jAcyW/ONH1n/gO7Xv/C30Uou9hxJFuKw3FUbm403Mj8WkU4lCgfoklu
	 NgNNM9Ios2+/xnF98aNlFty49G2+dsNYC4xrQpVQfz50xt8UJdY/gkTBViKlbbrHdCgXg
	 eghfKxCsOdK2ieR3x3sDNdovXHVG3w/65Fv5gOTodgF8RCuqJoBXxyV5ZTq7HI+tTf6Ii
	 wpm8Gi/L70vO/CWkbw44zkI2PMPy3ha1GKkSGqGEqxRgnVwurqkGLuaSP+khV9tl++w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mtV9womx;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C031F606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 14:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C031F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mtV9womx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725817; x=1830261817;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TPnHwbOrplE52qML5NEFQzi9ITA5/tPr9Yev2RJOhTk=;
  b=mtV9womxU/fa+ZOm6eULnQEgUT1q/G4XS52hjMpHbJ19fEOkclMK7jpa
   uDXn7yIvZATaPIYASiuRVlgP9qQMrMN2JKezPx3lxWeidFOVIo/e6MY7U
   dCZUSglokWoXeJj3suOMB2mWnY7CDhxjiwPNyiEeiMz5w1Tsb1mQaRWBq
   jvB1lxQ+I+T4e0XVnoXQ025ZNPqYREJS3BZaD0mtQGae6POjTHW5zIIV1
   wZjNQuV8fkqwTKPjCgVKeIPwROVXckBGR4PZdYgMpd4qMawQZEo2SGLPY
   XX+BV7VBpn4zkDdQfzutIM/EmYNZp9QWwaqbcQgd4TekqtpRM4PxNTz3n
   A==;
X-CSE-ConnectionGUID: 59SgbYCDR/aUvUdc093//A==
X-CSE-MsgGUID: ADHMF34+TAaAyX2vvXQsNw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7542735"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7542735"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:03:37 -0800
X-CSE-ConnectionGUID: NdBXYTLxSBCWYMgcbvcWfg==
X-CSE-MsgGUID: jfCNIY1uTJ28bscF32msVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20562248"
Received: from weba0534.iind.intel.com ([10.66.185.45])
  by orviesa005.jf.intel.com with ESMTP; 31 Dec 2026 06:03:37 -0800
From: Sai Teja Aluvala <aluvala.sai.teja@intel.com>
To: linux-bluetooth@vger.kernel.org
Cc: kiran.k@intel.com,
	chethan.tumkur.narayan@intel.com,
	Sai Teja Aluvala <aluvala.sai.teja@intel.com>
Subject: [PATCH v5 6/8] Bluetooth: btintel: Run FSEQ before the operational firmware
Date: Thu, 31 Dec 2026 15:25:47 +0530
Message-ID: <0a99b76269098bd4057ced215c6d10df76e481cb.1798710844.git.aluvala.sai.teja@intel.com>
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
FSEQ images bypass the firmware version check, via a new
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
index a63df6f504e5..eb31d74c95fd 100644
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
@@ -1478,9 +1491,10 @@ int btintel_download_firmware(struct hci_dev *hdev,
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
@@ -1526,8 +1540,12 @@ static int btintel_download_fw_tlv(struct hci_dev *hdev,
 		return -EBADF;
 	}
 
-	/* Skip download if firmware has the same version */
-	if (btintel_firmware_version(hdev, ver->min_fw_build_nn,
+	/* Skip download if firmware has the same version. The version is the
+	 * one the controller reports for the image it is running, which
+	 * doesn't describe an FSEQ image, so FSEQ is always downloaded.
+	 */
+	if (check_version &&
+	    btintel_firmware_version(hdev, ver->min_fw_build_nn,
 				     ver->min_fw_build_cw,
 				     ver->min_fw_build_yy,
 				     fw, boot_param)) {
@@ -2716,7 +2734,7 @@ static int btintel_prepare_fw_download_tlv(struct hci_dev *hdev,
 	/* Start firmware downloading and get boot parameter */
 	err = btintel_download_fw_tlv(hdev, ver, fw, boot_param,
 					       INTEL_HW_VARIANT(ver->cnvi_bt),
-					       ver->sbe_type);
+					       ver->sbe_type, true);
 	if (err < 0) {
 		if (err == -EALREADY) {
 			/* Firmware has already been loaded */
@@ -4044,6 +4062,194 @@ static int btintel_try_load_unlocker(struct hci_dev *hdev,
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
@@ -4146,6 +4352,18 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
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

