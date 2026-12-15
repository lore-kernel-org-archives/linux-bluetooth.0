Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359109;
	b=ipc9KwK+Y4xjUQhW8agMvtDjgitHKl5cB14OmJiyBsblYCoQh88OzYB17Kg4KzRisjjG
	 X7WreVzxsz8MNw1+U3RjBEQOBAeRnc96sdIr4usEOSXRFvWK/Mteajh3QoR3s5K4d17GM
	 mRDiW94HeWityZSJLDZ4xLrcnPFags2vLgr/j7CSbf0EZ1GREHEiHmB1R8wnubMl9+0G4
	 kzd+qBVZI/2ffpq4oXIa395R9p1LQ8abDqYrsr8svOXqsmTgLaNg07k0TPmr5RPoZJkX1
	 SDF8dUBI3gfI9RKjkBdROFP62LEtqjxlC37NYZ2kjOuSdxn16qIY9BCh2MY9TnVCqHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dr4IUjX4lEOjQezytq43mIKslnBM2r5gsAKFcNRq/UU=;
	b=3jKHc8CzvqgHfjo8UDsL6ENrAAJRDyNfj39ePAQc0ZunWT88ry1m3LhHoEnxmDthQZCz
	 qsjeZUgx6MvZvWEtJPVNlO6IGcQnwOkxLJns3XwieGW4XPXxK/glp9ol8fprZtmhjBAIX
	 gd69DIEKH4yNKxDvkJMfpNq9GO173VJcuiGnLZT8BuhxGbYu3EDFxMCG2Ik1UPLaqXivj
	 Cv7TGf5+xYvTOgiHA6AGAMrr0zRP33b9e5cPQRDXDVzsU9i4mLC6r7D8u13Q6knH0dH5t
	 EF6vqpQwfQyHOCKwyENxLQ8eoauhJ8OlH2ar6VjwgXvRvkkPJzB6LPtBAaAdSscU4mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNCvmAjZ;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C3F606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNCvmAjZ
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f17c2d9918so1159607e0c.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359107; x=1797963907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dr4IUjX4lEOjQezytq43mIKslnBM2r5gsAKFcNRq/UU=;
        b=rNCvmAjZGCPhzOGpb0gMuQ+7apKtRl8dmfgoL5cDnuFDIgynZefcDetz8qTx0n/m4R
         zcyPLqWO01wjMwl7PeL7vqQ7L62i/xtpOq7hhPdu/NJCxp+mPCN0l4O7oac0tw9MuMYy
         8Zyi7S3wksdRQtjw9BLOklzRlz1Iu/5eE3l30ET2971nUN76mLTxFXzQNuxMic/6fUjR
         16FZBPM38aQEjcdR4ccsH/e4rBGC7tcXbHV+8ssJIpqMudyDUVLgnvbcmNYivTcRa5Kg
         0a/LLRFIFe4uypEPvihbgD5p5fXliNff7A9y+3nQO1AOPWqu6fGrwyQEiLaS2ce3fLNq
         l2Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359107; x=1797963907;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dr4IUjX4lEOjQezytq43mIKslnBM2r5gsAKFcNRq/UU=;
        b=KMjbCHDYy9flsVq7kxw6qUQEGYuFdeNI/pQOYBRQ3+CIM0ufbQlYLV/PgbIeO5uKqM
         PkKk8zYmvVwgT+lfqEwT/Gn9epmlVRIG8xfLf7YUMSlf1xMcL//14l6CoSdkxkpk8aBp
         blpfMTA7KOiOjgXjFHVFlN9C2fww+UDJ2NqzEwvr/kcRF6j296Ls0qUHhPQUiUELyX6g
         xyo4ToqyS81ZgtnPuh9P3fGoJTMLJz2lKLJ7uTELoBnBCa/5aKe4/bEyr9FMQVLNjk+h
         Rz5+cECq2sGjBPf6EsgXBR2nbB5r6vCxANSsNz9pgAyhZKQosrkRoC2J10LlkFMTE1zi
         Gvqg==
X-Gm-Message-State: AB4q+uH8DXaSmM/yDFBYTq5bwccpW3/gwKE8qE5zIWcUdtnfkWaYbl72
	rrlcIGMxcF20uuC26tWPNvuuIW3SB0V2sM6Zj+dD6KYvwKYM6kYq6SFFFYaxi1ixbuU=
X-Gm-Gg: AZFdTZdbOBICX+RuyOMGacRfhBX10M/scnUj7Dhk+9E99gqU0T4cpBcUXGxs4is/otw
	HqMopj8oqJO0B520O7AR2/nfayhbK6zvNkQxqcK9nrfLQ7YKpn7gLSv1D2DxBzzgk0vsSREBD1f
	KayyO5pgRnBpV8O/9fLYZwxpVvwa8Z08xc5sVX+U94ohjGRMDzH8ZqXLOSCFpiNOFMKp4bdfUpV
	Rt6vC09vQ0erhocWbveMAx+qO/qo9CCU/vtM9L06ticB7ySOIdfhkH8QWbHsXXISEXPSGZjcoIv
	J1Il5VAP92waQIxo9v2YdGdkobT6c7v819gnrpFwxGSjfwhgkS3lKwRzdFQ+QxS5n/GPaQGRG2M
	t0roqRscYCseJYB5Ytl9/Qtj38q+wTp7CHItECzJvZPmRVJnpqUqUy3mRnz/YVMc1BtolUgWtKN
	2EddFGBtzK6SSYLY8iwR85v+WXHV97NiVVpqiDN0NkbCOl4Az9ZaN/RadYxZWn6Oe/xkyj2cQoY
	evJOUUHXncHApkJIemkW+iM/1IN37Sqm6n6Rqe7FkX07GcEdkPGdhzEl7JTqheRt3d4IHERe9Gx
	u68K60Bd68IU3BUrCHCKRM+UB74Rqz7VIvOlaC2WH744prVXXhrGfh8LPpWObo8H3ISUyXt6RLu
	uHYy4yAlRo3I7RrDfxcJbpVx/yC0f+ExYQtTSDYr9lc7Lc5k7TIW1EHw=
X-Received: by 2002:a05:6123:51:b0:5ea:f169:946f with SMTP id 71dfb90a1353d-5f1ab6b9683mr184345e0c.8.1797359107469;
        Tue, 15 Dec 2026 10:25:07 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b3578esm780826e0c.16.2026.12.15.10.25.06
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:25:07 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v24 1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
Date: Tue, 15 Dec 2026 13:24:55 -0500
Message-ID: <20261215182458.1743156-1-luiz.dentz@gmail.com>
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

Fixes: 19b4e5701712 ("Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained")
Link: https://sashiko.dev/#/patchset/20261214203457.1348942-1-luiz.dentz%40gmail.com
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v24:
- No changes.

v23: https://lore.kernel.org/linux-bluetooth/20261215175812.1677267-1-luiz.dentz@gmail.com/
v22: https://lore.kernel.org/linux-bluetooth/20261215145826.1632858-1-luiz.dentz@gmail.com/
v21: https://lore.kernel.org/linux-bluetooth/20261214212231.1399584-1-luiz.dentz@gmail.com/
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

