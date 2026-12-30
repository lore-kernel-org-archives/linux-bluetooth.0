Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623851;
	b=aSM22cBCFf/8UUROy5PW4Nd359A2DOJehwLjz15weSgPDXf1PFCilp36f9emdyMT08jz
	 c/PeaBBZG3S6Ccy4xMHNPPtVT23a5elFoLxsyBuqUmRu9Ntb/+++YCnh3poBmtIu3iz7C
	 U+nJEW7vhnXo09CZwpV1rvUnP0kw8b/N6dZ7XDS/fUvXuC4JDctFK6YMAkBwIV1wJcans
	 8xJLMUfvIr443FBvPkwr5EAp61P2dY0viLZsxEh6CnqQCXWSqLiKbrNOtqKZ3VogM9fjo
	 XR/s71VaaJPbUVYUGlO/qj5T9L7oFjtMTZtPZnxSWM0JQmvgY9NM1Y9XkYDyba3KW6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623851;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=C3x2Yyv67kFqBWVyQPlBEK+iLUMbjj9dJMaRKscTFoM=;
	b=wMS7tMTvbICZNMUtl+K0EU2rS3ZjaQGxwqMtN7wqgLEBLhcE4KtL/1udOQaz6He+Zj1v
	 bhyTFNMGIVeosN80vy+WHzvScf/jX/3Yw45yvcCL/oYkRAAfZNU1VvqcaKihCMb7hANBJ
	 Fa7iQgPpNStatC2cl85pawL7phqbj2gSxDsuLq8buyaPdL62RkBEMgS1i82KhJ8w3s6LA
	 azGeo7NkOMRHfrP5ZmO6b3r7AwQF0WjSdWk7zXdedHhYzM6NTU4XUz2TZbTCtM4FoYutu
	 yY9J+TYA0eavPpLQE/KAuzIOEi01jKOFGdlq4ciimvLRTjdSZsHDu+E0fQC7xCLK59A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D556606A685;
	Wed, 30 Dec 2026 09:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D556606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.98.11.201) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 01:44:08 -0800
From: Ye He <ye.he@amlogic.com>
Date: Wed, 30 Dec 2026 17:43:57 +0800
Subject: [PATCH 5/5] Bluetooth: hci_aml: add support for Amlogic W165S1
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
Message-ID: <20261230-bt-aml-w165s1-full-v1-5-1d9da20034c4@amlogic.com>
References: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
In-Reply-To: <20261230-bt-aml-w165s1-full-v1-0-1d9da20034c4@amlogic.com>
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, Ye He <ye.he@amlogic.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798623836; l=2159;
 i=ye.he@amlogic.com; s=20250225; h=from:subject:message-id;
 bh=Aj0smq9+VSxnk/7hLpSlkReQ+Umbu0KkRz+/Z+FIQrs=;
 b=AajhzbxX4h/8Nmzua9zqmgT72XR++59pxOL8ZeD+4ZbmzloR6Z5H5f242wfLwOltm744uDDbb
 4b+iday/4VuAUwXNTFtIhfXxqOM38rOmo/1ztRAQs+419sndu73cuFC
X-Developer-Key: i=ye.he@amlogic.com; a=ed25519;
 pk=hiK/p0mkXYSkX8Ooa496DfgjnbtdcyXSPFwK2LN49CE=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Add support for the Amlogic W165S1 Bluetooth controller. The chip uses
a different set of TCI register addresses and operation parameters, and
loads its firmware in the extended image format (16-byte header with
rom/iccm/dccm/additional segments).

Signed-off-by: Ye He <ye.he@amlogic.com>
---
 drivers/bluetooth/hci_aml.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/bluetooth/hci_aml.c b/drivers/bluetooth/hci_aml.c
index 81c07bae2c122cf3a53315022237413f0169325a..9707d25c98edc1c5108c334f4d82c20b68e46180 100644
--- a/drivers/bluetooth/hci_aml.c
+++ b/drivers/bluetooth/hci_aml.c
@@ -909,6 +909,23 @@ static const struct aml_tci_data tci_data_w155s2 = {
 	.param_hw_reset      = BIT(8) | BIT(9) | BIT(10),
 };
 
+static const struct aml_tci_data tci_data_w165s1 = {
+	.addr_uart_mode      = 0xF7782128,
+	.addr_fw_dw_evt      = 0xF7783200,
+	.addr_rf_cfg         = 0xf6f800f4,
+	.addr_hw_reset       = 0xF6F83030,
+	.addr_iccm_base      = 0xF7080000,
+	.addr_dccm_base      = 0xF7200000,
+	.addr_add_base       = 0xF7510000,
+
+	.param_uart_clk_src  = 20000000,
+	.param_fw_dw_evt_en  = 0x03,
+	.param_fw_dw_evt_dis = 0x22222222,
+	.param_rf_ant_single = BIT(2),
+	.param_rf_ant_double = BIT(3),
+	.param_hw_reset      = 0x302C,
+};
+
 static const struct aml_device_data data_w155s2 = {
 	.is_coex = 0,
 	.fw_format = FW_FORMAT_LEGACY,
@@ -916,6 +933,12 @@ static const struct aml_device_data data_w155s2 = {
 	.tci_data = &tci_data_w155s2
 };
 
+static const struct aml_device_data data_w165s1 = {
+	.is_coex = 0,
+	.fw_format = FW_FORMAT_EXTENDED,
+	.tci_data = &tci_data_w165s1
+};
+
 static const struct aml_device_data data_w265s2 = {
 	.is_coex = 0,
 	.fw_format = FW_FORMAT_LEGACY,
@@ -925,6 +948,7 @@ static const struct aml_device_data data_w265s2 = {
 
 static const struct of_device_id aml_bluetooth_of_match[] = {
 	{ .compatible = "amlogic,w155s2-bt", .data = &data_w155s2 },
+	{ .compatible = "amlogic,w165s1-bt", .data = &data_w165s1 },
 	{ .compatible = "amlogic,w265s2-bt", .data = &data_w265s2 },
 	{ /* sentinel */ },
 };

-- 
2.42.0

