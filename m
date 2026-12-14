Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283361;
	b=uRjj97lqnnP1eBC8ZZiJ43nlQ/fdNFf0KMZI/vv9RWGF8eTZEde6QvmALKL1T0Ee9O3B
	 M4L3tnGT1rjfw8SO91TzzfKW1amQozNU0/vgEOKlye/CJ0SgzenMVjDfGScNPoEM3eB+R
	 yBF2m1iiYNcnQyyjEs2ASCfkROfqKI4kiPlrTxat0yRNq1yz+485Dtlz80pqSztnxkxj5
	 4GYy53xx6agBRlSnFikEtcS36EZmg2cr7fw9NC9J2Gt9QxoztzbOE42wjt84f91MqLN0M
	 uvlqxjx4Z6y23YK+fLpe6opvU/aZiwvtutoVC8814oy2FKDjQ2+O34JTH+MmBCHY60w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fJJUHM3+qi14eZbVcj3XCJISDYDUC7m6b2SpMR2dc4s=;
	b=0uGLYBCz6YAPbKb7Y8t22YYxRPzEVXMPfUrVLJYZ8ZdUsNODaWMPOh5dxaOt2y4UebqN
	 eYfeqMaN7bXzJl6Y5vI5sxz0jxPHTGyqS3jpT+JLdp5BlFGUW/QNfaafUwSSYaddc32hq
	 wJfvlVkZhMG+sfwLPDGwZkMlVf91+OgYWIEjcsJRhIHXbofKXzPMkNWbN4vF16l4LT1Dp
	 0r+3HSdwLlitMtFLABn1sJjK5NvV0oduE6XRVQnpSX6uL/s1ukyjO1cAUQfYQ4qupc+sv
	 Z5yapLK0HqvQtXut6wGNN5jrfBFbQqr4UHERxeBF7h/4Qszo1abbijX1XekkeD3R/eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rS5Tn6FA;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853FB606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 21:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rS5Tn6FA
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e145569c6so647334241.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 13:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283360; x=1797888160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJJUHM3+qi14eZbVcj3XCJISDYDUC7m6b2SpMR2dc4s=;
        b=rS5Tn6FApDp5NbBVZmIEm975lRmaBhnWiVAH1soSsAAqGsdzSjzHhEByBoMGhxWSHz
         cv5X9aBF0vrKL/80kKj17ekErUMPTz0YCj9z8tRqYrjjnHXjkQ+DtilcE4NUNoYBTKqA
         iKqBiMBeTfHoa6qBFs8DhB5kIVRn7XuQKmk80KspUiDil9bAVdrcN3yzd2zdpVQ/NwQv
         PiMZjSb4u2fneqR6zqlEVDNc8nIckoRjdXfgerx+q4nvWhjN3Wb84+8JFx2NkAY5iF+j
         Q6LutEYFns961SeGuZ3F4W0rXQIMQHPE7IrsViVgsUaYK4802Ej7/N8TARVzojYds7K/
         V26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283360; x=1797888160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJJUHM3+qi14eZbVcj3XCJISDYDUC7m6b2SpMR2dc4s=;
        b=xs8nKis3fZapP314qcclzIr9bLBljpZ+0Efwsy/2rhskvwa4voomuqXPrv2a5iUQ3u
         6ZqmkpWKHzE7f1JfwuKIn3WUEzieQSzYKPRZBD+VI/va1zJV1qaueRv90Q++JRQ7Fddt
         pUun+EUZDti2xvOnbn0M1qSTg5hvchapQ2cwDLLwlIwwLBrNqb6vW8b4WafTIs+1uT23
         YWJaOOKSDLPzwEhZt8gvfmL/y9lxpT2c9C0KGvfGn+giox4yhodOyr5cnT7mmbnjYZWz
         XvRw6Ss3iirx08ZsbMcb7Ms4cKbhi/uA3OpaDOL3MIIqBnUuZQ3hQbHENk27H9cGfhXr
         ZO2Q==
X-Gm-Message-State: AB4q+uH7ASPV1M58pQAKUrRkRuTjG/cA6mDhzRGia/E0pp8FodQOZHvv
	5ln2haRUxBvFvvGOjd3Fm6ED3+AbO866MYj4fuJzbIE+Zb6WNpJFgkCOFaj9ZF1T
X-Gm-Gg: AZFdTZdkCufin9bpm7afrQOk+hqsBktSOwOl28EErAGvbPbHMcENK0I2PTfJ+x52JUl
	X7jlmAmf2xrQYBzYUij/bozVMs72f6Mk1PXNHztk+jTPl61BzMPIfTuLPUtEuSNDR//sVB/903P
	lrHLEFm2INEmVMHTOhLfxhym56BrptC+nn9SP9z2wF5yiuBOUSBFe/aLlVM+YNrhTCGgh4+L3U2
	V4jADh/cWzW3deU1uZhOrdvYHO8guRWICMU6aeUpviUyqouys+NdugIP0jFirPnHJATW+015hzN
	5hKlJCTVUtNL9Fs8BFbZkNMUQIyJnFcD2OOlZH2hJmDSTrxE9FW2QduTUfksUsSPZMg96hp/Rud
	roFoVK3+ePprW8VHSBWzWl4r2p37rq9lAswfC5TVbFtNYUEa3ZIvLrIGyMGXF8jTEq7QOeUE1qF
	U07wh03yrj7EcWwrXbNm8NSVIlgL9fR3kDBG1VLnY+b1vIKzZ7XKoeKx1NL9qoSUOwKTk7lNjpF
	expwp0F0XDjmHEkJDt7VxmcO/ERjAphQEs+alMgp5G3DoAo0wvJjGtmzfOfXSgM/PsSbXaq+0II
	yYUPfiJqZzAscVHzkZE3otVfO3u/IzI4gD2U5y0RbpCxKvM5zI2SDCFijM629R6JX/OzR/OJ/8N
	1ningodzCyXePSPIE4Xh4ToSNl8V2P8jHiC4/SRFiSN9meCOzylN9lw0=
X-Received: by 2002:a05:6102:b04:b0:7db:19e5:ca04 with SMTP id ada2fe7eead31-7dbbf0f922bmr8282137.1.1797283360322;
        Mon, 14 Dec 2026 13:22:40 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbbeb00a04sm52889137.11.2026.12.14.13.22.39
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:22:39 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v21 1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
Date: Mon, 14 Dec 2026 16:22:28 -0500
Message-ID: <20261214212231.1399584-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

A driver can pass the HCI_INIT check in hci_recv_frame() just before
initialization fails. If it queues a Hardware Error event after the
failed open has flushed rx_work, the subsequent purge of rx_q can
silently discard the event and prevent recovery.

Wait for the readers that observed HCI_INIT before flushing work, as
close already does for HCI_UP. Successful opens need no grace period.

Fixes: d0b137062b2d ("Bluetooth: hci_sync: Rework init stages")
Link: https://sashiko.dev/#/patchset/20261214203457.1348942-1-luiz.dentz%40gmail.com
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v21:
- New patch. Wait for RX submissions before failed open purges the
  receive queue. Sashiko reported the race during review of the Intel
  PCIe recovery changes. OpenCode assisted with the fix.

v20: https://lore.kernel.org/linux-bluetooth/20261214203457.1348942-1-luiz.dentz@gmail.com/
v19: https://lore.kernel.org/linux-bluetooth/20261214194728.1197352-1-luiz.dentz@gmail.com/
v18: https://lore.kernel.org/linux-bluetooth/20261214190710.1154296-1-luiz.dentz@gmail.com/
v17: https://lore.kernel.org/linux-bluetooth/20261214181413.1116836-1-luiz.dentz@gmail.com/
v16: https://lore.kernel.org/linux-bluetooth/20261214170657.1024896-1-luiz.dentz@gmail.com/
v15: https://lore.kernel.org/linux-bluetooth/20261214160401.927726-1-luiz.dentz@gmail.com/
v14: https://lore.kernel.org/linux-bluetooth/20261214151932.893281-1-luiz.dentz@gmail.com/
v13: https://lore.kernel.org/linux-bluetooth/20261211202238.46312-1-luiz.dentz@gmail.com/
v12: https://lore.kernel.org/linux-bluetooth/20261211191533.14764-1-luiz.dentz@gmail.com/
v11: https://lore.kernel.org/linux-bluetooth/20261211153355.4081218-1-luiz.dentz@gmail.com/
v10: https://lore.kernel.org/linux-bluetooth/20261210194453.3777417-1-luiz.dentz@gmail.com/
v9: https://lore.kernel.org/linux-bluetooth/20261210163235.4149575-1-chandrashekar.devegowda@intel.com/
v8: https://lore.kernel.org/linux-bluetooth/20261207143213.3804076-1-chandrashekar.devegowda@intel.com/
v7: https://lore.kernel.org/linux-bluetooth/20261119174014.3355314-1-chandrashekar.devegowda@intel.com/
v6: https://lore.kernel.org/linux-bluetooth/20261113052538.3030771-1-chandrashekar.devegowda@intel.com/
v5: https://lore.kernel.org/linux-bluetooth/20261111193103.2992252-1-chandrashekar.devegowda@intel.com/
v4: https://lore.kernel.org/linux-bluetooth/20261027151930.386971-1-chandrashekar.devegowda@intel.com/
v3: https://lore.kernel.org/linux-bluetooth/20261027054408.318002-1-chandrashekar.devegowda@intel.com/
v2: https://lore.kernel.org/linux-bluetooth/20261023094033.212251-1-chandrashekar.devegowda@intel.com/
v1: https://lore.kernel.org/linux-bluetooth/20261014114752.174669-1-chandrashekar.devegowda@intel.com/

 net/bluetooth/hci_core.c | 4 ++--
 net/bluetooth/hci_sync.c | 5 ++++-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..e48231e29dee 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3081,8 +3081,8 @@ int hci_recv_frame(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	u8 dev_pkt_type;
 
-	/* Pairs with synchronize_rcu() in hci_dev_close_sync(), so rx_work is
-	 * not queued once the workqueue is being drained.
+	/* Pairs with synchronize_rcu() on failed open and close so rx_work
+	 * is queued before those paths flush it.
 	 */
 	rcu_read_lock();
 
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..4670e1489bd4 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6169,7 +6169,10 @@ int hci_dev_open_sync(struct hci_dev *hdev)
 			mgmt_power_on(hdev, ret);
 		}
 	} else {
-		/* Init failed, cleanup */
+		/* Wait for hci_recv_frame() callers that saw HCI_INIT to
+		 * finish queueing rx_work before flushing it and purging rx_q.
+		 */
+		synchronize_rcu();
 		flush_work(&hdev->tx_work);
 
 		/* Since hci_rx_work() is possible to awake new cmd_work
-- 
2.56.1

