Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620289;
	b=4xY0rEXVNSy9X3im758tBIPQJaZe7L+caDa9NssMTMkVFyjXKXBfx/Ao1PzmWspA5Jf5
	 KDi6glRpb+bGVS2bVOKYQx8GHXz1pRC3Er+5LYBPSod8AshVTMNNoFGs8SHcE82B4vstQ
	 wTJuhHexx79oqMm1BzMyXwjirYVvT0T9pZFlQo2kFWjYyEuZVF7m54rZcJXeyio3g8uCs
	 kTpwYrO7p276bVgWtLAL4UjQOv+pEzM3G4fVmzLLGjaOo1NZRx3BdE9Qknqegs6tlBR0N
	 8nRAAVuXhAtH1bPEYUr6p7o0wGezunQZA9+sIeeKxcFvwxkbJLz6cSqMRxhVe20z6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620289;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=cQopXlLU0KM5WiINVOFjhMPCAvSHYWuMQheQ9A2rZrs=;
	b=D5L+ugq2LYTFpYPRaXCLRIldncMg+jAvCmpAXfM5ilGZwMol/NAQgf1Mw/VuR+cDRZue
	 UOKF2XL4DN5JRNBG2HAxqbSEQwK3L7Kv349Z1CgWdaLbr6B9UrR74KirayPpuKabskEXD
	 XhTW754d1gCLU9Sk3vA2+UtLQuxzEOzmTyMcM06PYMboQ5XwDjm/en07wCElUhe+0yNLg
	 Q+KP0fLJhvS8UiCd1H+7+5B9b7ke9Jg+izgaR7EIsEkr730UxpU1gnZY8Ay17cAqZ8ycg
	 WuPRYuQmN+4SfDLmagNOwgwCOJJGpu4YwCaetwTWdkO5GWo07oDh5HlE1CfW81RfZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3507F606A683;
	Wed, 30 Dec 2026 08:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3507F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.98.11.201) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 00:44:41 -0800
From: Ye He <ye.he@amlogic.com>
Date: Wed, 30 Dec 2026 16:44:37 +0800
Subject: [PATCH v3 1/2] Bluetooth: hci_aml: move TCI operation parameters
 into device data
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
Message-ID: <20261230-bt-aml-hci-aml-refactor-v3-1-34f2cd41c7d4@amlogic.com>
References: <20261230-bt-aml-hci-aml-refactor-v3-0-34f2cd41c7d4@amlogic.com>
In-Reply-To: <20261230-bt-aml-hci-aml-refactor-v3-0-34f2cd41c7d4@amlogic.com>
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Ye He
	<ye.he@amlogic.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620279; l=7909;
 i=ye.he@amlogic.com; s=20250225; h=from:subject:message-id;
 bh=AT+ljPuw+CSdaW5ZtCX2IgBaoD31ltbI3hk4E+yUjzk=;
 b=NtN70ZLTbZ9KE/+1e6hH3XSuLA0tPc1X2/cTrtsczP30xe4xDqT4/f511Flx7FJUxXVfqRgcX
 ce0l2erG5VpDc53au3HjlcODqGQ18krRY0t8dN+QD0TUrVfCZ7vVNqZ
X-Developer-Key: i=ye.he@amlogic.com; a=ed25519;
 pk=hiK/p0mkXYSkX8Ooa496DfgjnbtdcyXSPFwK2LN49CE=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Different Amlogic Bluetooth chips use different TCI register addresses
and operation parameters. Move the hardcoded TCI addresses and
parameters into per-device data (struct aml_tci_data) so that new
chips can supply their own values.

No functional change intended.

Signed-off-by: Ye He <ye.he@amlogic.com>
---
 drivers/bluetooth/hci_aml.c | 102 ++++++++++++++++++++++++++++++--------------
 1 file changed, 70 insertions(+), 32 deletions(-)

diff --git a/drivers/bluetooth/hci_aml.c b/drivers/bluetooth/hci_aml.c
index 13c3a5811768e485f595ad17a180ecf4f2b8f54a..235913a14f643dcbcb5bb134e3e6c1057ba61558 100644
--- a/drivers/bluetooth/hci_aml.c
+++ b/drivers/bluetooth/hci_aml.c
@@ -36,40 +36,21 @@
 #define AML_BT_HCI_VENDOR_CMD			0xFC1A
 
 /* TCI operation parameter in controller chip */
-#define AML_OP_UART_MODE			0x00A30128
-#define AML_OP_EVT_ENABLE			0x00A70014
 #define AML_OP_MEM_HARD_TRANS_EN		0x00A7000C
-#define AML_OP_RF_CFG				0x00F03040
 #define AML_OP_RAM_POWER_CTR			0x00F03050
-#define AML_OP_HARDWARE_RST			0x00F03058
-#define AML_OP_ICCM_RAM_BASE			0x00000000
-#define AML_OP_DCCM_RAM_BASE			0x00D00000
 
 /* UART configuration */
 #define AML_UART_XMIT_EN			BIT(12)
 #define AML_UART_RECV_EN			BIT(13)
 #define AML_UART_TIMEOUT_INT_EN			BIT(14)
-#define AML_UART_CLK_SOURCE			40000000
-
-/* Controller event */
-#define AML_EVT_EN				BIT(24)
 
 /* RAM power control */
 #define AML_RAM_POWER_ON			(0)
 #define AML_RAM_POWER_OFF			(1)
 
-/* RF configuration */
-#define AML_RF_ANT_SINGLE			BIT(28)
-#define AML_RF_ANT_DOUBLE			BIT(29)
-
 /* Memory transaction */
 #define AML_MM_CTR_HARD_TRAS_EN			BIT(27)
 
-/* Controller reset */
-#define AML_CTR_CPU_RESET			BIT(8)
-#define AML_CTR_MAC_RESET			BIT(9)
-#define AML_CTR_PHY_RESET			BIT(10)
-
 enum {
 	FW_ICCM,
 	FW_DCCM
@@ -86,10 +67,30 @@ struct aml_tci_rsp {
 	u8 status;
 } __packed;
 
+struct aml_tci_data {
+	/* TCI operation addresses */
+	u32 addr_uart_mode;
+	u32 addr_fw_dw_evt;
+	u32 addr_rf_cfg;
+	u32 addr_hw_reset;
+	u32 addr_iccm_base;
+	u32 addr_dccm_base;
+	u32 addr_add_base;
+
+	/* TCI operation parameters */
+	u32 param_uart_clk_src;
+	u32 param_fw_dw_evt_en;
+	u32 param_fw_dw_evt_dis;
+	u32 param_rf_ant_single;
+	u32 param_rf_ant_double;
+	u32 param_hw_reset;
+};
+
 struct aml_device_data {
 	int iccm_offset;
 	int dccm_offset;
 	bool is_coex;
+	const struct aml_tci_data *tci_data;
 };
 
 struct aml_serdev {
@@ -169,18 +170,26 @@ static int aml_send_tci_cmd(struct hci_dev *hdev, u16 op_code, u32 op_addr,
 static int aml_update_chip_baudrate(struct hci_dev *hdev, u32 baud)
 {
 	u32 value;
+	struct hci_uart *hu = hci_get_drvdata(hdev);
+	struct aml_serdev *amldev = serdev_device_get_drvdata(hu->serdev);
+	const struct aml_device_data *data = amldev->aml_dev_data;
+	const struct aml_tci_data *tci_data = data->tci_data;
 
-	value = ((AML_UART_CLK_SOURCE / baud) - 1) & 0x0FFF;
+	value = ((tci_data->param_uart_clk_src / baud) - 1) & 0x0FFF;
 	value |= AML_UART_XMIT_EN | AML_UART_RECV_EN | AML_UART_TIMEOUT_INT_EN;
 
 	return aml_send_tci_cmd(hdev, AML_TCI_CMD_UPDATE_BAUDRATE,
-				  AML_OP_UART_MODE, &value, sizeof(value));
+				  tci_data->addr_uart_mode, &value, sizeof(value));
 }
 
 static int aml_start_chip(struct hci_dev *hdev)
 {
 	u32 value = 0;
 	int ret;
+	struct hci_uart *hu = hci_get_drvdata(hdev);
+	struct aml_serdev *amldev = serdev_device_get_drvdata(hu->serdev);
+	const struct aml_device_data *data = amldev->aml_dev_data;
+	const struct aml_tci_data *tci_data = data->tci_data;
 
 	value = AML_MM_CTR_HARD_TRAS_EN;
 	ret = aml_send_tci_cmd(hdev, AML_TCI_CMD_WRITE,
@@ -190,9 +199,9 @@ static int aml_start_chip(struct hci_dev *hdev)
 		return ret;
 
 	/* controller hardware reset */
-	value = AML_CTR_CPU_RESET | AML_CTR_MAC_RESET | AML_CTR_PHY_RESET;
+	value = tci_data->param_hw_reset;
 	ret = aml_send_tci_cmd(hdev, AML_TCI_CMD_HARDWARE_RESET,
-			       AML_OP_HARDWARE_RST,
+			       tci_data->addr_hw_reset,
 			       &value, sizeof(value));
 	return ret;
 }
@@ -204,11 +213,15 @@ static int aml_send_firmware_segment(struct hci_dev *hdev,
 				     u32 offset)
 {
 	u32 op_addr = 0;
+	struct hci_uart *hu = hci_get_drvdata(hdev);
+	struct aml_serdev *amldev = serdev_device_get_drvdata(hu->serdev);
+	const struct aml_device_data *data = amldev->aml_dev_data;
+	const struct aml_tci_data *tci_data = data->tci_data;
 
 	if (fw_type == FW_ICCM)
-		op_addr = AML_OP_ICCM_RAM_BASE  + offset;
+		op_addr = tci_data->addr_iccm_base  + offset;
 	else if (fw_type == FW_DCCM)
-		op_addr = AML_OP_DCCM_RAM_BASE + offset;
+		op_addr = tci_data->addr_dccm_base + offset;
 
 	return aml_send_tci_cmd(hdev, AML_TCI_CMD_DOWNLOAD_BT_FW,
 			     op_addr, (u32 *)seg, seg_size);
@@ -246,6 +259,8 @@ static int aml_download_firmware(struct hci_dev *hdev, const char *fw_name)
 {
 	struct hci_uart *hu = hci_get_drvdata(hdev);
 	struct aml_serdev *amldev = serdev_device_get_drvdata(hu->serdev);
+	const struct aml_device_data *data = amldev->aml_dev_data;
+	const struct aml_tci_data *tci_data = data->tci_data;
 	const struct firmware *firmware = NULL;
 	const struct aml_fw_len *fw_len = NULL;
 	u8 *iccm_start = NULL, *dccm_start = NULL;
@@ -254,9 +269,9 @@ static int aml_download_firmware(struct hci_dev *hdev, const char *fw_name)
 	int ret = 0;
 
 	/* Enable firmware download event */
-	value = AML_EVT_EN;
+	value = tci_data->param_fw_dw_evt_en;
 	ret = aml_send_tci_cmd(hdev, AML_TCI_CMD_WRITE,
-			       AML_OP_EVT_ENABLE,
+			       tci_data->addr_fw_dw_evt,
 			       &value, sizeof(value));
 	if (ret)
 		goto exit;
@@ -319,9 +334,9 @@ static int aml_download_firmware(struct hci_dev *hdev, const char *fw_name)
 	}
 
 	/* Disable firmware download event */
-	value = 0;
+	value = tci_data->param_fw_dw_evt_dis;
 	ret = aml_send_tci_cmd(hdev, AML_TCI_CMD_WRITE,
-			       AML_OP_EVT_ENABLE,
+			       tci_data->addr_fw_dw_evt,
 			       &value, sizeof(value));
 	if (ret)
 		goto exit;
@@ -448,14 +463,18 @@ static int aml_check_bdaddr(struct hci_dev *hdev)
 
 static int aml_config_rf(struct hci_dev *hdev, bool is_coex)
 {
-	u32 value = AML_RF_ANT_DOUBLE;
+	struct hci_uart *hu = hci_get_drvdata(hdev);
+	struct aml_serdev *amldev = serdev_device_get_drvdata(hu->serdev);
+	const struct aml_device_data *data = amldev->aml_dev_data;
+	const struct aml_tci_data *tci_data = data->tci_data;
+	u32 value = tci_data->param_rf_ant_double;
 
 	/* Use a single antenna when co-existing with wifi */
 	if (is_coex)
-		value = AML_RF_ANT_SINGLE;
+		value = tci_data->param_rf_ant_single;
 
 	return aml_send_tci_cmd(hdev, AML_TCI_CMD_WRITE,
-				AML_OP_RF_CFG,
+				tci_data->addr_rf_cfg,
 				&value, sizeof(value));
 }
 
@@ -728,12 +747,31 @@ static void aml_serdev_shutdown(struct serdev_device *serdev)
 	aml_power_off(amldev);
 }
 
+static const struct aml_tci_data tci_data_w155s2 = {
+	.addr_uart_mode      = 0x00A30128,
+	.addr_fw_dw_evt      = 0x00A70014,
+	.addr_rf_cfg         = 0x00F03040,
+	.addr_hw_reset       = 0x00F03058,
+	.addr_iccm_base      = 0x00000000,
+	.addr_dccm_base      = 0x00D00000,
+	.addr_add_base       = 0x00000000,
+
+	.param_uart_clk_src  = 40000000,
+	.param_fw_dw_evt_en  = BIT(24),
+	.param_fw_dw_evt_dis = 0,
+	.param_rf_ant_single = BIT(28),
+	.param_rf_ant_double = BIT(29),
+	.param_hw_reset      = BIT(8) | BIT(9) | BIT(10),
+};
+
 static const struct aml_device_data data_w155s2 = {
 	.iccm_offset = 256 * 1024,
+	.tci_data = &tci_data_w155s2
 };
 
 static const struct aml_device_data data_w265s2 = {
 	.iccm_offset = 384 * 1024,
+	.tci_data = &tci_data_w155s2 /* w265s2 share the same tci data with w155s2 */
 };
 
 static const struct of_device_id aml_bluetooth_of_match[] = {

-- 
2.42.0

