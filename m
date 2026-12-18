Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572736;
	b=fS44DDwPKKZ7jWgk4ORiRBU5fC3REYz+2Un1htw4g0SbxYlaeQKDdNIw55QLrgSgGT5J
	 2mCeyZ1uVKY43usOM0ZTe/44n4gzEClk0gFXDaL+WV3FLrS7lY6h05Fwi3OGn61J+FkOh
	 vKuAskADbE/oASOFXUAIid79vTM+XflUierE9GWjcBBwcOmh4pEBz8ejguySqWhoDocVn
	 j3yMhB9pZYwESZ7iqyInfw9MwL1KRgQSdQqCY6szl5FsnW75k8+UXyKkXpooF20Qm9lpl
	 6bZgIb8kzUDEcJixr85SDS1m3mfhCuEjTDrCZL+37aRch+xcYcKmxt1ch0O21G8m9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572736;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=mKHjeD40Z1M8ha91eg/1Aahp1xUGWvQggxMRnAmWeLg=;
	b=3goWUcVVY6JA6OiZ/HxK5Q0mGD7c5tqsoXDOIDECuJgMXJVJ8PYQQHsHhAVyb0MDEPWO
	 ms+errWBpHx5NEdgLiwFlKf9lKy57di+DTxAZeeYe/4pktOrEaFlCUAM/vsuNZO+KLqvD
	 RA0YLgWa3IRhObI8aLPC8fvNJo4xpZ1Zy2XyCLxI0v2gkf7fIMbLoD0Nohl3GPV7uOZjV
	 RQHlRPeE1wdhQcV4jH9qTR35KapzAOm+QMQ05Sv1ACWrJPFEwsOZMrtoXRzqxvFk1PLUt
	 R/PvR8gBr54htv225lZGuN/0wuUB/7rZTGfESbdasv3z5bpyn0abpavqlW5mULCCL/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=lyDHmvNr;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B18606A331;
	Fri, 18 Dec 2026 05:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B18606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=lyDHmvNr
X-UUID: 3b685072faa611f1a7aecdb2598be72c-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=mKHjeD40Z1M8ha91eg/1Aahp1xUGWvQggxMRnAmWeLg=;
	b=lyDHmvNr32R1wTz6I9rwA6+Uq4svSk+4HxBzRo9mv85IB+pHtRpZSkefutnPWYe+TphNFf6lv0GEHZMajytaHnjDauFrkTukuCQbDgAi3Uc314iToP9C6ywyPQaahdzMh3kJJ4fG+O88YZSKbVbjlpEoFNJmJMf+pn/k5TE+CJQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:6722c280-483c-4a02-9073-97dafe7bb8fd,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b2ff79d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b685072faa611f1a7aecdb2598be72c-20261218
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1535177394; Fri, 18 Dec 2026 13:45:29 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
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
Subject: [PATCH v3 0/3] Bluetooth: btmtk: Faster firmware download over USB bulk
Date: Fri, 18 Dec 2026 13:45:23 +0800
Message-ID: <20261218054527.3459451-1-chris.lu@mediatek.com>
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

Download the MediaTek ROM patch sections that are marked as bulk mode over the
bulk OUT endpoint instead of 250-byte WMT commands, which roughly halves the
device setup time on MT7922. Patch 2 makes the setup-time transfers safe
against a concurrent system suspend, so that the bulk download in patch 3 is
anchored from the start.

Changes in v3:
 - Add patch 2 (suspend handling, in reply to the review of v2) ahead of the
   bulk download, which is now patch 3
 - Reword the suspend note in the bulk download patch

Changes in v2:
 - Hold a runtime PM reference during bulk download
 - Check the WMT END status

Chris Lu (3):
  Bluetooth: btmtk: Move the UHW register helpers up
  Bluetooth: btmtk: Keep setup transfers from racing with suspend
  Bluetooth: btmtk: Download firmware sections over the USB bulk
    endpoint

 drivers/bluetooth/btmtk.c      | 409 ++++++++++++++++++++++++++++-----
 drivers/bluetooth/btmtk.h      |  72 ++++++
 drivers/bluetooth/btmtksdio.c  |   3 +-
 drivers/bluetooth/btusb_main.c |  35 +++
 4 files changed, 460 insertions(+), 59 deletions(-)

-- 
2.45.2

