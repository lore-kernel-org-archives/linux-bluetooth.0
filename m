Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572736;
	b=e+tX+uUWQeyEBWDY2qQskgec3G5v8BsNmbRorBu2O/55x3dKW7kAco3I1HTIp2Ui2AWU
	 EQGuxjYK3n+LwI9iC0OPE1WAoxk3qcrC4wIn8bn7OSKghYAWFGxAbc9mccwUbnE8Syz9x
	 qrtr2QCuku8cvYMeTdkv3K51EF2aaDOOrHwi+3VLQkfO08LRsL2G3TuM833UBhfzgaJYP
	 w5penAC927EtjVpo3GZAt7BUADDFU93qt79QyvX+hLjCPM2z8MwakfMCaE7bD0FRT3/Hy
	 a1PwTYM5TX6aLIyZoMCj6QPMERqdSigab9z5ABSsF+fcFIS19v6GislY4HfzGh5nXFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572736;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=bdFKDfCAzV5WEy3rshZ6ERRHOodEkCmZDYgS/2agxo0=;
	b=jdHzjhJ5yn7356IeFZVPgRIQpW15s+nq3khJblSr43hYkP/cqw2K9QA8cqtVbXSZAPVh
	 rA7u6YuQCB5gG8WR5it/Oydr0xxnOoNiW/Sq46fbG+1QnNtXLNqoxkFto9H5pVj/4glNv
	 uWFQ9wI7IV9ootw5LexSBrxKhPfKJeKg1OcH4fDe+/su7dEw3cgFWiYQ3X07PKpO5tYc/
	 DL5zd/vzFN4v1lIEhpP05wMf4C8z35TvWKbkPYw8FWzIOcWXg0wggnmZUtb+Fzu64wKLe
	 W7i+Pb46j5H4DgZW7m5Skov6/l2Ycvz8JGBYFmd9fQv/ehuVIlVAFhvUlRcWIpvdMRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=eFgxMw4O;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED247606A339;
	Fri, 18 Dec 2026 05:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED247606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=eFgxMw4O
X-UUID: 3b7b8674faa611f1b9cf3d4034dccee2-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=bdFKDfCAzV5WEy3rshZ6ERRHOodEkCmZDYgS/2agxo0=;
	b=eFgxMw4OEDi33V44kCt9nh8/hwNLf8myJOpjw9sTMztdSWkKZLttG1X586hwnP/FXzamd0hmzZnxj76KTh+qudrbcazjJkz7xZxak3yZpwJaF6ZMniihCxrvzpcfZw42Gq2fVBGhxghv+xK7B12EItMipvFPoTBajwrK5f8tWk4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:98d74f5b-4628-4465-80a1-a6b4acd22381,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:cd7bb74a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b7b8674faa611f1b9cf3d4034dccee2-20261218
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1725060857; Fri, 18 Dec 2026 13:45:29 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 13:45:28 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 13:45:28 +0800
From: Chris Lu <chris.lu@mediatek.com>
To: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg
	<johan.hedberg@gmail.com>, Luiz Von Dentz <luiz.dentz@gmail.com>
CC: Sean Wang <sean.wang@mediatek.com>, Will Lee <will-cy.Lee@mediatek.com>,
	SS Wu <ss.wu@mediatek.com>, linux-bluetooth
	<linux-bluetooth@vger.kernel.org>, linux-kernel
	<linux-kernel@vger.kernel.org>, linux-mediatek
	<linux-mediatek@lists.infradead.org>, Chris Lu <chris.lu@mediatek.com>
Subject: [PATCH v3 1/3] Bluetooth: btmtk: Move the UHW register helpers up
Date: Fri, 18 Dec 2026 13:45:24 +0800
Message-ID: <20261218054527.3459451-2-chris.lu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261218054527.3459451-1-chris.lu@mediatek.com>
References: <20261218054527.3459451-1-chris.lu@mediatek.com>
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

