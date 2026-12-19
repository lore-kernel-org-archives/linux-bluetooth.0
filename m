Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646370;
	b=Arz5rAntMAsNolCUV3crEbIw9ZKzbridnPrY27/49SbjjSlzNhVQkXLqYpab6sMiLHOh
	 kv6RbumijUIY15NG+X73EdzR+/MKZmRxCelhMqz3e7zfViB71YkzaNbGMhysiQ5SUjasZ
	 8hYicc/NwG8psNPE64HAk2VhleUN31/xnUN2nZNvWCb4ogFr+/hJQJdx3+o4tBifSOI14
	 hSUyhx5StEW2uf7BLBYxdpdRN8DF7YQRbQBHivvlbLEUqWdjYaanu71bCgz8JvAcVEBvD
	 WU7A95KfkYKjAg4Kejq0MP6y8gK88DQ1p3aDi/DdfHzbXzWNufv4BVbuSx7gFHKpJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646370;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=3h7V9tCRlR70TPwn03cDMCyDLK6xOUbi/u7F/YoIS0o=;
	b=IOIzdy2FFr8L+iqrxZ1SQTY0y1rNOlZZDkkFjgoJgFd+Hfkx8LSMpwn785DQZoEJe9rq
	 7IR8PPXx86vAxH665/Bbexnq5ffRdqMFJoGXGzI4Ef11Fuzf0PSUh9aPirw8l6NaStpza
	 ocUk9zJMiINn5wHzcBvELjGOnnuo+4Ro++1fbLF6oGpckcAzqZSd84y7zDVJku9/Q09UP
	 efi3CSpykZQ8cVLroLFxh0YkMHuwZKbkBiV8AY1Fu5bDlsehBtCDTQfjS90G5GryV3aYU
	 SBmhiBL3fB4p64XpBTIFJ5X4LYJs4MbkLN1J6srIKnb8RXRC7fdWV6mqkg67bKkdF/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=mKqmkIiM;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9742A606A32F;
	Sat, 19 Dec 2026 02:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9742A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=mKqmkIiM
X-UUID: ab8611a4fb5111f1a7aecdb2598be72c-20261219
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=3h7V9tCRlR70TPwn03cDMCyDLK6xOUbi/u7F/YoIS0o=;
	b=mKqmkIiM4i7F01AUHgHX9744DgnDMa9/mnwGA8yvGQI0ieGHKyWD1VSnWzzI19TlltF9TwDbKMzcZ/4AuF2zwXyMKpCg3BcgoGGjyGRZ6jQEtgzL/8+VbWC50X0By8KoLJWIYFXhZpWu/Y0vYgq90EYVjCYhcZ8nT5TjTsK/qmo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:035b7bb3-5962-4f8a-83f1-b26adf8f93f1,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:f5b8945d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ab8611a4fb5111f1a7aecdb2598be72c-20261219
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1399673114; Sat, 19 Dec 2026 10:12:41 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 10:12:40 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sat, 19 Dec 2026 10:12:40 +0800
From: Chris Lu <chris.lu@mediatek.com>
To: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg
	<johan.hedberg@gmail.com>, Luiz Von Dentz <luiz.dentz@gmail.com>
CC: Sean Wang <sean.wang@mediatek.com>, Will Lee <will-cy.Lee@mediatek.com>,
	SS Wu <ss.wu@mediatek.com>, linux-bluetooth
	<linux-bluetooth@vger.kernel.org>, linux-kernel
	<linux-kernel@vger.kernel.org>, linux-mediatek
	<linux-mediatek@lists.infradead.org>, Chris Lu <chris.lu@mediatek.com>
Subject: [PATCH v4 0/2] Bluetooth: btmtk: Faster firmware download over USB bulk
Date: Sat, 19 Dec 2026 10:12:37 +0800
Message-ID: <20261219021239.2253-1-chris.lu@mediatek.com>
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
device setup time on MT7922.

Changes in v4:
 - Drop the second patch of v3 and go back to the two patches of v2, which
   v4 is based on
 - Handle a system suspend that races with the setup inside the bulk download
   patch: the bulk transfers and the control transfers that poll the DMA
   engine go through a helper that keeps them on btusb's tx_anchor and
   refuses them while BTUSB_SUSPENDING is set, so that btusb_suspend() can
   kill them
 - Kill each URB once it has completed, so that tx_anchor is not used
   after the helper returns
 - Do not reset the controller when a system suspend cut the download
   short

Changes in v3:
 - Add a patch for the suspend handling, in reply to the review of v2
 - Reword the suspend note in the bulk download patch

Changes in v2:
 - Hold a runtime PM reference during bulk download
 - Check the WMT END status

Chris Lu (2):
  Bluetooth: btmtk: Move the UHW register helpers up
  Bluetooth: btmtk: Download firmware sections over the USB bulk
    endpoint

 drivers/bluetooth/btmtk.c      | 369 ++++++++++++++++++++++++++++-----
 drivers/bluetooth/btmtk.h      |  73 +++++++
 drivers/bluetooth/btmtksdio.c  |   3 +-
 drivers/bluetooth/btusb_main.c |  95 +++++++++
 4 files changed, 486 insertions(+), 54 deletions(-)

-- 
2.45.2

