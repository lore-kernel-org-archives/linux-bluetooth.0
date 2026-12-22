Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797931790;
	b=rr2cfmnl7Xoo2iXf9kBmvSGstP4K1QqcE5M9u4nDUx0fZTEGdsGcyoxbKyaSATQVQyiS
	 z5PoEdvj40ef3Qz1lmiVNYybXp6U5B0NV+o2ai49Rs0jeAV/EkDFaDmhDI4yNkkeSkLhe
	 NsE0hExnZUvSjN8LsQSfyORn1XSDTheXPLQIHsjvpYCAepITj9PuGS89jXyp1wPkSAeRB
	 cOY8wEuEjEdm7rVQ9tcreT0zEULL/Ty0EBUN/ZIGQZnwJNDXvCZCzqyIV65elkMXsq2+0
	 eSD6FPHyzBPOe5YfBvmZZ9F5FV6xZc8xxs3rzy/gFe8nq+l5AQsGCUJD5J5H6cEcKOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931790;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wR73ciE/VRr9U7Z5BLNdg5nLgnBOsSNgYL2P5y5mNrI=;
	b=Z2aaw3oqRt/StTjAcYPiQvDKh5eB3HCkqejd4LILe5Yr3FOAd41T7WZsv+Nsg5kD7EOf
	 b3O10igoD+2uujDYi29ePyHP7oeLYa24K/WqJwchIg2J6CDBXMhxs0M/T/SDv7tIjShcL
	 qWQ6sXtzmTsTbZq4khkV2acHfge68BO4ejs1fGbqZUYnsObAk+3nicj9pFUUyGWXdlpxw
	 t1tWDhho6TNvwA0w0T/H6SicYRCnJWA7OvV1cgS7dZM7miAa1gstHxZDi1N/p3bFwP696
	 fwZMRZOmvcqrkBOext2BG1nw3ulIJiQ4HSfCHNj6ennpoTdJYYqSlVgpbwHn6LaQRhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuSn24E2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C103606A334;
	Tue, 22 Dec 2026 09:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuSn24E2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797931790;
	b=t+T/w0epYYzBWRhM1WxrscatEAh+7bihfo/5cDM1Lnp17I///gKtMygmhKfb3IwMLnBT
	 ApykyfE9ICwdRTdmXAjWNxii1NhSC8lqAMwapn0n6F1xF+EUmmY88sQPG/HpmFrLsFB9d
	 s7NKHyLaAKRk/8I80ca7WZQ8CwHJgiGZfvqxcZQnMsE4q8/9JqVS349iD7UZipag1yFnF
	 ozkK6cRGQstlKixm64xfri4IYCKlPRxPB7H5zFSJHmbz6L1/f0AAkmPafE43fWbCa5j++
	 Syhr2qDZAKDxBMAKJpviAw6rzYIz/h61H55yn5RNqgO/ZwaSdw05XFcOxhnWs91mX9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797931790;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wR73ciE/VRr9U7Z5BLNdg5nLgnBOsSNgYL2P5y5mNrI=;
	b=q1V5Qg1HaDxZqrQhx8Pg60CaSR0cF88xoCaKR88YYKeyEU47CCcm3bzp3v7n35srSxtv
	 JYyRcgEUv3e6uxoFAgfvaED1fVIXnvVXW01PGi0GfqfQ5xjQzNezA2PAg1t9fnBgMyEzu
	 4VouxP+VjtNz73BBZOxKv1nAya5BQwStTjanh76dCvY0yLvVGyxwp5gEIjzJxp5xly9hy
	 AUjwfli25hlsQDjcpNvu1gYmANrf0fE3SKLozF/9Iid+KSIO8ZsQ6ZEm/neTVzBjL4eck
	 7bYClQC4EanEKZwtEIOd63qp+l28I0ckQ/OuYBynFuaI3bRbOUDA8Gsnc5lmu9Ja5yQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A1BCE1F000DB;
	Tue, 22 Dec 2026 09:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931790;
	bh=wR73ciE/VRr9U7Z5BLNdg5nLgnBOsSNgYL2P5y5mNrI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AuSn24E24jTrfNH847k4q2vApDjMPHTVDz19LdFEKUaFgXY3ntVRG6H3bnPfjr37e
	 do7j3x3irofB7c0ZklYAZapeW4FENcSEyfmEyRy8N6KTyINU4jiibZ8CMSUoCaowH0
	 hL24HVP8MZUcOc8LIqBMLCLxn3jvmVJCJrrZmepHkBJ0x01xaFIWhttEdDSzxwdR18
	 QWVFz+OJdlIvFGwKjLvpaR98V6+fhH1SDL8aZ2DR+zuEZYgH3BiJh0429byJ6EDZbU
	 wjmG5fLLA8yRdJN/Ub8uXYTIJiNs46LdrzIEfJMoF4Ckb2O6UgSklF3dyKj1Cvge1f
	 e41/fCscprj7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D87C56710;
	Tue, 22 Dec 2026 09:29:49 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:29:44 +0000
Subject: [PATCH 2/2] Bluetooth: btrtl: Add support for RTL8822E with UART
 interface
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
Message-Id: <20261222-rtl8822es-bt-v1-2-106cae069e73@gmail.com>
References: <20261222-rtl8822es-bt-v1-0-106cae069e73@gmail.com>
In-Reply-To: <20261222-rtl8822es-bt-v1-0-106cae069e73@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Vasily Khoruzhick <anarsoul@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Max Chou <max.chou@realtek.com>, 
 Hilda Wu <hildawu@realtek.com>, linux-bluetooth@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797931788; l=2855;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=sKpYg639IrcPVfFudIu/WDU10g6B725lUKnas7XmdLs=;
 b=XQ9ivqRmQ+5hO/rGMLD4iICepD0NnYr3yNDFpJuezPdSrz0F32kZ0s+CnrdmibZOGkDxWbgqD
 9mNq7c+P1sjCJPByBdUollxNdZWHQoXFWUsQfBstJs8d2oGd0hky1Ba
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The Bluetooth function of the RTL8822ES (SDIO Wi-Fi with UART
Bluetooth) reports lmp_subver 0x8822 and hci_rev 0x000e. Its firmware
patch has project ID 33.

btrtl already detects the 8822E through the vendor register read, but
the IC table has no UART entry for it. It then sends the drop firmware
command (0xfc66), which resets the controller and the H5 link. The
next register read times out and setup starts over, in a loop.

Add a UART 8822E entry with ROM version, configuration file and the
MSFT extension, as for the 8822C, recognise project ID 33 in the
firmware, and enable wideband speech for it.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/bluetooth/btrtl.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/bluetooth/btrtl.c b/drivers/bluetooth/btrtl.c
index 35a2c9d3380c..c3f1e8b1fc78 100644
--- a/drivers/bluetooth/btrtl.c
+++ b/drivers/bluetooth/btrtl.c
@@ -69,6 +69,7 @@ enum btrtl_chip_id {
 	CHIP_ID_8852A = 18,
 	CHIP_ID_8852B = 20,
 	CHIP_ID_8852C = 25,
+	CHIP_ID_8822E = 33,
 	CHIP_ID_8851B = 36,
 	CHIP_ID_8922A = 44,
 	CHIP_ID_8852BT = 47,
@@ -257,6 +258,15 @@ static const struct id_table ic_id_table[] = {
 	  .cfg_name = "rtl_bt/rtl8822cs_config",
 	  .hw_info  = "rtl8822cs" },
 
+	/* 8822E with UART interface */
+	{ IC_INFO(RTL_ROM_LMP_8822B, 0xe, 0xc, HCI_UART),
+	  .config_needed = true,
+	  .has_rom_version = true,
+	  .has_msft_ext = true,
+	  .fw_name  = "rtl_bt/rtl8822es_fw",
+	  .cfg_name = "rtl_bt/rtl8822es_config",
+	  .hw_info  = "rtl8822es" },
+
 	/* 8822C with USB interface */
 	{ IC_INFO(RTL_ROM_LMP_8822B, 0xc, 0xa, HCI_USB),
 	  .config_needed = false,
@@ -668,6 +678,7 @@ static int rtlbt_parse_firmware(struct hci_dev *hdev,
 		{ RTL_ROM_LMP_8852A, 18 },	/* 8852A */
 		{ RTL_ROM_LMP_8852A, 20 },	/* 8852B */
 		{ RTL_ROM_LMP_8852A, 25 },	/* 8852C */
+		{ RTL_ROM_LMP_8822B, 33 },	/* 8822E */
 		{ RTL_ROM_LMP_8851B, 36 },	/* 8851B */
 		{ RTL_ROM_LMP_8922A, 44 },	/* 8922A */
 		{ RTL_ROM_LMP_8852A, 47 },	/* 8852BT */
@@ -1311,6 +1322,7 @@ void btrtl_set_quirks(struct hci_dev *hdev, struct btrtl_device_info *btrtl_dev)
 	/* Enable WBS supported for the specific Realtek devices. */
 	switch (btrtl_dev->project_id) {
 	case CHIP_ID_8822C:
+	case CHIP_ID_8822E:
 	case CHIP_ID_8852A:
 	case CHIP_ID_8852B:
 	case CHIP_ID_8852C:
@@ -1549,6 +1561,8 @@ MODULE_FIRMWARE("rtl_bt/rtl8822b_fw.bin");
 MODULE_FIRMWARE("rtl_bt/rtl8822b_config.bin");
 MODULE_FIRMWARE("rtl_bt/rtl8822cs_fw.bin");
 MODULE_FIRMWARE("rtl_bt/rtl8822cs_config.bin");
+MODULE_FIRMWARE("rtl_bt/rtl8822es_fw.bin");
+MODULE_FIRMWARE("rtl_bt/rtl8822es_config.bin");
 MODULE_FIRMWARE("rtl_bt/rtl8822cu_fw.bin");
 MODULE_FIRMWARE("rtl_bt/rtl8822cu_config.bin");
 MODULE_FIRMWARE("rtl_bt/rtl8851bu_fw.bin");

-- 
2.43.0


