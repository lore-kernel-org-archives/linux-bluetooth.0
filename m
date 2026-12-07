Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609041;
	b=0z1Ozd0/iNFP9g0mlhCPAJKJMXBoKy/p6BBbW4G29a2MMgJueM8yvcajxhY+1zLmGkjc
	 1d7vLgUQDF6mo1CZm5JIJS1OMQ0AQ7wUEsk3bLG1avYpKSsF7m0S4bsk91PRKDKqEa48Q
	 69+R3d7ch5O+2xCoLAgSMsemJc4DJcOxVLtMwHgxsx1Oc5nsnwVaEx+eY+tSUqxpvsWRa
	 FFDqLeTjMnawV3kJrP/Br62EUXwndiGu7iIX9PRUe++uTOba/WnBnaupz8hniiTwZcU6n
	 YgGWI6GBWRr4XqrSoNyrG42C5xMbdoXryrgzfFWl8lwFEoXm3ruAZXlxcTrBUq5jBzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609041;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=txAiPD62OEQRVB4eQMoswuTbAySf6JBtvViLVpiJ7II=;
	b=V/57TrqkKP+R3S53/DmEixexRk58TvYkNjmF4cICCfH9tZ3OtZNXpwcZgNynEuaJeqxN
	 tUNjY2A8UXSHtdJzHyW/xNXCr1mpCkaDlF3B0QP6sZc6XSOW2jZUEr+HJluBSuQhA/HKl
	 rrazFqo4HfTvV5v+MQixbG0GPeTg+9uMM90yd0Uw1gUD9Ux9+g130vDDogfRQDmTTAdTI
	 uDGlhiAdn+0Y7NDkpt9aqNz7+Equ1MUPODwDAcvGn0cclXZMD+x6C4/kD54dXcWoNhxI+
	 SzfQHM07d5bQy4hcHmwWMpnR4/J40hq5CIQEK2nanEpURsc/CxOrhuciU4KsWfgRmyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=NgiJ4iAb;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C20606A330;
	Mon,  7 Dec 2026 02:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C20606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=NgiJ4iAb
X-UUID: 714fc688f1e211f1a7aecdb2598be72c-20261207
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=txAiPD62OEQRVB4eQMoswuTbAySf6JBtvViLVpiJ7II=;
	b=NgiJ4iAbqEFkjMdbNNgSm7srCDZB2AelQEvNpMInAq4LriucvTCFv4qySWxE4l/kaTff6dhCt9+G8wLQ8s3Kq/Gl/ELmM+yGj91WC5MZ4kgrVmKg5KJxPI946FknSLFVWGkvRyYDmOgqVL+U7q279uXoMM62JGoy3pevX0039Zk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:999eea8d-5eef-4556-9b57-ef7dc24dc424,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:41513cd8-37a8-4f64-b7e9-1fab23324f03,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 714fc688f1e211f1a7aecdb2598be72c-20261207
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1044337742; Mon, 07 Dec 2026 10:03:49 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 10:03:48 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 7 Dec 2026 10:03:48 +0800
From: Chris Lu <chris.lu@mediatek.com>
To: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg
	<johan.hedberg@gmail.com>, Luiz Von Dentz <luiz.dentz@gmail.com>
CC: Hao Qin <hao.qin@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, Will
 Lee <will-cy.Lee@mediatek.com>, SS Wu <ss.wu@mediatek.com>, linux-bluetooth
	<linux-bluetooth@vger.kernel.org>, linux-kernel
	<linux-kernel@vger.kernel.org>, linux-mediatek
	<linux-mediatek@lists.infradead.org>, Chris Lu <chris.lu@mediatek.com>
Subject: [PATCH RESEND] Bluetooth: btusb: Add USB ID 0e8d:e028 for MediaTek MT7928
Date: Mon, 7 Dec 2026 10:03:43 +0800
Message-ID: <20261207020345.22917-1-chris.lu@mediatek.com>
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

Add the USB device ID of the MediaTek MT7928 Bluetooth controller.
MT7928 is the marketing name of the chip, which identifies itself as
MT7935 (chip ID 0x7935) in hardware.

The hardware ID of the Bluetooth interface is:

USB\VID_0E8D&PID_E028&MI_00

Signed-off-by: Chris Lu <chris.lu@mediatek.com>
---
 drivers/bluetooth/btusb_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 7d510c399ec3..349a41b8a48f 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -850,6 +850,10 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x2c7c, 0x7009), .driver_info = BTUSB_MEDIATEK |
 						     BTUSB_WIDEBAND_SPEECH },
 
+	/* MediaTek MT7928 (MT7935) Bluetooth devices */
+	{ USB_DEVICE(0x0e8d, 0xe028), .driver_info = BTUSB_MEDIATEK |
+						     BTUSB_WIDEBAND_SPEECH },
+
 	/* Additional Realtek 8723AE Bluetooth devices */
 	{ USB_DEVICE(0x0930, 0x021d), .driver_info = BTUSB_REALTEK },
 	{ USB_DEVICE(0x13d3, 0x3394), .driver_info = BTUSB_REALTEK },
-- 
2.45.2

