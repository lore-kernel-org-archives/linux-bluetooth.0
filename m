Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390411;
	b=PNhSySVtGkAkvNCkTeQL6Owh6q4kaJHoIgfHzgyuQlLwOUMaT0PpYYnAPutKU0fEcsRP
	 OxLQlnkx1/0oo5g+gByREYXZrqr/8QuTbqUigWe3rp8jk3zpL9F14cLlqqfdsah8zPO5i
	 pjP2Qjwz9VAF/VoNwNrZiNj6mlRH+901t/8iounylAa1xrq87NC7alkyjptp0nOuSEq7s
	 VmDKYpxkjfBvah5eqym2N0WswhRLgBjr3tJ/PDtXoo1UnM6dUQncpi1utfhB7tHfG9Nw0
	 4SYUI7axadn6WLNMfZUmnoD/PT50EcPKdT2Q1MRPPrScCoqst0zqeRJQ2yNPQ0COz3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390411;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=bdFKDfCAzV5WEy3rshZ6ERRHOodEkCmZDYgS/2agxo0=;
	b=0m46RdrEXS/zInf18GRc19N28cZbTo+minCQVXUIKUAb2V8V7xm8mjNUiewCwXe4u0tK
	 267PmUBLYgdDpoq5R02roP3RGkGDIYtjslM2uUXzi/oZIesSGtdy/r8aEY5MZ/Y7lQ0ff
	 On5rIvcXp5rf6tvL997FjyiN1IjDw0Ayc+/gk3C7ciwln9ZveMd8wQTiYTnnQ6qQ77Bx9
	 C9RKMUVB2cud2DOpPPoTQHphAiVQqVCThpGkja4m6Klw6q6cflRFI0DIUYR9GUrwcHCpj
	 z9E1g0etWDdxSFl+ICllkoPDXr99wtyxyHRSluwxRL0j4G0TcMGgc5ZCjNIy2LO4+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=RoSawk5J;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FBC606A31D;
	Wed, 16 Dec 2026 03:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=RoSawk5J
X-UUID: b82d4608f8fd11f1b9cf3d4034dccee2-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=bdFKDfCAzV5WEy3rshZ6ERRHOodEkCmZDYgS/2agxo0=;
	b=RoSawk5JZWnRUmBJkTskI7pUYd0T6mLHBfPvrdiRdKNqwgtvjuW+OR2f8K5fEDklRJHcvJjR39DY/RpvDV288P/DP4MlIWqb1l9f/35FOCe5VisWuA7ew4avO+aBuUX5f9DBosppgXKAvg4lUzlPAJbrGb+r77kNS2AhKVzzd9M=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:78ab920d-b97a-40a1-b213-e0285e8a7319,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:e1e558fa-ed07-4b39-911d-9ff4472fd574,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b82d4608f8fd11f1b9cf3d4034dccee2-20261216
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1257564902; Wed, 16 Dec 2026 11:06:42 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 11:06:41 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 11:06:41 +0800
From: Chris Lu <chris.lu@mediatek.com>
To: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg
	<johan.hedberg@gmail.com>, Luiz Von Dentz <luiz.dentz@gmail.com>
CC: Sean Wang <sean.wang@mediatek.com>, Will Lee <will-cy.Lee@mediatek.com>,
	SS Wu <ss.wu@mediatek.com>, linux-bluetooth
	<linux-bluetooth@vger.kernel.org>, linux-kernel
	<linux-kernel@vger.kernel.org>, linux-mediatek
	<linux-mediatek@lists.infradead.org>, Chris Lu <chris.lu@mediatek.com>
Subject: [PATCH 1/2] Bluetooth: btmtk: Move the UHW register helpers up
Date: Wed, 16 Dec 2026 11:06:37 +0800
Message-ID: <20261216030639.984885-1-chris.lu@mediatek.com>
X-Mailer: git-send-email 2.45.2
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

btmtk_usb_uhw_reg_write() and btmtk_usb_uhw_reg_read() are defined deep
inside the USB-only part of btmtk.c, after the code shared with other
transports. An upcoming change needs to call them from the firmware
download path, which sits earlier in the file.

Move them in front of that code, under the same CONFIG_BT_HCIBTUSB_MTK
condition, instead of adding forward declarations.

No functional change.

Signed-off-by: Chris Lu <chris.lu@mediatek.com>
---
 drivers/bluetooth/btmtk.c | 98 ++++++++++++++++++++-------------------
 1 file changed, 50 insertions(+), 48 deletions(-)

diff --git a/drivers/bluetooth/btmtk.c b/drivers/bluetooth/btmtk.c
index 1869815cc0d9..43e967a37869 100644
--- a/drivers/bluetooth/btmtk.c
+++ b/drivers/bluetooth/btmtk.c
@@ -67,6 +67,56 @@ struct btmtk_section_map {
 	};
 } __packed;
 
+#if IS_ENABLED(CONFIG_BT_HCIBTUSB_MTK)
+static int btmtk_usb_uhw_reg_write(struct hci_dev *hdev, u32 reg, u32 val)
+{
+	struct btmtk_data *data = hci_get_priv(hdev);
+	int pipe, err;
+	void *buf;
+
+	buf = kzalloc(4, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	put_unaligned_le32(val, buf);
+
+	pipe = usb_sndctrlpipe(data->udev, 0);
+	err = usb_control_msg(data->udev, pipe, 0x02,
+			      0x5E,
+			      reg >> 16, reg & 0xffff,
+			      buf, 4, USB_CTRL_SET_TIMEOUT);
+	if (err < 0)
+		bt_dev_err(hdev, "Failed to write uhw reg(%d)", err);
+
+	kfree(buf);
+
+	return err;
+}
+
+static int btmtk_usb_uhw_reg_read(struct hci_dev *hdev, u32 reg, u32 *val)
+{
+	struct btmtk_data *data = hci_get_priv(hdev);
+	u8 buf[sizeof(u32)];
+	int err;
+
+	*val = 0;
+	err = usb_control_msg_recv(data->udev, 0, 0x01,
+				   0xDE,
+				   reg >> 16, reg & 0xffff,
+				   buf, sizeof(buf), USB_CTRL_GET_TIMEOUT,
+				   GFP_KERNEL);
+	if (err) {
+		bt_dev_err(hdev, "Failed to read uhw reg(%d)", err);
+		return err;
+	}
+
+	*val = get_unaligned_le32(buf);
+	bt_dev_dbg(hdev, "reg=%x, value=0x%08x", reg, *val);
+
+	return 0;
+}
+#endif
+
 /* Reject a firmware image whose header, global descriptor or section map
  * array does not fit in the file, and hand back the validated section
  * count, so that the section map walks stay inside the firmware buffer.
@@ -858,54 +908,6 @@ static int btmtk_usb_func_query(struct hci_dev *hdev)
 	return status;
 }
 
-static int btmtk_usb_uhw_reg_write(struct hci_dev *hdev, u32 reg, u32 val)
-{
-	struct btmtk_data *data = hci_get_priv(hdev);
-	int pipe, err;
-	void *buf;
-
-	buf = kzalloc(4, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	put_unaligned_le32(val, buf);
-
-	pipe = usb_sndctrlpipe(data->udev, 0);
-	err = usb_control_msg(data->udev, pipe, 0x02,
-			      0x5E,
-			      reg >> 16, reg & 0xffff,
-			      buf, 4, USB_CTRL_SET_TIMEOUT);
-	if (err < 0)
-		bt_dev_err(hdev, "Failed to write uhw reg(%d)", err);
-
-	kfree(buf);
-
-	return err;
-}
-
-static int btmtk_usb_uhw_reg_read(struct hci_dev *hdev, u32 reg, u32 *val)
-{
-	struct btmtk_data *data = hci_get_priv(hdev);
-	u8 buf[sizeof(u32)];
-	int err;
-
-	*val = 0;
-	err = usb_control_msg_recv(data->udev, 0, 0x01,
-				   0xDE,
-				   reg >> 16, reg & 0xffff,
-				   buf, sizeof(buf), USB_CTRL_GET_TIMEOUT,
-				   GFP_KERNEL);
-	if (err) {
-		bt_dev_err(hdev, "Failed to read uhw reg(%d)", err);
-		return err;
-	}
-
-	*val = get_unaligned_le32(buf);
-	bt_dev_dbg(hdev, "reg=%x, value=0x%08x", reg, *val);
-
-	return 0;
-}
-
 static int btmtk_usb_reg_read(struct hci_dev *hdev, u32 reg, u32 *val)
 {
 	struct btmtk_data *data = hci_get_priv(hdev);
-- 
2.45.2

