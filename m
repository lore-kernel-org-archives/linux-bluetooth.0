Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364800;
	b=yjIUEhE73WEhYO/5ZQB7s58k5UwTGBlJug7PzMqqCT8j/I0lnNcU0SQ3t+QqVVC32KLw
	 Qq+XHOvOBaetcSLJkd4f6PjFWzojSesNHDQFBPI9CHTAQLebes221EebrctDngcP1MvK3
	 RLqL5ZaHNnplfstR0t1BLd1j3MvSgMQLbECYu8jn4EWsheD0WpRxD8XxFg+OTDnHJdsSe
	 1kUdjB4rvgdhoTYjhTWHHUAI28VyzpvrtY8oFSUj2/jaubufgEarYuAEhTo5zV+R3X9Ut
	 RMsEAp8BAyQpESIV8Q7mggwSHlIEnwHnqeBJgrqCfArKB8KEE4ED8Dq6/oc+DIrJGVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/uEcjTAfRuqkdMKxsfYniuqLvjla2ckEusWtDnGs6/4=;
	b=dUzcN/5B4+yFZTYRMUD7nJ/UPYEKZ2qpZllQPOxazvBtdg8iFmz5klhRD13I1UT2sdO5
	 Yd6VtQea1E7V+vTO71+aq3EOW9207ojqjduEW9hc8SsXGRYMtWqTUBvDBrG1dlblfycdm
	 5UXszebRO9SIGDF6GBDhOoLRhwaWH45VicdRg7d9DHng9P+7cwkl8xF0Z78/INdBve83F
	 4vCznzyWVvi2XoLgJ83FUZP7mVUD3tauuXxx2GB+8WfC0xgGRyvkgXZaI9APbJbkf6XRp
	 ntdHpQxnZ3u7KaF9KyPnwY6GcvbPFsScwSYaflUNKoMWRPcW0O3Ym0K6/wTPtfQCv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpF4lzNh;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F68606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 19:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpF4lzNh
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so291589241.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 11:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797364799; x=1797969599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/uEcjTAfRuqkdMKxsfYniuqLvjla2ckEusWtDnGs6/4=;
        b=BpF4lzNhhc1XL0IipvFSwgKYvvWbB0KocVFogzZILRj0SEttlSpPxYEIzbrBtI/6DO
         tLoVHL4DE2SFpw6xFKeOX6YYgf/QEMYtB85JcuiUc/7zeOD+PnXdUj294956DEsK7JH9
         lvnuiQxgWgSdwHPdCMzeSIoU3hsIgUUxHs++KBv4MB3Xvxos5UjZAVrCixggnufiVbza
         BF94OIOqXfPSoEgQrMCD9wdu0khUhO7DRELglxTLr7fkzwzJsz5DWYe6ejMiO5htKB55
         qFfqe8PKxmP4Hxt52EhJBHItkJbeEl5J4BO/gqJ8AO0tmggOig8ZxFSz1AqCZnGt8ELE
         rXbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364799; x=1797969599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/uEcjTAfRuqkdMKxsfYniuqLvjla2ckEusWtDnGs6/4=;
        b=MTg3FPhcy/zxOwkdK3u7kGnfHSvEE4qQv2DkfWIzQgyGHAT/9oSeRKTm2lU3OE8Pfm
         W7KyLG9HGY1yfJjaFhUI9hOTNx7y1/+ZxDUm04Wlr8GDtCUgqu8iVqiwgsLHq0oXfga8
         sdZ5neSEBGe+j1Jk8jUAZdxDtltiAl02IDw/CWH6wUFMTus0EY5oI1nNFBoofrDWSEyf
         FdL4I0DUL1VbM6NDgbX1cMTMSQMAWPipwctR5Hw1MasqS6sgE26ob92JsYJq1YBqnCIn
         tpnUtsxLzNxRwJQm+NmPlaWzmu6/gfPfwMYyyt6tMeja2E3I1v61f6u6Iake8S+voil0
         L67Q==
X-Gm-Message-State: AB4q+uGGXtMepoRWFM2Z6a+jwKbwofI4roGrD1pA0u9o/imAJhL2MrxH
	cf3fu1Aq8Bs9wXggHNjUoNarLswLSzgyfZ1lWO116Il092m23+GHdZY2JnvH/FyMWWI=
X-Gm-Gg: AZFdTZc7kVvIXln3sCHHWuKFiAV62o+gsZtdjpbxXNap4KtnbCr4Qd7AuVOJDD/ZvlF
	GnSXrbWawf8wh8wXCzXTnZI6Gt27T2gTQYJjfybb/MbF7U2MHp1agRYEAnwELBk+Bz0kyTaUP+0
	UHJqpM/EQo2+0ZRanxO/nkHRjBTYBYhuPmTJSMaMTom1U/cOPJEIQ928BfifwCdB/cK4hKfJ/bZ
	C4DDNICSYY3B/tEKqE1xdY7uctgixdRM55UDGv/xkPmCfIdE6VqGT4d3mhQ2sIUX7fr4jwRGKnX
	D8bQMTUg1t3T73Srw57JG53eh5cBrV2jbernju7keHGn23CgYT6OXITcMErE8w4+/ZYIMAJtAwS
	Iie0akOpUeXbAaqizOTyQvNoHlbpDbWIJj8jnc5hq6F9elrRrQroFfYKrAVJ9zv7syxCkpX8Apw
	/7Gd4tTZHIoR5wuxwMKXTGfEtWxrFRpozmx61AHYkdMsIzs5yh/eXuQK8ClgyfibjQeIhk/Wkdz
	BTAqqEOSMTSbd7ojrvbvfKBf6+WJ4hDygQM3GtstFDaJrvfqpM/wAVfb4NcALUdaY0P+u9wUg69
	BIZ3x9RW2YnH0YmBU5mL1fKQ9fQY5Vcxl8k3Zj3AIqO8OxngzFmOZLdjFsHEcSO+elYhnO7+PBH
	6U+4y4G5ecs2F8GR41g3uLsJF+rm8pB8tSEOo67ulPrAYEkqmXmSwDGjMxvmnGax/QSt7ghobLJ
	u5
X-Received: by 2002:a05:6102:4245:b0:7db:831e:8dc3 with SMTP id ada2fe7eead31-7dbd206819amr25863137.1.1797364798713;
        Tue, 15 Dec 2026 11:59:58 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1701adaf4sm1043958241.5.2026.12.15.11.59.57
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:59:58 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v25 1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
Date: Tue, 15 Dec 2026 14:59:48 -0500
Message-ID: <20261215195951.1784582-1-luiz.dentz@gmail.com>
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
Changes in v25:
- No changes.

v24: https://lore.kernel.org/linux-bluetooth/20261215182458.1743156-1-luiz.dentz@gmail.com/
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

