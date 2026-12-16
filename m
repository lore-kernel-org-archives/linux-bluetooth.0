Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430954;
	b=FaGtzBfeGfobEzGbppbnmoP1JdYhE7t79fVr8XTS+stvO+rUsPwmx8phWSpmx26DSTOH
	 c8H1rTvdA+QMlQPXeFmMDjReR3Ab9B1rTKH5uZMs7kNRApt2SpwUfuX90P+2pvDnGtdtB
	 2v92t7CUYKR3p0Oou8XtJ6SLdLYlaiC7Afb2V1xYpwB09yUBR4O+IAVvx2HpAa0RuozAL
	 /xmUHLJ2naX6DJgwQsRFVJrvdb47XLEp9Af3olUZZ2OEw06CZutRUr9NO82poWhHDO1Jm
	 /4Cw2pXZhsGi/VgjCAptjVOGrdyyZhYoBW8P81c6z4rOPGTFs638oFw/5Pe7iyPU+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PLEsE7e5ComLaUEEy6WGjjcWUZuPzSOHRqyLQlOW3yw=;
	b=P8W7WVwkx0Tp7ARbq8XOFDyKjj7Oe8ejC86r48LMIcluzY/w0EOpbn4e/L2cOh0eDZf8
	 2UOLY1HYGAJxP5grC8UpbAaKb0f6LoSaqJ556Y2+Z0t4UhiNkNrBGuf7QRjK48TGfX0Ys
	 HmXkle1YVbqt9n+x7Uv1hBGRxntlA8qCxgmHv3jluWobOLVRWNPaOSpUJSmP+cWukxwbb
	 wlNcv43zRgIz3dl7yg12eYb0Z8GyY3iI0QBOfnFc1gh8T+Ws/N9q7MK5hSbkoxVaSEl2w
	 9ja25K9LWqHRT8KYIYi5KSSo/QYjX+C1Oy8DQH5WwQ7JSI2TQhSL0EluPpblvDP+Hog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFq2dS8K;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4154606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 14:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4154606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFq2dS8K
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so1214944e0c.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 06:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430953; x=1798035753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PLEsE7e5ComLaUEEy6WGjjcWUZuPzSOHRqyLQlOW3yw=;
        b=QFq2dS8KLRewrScka3bZvZTlNClKuCMx6lJ4XTOQaOt72OyxG6zPvxIPzSkIauPAp4
         vcis6LME8gndz6wlsOZ2e3Nlb2Mz4CcS9LpAU3JmfvKqYembRjpegn7117DraQLxKTC7
         kEwkqoUy7gF86sAAuIR3GFMveFhheQWJ9apOldag+eF56RpZB63A7AtlynUXa0YUf/x8
         lVy0YXpkRMwo1LQRSRSQwJyrR36HC1jJ4RSvKFkPbZ77KC2ZxE3PJMLRZzs23tNJz8QN
         JPkQaarw0TY78ZzJeRKYu3CuoMqTcUpXL2RYgIC337skaV2OOQ3UiH9H55WO5iECA097
         8ABQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430953; x=1798035753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PLEsE7e5ComLaUEEy6WGjjcWUZuPzSOHRqyLQlOW3yw=;
        b=d5a7oELuIZQVGcDOj0XZuj+mD2Fixgf5+8ZXA1IEAHwNTvvgGWN9AWPJT4pnD+OBo3
         CMzUYk98yIOfJMP09WIOnqv7H4CtwtBtrjiDKLP0Vu0T4yOwQc7O5gk8uZLkRi9gl7GW
         4LBX5QA6sZA+N38DSWkybDHkmJ3dkziIXGNzs0uzbpn9W3lfAxjJliTKmi9CpbOTnW76
         Px3P9tS0w7O3VVbVF93ByDWHEIthKZr9jsKjTeqbLJh+i+ZuO/AzgpXU0weBYGbSTOXX
         /C0et0oZW3IhYIMiIXCzEZ7jBnxyS0mAyPb9UHFQA/NvFluh+FGByX79LodPaRqEsry4
         ee4A==
X-Gm-Message-State: AB4q+uFtgzRtaRHPVqECNMH7Aj9snPDeOc7BTV0VfAG3sPVKllFhgVz7
	gN2yOTUIMghlS+7NU+H0PBPWogmrRNlxsXKV8bYd+Nt1yDum/OBYeD0XTrQJYf9A
X-Gm-Gg: AZFdTZeSMmH7AhNaM7aeuQBjGMTS8ZoUKzZFZRFYVRAn7eqaP/azGQ8omlEk5ZgSww7
	R/qhHiULESXyFCewS9kXBqXktoHfF1f/huy7Qs9F15CJ5S0/kmC2zn8O4xQo4AZ9YaXVSn2nwbO
	hPVgaBqD6tySQ1Yo3dZB+N8Nzh8aLpuokDa2pTmXXrv0n5+hQeFil3KkHtMmrVpTwnYPYOEsBC2
	Fhpj91dd7SMUKaG/oLcdgH+XXi2HUuf6YctbrnyvZ+V8shBA20I3NpAfQwaXgERb/Xy5gLWX0l2
	kAWsKBNoBPOBdIEx48dOAMwT+S4uhELcJ+qZnmNjky0VXBjgqOUMY3dr+2ECxiOXuQaI2bOo7FZ
	8Vli0bEeMfHYWSfcbzT9JNuFKZQtLLAMatIc6GFOHKf5carbwGPBGCrFpDdQ+D3Tha6VNsxAywU
	zwpRi3Fp4WIydDJn0VQWp4FrrY4FF46DBaRiTqY6Q2J24QCe+ioSTNIkQyEtH3OWQCodH0VoOve
	BFqHUNbQhaPJWTMZ9yfRgekOYRYvrh4UYmR+YxiVLbWOFYLYQaPJO1lGyoEtNJ71VQI9n25DeC4
	QiVavpRlooa358Eo8GTElUu6B7Ud5XIVUznI25Y48GqcbA8p04On0WIW1GN+4LEHs5bmbVGzBvj
	WxCPlXjc0hBP/DrBY0xlOL47AWTFpZNWlmIcnLnbs9/9bmpanCuGRdqeHDLQv7SuupPuPjJtGqb
	8C
X-Received: by 2002:a05:6122:551:b0:5f1:a3a5:f44f with SMTP id 71dfb90a1353d-5f1adcc0c90mr913019e0c.16.1797430952724;
        Wed, 16 Dec 2026 06:22:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1701e8c71sm1718303241.11.2026.12.16.06.22.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:22:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v26 1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
Date: Wed, 16 Dec 2026 09:22:23 -0500
Message-ID: <20261216142226.12473-1-luiz.dentz@gmail.com>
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
Keep initialization filtering active until rx_work finishes so late
events reach the kernel even on a failed user-channel open, while
ACL, SCO and ISO data are discarded.

Fixes: 19b4e5701712 ("Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained")
Link: https://sashiko.dev/#/patchset/20261214203457.1348942-1-luiz.dentz%40gmail.com
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v26:
- Preserve initialization filtering while draining RX on a failed open.
  Process late events even on a failed user-channel open and discard
  ACL, SCO and ISO data until the drain completes.

v25: https://lore.kernel.org/linux-bluetooth/20261215195951.1784582-1-luiz.dentz@gmail.com/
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

 include/net/bluetooth/hci.h |  1 +
 net/bluetooth/hci_core.c    | 23 ++++++++++++-----------
 net/bluetooth/hci_sync.c    | 13 +++++++++++--
 3 files changed, 24 insertions(+), 13 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 50ba26f77b34..b5a427de56f8 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -485,6 +485,7 @@ enum {
 	HCI_OFFLOAD_CODECS_ENABLED,
 	HCI_LE_SIMULTANEOUS_ROLES,
 	HCI_CMD_DRAIN_WORKQUEUE,
+	HCI_INIT_DRAIN_RX,
 
 	HCI_MESH_EXPERIMENTAL,
 	HCI_MESH,
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..30428ff458b6 100644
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
 
@@ -4287,6 +4287,8 @@ static void hci_rx_work(struct work_struct *work)
 	 * the packet. This helps fuzzing the kernel.
 	 */
 	for (; (skb = skb_dequeue(&hdev->rx_q)); kcov_remote_stop()) {
+		bool initializing;
+
 		kcov_remote_start_common(skb_get_kcov_handle(skb));
 
 		/* Send copy to monitor */
@@ -4297,20 +4299,19 @@ static void hci_rx_work(struct work_struct *work)
 			hci_send_to_sock(hdev, skb);
 		}
 
-		/* If the device has been opened in HCI_USER_CHANNEL,
-		 * the userspace has exclusive access to device.
-		 * When device is HCI_INIT, we still need to process
-		 * the data packets to the driver in order
-		 * to complete its setup().
+		/* A failed open clears HCI_INIT to stop RX submissions before
+		 * draining this queue. Still process initialization events,
+		 * including Hardware Error, but never dispatch data packets.
 		 */
-		if (hci_dev_test_flag(hdev, HCI_USER_CHANNEL) &&
-		    !test_bit(HCI_INIT, &hdev->flags)) {
+		initializing = test_bit_acquire(HCI_INIT, &hdev->flags) ||
+			       hci_dev_test_flag(hdev, HCI_INIT_DRAIN_RX);
+		if (!initializing &&
+		    hci_dev_test_flag(hdev, HCI_USER_CHANNEL)) {
 			kfree_skb(skb);
 			continue;
 		}
 
-		if (test_bit(HCI_INIT, &hdev->flags)) {
-			/* Don't process data packets in this states. */
+		if (initializing) {
 			switch (hci_skb_pkt_type(skb)) {
 			case HCI_ACLDATA_PKT:
 			case HCI_SCODATA_PKT:
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 56eb51032f3f..243da8be5acd 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6066,7 +6066,12 @@ static int hci_dev_init_sync(struct hci_dev *hdev)
 		aosp_do_open(hdev);
 	}
 
-	clear_bit(HCI_INIT, &hdev->flags);
+	/* Stop admitting RX on failure, but keep initialization filtering
+	 * for frames already queued. Pairs with hci_rx_work().
+	 */
+	if (ret)
+		hci_dev_set_flag(hdev, HCI_INIT_DRAIN_RX);
+	clear_bit_unlock(HCI_INIT, &hdev->flags);
 
 	return ret;
 }
@@ -6169,7 +6174,10 @@ int hci_dev_open_sync(struct hci_dev *hdev)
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
@@ -6177,6 +6185,7 @@ int hci_dev_open_sync(struct hci_dev *hdev)
 		 * hci_cmd_work()
 		 */
 		flush_work(&hdev->rx_work);
+		hci_dev_clear_flag(hdev, HCI_INIT_DRAIN_RX);
 		flush_work(&hdev->cmd_work);
 
 		skb_queue_purge(&hdev->cmd_q);
-- 
2.56.1

