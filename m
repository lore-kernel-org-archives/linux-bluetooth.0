Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809647;
	b=3OOgcVdCjk8+QHxeg/49pDT84wma/qQyvhMzpRDXrpzqDw6IkkUeRI5/ll7Y0y464kFp
	 eAIa518w/wUOzXNx+1JpNEQVyhMxNB6tX5ZrPrruCc9XMVD3Fpi6vbAEYRVWZ9BvIqCiu
	 wCyAe71bV8ZYPNONCDSrLd79Fx3x5ZHiBfMLgQX83vPDPE7VEs2aMKcoYV33F2OIj68LX
	 FI+TQC30y/ZBW935Rt/JhsferWYmFIYArIiF+78ruG5MUJAPG/bDhqt2XTLjbFWp7xIXS
	 0VLFReLkq1P6aV0RnRxNsBr9Y2v5b+MZLyJh4ueYdCqq3GGMA6K7XuGavwxEOogcSRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809647;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=ZMxyXjqJ63OE+zuDAmhTg3Xn91bhGtUscU0dCCslvgI=;
	b=YwSfW+cW6mdviUSaww+sRzMYLXtIZygrm77XITAxHZuIg6lMXmB6WtiWlTdlQxO2g7H8
	 O4zjwbUYNyKI/tSZMymQPZzgnov/501S+f68U1JBD39Jp6U+7877JOuAHlVB12hEJQbN8
	 btZ4/dSKr8fNdUYrueEC5P6TWB1g3v/gbxZ8ohmwBuvEYDhdeLcp8MiKiAo9Cp+6i00Si
	 EI1r5a3i0B9t4vCUTyPd38hOrRLllFwoEFNLCiTfhTL1TV4sRiekB/UVRoINC/5+U+U3D
	 CLECqdJQpLzoUBWtlu8C+Ay3HavCjtq4Ey5sY/NlYD/kxc2lzkNBxeUqvzaprEV3G0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=CFxyHrQy;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460B6606A32F;
	Wed,  9 Dec 2026 09:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=CFxyHrQy
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B99lGluD2659960, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796809636; bh=ZMxyXjqJ63OE+zuDAmhTg3Xn91bhGtUscU0dCCslvgI=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=CFxyHrQy3jvtviRhOoyeCJdlIaUaEPoQlwO+2lhIk7N6ggoQfZVoOkNJWspe+ZnaC
	 3upCq4n5ZEyyRQC5g9YWj5ypL5yd07GNczO4tXW4wcD75mmxJNFJfG9oOZl8z+HA2Z
	 u5ohoqj3YGVltNBqCr/F/adS1J/b3zoLR0kMbZhhDv6hAuSOlvXQY389vCiCJHtnSr
	 MLLIRN3GPehpseM2+u9+DOF5k71IT9K6udgIyh6CKrh2wWjf2dICn4LFVaBeGvavgG
	 HFsF0CI0eRA3rbE4ydEkG+EdFt2g04/nGQZA0yiXyQ5905Ov8+6CAt7tOAZxyFN4HE
	 9CZAneTpkPt+A==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B99lGluD2659960
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 17:47:16 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 17:47:17 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 17:47:16 +0800
Received: from localhost.localhost (172.24.54.48) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 17:47:15 +0800
From: Hilda Wu <hildawu@realtek.com>
To: <marcel@holtmann.org>
CC: <luiz.dentz@gmail.com>, <linux-bluetooth@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <alex_lu@realsil.com.cn>,
	<jason_mao@realsil.com.cn>, <zoey_zhou@realsil.com.cn>,
	<max.chou@realtek.com>, <kidman@realtek.com>
Subject: [PATCH v13 2/2] Bluetooth: btrtl: Add the support for RTL8922D
Date: Wed, 9 Dec 2026 17:47:15 +0800
Message-ID: <20261209094715.3018258-3-hildawu@realtek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209094715.3018258-1-hildawu@realtek.com>
References: <20261209094715.3018258-1-hildawu@realtek.com>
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
Content-Type: text/plain

Add the support for RTL8922D BT controller on USB interface.
The necessary firmware will be submitted to linux-firmware project.

RTL8922D reports the same lmp subversion (0x8922) as RTL8922A, but
always supports 0xfc6f. If the chip id read fails on RTL8922D (hci_rev
0x000d), the key id and the v3 images cannot be selected, so setup fails
with -EIO instead of loading the wrong images.

RTL8922D uses V3_2 firmware, which takes a config per image
(rtl8922du_config_f000/f001/f002.bin) instead of the chip config, so
btrtl_initialize() no longer loads <cfg_name>.bin for V3_2 chips and the
per-image files are declared with MODULE_FIRMWARE.

The device info from /sys/kernel/debug/usb/devices as below.

T:  Bus=01 Lev=01 Prnt=01 Port=03 Cnt=01 Dev#=  2 Spd=480  MxCh= 0
D:  Ver= 2.00 Cls=ef(misc ) Sub=02 Prot=01 MxPS=64 #Cfgs=  1
P:  Vendor=0bda ProdID=a82d Rev= 0.00
S:  Manufacturer=Realtek
S:  Product=802.11be WLAN NIC
S:  SerialNumber=00e04c000001
C:* #Ifs= 4 Cfg#= 1 Atr=e0 MxPwr=500mA
A:  FirstIf#= 0 IfCount= 2 Cls=e0(wlcon) Sub=01 Prot=01
I:* If#= 0 Alt= 0 #EPs= 3 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=81(I) Atr=03(Int.) MxPS=  64 Ivl=125us
E:  Ad=02(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=82(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
I:* If#= 1 Alt= 0 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=03(O) Atr=01(Isoc) MxPS=   0 Ivl=1ms
E:  Ad=83(I) Atr=01(Isoc) MxPS=   0 Ivl=1ms
I:  If#= 1 Alt= 1 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=03(O) Atr=01(Isoc) MxPS=   9 Ivl=1ms
E:  Ad=83(I) Atr=01(Isoc) MxPS=   9 Ivl=1ms
I:  If#= 1 Alt= 2 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=03(O) Atr=01(Isoc) MxPS=  17 Ivl=1ms
E:  Ad=83(I) Atr=01(Isoc) MxPS=  17 Ivl=1ms
I:  If#= 1 Alt= 3 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=03(O) Atr=01(Isoc) MxPS=  25 Ivl=1ms
E:  Ad=83(I) Atr=01(Isoc) MxPS=  25 Ivl=1ms
I:  If#= 1 Alt= 4 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=03(O) Atr=01(Isoc) MxPS=  33 Ivl=1ms
E:  Ad=83(I) Atr=01(Isoc) MxPS=  33 Ivl=1ms
I:  If#= 1 Alt= 5 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=03(O) Atr=01(Isoc) MxPS=  49 Ivl=1ms
E:  Ad=83(I) Atr=01(Isoc) MxPS=  49 Ivl=1ms
I:  If#= 1 Alt= 6 #EPs= 2 Cls=e0(wlcon) Sub=01 Prot=01 Driver=btusb
E:  Ad=03(O) Atr=01(Isoc) MxPS=  63 Ivl=1ms
E:  Ad=83(I) Atr=01(Isoc) MxPS=  63 Ivl=1ms
I:* If#= 2 Alt= 0 #EPs= 9 Cls=ff(vend.) Sub=ff Prot=ff Driver=(none)
E:  Ad=84(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=05(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=06(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=07(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=88(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=09(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=0a(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=0b(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=0c(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
I:* If#= 3 Alt= 0 #EPs= 3 Cls=ff(vend.) Sub=ff Prot=ff Driver=(none)
E:  Ad=8d(I) Atr=03(Int.) MxPS=  16 Ivl=125us
E:  Ad=0e(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=8e(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms

Signed-off-by: Zoey Zhou <zoey_zhou@realsil.com.cn>
Signed-off-by: Hilda Wu <hildawu@realtek.com>
---
V12 -> V13:
- Move the explanation of the chip id check and the V3_2 config
  loading from below the "---" line into the commit message (Sashiko)
- No code change; the V3 length checks and the shift fix are in patch 1

V11 -> V12:
- Do not load <cfg_name>.bin for V3_2 chips; RTL8922D only uses the
  per-image configs, so declare rtl8922du_config_f000/f001/f002.bin
  with MODULE_FIRMWARE() instead of rtl8922du_config.bin (Sashiko)
- Move the RTL8922A hci_rev check of the key id read to patch 1
  (Sashiko)
- Describe the chip id and config changes in the commit message
  (Sashiko)

V10 -> V11:
- Read the 8922A key id register only on hci_rev 0xa, and fail setup
  when the chip id cannot be read on 8922D (Sashiko)
---
 drivers/bluetooth/btrtl_main.c | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btrtl_main.c b/drivers/bluetooth/btrtl_main.c
index 929c8d212513..60beb1daf213 100644
--- a/drivers/bluetooth/btrtl_main.c
+++ b/drivers/bluetooth/btrtl_main.c
@@ -73,6 +73,7 @@ enum btrtl_chip_id {
 	CHIP_ID_8922A = 44,
 	CHIP_ID_8852BT = 47,
 	CHIP_ID_8761C = 51,
+	CHIP_ID_8922D = 55,
 };
 
 static const struct id_table ic_id_table[] = {
@@ -310,6 +311,15 @@ static const struct id_table ic_id_table[] = {
 	  .cfg_name = "rtl_bt/rtl8852btu_config",
 	  .hw_info  = "rtl8852btu" },
 
+	/* 8922DU */
+	{ IC_INFO(RTL_ROM_LMP_8922A, 0xd, 0xe, HCI_USB),
+	  .config_needed = false,
+	  .has_rom_version = true,
+	  .has_msft_ext = true,
+	  .fw_name  = "rtl_bt/rtl8922du_fw",
+	  .cfg_name = "rtl_bt/rtl8922du_config",
+	  .hw_info  = "rtl8922du" },
+
 	};
 
 static const struct id_table *btrtl_match_ic(u16 lmp_subver, u16 hci_rev,
@@ -1211,6 +1221,16 @@ struct btrtl_device_info *btrtl_initialize(struct hci_dev *hdev,
 		return btrtl_dev;
 	}
 
+	/* 8922D always reports its chip id; without it the key id and the
+	 * v3 images cannot be selected.
+	 */
+	if (lmp_subver == RTL_ROM_LMP_8922A && hci_rev == 0x000d &&
+	    !btrtl_dev->project_id) {
+		rtl_dev_err(hdev, "failed to read chip id");
+		ret = -EIO;
+		goto err_free;
+	}
+
 	if (btrtl_dev->ic_info->has_rom_version) {
 		ret = rtl_read_rom_version(hdev, &btrtl_dev->rom_version);
 		if (ret)
@@ -1266,7 +1286,11 @@ struct btrtl_device_info *btrtl_initialize(struct hci_dev *hdev,
 		goto err_free;
 	}
 
-	if (btrtl_dev->ic_info->cfg_name && !btrtl_dev->key_id) {
+	/* V3_2 chips load a config per image in rtlbt_parse_config() and
+	 * do not use the chip config, so do not load it for them.
+	 */
+	if (btrtl_dev->ic_info->cfg_name && !btrtl_dev->key_id &&
+	    btrtl_dev->project_id < CHIP_ID_V3_BASE) {
 		if (postfix) {
 			snprintf(cfg_name, sizeof(cfg_name), "%s-%s.bin",
 				 btrtl_dev->ic_info->cfg_name, postfix);
@@ -1370,6 +1394,7 @@ void btrtl_set_quirks(struct hci_dev *hdev, struct btrtl_device_info *btrtl_dev)
 	case CHIP_ID_8922A:
 	case CHIP_ID_8852BT:
 	case CHIP_ID_8761C:
+	case CHIP_ID_8922D:
 		hci_set_quirk(hdev, HCI_QUIRK_WIDEBAND_SPEECH_SUPPORTED);
 
 		/* RTL8852C needs to transmit mSBC data continuously without
@@ -1630,3 +1655,7 @@ MODULE_FIRMWARE("rtl_bt/rtl8852cu_fw_v2.bin");
 MODULE_FIRMWARE("rtl_bt/rtl8852cu_config.bin");
 MODULE_FIRMWARE("rtl_bt/rtl8922au_fw.bin");
 MODULE_FIRMWARE("rtl_bt/rtl8922au_config.bin");
+MODULE_FIRMWARE("rtl_bt/rtl8922du_fw.bin");
+MODULE_FIRMWARE("rtl_bt/rtl8922du_config_f000.bin");
+MODULE_FIRMWARE("rtl_bt/rtl8922du_config_f001.bin");
+MODULE_FIRMWARE("rtl_bt/rtl8922du_config_f002.bin");
-- 
2.34.1

