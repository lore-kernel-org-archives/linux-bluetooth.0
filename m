Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436749;
	b=1js/0Y0TSrby0tUPV6jEa62lWCPx0GV0rMRSwMY4YZh+1cPMLUNOgfufFl5uohiE7c/5
	 m2kXplrwL5PA/Qho3XJpnXJLmwCqY/sf9n9ndKeHFrcBG7wsCpWWruVMFd06CxhFaD7EL
	 MIOzxSyTdzMojZpjptg0CX6AZ+AgV9cviXUnmcQP0nJfrs6Bi91zRm8tCPEUEbCGCIpo5
	 rsPxleTGLrgwegZCN37ShBS8TmQiFweujZLD+b0Puz/7EB2DUarA7c8gBLqHYVcHhFWYF
	 IFmtF/9KUnxNNOG+d56BTlL5KfQYn8umTAuS1zAngIEXzyY/MeRC3Qn0YSIKB05kR8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bXy9qnd6S4UoNM72HnR0M0HZFOzXEkuEdENGvqsdLWo=;
	b=2YGjSHjuRGYrki8qPEb4P2v+Pn6E6XaI3hNhC3SjNjxHKj4df48kzskoh+JIQxM+Ohl/
	 KgTV/R5xdr93a5LjTvfyytB1hbJoOhp1H2IsPXqTtV/NJGhLPnvVH4Yz4vkSPAElchCfJ
	 i4/fp/RRxDcxzaBZ+P4tg1V78gUWPDYeLyez3d2HjMfDWMArN95er8in7JQlrj93OjUi+
	 pQe+VPBiGCbxqmyordtznLBVTq459bcRdIcMkWYZy08R7mOpTNdFhbpiAURBPOgikQRpd
	 s/wq7Vnem12ufMS13qicuW1XL1I3rCr4cyHxfYSqt4oFicLc8q8cSiUeG+EfVYMSkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ8DbN1r;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80704606A326
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80704606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ8DbN1r
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db23484485so629846137.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436748; x=1798041548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bXy9qnd6S4UoNM72HnR0M0HZFOzXEkuEdENGvqsdLWo=;
        b=uJ8DbN1rq9HQH6riXHCo2M+qTJ6gkx5K9RXFQgT4N4OID62sf0jN4dbZYl3dwgxNd0
         Ktx57pkHGZR/r4IteeJoIOFpAHczjRjITwcV3OxoXX39U46+uQTWSoqdmwGSMKtp/TiP
         k+YDOOKLWDA0tt+1NHVrg4mnptG/rq1ZlvyinwFkp3bcxN8ScbPh4ru/ZWjBtICWT2dR
         G7WbvOX3ZdxmM8ZJQdrIfTLOkFL9LI+ux7M5XQ2WhuKAwVZJLRCeW1ZahOkzw+rE4YlE
         j8jOYePwEeFvy4Gz9IUWj8UScjm6gfjXt2VlpGbe44tvkKSQAsX+f6K1ZceDJ0iSGb37
         2R9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436748; x=1798041548;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bXy9qnd6S4UoNM72HnR0M0HZFOzXEkuEdENGvqsdLWo=;
        b=UrApDjsiHLxIyR2CZFK8DNMXMAtS4vi8bgIb83fwJwVTwhzSiwFSeB/MH2QZqCRvGW
         FPvK2xHMJv4HLcqqT2MS/uloPMcJyCe86yoWw4pesTds1FbH/+myk3APcBzTSD4ihDBI
         gepUAkFpIPWM2K6nlUeZuRo5Se7XdNTWPgi5WJvdR/i3oeDAPhd+1sBNw1lG8JFTkyzr
         Kofj+E28wOMzquq5NCvcWZd6VYO+3ZqWMIruNp8PgP91An6zfUyCPMDds6WlSB4wu9wO
         he/uRRLg4h7zRYI8DBSQtMIvV5ZbGOsy9JYA3iK7VaPoMp4wwgA+R9LJfhz1/dfFTWa6
         424g==
X-Gm-Message-State: AB4q+uFqrWbSejQyY+m/689YQqsGcH5IyuVF29fiMHLqE+HTT11kP9bq
	VdtxzuuEUW0Q9If3gONDR4pLXR7PTAQpRVqmcXozTXy10AH7GrndLb7uvCPTxDf5
X-Gm-Gg: AZFdTZdrjq/IQpw6IEusoOir5LEWr0kxK1gx7o6/ggnLY4GD5oX5YJ+vstKIse4+Q6G
	vBzqDbTpqDTy/h8WwcSnUCC5FNnuE9XUrKRdk3q/UnN/p2693+FS2BA6NuHPeP5scvRjqvgo1JS
	fMYdSeBOuiDubRvsY007Quie9FePpvkW7RnpX5ypQVr2/ShdoI3Ap/bnFa6tZFsfHHcF1LbEY1Z
	/fJqqd5N52kCee5I1as2Qu3CGY1yJCcyCgIVeVH1tRzC9iLePsnidZJJVs7EUoEefWk+Bky8DIN
	xODrTp6m8PIq9rHwb7S6MrjzVITj8KyT4a1b+SkJQHHXMgqz5SVJlJOIJVorps060rHKd3HXmIo
	VjmTQBam0M72eTst4T1HF7htLyUuCLPcpyIHm2CAevtVY78fiCwxi5+Ve/35n1s1mLC80v/XtLS
	MUlyBw94431OHVSkeqWw8Ighcy1m/CtZV0IKvS0PWoD4Yrmy1F4Yy1KlC4D7JNY5Kllyxd0HdRy
	VIlhhzvtgPCiPxLfSr+qhX2rhHyHv1QxIF7zLt5lGdnZkXRFpfGgU88K97M7aUVv6Em9jd8DSTC
	TkmW/6cu1b4S1UYS/bFX+JPom2OX3flw1Mn+3ggh3/Wkx/NBFehG2yV/J3YFuxzjfgY7XFem9P7
	uEHyFBkjdj+n3zy/okD2+phoNPsyPfAu6H/LaH96xj5gbnKXekkY9on/5EzKDSUjCGlR4BV+Gha
	e5
X-Received: by 2002:a05:6102:c16:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dbd02616a2mr1798672137.14.1797436748262;
        Wed, 16 Dec 2026 07:59:08 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a18a9fe419sm243074241.6.2026.12.16.07.59.07
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:07 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v27 1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
Date: Wed, 16 Dec 2026 10:58:55 -0500
Message-ID: <20261216155858.102529-1-luiz.dentz@gmail.com>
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

A late Hardware Error still notifies the driver. Serialize the HCI_UP
check and the close and reopen sequence with open so a failed user
channel bind cannot leave an uninitialized controller up.

Fixes: 19b4e5701712 ("Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained")
Link: https://sashiko.dev/#/patchset/20261214203457.1348942-1-luiz.dentz%40gmail.com
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v27:
- Notify the driver of a late Hardware Error but only close and reopen
  a controller that came up. Check HCI_UP under the request lock.
- OpenCode assisted with this change following Sashiko review.

v26: https://lore.kernel.org/linux-bluetooth/20261216142226.12473-1-luiz.dentz@gmail.com/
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
 net/bluetooth/hci_core.c    | 33 ++++++++++++++++++++-------------
 net/bluetooth/hci_sync.c    | 13 +++++++++++--
 3 files changed, 32 insertions(+), 15 deletions(-)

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
index 024960e9af66..848293a59732 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1092,8 +1092,14 @@ static void hci_error_reset(struct work_struct *work)
 	else
 		bt_dev_err(hdev, "hardware error 0x%2.2x", hdev->hw_error_code);
 
-	if (!hci_dev_do_close(hdev))
-		hci_dev_do_open(hdev);
+	/* A late initialization event can reach us after open failed.
+	 * Only cycle a device that actually came up. In particular, do
+	 * not reopen a failed user channel before bind unwinds its flags.
+	 */
+	hci_req_sync_lock(hdev);
+	if (test_bit(HCI_UP, &hdev->flags) && !hci_dev_close_sync(hdev))
+		hci_dev_open_sync(hdev);
+	hci_req_sync_unlock(hdev);
 
 	hci_dev_put(hdev);
 }
@@ -3081,8 +3087,8 @@ int hci_recv_frame(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	u8 dev_pkt_type;
 
-	/* Pairs with synchronize_rcu() in hci_dev_close_sync(), so rx_work is
-	 * not queued once the workqueue is being drained.
+	/* Pairs with synchronize_rcu() on failed open and close so rx_work
+	 * is queued before those paths flush it.
 	 */
 	rcu_read_lock();
 
@@ -4287,6 +4293,8 @@ static void hci_rx_work(struct work_struct *work)
 	 * the packet. This helps fuzzing the kernel.
 	 */
 	for (; (skb = skb_dequeue(&hdev->rx_q)); kcov_remote_stop()) {
+		bool initializing;
+
 		kcov_remote_start_common(skb_get_kcov_handle(skb));
 
 		/* Send copy to monitor */
@@ -4297,20 +4305,19 @@ static void hci_rx_work(struct work_struct *work)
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

