Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623844;
	b=SHaSn38lNUFp6hvZraqDlvOb6ZJQvMzN3rIZd13aKxmLDL9CyzGttixJAD3tNLryWVpF
	 7fn/fwDRfRWldwNZAJMM5viM89Mv7Ui7mg1+LwfCxPwDgNNk4pACmZNr3oHAXKH9qeF65
	 GX3W0GcDEzkSI7NUaQxvif+MWV6bKkpb2H6z+VgEVFyyyrfaVJG0cvebp2NxIhT/qsx24
	 yeXzmdm75bM35oP/mR5tUzsOR0j8xaWmXHkK8HkR0spCxzAohvA3cgvUvEmdzi51CkwGU
	 hq5etZTjnFrWxQymcKc7p3jfcq2BrdmEYKJDZL/JBZQp2pWf/e7PUDRtx0Wwv4ZZokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623844;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=n3PwdivhUYHalvanbGD9MKGM1gEYGL/YGFQnjuMlU/4=;
	b=UaklQHzne1d17BPiR4pVUFfhy+I2MZd/ApCI+PY4thcmlAQWdB27aI0jkCGfTYO8D1VK
	 K6rzGSxb4FEqBI+rGb4W+FCqKpb8yb7sJ67C9/xfrMSmjJ3eAvjBRiEIY0QyGFW2bT3xq
	 n+0z2Xy2upfRB4Wd6FVDCCehWIUzj7XIAmQz9NEFNizOV0ATcFrX8SLHRea1byidfpXYV
	 HcBJcN53kZI/QA3Igt349snZBx0pbFdAJju+wX8E2lJ46XR6L7Al2YaeSyCj748Al5zi6
	 J2Pt19+1nnpjS8o+H/MODHKTPLRpm+n6kZ5qqsQ1qyIo7WvbRwa5A5qJzT5SVgAOnTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3DD606A6B4;
	Wed, 30 Dec 2026 09:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3DD606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.98.11.201) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 01:44:01 -0800
From: Ye He <ye.he@amlogic.com>
Date: Wed, 30 Dec 2026 17:43:54 +0800
Subject: [PATCH 2/5] Bluetooth: hci_aml: split firmware parsing into legacy
 and extended helpers
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261230-bt-aml-w165s1-full-v1-2-1d9da20034c4@amlogic.com>
References: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
In-Reply-To: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, Ye He <ye.he@amlogic.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798623836; l=9524;
 i=ye.he@amlogic.com; s=20250225; h=from:subject:message-id;
 bh=vGujBudR2hJaxpz8LT00YAybOzz6QK37XDgy7wYVAYE=;
 b=HsOhnwJ4pFqafJbd5kz8/gTz+Aupf0EdJHLXe5/gtiqYmJd0vc8j1BCCSn9KrVuHjCGcpp+/G
 ksAa1vA5wDhAMlYmYzMy9DaxoR77Hg7kye445Z0bhvdTlhyS+pzqu99
X-Developer-Key: i=ye.he@amlogic.com; a=ed25519;
 pk=hiK/p0mkXYSkX8Ooa496DfgjnbtdcyXSPFwK2LN49CE=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Refactor the firmware download path: parse the firmware image into a
struct aml_fw_image through format-specific helpers instead of doing
inline pointer arithmetic.

The legacy image has an 8-byte header (iccm_len, dccm_len) where
iccm_len covers both the ROM and the ICCM payload. Prepare support for
the extended image format, which uses a 16-byte header (rom_len,
iccm_len, dccm_len, add_len) and carries an additional (ADD) segment
downloaded after DCCM.

Signed-off-by: Ye He <ye.he@amlogic.com>
---
 drivers/bluetooth/hci_aml.c | 220 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 181 insertions(+), 39 deletions(-)

diff --git a/drivers/bluetooth/hci_aml.c b/drivers/bluetooth/hci_aml.c
index 235913a14f643dcbcb5bb134e3e6c1057ba61558..f5b31cbd9c4db54b6cfb3544569b5cf75af982bd 100644
--- a/drivers/bluetooth/hci_aml.c
+++ b/drivers/bluetooth/hci_aml.c
@@ -51,16 +51,29 @@
 /* Memory transaction */
 #define AML_MM_CTR_HARD_TRAS_EN			BIT(27)
 
-enum {
-	FW_ICCM,
-	FW_DCCM
+enum aml_fw_format {
+	FW_FORMAT_LEGACY,    /* 8-byte header: iccm + dccm, iccm contain both rom len & iccm len */
+	FW_FORMAT_EXTENDED,  /* 16-byte header: rom + iccm + dccm + additional */
 };
 
-struct aml_fw_len {
-	u32 iccm_len;
-	u32 dccm_len;
+enum aml_fw_type {
+	FW_ICCM,
+	FW_DCCM,
+	FW_ADD
 };
 
+struct aml_fw_len_legacy {
+	__le32 iccm_len;
+	__le32 dccm_len;
+} __packed;
+
+struct aml_fw_len_extended {
+	__le32 rom_len;
+	__le32 iccm_len;
+	__le32 dccm_len;
+	__le32 add_len;
+} __packed;
+
 struct aml_tci_rsp {
 	u8 num_cmd_packet;
 	u16 opcode;
@@ -87,9 +100,9 @@ struct aml_tci_data {
 };
 
 struct aml_device_data {
-	int iccm_offset;
-	int dccm_offset;
 	bool is_coex;
+	enum aml_fw_format fw_format;
+	u32 rom_size;    /* Legacy firmware only */
 	const struct aml_tci_data *tci_data;
 };
 
@@ -103,6 +116,17 @@ struct aml_serdev {
 	const char *firmware_name;
 };
 
+struct aml_fw_image {
+	const u8 *iccm;
+	u32 iccm_len;
+
+	const u8 *dccm;
+	u32 dccm_len;
+
+	const u8 *add;
+	u32 add_len;
+};
+
 struct aml_data {
 	struct sk_buff *rx_skb;
 	struct sk_buff_head txq;
@@ -206,6 +230,107 @@ static int aml_start_chip(struct hci_dev *hdev)
 	return ret;
 }
 
+static int aml_parse_fw_legacy(const struct firmware *fw,
+			       const struct aml_device_data *data,
+			       struct aml_fw_image *image)
+{
+	const struct aml_fw_len_legacy *fw_len;
+	const u8 *fw_data;
+	u32 iccm_len;
+	u32 dccm_len;
+	size_t payload_len;
+
+	if (fw->size < sizeof(*fw_len))
+		return -EINVAL;
+
+	fw_len = (const struct aml_fw_len_legacy *)fw->data;
+	fw_data = fw->data + sizeof(*fw_len);
+	payload_len = fw->size - sizeof(*fw_len);
+
+	iccm_len = le32_to_cpu(fw_len->iccm_len);
+	dccm_len = le32_to_cpu(fw_len->dccm_len);
+
+	/*
+	 * Legacy firmware layout:
+	 *   |------------|------------|
+	 *   |     4B     |     4B     |
+	 *   |------------|------------|
+	 *   | ROM | ICCM |     DCCM   |
+	 *   |------------|------------|
+	 *
+	 * iccm_len contains both ROM and ICCM length.
+	 */
+	if (data->rom_size > iccm_len)
+		return -EINVAL;
+
+	/*
+	 * Make sure the complete firmware payload fits in the
+	 * firmware image.
+	 */
+	if ((u64)iccm_len + dccm_len > payload_len)
+		return -EINVAL;
+
+	image->iccm = fw_data + data->rom_size;
+	image->iccm_len = iccm_len - data->rom_size;
+
+	image->dccm = fw_data + iccm_len;
+	image->dccm_len = dccm_len;
+
+	image->add = NULL;
+	image->add_len = 0;
+
+	return 0;
+}
+
+static int aml_parse_fw_extended(const struct firmware *fw,
+				 struct aml_fw_image *image)
+{
+	const struct aml_fw_len_extended *fw_len;
+	const u8 *fw_data;
+	u32 rom_len;
+	u32 iccm_len;
+	u32 dccm_len;
+	u32 add_len;
+	size_t payload_len;
+	u64 image_len;
+
+	if (fw->size < sizeof(*fw_len))
+		return -EINVAL;
+
+	fw_len = (const struct aml_fw_len_extended *)fw->data;
+	fw_data = fw->data + sizeof(*fw_len);
+	payload_len = fw->size - sizeof(*fw_len);
+
+	rom_len = le32_to_cpu(fw_len->rom_len);
+	iccm_len = le32_to_cpu(fw_len->iccm_len);
+	dccm_len = le32_to_cpu(fw_len->dccm_len);
+	add_len = le32_to_cpu(fw_len->add_len);
+
+	/*
+	 * Extended firmware layout:
+	 *   |------|------|------|------|
+	 *   |  4B  |  4B  |  4B  |  4B  |
+	 *   |------|------|------|------|
+	 *   | ROM  | ICCM | DCCM | ADD  |
+	 *   |------|------|------|------|
+	 */
+	image_len = (u64)rom_len + iccm_len + dccm_len + add_len;
+
+	if (image_len > payload_len)
+		return -EINVAL;
+
+	image->iccm = fw_data + rom_len;
+	image->iccm_len = iccm_len;
+
+	image->dccm = image->iccm + iccm_len;
+	image->dccm_len = dccm_len;
+
+	image->add = image->dccm + dccm_len;
+	image->add_len = add_len;
+
+	return 0;
+}
+
 static int aml_send_firmware_segment(struct hci_dev *hdev,
 				     u8 fw_type,
 				     u8 *seg,
@@ -222,6 +347,8 @@ static int aml_send_firmware_segment(struct hci_dev *hdev,
 		op_addr = tci_data->addr_iccm_base  + offset;
 	else if (fw_type == FW_DCCM)
 		op_addr = tci_data->addr_dccm_base + offset;
+	else if (fw_type == FW_ADD)
+		op_addr = tci_data->addr_add_base + offset;
 
 	return aml_send_tci_cmd(hdev, AML_TCI_CMD_DOWNLOAD_BT_FW,
 			     op_addr, (u32 *)seg, seg_size);
@@ -262,11 +389,9 @@ static int aml_download_firmware(struct hci_dev *hdev, const char *fw_name)
 	const struct aml_device_data *data = amldev->aml_dev_data;
 	const struct aml_tci_data *tci_data = data->tci_data;
 	const struct firmware *firmware = NULL;
-	const struct aml_fw_len *fw_len = NULL;
-	u8 *iccm_start = NULL, *dccm_start = NULL;
-	u32 iccm_len, dccm_len;
+	struct aml_fw_image image = { 0 };
 	u32 value = 0;
-	int ret = 0;
+	int ret;
 
 	/* Enable firmware download event */
 	value = tci_data->param_fw_dw_evt_en;
@@ -292,54 +417,67 @@ static int aml_download_firmware(struct hci_dev *hdev, const char *fw_name)
 
 	ret = request_firmware(&firmware, fw_name, &hdev->dev);
 	if (ret < 0) {
-		bt_dev_err(hdev, "Failed to load <%s>:(%d)", fw_name, ret);
+		bt_dev_err(hdev, "Failed to load <%s>: %d", fw_name, ret);
 		goto exit;
 	}
 
-	if (firmware->size < sizeof(*fw_len)) {
-		bt_dev_err(hdev, "Firmware is too small for its header");
+	switch (data->fw_format) {
+	case FW_FORMAT_LEGACY:
+		ret = aml_parse_fw_legacy(firmware, data, &image);
+		break;
+
+	case FW_FORMAT_EXTENDED:
+		ret = aml_parse_fw_extended(firmware, &image);
+		break;
+
+	default:
+		bt_dev_err(hdev, "Unsupported firmware format: %d",
+			   data->fw_format);
 		ret = -EINVAL;
-		goto exit;
+		break;
 	}
 
-	fw_len = (const struct aml_fw_len *)firmware->data;
-	if (fw_len->iccm_len < amldev->aml_dev_data->iccm_offset ||
-	    fw_len->iccm_len > firmware->size - sizeof(*fw_len) ||
-	    fw_len->dccm_len > firmware->size - sizeof(*fw_len) -
-			fw_len->iccm_len) {
-		bt_dev_err(hdev, "Invalid firmware segment lengths");
-		ret = -EINVAL;
+	if (ret) {
+		bt_dev_err(hdev, "Failed to parse firmware <%s>: %d",
+			   fw_name, ret);
 		goto exit;
 	}
 
+	bt_dev_info(hdev,
+		    "Firmware: ICCM %u, DCCM %u, ADD %u bytes",
+		    image.iccm_len, image.dccm_len, image.add_len);
+
 	/* Download ICCM */
-	iccm_start = (u8 *)(firmware->data) + sizeof(struct aml_fw_len)
-			+ amldev->aml_dev_data->iccm_offset;
-	iccm_len = fw_len->iccm_len - amldev->aml_dev_data->iccm_offset;
-	ret = aml_send_firmware(hdev, FW_ICCM, iccm_start, iccm_len,
-				amldev->aml_dev_data->iccm_offset);
+	ret = aml_send_firmware(hdev, FW_ICCM,
+				(u8 *)image.iccm, image.iccm_len, data->rom_size);
 	if (ret) {
-		bt_dev_err(hdev, "Failed to send FW_ICCM (%d)", ret);
+		bt_dev_err(hdev, "Failed to send FW_ICCM: %d", ret);
 		goto exit;
 	}
 
 	/* Download DCCM */
-	dccm_start = (u8 *)(firmware->data) + sizeof(struct aml_fw_len) + fw_len->iccm_len;
-	dccm_len = fw_len->dccm_len;
-	ret = aml_send_firmware(hdev, FW_DCCM, dccm_start, dccm_len,
-				amldev->aml_dev_data->dccm_offset);
+	ret = aml_send_firmware(hdev, FW_DCCM,
+				(u8 *)image.dccm, image.dccm_len, 0);
 	if (ret) {
-		bt_dev_err(hdev, "Failed to send FW_DCCM (%d)", ret);
+		bt_dev_err(hdev, "Failed to send FW_DCCM: %d", ret);
 		goto exit;
 	}
 
+	/* Download additional area */
+	if (image.add_len) {
+		ret = aml_send_firmware(hdev, FW_ADD,
+					(u8 *)image.add, image.add_len, 0);
+		if (ret) {
+			bt_dev_err(hdev, "Failed to send FW_ADD: %d", ret);
+			goto exit;
+		}
+	}
+
 	/* Disable firmware download event */
 	value = tci_data->param_fw_dw_evt_dis;
 	ret = aml_send_tci_cmd(hdev, AML_TCI_CMD_WRITE,
 			       tci_data->addr_fw_dw_evt,
 			       &value, sizeof(value));
-	if (ret)
-		goto exit;
 
 exit:
 	release_firmware(firmware);
@@ -765,13 +903,17 @@ static const struct aml_tci_data tci_data_w155s2 = {
 };
 
 static const struct aml_device_data data_w155s2 = {
-	.iccm_offset = 256 * 1024,
+	.is_coex = 0,
+	.fw_format = FW_FORMAT_LEGACY,
+	.rom_size = 256 * 1024,
 	.tci_data = &tci_data_w155s2
 };
 
 static const struct aml_device_data data_w265s2 = {
-	.iccm_offset = 384 * 1024,
-	.tci_data = &tci_data_w155s2 /* w265s2 share the same tci data with w155s2 */
+	.is_coex = 0,
+	.fw_format = FW_FORMAT_LEGACY,
+	.rom_size = 384 * 1024,
+	.tci_data = &tci_data_w155s2  /* w265s2 share the same tci data with w155s2 */
 };
 
 static const struct of_device_id aml_bluetooth_of_match[] = {

-- 
2.42.0

