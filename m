Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281335;
	b=kE3oU6BToZAWczcvC2Yn02PoeDu8ZGBBqzZbdCAtoZ2IBQFmy25gONOe8cYLur7JI3X1
	 yC+41YHBG9FdBoNQKz219Swhqcj12yH2XSgm1ltAWbUS5vv7g3LH2fte/Rl+3CBFx+HeP
	 qKoYGV/awU03ZG9ANANwvGqx29t3bN5hYnIgsnfq82xUelsZjWn2AdODbH44LTk3UNGXV
	 fgKpXh/hU/w5NRj3XDBmI0nSx3mu1X9lOthtFx+Jq1AxVxLNHQnNBqmd5Owv6taUDdoKn
	 nsvSsNAK/NlLqMkP5DN+5rMEWmEjprEzhDTCvssI6+z4WjyqK63WRhSaOWv0vT8zxHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ebPunyPbKbUQx+ZyZMJrvJEYAinv/ASWY3r83+oiScM=;
	b=UIlenXlYuae/N2RengbDCr26GFsIREKZDK3CwnBUkzCkayNwR+UxxuDZvjfLPHCHRsnY
	 ez7Uu3nBSxoE+BZgkVpyeDjIqeQapV2KSI1dkaWdnO/+/nr/mDPewzaC0HF6wS0Qs/3cM
	 5cL6tavX2dPukDdrMDVJHi5ZjqR79nyt813NC82eSw6ZGUTYi9i69W5e/rVUACJafks+Y
	 G1OSMpmvpK882QIU0eIk9hDam41jzHYKCEll9+ikOuzjwXgFqMRU5LqlZCPE3wK9ABiKH
	 fOSMO7H4+TlRhg4B6/SflVmWFFlG92c8nLeASI3XZXDYL1Ihn6OMSOuDIs/o7CYuLNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LesWRrWN;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE769606A680
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE769606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LesWRrWN
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso1127067137.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281334; x=1797886134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ebPunyPbKbUQx+ZyZMJrvJEYAinv/ASWY3r83+oiScM=;
        b=LesWRrWNJn2b3x7FEFiWStSSJRjUZb2a1kLIZnYyZn9o92Z+j+8f6hzcPjWo7ZfnAt
         gPN49+1nKnNnvOJmzvfWyOXEnJN9jZsJP98QkW7vA6pNF0OVkXdDIWeU2v220UM597fV
         kn7dBWsSW45qFKuAXFpPQGDuYElMFWoUxUu1Oxn32th81f/xm8ARR+TpNSzp6f9G/5Vd
         iOAYJo2cwbXRwUJEwRcLk4Ie4kWzZWmpPH3ZAUfefsnP1CfBDH8XBReSesebryHmxqxl
         zOEHCql7pZxbgThH32TgB9nPHY1LwYC3s14ixkq5yfi+6DEdy09snJQwFVEGYZdBfD69
         +HAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281334; x=1797886134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ebPunyPbKbUQx+ZyZMJrvJEYAinv/ASWY3r83+oiScM=;
        b=yXbkDYi1ySYNJRLo74pGtO6ZxO368BkhlLF3thJG+4LCg586+MIfv7SXvXJL5Nd/+A
         tsd7f+9OOaOCT+BeeE4oIePe65KeB3V6fLGF8tDJZflMmUyia/o2WMHisdpylZEKtGDG
         WKOauE8ULb4E/qRvX+eTnDJ3V8ORsVHCBq2IcUKFIGQMI3LzJ5MiVMnJ5b/RVjSiP6lf
         LQHWeV8WzoIdEt1pirze8B8yoTQmGoZGkI6ewLxIXR26SgHHJzZLE1eYNG/RJV5sb3XU
         Fh9gFDhjgMX1Gxi2QRwhZyeh0ans+JyrLEwZfq26s/rJvnR+S3WTdefxKcseKn5XmtdH
         utOw==
X-Gm-Message-State: AB4q+uFHkciICPjzWOK3AlZb2keWAVlvpWsvRINdn2q8XiyEJyuXCRnD
	d4DySQ63KAueib6YukrtRFDCX91UckqPad4MB3LNsfTJZbTPsyGQIO1c5C82+vLV
X-Gm-Gg: AZFdTZfworZkde6VuPbr5ugF03byy8ZmcEgtlTTm5fZQ7+8/NJ03R+HlbB7bwx2JTh6
	K/8aMN/xGrST9ngU9HG7M9/jk99btgHt2pXf0igi1CU1cHcZvIpW2PbCR2Tvk/GQOPqPpqfJ+oh
	fFVilezs7/cQvag+3ozOcZncaL9FtJuGclG+SLbbkxA/GeEaoLnk+0S/rKg33v1ivl4ovUVeQ0n
	EH335hNuJ1J9hX7Ny9FNbM0eo20cM5bkBBk4Q9jV/f3+wLxEDANy3rM/xJjmTHCSPWaeis8TA2N
	dBNs0pSbMG4ThIsj8631V2vUOp06CE6ceMqwdafwQxrVI8RwM8DCeCEqFhOeaJzNDk9/8YED8AS
	KC2HJO/Gf1aM2NCDr4Xmm2b7NPQYPsXFWQUcbvfK+y4khIieu9lAtF3PzSQDx5FZ8TfHdAPDrAM
	XLmJXTn42xTH9ANz/hTZSOiJW4cuWU4qlUsBf0UTe2OR38K3jcsXmFPgqEgJMQx15txtAU6V7Qw
	1WOLG2le2dh5QtmvCqwdIA4b9skcw4kQtrip2voYId1Nyfn0ytVDxO3x8yCtMJLtBW5HgDvbp9O
	3c/W/nYlORC/v/Hh1j+Tas735Hk+bVc2MrFxoGm+mM6p61LxWp1CMccwcPyFbg7hg5vThMoeZU/
	QfdYYHpcJ8atUlaQQZoK17ayP4sCnktNspw0lExMU0sF1hODOzuWOIrM=
X-Received: by 2002:a05:6102:41a1:b0:7db:1d13:9705 with SMTP id ada2fe7eead31-7db88d32d06mr3867780137.24.1797281333627;
        Mon, 14 Dec 2026 12:48:53 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993861sm2483456241.4.2026.12.14.12.48.53
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:48:53 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1 3/3] Bluetooth: MGMT: Expire timed discoverability on suspend
Date: Mon, 14 Dec 2026 15:48:41 -0500
Message-ID: <20261214204841.1369990-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214204841.1369990-1-luiz.dentz@gmail.com>
References: <20261214204841.1369990-1-luiz.dentz@gmail.com>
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

discov_off() queues set_discoverable_sync() without a pending command.
The mgmt_pending_listed() check rejects it, so the controller keeps
Inquiry Scan enabled after MGMT reports that discoverability expired.

Use a dedicated update for timeout expiry. Cancel the timer and expire
timed discoverability before pausing the controller. Finish any queued
update or retry one interrupted by suspend before the transport sleeps.

Stop clearing discoverability when pausing advertising so that general
discoverability without a timeout survives suspend and unrelated pauses.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Fixes: 182ee45da083 ("Bluetooth: hci_sync: Rework hci_suspend_notifier")
Assisted-by: OpenCode:gpt-6.3-astra
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci.h      |  1 +
 include/net/bluetooth/hci_core.h |  2 ++
 net/bluetooth/hci_sync.c         | 14 ++------
 net/bluetooth/mgmt.c             | 57 ++++++++++++++++++++++++--------
 4 files changed, 50 insertions(+), 24 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index ac64780274a5..6394d6c36b25 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -452,6 +452,7 @@ enum {
 	HCI_CONNECTABLE,
 	HCI_DISCOVERABLE,
 	HCI_LIMITED_DISCOVERABLE,
+	HCI_DISCOV_UPDATE,
 	HCI_LINK_SECURITY,
 	HCI_PERIODIC_INQ,
 	HCI_FAST_CONNECTABLE,
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 41070da03748..3dd2d08c35be 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -927,6 +927,7 @@ extern struct mutex hci_cb_list_lock;
 	do {								\
 		hci_dev_clear_flag((hdev), HCI_LE_SCAN);		\
 		hci_dev_clear_flag((hdev), HCI_LE_ADV);			\
+		hci_dev_clear_flag((hdev), HCI_DISCOV_UPDATE);		\
 		hci_dev_clear_flag((hdev), HCI_LL_RPA_RESOLUTION);	\
 		hci_dev_clear_flag((hdev), HCI_PERIODIC_INQ);		\
 		hci_dev_clear_flag((hdev), HCI_QUALITY_REPORT);		\
@@ -2609,6 +2610,7 @@ void hci_mgmt_chan_unregister(struct hci_mgmt_chan *c);
 
 void mgmt_fill_version_info(void *ver);
 int mgmt_new_settings(struct hci_dev *hdev);
+void mgmt_expire_discoverable_sync(struct hci_dev *hdev);
 void mgmt_index_added(struct hci_dev *hdev);
 void mgmt_index_removed(struct hci_dev *hdev);
 void mgmt_set_powered_failed(struct hci_dev *hdev, int err);
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index d043f6155f7b..85b2f1291418 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2963,18 +2963,7 @@ static int hci_pause_advertising_sync(struct hci_dev *hdev)
 
 	bt_dev_dbg(hdev, "Pausing directed advertising");
 
-	/* Stop directed advertising */
 	old_state = hci_dev_test_flag(hdev, HCI_ADVERTISING);
-	if (old_state) {
-		/* When discoverable timeout triggers, then just make sure
-		 * the limited discoverable flag is cleared. Even in the case
-		 * of a timeout triggered from general discoverable, it is
-		 * safe to unconditionally clear the flag.
-		 */
-		hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
-		hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
-		hdev->discov_timeout = 0;
-	}
 
 	bt_dev_dbg(hdev, "Pausing advertising instances");
 
@@ -6290,6 +6279,7 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	flush_work(&hdev->tx_work);
 	flush_work(&hdev->rx_work);
 
+	cancel_delayed_work_sync(&hdev->discov_off);
 	if (hdev->discov_timeout > 0) {
 		hdev->discov_timeout = 0;
 		hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
@@ -7268,6 +7258,8 @@ int hci_suspend_sync(struct hci_dev *hdev)
 	if (hdev->suspended)
 		return 0;
 
+	mgmt_expire_discoverable_sync(hdev);
+
 	/* Mark device as suspended */
 	hdev->suspended = true;
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..2605204235e1 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1058,7 +1058,46 @@ static void rpa_expired(struct work_struct *work)
 	hci_cmd_sync_queue(hdev, rpa_expired_sync, NULL, NULL);
 }
 
-static int set_discoverable_sync(struct hci_dev *hdev, void *data);
+static void expire_discoverable(struct hci_dev *hdev)
+{
+	if (!hdev->discov_timeout)
+		return;
+
+	hdev->discov_timeout = 0;
+	hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
+	if (!hci_dev_test_and_clear_flag(hdev, HCI_DISCOVERABLE))
+		return;
+
+	hci_dev_set_flag(hdev, HCI_DISCOV_UPDATE);
+	mgmt_new_settings(hdev);
+}
+
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	int err;
+
+	if (!hdev_is_powered(hdev) || hdev->suspended ||
+	    !hci_dev_test_and_clear_flag(hdev, HCI_DISCOV_UPDATE))
+		return 0;
+
+	err = hci_update_discoverable_sync(hdev);
+	if (err == -EHOSTDOWN)
+		hci_dev_set_flag(hdev, HCI_DISCOV_UPDATE);
+
+	return err;
+}
+
+/* Called with the request lock held, before pausing the controller. */
+void mgmt_expire_discoverable_sync(struct hci_dev *hdev)
+{
+	cancel_delayed_work_sync(&hdev->discov_off);
+	hci_dev_lock(hdev);
+	expire_discoverable(hdev);
+	hci_dev_unlock(hdev);
+
+	/* Also finish a timeout update queued or interrupted by suspend. */
+	discov_off_sync(hdev, NULL);
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1069,18 +1108,10 @@ static void discov_off(struct work_struct *work)
 
 	hci_dev_lock(hdev);
 
-	/* When discoverable timeout triggers, then just make sure
-	 * the limited discoverable flag is cleared. Even in the case
-	 * of a timeout triggered from general discoverable, it is
-	 * safe to unconditionally clear the flag.
-	 */
-	hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
-	hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
-	hdev->discov_timeout = 0;
-
-	hci_cmd_sync_queue(hdev, set_discoverable_sync, NULL, NULL);
-
-	mgmt_new_settings(hdev);
+	if (hdev->discov_timeout && !delayed_work_pending(&hdev->discov_off)) {
+		expire_discoverable(hdev);
+		hci_cmd_sync_queue(hdev, discov_off_sync, NULL, NULL);
+	}
 
 	hci_dev_unlock(hdev);
 }
-- 
2.56.1

