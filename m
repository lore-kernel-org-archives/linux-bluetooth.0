Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455290;
	b=zZtJiOYDWLKqwDXO5M/rQ9k9P69t2n9QG5ZFad86mH4BvVHLJDQRMFGRb4v3RUu8w2u7
	 uucnk4TpHO6HDoS9M8+3LK9FETAIuOFUeoPG5+sWXIG6fD4xpcOcUj+Vjaulhz628QB6q
	 1dEtzJUZMTcWHRcFvKiIdMsnVSnjw1gRdvZuxGLqsPyhzu3kH0jWpFW/4unK67WSNGibv
	 /IidElyLKMjCaqpE+HZ6++abRUnoDE9x+3+BlMN70hFaIENGZNWngm/u/jAc/nPHeouX+
	 qIcq0b55n59HymE6WW8stvIzL66S60mA0UqgbXirBfd7Czg8cVB1+sbjKVPqfppQifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XRWaAl99yv+Tx6EYpvgjR6VkqlQmUKM1C+MUBX/AN9I=;
	b=BGeVT2zbh55+WCRYZ7I5LMiG4x7wwcr3Z5cDumUCegIQEi6AZ3xhcmzxuWgaqIKk+Ps3
	 UH/TTObejg7lPzBII0+eFIIOqx0irgv5hj5Do5ookaK4Rti+S+IehxVwIHkuQUZo0raWx
	 ttMUv6fsWmvatrkMNNGxLCqMRjzLjnytGKzXGJqHES5aiypzn6r+raWyJGwV+wWoTvqfb
	 xhczt9rbYV9cLWlg2l94VKN6bIkw56b0WBkOtJoHFqgmEUcoWhtOXeMRVywZcDtw+avDK
	 0aYSK7WmDjLnAyaQ3/Kk3SZBy9nU+Zp+8fr0RSTjueiL18q0xt0qlkFFi6stuYyP8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JB+2u6Bz;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A62606A69D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 21:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A62606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JB+2u6Bz
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso465033241.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455288; x=1798060088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XRWaAl99yv+Tx6EYpvgjR6VkqlQmUKM1C+MUBX/AN9I=;
        b=JB+2u6BzbWbcI5td4ZAJGlLc9kpGreYk54V1kPi3O0TaPJIBn+Io+k5HiuK+vHqHSS
         cumQljIiYik44d8ViHpGM73/Uo0LCEC7ShvoCWmg2Rg+iIFu74CxB8qAUX4Vc2K1eTXz
         P5JYv1gxIj4SLqSeVMfJF1p6a2qKrmFDPpP+Ld0WodSmJd5BV3R6gpg6J/G98k4/0mw4
         eMJkKV++keXjzxpBIm6xMxofRIsNAEJyubJVJ1cxjlbaQWSPoV/9lip99M/EjQrJW1C1
         yyRWq5LV6a6GCSqWyzyxwvoCWKyb7XqCeoc15qWUZq/cmTGlH39vQwKMnhCSxzQWbS4N
         eQvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455288; x=1798060088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XRWaAl99yv+Tx6EYpvgjR6VkqlQmUKM1C+MUBX/AN9I=;
        b=U/vleyQiR2jTR/aTkyX8vZY22NwPKJCKjXuSpL2TkW+Ulnl+9FFPNd1A3dutvpFw9/
         jJUOE8UnRV7BK5MNX5OlC7u0y2umMljuETQO/ZNlu7/9Pfsfq/NyhOFvcoktcyio0ozl
         oqwYi5DkCmssOW3UoZLQUP1BnyQA6/h2IyuqG484KGCDCENi7/KKesIKpRYgO3jMUKdR
         YirajRtCmJ/UFNSxiSUsXwVT2vBdgfN0O5BhPCtimI78pSvPq8eXj+U2nchGxso0gt28
         1smnI6gmHEds8QpJUfpXGjIfrDIFpBr2rEQ7TT8eO/QXIkL8FPHsCdADbmsLC7adLzVy
         pdfg==
X-Gm-Message-State: AB4q+uFdkeio62TWTCJp6GvMPoJmu35Du2cOAgVdMn2+cQ5GGRMkAzeb
	uprR+jz9kegKDQnYiqsXpqmAuOboTd07WhQXnstNnqELpege2CyskLkIhmNc5Du6
X-Gm-Gg: AZFdTZduIEyyVBleG+b2BLeKrZjhBn7fqKJmuzD2qjW21DjvQK2H95BegMzOKikdDvn
	IhHytEVMCGpdFl28FzOJcncPW/ZR/SVZN1B56LsMAKkGZb7YS8k+EJ7VmIE+e3aCbwLisYWz2Nj
	YQELVOCON/sN3gXYn7BigxuhpzDnlwD4bKRiW/YZJQIFzoiiwV83fFnIieoP9AmTGO429gi6wN8
	Ub8zTFWOivuS1+EPWsl++8Q45kCID0DpEWiecp6R/S9X2D7TglE24MpZ/+ZO4BvPrkjNkTRBM+h
	l8QPZ5eJgQriU06X3cf+Pv3Z8BhWp5nd2aXQYPRUJDC5FvdpwG4tN9xJy0vuicAj3TmQ1/CaZPV
	PtlEWEmYijXQvfIbCSLlb9Bq/YaqGHmVG6BMnIhjouT0PCerJIuLkt71qsS+fm3qcL8pVM40bna
	SlK+cNUmZHEeAwm8eXX4EunZadk/KBvGa4kLEwQNuzxB9jiPQaZXxOm0ZgDmqPvkU0Wc9XZ9ma9
	oZW6KGr436c2N2+BnzIkg2Ar4eZwhBdop0V1ntaQRBdQCQRHww2GcxZFjuv1rNZ0j8XT7QCiwsO
	iExHQf8tJiNzs3E4ITyhyBBOLEWFb+43AyoYHwmLdA2SlxetxPpx62mqtz9HIFIUuY38uIpNFnx
	ZlZvlPVJqHL8lxel3qoomtrgggXxTrl1F9G7u/SRZRDMG1WOX0RA2dsfOg5ccCHPWxNfIvnW03S
	NT
X-Received: by 2002:a05:6102:418a:b0:7db:b99e:b7e9 with SMTP id ada2fe7eead31-7dbcfe62741mr2346341137.5.1797455288332;
        Wed, 16 Dec 2026 13:08:08 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a17002fd6asm2119325241.1.2026.12.16.13.08.07
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:08:07 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 3/3] Bluetooth: MGMT: Expire timed discoverability on suspend
Date: Wed, 16 Dec 2026 16:07:56 -0500
Message-ID: <20261216210756.369575-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216210756.369575-1-luiz.dentz@gmail.com>
References: <20261216210756.369575-1-luiz.dentz@gmail.com>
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

Initialize the timer at allocation. Serialize settings changes with
suspend and postpone the address restart if discovery has paused
advertising.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Fixes: 182ee45da083 ("Bluetooth: hci_sync: Rework hci_suspend_notifier")
Assisted-by: OpenCode:gpt-6.3-astra
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci.h      |   1 +
 include/net/bluetooth/hci_core.h |   4 ++
 net/bluetooth/hci_core.c         |   1 +
 net/bluetooth/hci_sync.c         |  51 ++++++++-----
 net/bluetooth/mgmt.c             | 118 ++++++++++++++++++++++---------
 5 files changed, 123 insertions(+), 52 deletions(-)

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
index 41070da03748..128cefdfb3c8 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -556,6 +556,7 @@ struct hci_dev {
 	bool			discovery_paused;
 	int			advertising_old_state;
 	bool			advertising_paused;
+	bool			adv_addr_update;
 
 	struct notifier_block	suspend_notifier;
 	enum suspended_state	suspend_state_next;
@@ -927,6 +928,7 @@ extern struct mutex hci_cb_list_lock;
 	do {								\
 		hci_dev_clear_flag((hdev), HCI_LE_SCAN);		\
 		hci_dev_clear_flag((hdev), HCI_LE_ADV);			\
+		hci_dev_clear_flag((hdev), HCI_DISCOV_UPDATE);		\
 		hci_dev_clear_flag((hdev), HCI_LL_RPA_RESOLUTION);	\
 		hci_dev_clear_flag((hdev), HCI_PERIODIC_INQ);		\
 		hci_dev_clear_flag((hdev), HCI_QUALITY_REPORT);		\
@@ -2609,6 +2611,8 @@ void hci_mgmt_chan_unregister(struct hci_mgmt_chan *c);
 
 void mgmt_fill_version_info(void *ver);
 int mgmt_new_settings(struct hci_dev *hdev);
+void mgmt_expire_discoverable_sync(struct hci_dev *hdev);
+void mgmt_init_discoverable(struct hci_dev *hdev);
 void mgmt_index_added(struct hci_dev *hdev);
 void mgmt_index_removed(struct hci_dev *hdev);
 void mgmt_set_powered_failed(struct hci_dev *hdev, int err);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..aa8fce6c36ba 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -2708,6 +2708,7 @@ struct hci_dev *hci_alloc_dev_priv(int sizeof_priv)
 	INIT_WORK(&hdev->error_reset, hci_error_reset);
 
 	hci_cmd_sync_init(hdev);
+	mgmt_init_discoverable(hdev);
 
 	INIT_DELAYED_WORK(&hdev->power_off, hci_power_off);
 
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index d043f6155f7b..cf4768deb367 100644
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
 
@@ -3035,16 +3024,31 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 	if (ext_adv_capable(hdev)) {
 		u8 ids[U8_MAX];
 		size_t i, n;
+		bool restart = hdev->adv_addr_update &&
+			       hci_dev_test_flag(hdev, HCI_ADVERTISING) &&
+			       !hci_dev_test_flag(hdev, HCI_LE_ADV);
+
+		/* A discoverable timeout during active discovery can change
+		 * the address of the paused global advertising set.
+		 */
+		if (restart) {
+			hci_dev_clear_flag(hdev, HCI_LE_ADV_0);
+			hci_dev_set_flag(hdev, HCI_RPA_EXPIRED);
+			err = hci_start_ext_adv_sync(hdev, 0x00);
+		}
 
 		n = adv_instance_list_copy(hdev, ids);
 
 		/* Call for each tracked instance to be re-enabled */
 		for (i = 0; i < n; i++) {
-			err = hci_enable_ext_advertising_sync(hdev,
-							      ids[i]);
-			if (!err)
+			int ret = hci_enable_ext_advertising_sync(hdev, ids[i]);
+
+			if (!ret)
 				continue;
 
+			if (!err)
+				err = ret;
+
 			/* If the instance cannot be resumed remove it */
 			hci_remove_ext_adv_instance_sync(hdev, ids[i],
 							 NULL);
@@ -3053,7 +3057,7 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 		/* If current advertising instance is set to instance 0x00
 		 * then we need to re-enable it.
 		 */
-		if (hci_dev_test_and_clear_flag(hdev, HCI_LE_ADV_0))
+		if (!restart && hci_dev_test_and_clear_flag(hdev, HCI_LE_ADV_0))
 			err = hci_enable_ext_advertising_sync(hdev, 0x00);
 	} else if (hdev->cur_adv_instance) {
 		/* Schedule for most recent instance to be restarted and begin
@@ -3070,7 +3074,7 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 		err = hci_start_adv_sync(hdev, 0x00);
 	}
 
-	hdev->advertising_paused = false;
+	hdev->adv_addr_update = false;
 
 	return err;
 }
@@ -6290,6 +6294,8 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	flush_work(&hdev->tx_work);
 	flush_work(&hdev->rx_work);
 
+	cancel_delayed_work_sync(&hdev->discov_off);
+	hdev->adv_addr_update = false;
 	if (hdev->discov_timeout > 0) {
 		hdev->discov_timeout = 0;
 		hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
@@ -6889,6 +6895,11 @@ int hci_update_discoverable_sync(struct hci_dev *hdev)
 		 * address in limited privacy mode.
 		 */
 		if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY)) {
+			if (hdev->advertising_paused) {
+				hdev->adv_addr_update = true;
+				return 0;
+			}
+
 			if (ext_adv_capable(hdev))
 				err = hci_start_ext_adv_sync(hdev, 0x00);
 			else
@@ -7268,8 +7279,12 @@ int hci_suspend_sync(struct hci_dev *hdev)
 	if (hdev->suspended)
 		return 0;
 
-	/* Mark device as suspended */
+	/* Block Set Discoverable before cancelling its timer. */
+	hci_dev_lock(hdev);
 	hdev->suspended = true;
+	hci_dev_unlock(hdev);
+
+	mgmt_expire_discoverable_sync(hdev);
 
 	/* Pause discovery if not already stopped */
 	hci_pause_discovery_sync(hdev);
@@ -7386,7 +7401,9 @@ int hci_resume_sync(struct hci_dev *hdev)
 	if (!hdev->suspended)
 		return 0;
 
+	hci_dev_lock(hdev);
 	hdev->suspended = false;
+	hci_dev_unlock(hdev);
 
 	/* Restore event mask */
 	hci_set_event_mask_sync(hdev);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..16a1aed1b08f 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1058,7 +1058,54 @@ static void rpa_expired(struct work_struct *work)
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
+static int apply_discov_timeout(struct hci_dev *hdev)
+{
+	int err;
+
+	if (!hdev_is_powered(hdev) ||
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
+	apply_discov_timeout(hdev);
+}
+
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	if (hdev->suspended)
+		return 0;
+
+	return apply_discov_timeout(hdev);
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1069,22 +1116,19 @@ static void discov_off(struct work_struct *work)
 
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
 
+void mgmt_init_discoverable(struct hci_dev *hdev)
+{
+	INIT_DELAYED_WORK(&hdev->discov_off, discov_off);
+}
+
 static int send_settings_rsp(struct sock *sk, u16 opcode, struct hci_dev *hdev);
 
 /* This function requires the caller holds hdev->lock */
@@ -1236,7 +1280,6 @@ static void mgmt_init_hdev(struct sock *sk, struct hci_dev *hdev)
 
 	BT_INFO("MGMT ver %d.%d", MGMT_VERSION, MGMT_REVISION);
 
-	INIT_DELAYED_WORK(&hdev->discov_off, discov_off);
 	INIT_DELAYED_WORK(&hdev->service_cache, service_cache_off);
 	INIT_DELAYED_WORK(&hdev->rpa_expired, rpa_expired);
 	INIT_DELAYED_WORK(&hdev->mesh_send_done, mesh_send_done);
@@ -1641,7 +1684,8 @@ static void mgmt_set_discoverable_complete(struct hci_dev *hdev, void *data,
 	if (err) {
 		u8 mgmt_err = mgmt_status(err);
 		mgmt_cmd_status(cmd->sk, cmd->hdev->id, cmd->opcode, mgmt_err);
-		hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
+		if (err != -EBUSY)
+			hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
 		goto done;
 	}
 
@@ -1661,8 +1705,30 @@ static void mgmt_set_discoverable_complete(struct hci_dev *hdev, void *data,
 
 static int set_discoverable_sync(struct hci_dev *hdev, void *data)
 {
-	if (!mgmt_pending_listed(hdev, data))
+	struct mgmt_pending_cmd *cmd = data;
+	struct mgmt_cp_set_discoverable cp;
+
+	mutex_lock(&hdev->mgmt_pending_lock);
+	if (!__mgmt_pending_listed(hdev, cmd)) {
+		mutex_unlock(&hdev->mgmt_pending_lock);
 		return -ECANCELED;
+	}
+
+	memcpy(&cp, cmd->param, sizeof(cp));
+	mutex_unlock(&hdev->mgmt_pending_lock);
+
+	/* Suspend may have overtaken the queued command. Only change the
+	 * settings once serialized with suspend by the request lock.
+	 */
+	if (hdev->suspended || hdev->advertising_paused)
+		return -EBUSY;
+
+	hci_dev_lock(hdev);
+	cancel_delayed_work(&hdev->discov_off);
+	hdev->discov_timeout = le16_to_cpu(cp.timeout);
+	assign_bit(HCI_DISCOVERABLE, hdev->dev_flags, cp.val);
+	assign_bit(HCI_LIMITED_DISCOVERABLE, hdev->dev_flags, cp.val == 0x02);
+	hci_dev_unlock(hdev);
 
 	BT_DBG("%s", hdev->name);
 
@@ -1719,7 +1785,7 @@ static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto failed;
 	}
 
-	if (hdev->advertising_paused) {
+	if (hdev->suspended || hdev->advertising_paused) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_SET_DISCOVERABLE,
 				      MGMT_STATUS_BUSY);
 		goto failed;
@@ -1773,24 +1839,6 @@ static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto failed;
 	}
 
-	/* Cancel any potential discoverable timeout that might be
-	 * still active and store new timeout value. The arming of
-	 * the timeout happens in the complete handler.
-	 */
-	cancel_delayed_work(&hdev->discov_off);
-	hdev->discov_timeout = timeout;
-
-	if (cp->val)
-		hci_dev_set_flag(hdev, HCI_DISCOVERABLE);
-	else
-		hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
-
-	/* Limited discoverable mode */
-	if (cp->val == 0x02)
-		hci_dev_set_flag(hdev, HCI_LIMITED_DISCOVERABLE);
-	else
-		hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
-
 	err = hci_cmd_sync_queue(hdev, set_discoverable_sync, cmd,
 				 mgmt_set_discoverable_complete);
 
-- 
2.56.1

