Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524261;
	b=Vb3v2dfpjTZ7gkza6iKZ3Q9+eiwYp8fHfWv4yV5S3c94/X0v20hZRmZ/HdT9ymJ2gIwA
	 vWWizOp5Kl8CnayRuT5YIwsVDgwKnqfdVx8YKTAQeGlf/sy8EJPgdf64GXeK7RYXBq4YC
	 NP41LUXSb2/12sMxnqy+NIeociMft8cVo+9+iqawFYKgr12ds2ZobuHQbVWCEgAA6cNuh
	 1HhNuE2tIs12A18Yv6ljb388x8mBYrSpJ9pzFq1J28shCOTsTRuACVXnUlWNVUZgoDbjK
	 FDDFSk92HvcmavAt2x0hAfuuL0aNvI061uYblUUeNHe3M7yl/TxPG3dPjgNnFLoY30w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CoIfwd3+FpEJqtL27DaGDFYx7y6Xl4I6ERCEU6K/7L8=;
	b=jSS/qxRCO2VQPA8uIWmeIekYDQ43vgcsXqlUYI/w/iCd4zipFbGrWkTfhTNOTJ7ooZfh
	 EqhRJW+idl7NxVw1gbRCFInNbQXGoUL9C+19H1uL5deS5K2+VzbBXsf9MX+lycEM4D2ba
	 102zGHKyAyfTiGDLr+TuUTwa7SbbIZ0/S4c1p0bwY+nZwaTxFUKXjRjf+rEU7Z2R0p2HW
	 HVZJnDziyJe+sKUM+Y8YlCyitHSsX0wTl9L8TN9VUSKkPb2/Xs74aQYKzmlU5qAZajuTo
	 dmQjarBS9ImNxEAP8jzyJWiM+rCWKzXk8tlX9bdmiAwZg7vP6LKq8ZrL4sQ7BsPVqBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEIddee4;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A74606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A74606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEIddee4
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f02470d653so281159e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524260; x=1798129060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CoIfwd3+FpEJqtL27DaGDFYx7y6Xl4I6ERCEU6K/7L8=;
        b=vEIddee4qbOrdZWCO2wevjfn1NYGtxvWeBu2qv7qw/hUp/I7j17uQY6coR1y8jmbb+
         KlUAOpJKDPoMPqntMf8psJuJGm3AFR367GykBAWitZ/zTHAhq5b6OF6zKldEr+oXYjyo
         mTok10/MVLrcq+g31x8Y8O7tB7c8I2Xrrnu+blrF8xHe2bSQjQIDOlLhgPNaEAx+dAMl
         u4sWGpCwbo5viUMeGet7omfLKpDFJcp4B4nNQIy4lP2jf0Aew1IySzoYLEyDfVgiKu5G
         raPacZymg716QtAb83qcyjQXzEtCG91Ryj4VNkuksxqH7uA3CDGDdorH4IkGYLCRI+1R
         Rrgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524260; x=1798129060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CoIfwd3+FpEJqtL27DaGDFYx7y6Xl4I6ERCEU6K/7L8=;
        b=UmGS0zCsRorjEF2Q41dfakc1PADvkHFuAxAozybaSBKMilcYqvMS1AMybwa06vVauT
         l2uePpRNwXTiJC8aKXCURmGle5PH/FWf86DBJ3gJuAaVePDQj+mb4PELhiwrdIQQrgFG
         ++Ct2ALXmWdMta/Ow24QMfEB2SPasGWRUZlOEsaE4XqImeeleFvx/LXBYFmpsagKypj5
         fGYWXXrdjrUDy9M1liYNhIew+TIskW+WxsJKPJNsdB8rJWaoskXmR4wPRV/MsRl4YPtS
         sPplNEHNvBMnoHZvMoVCMt5Gep2eTKEzqOVFqHrAyRaAmOEAN+ttLjcjeZTH72BAuFcZ
         dj7g==
X-Gm-Message-State: AB4q+uEkhj386FZekI5ILkwVOZrYfaB+k75d8xSceOrpzOHRKAHq/ptL
	/kmsXhmHqWXMkegMp85eufRpI4yChRs4MCMOPnItjdN6ifO4Y03qQjvRaUXuVOEVDNg=
X-Gm-Gg: AZFdTZe8YwSHeI4Ds2sZPWjbnQ0kYNiAZspbAkhuKVYlzCB0q8rZObXtmJoWpoFaasE
	Apd5Br/fipKaGEon8gDxHcvANdvhk02cLpoU+V3N04xmYcwvr1banCvAvHxjswjZ+fRZimnLafU
	DjABg7ICRtBgMvWHWqoxqSgF7qs+dCdy3hJadp8vgrVFT3ukw/mnGmbXE7gmm4H0V3n/5uQbGPo
	pZ5k471Y8pFqY8PhlvDemh0EmFW0eDXR7wEb9sCpN1GtEh27ODzSEtg4K8jKI2RYhoBtAuarF6Q
	d5T0NFTvY3jTry4uUvlYuPkCRmylPJlFkHH5bHUKvG+RjthuEKi0YZdSO1IbPdKMFiacRWRi13g
	0cw6ZvvbOyHZps4ZCrn4KacDIac3m6MqfZv1ydQsLnrnQ2+83vQfL6gGY9oE9pXQAHx2Kkufd29
	xXtddyzt5zSld9/MnP3k1J154XC65Q34l7ix0b7558zZ1LxYuIf+kLVba/d1pqwzmruyIBzbCO4
	Ta8xW7HewHbhuzQIR0qvhITluMMz+AWt08/jE2R8Ohlwblm3Yae0h+SoT6KOZild7QONUehIqcy
	EVyqWXn5oJR+AP4+joJezpPFCGCCpsAud8/lRlqHs7dnTLLRb+5kFz4xcy9qVdWYobdetuHrdZ1
	Lit+Sem/D1ozKeEEwCQvzLPhedb5fp11a+NUOb+yvdX+moEcGQp9ePdEnxafvU8m0+CyTZXkwBn
	is
X-Received: by 2002:a05:6122:6984:b0:5f0:4195:1677 with SMTP id 71dfb90a1353d-5f1bfb7a10emr1004219e0c.16.1797524259976;
        Thu, 17 Dec 2026 08:17:39 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b42d38ecsm1374115e0c.5.2026.12.17.08.17.39
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:17:39 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 1/1] Bluetooth: MGMT: Expire timed discoverability on suspend
Date: Thu, 17 Dec 2026 11:17:29 -0500
Message-ID: <20261217161729.753473-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217161729.753473-1-luiz.dentz@gmail.com>
References: <20261217161729.753473-1-luiz.dentz@gmail.com>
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

Use the applied settings to build advertising data. A pending command
can still be rejected by suspend. Keep the old timer and any pending
expiry until the controller accepts the new mode. Restore the previous
flags and timeout on failure so a retry still programs the controller.

Restore the global advertising set only if it was active before the
pause. Program its random address before enabling other sets, which
would defer the address change. In limited privacy mode, invalidate
the cached RPA on both immediate and deferred advertising restarts.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Fixes: 182ee45da083 ("Bluetooth: hci_sync: Rework hci_suspend_notifier")
Assisted-by: OpenCode:gpt-6.3-astra
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci.h      |   1 +
 include/net/bluetooth/hci_core.h |   4 +
 net/bluetooth/hci_core.c         |   1 +
 net/bluetooth/hci_sync.c         |  75 +++++++++-----
 net/bluetooth/mgmt.c             | 163 +++++++++++++++++++++----------
 5 files changed, 169 insertions(+), 75 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 50ba26f77b34..e9f86731aece 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -464,6 +464,7 @@ enum {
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
index 39db36bdf00c..abe254b9b3e5 100644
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
 
@@ -3032,29 +3021,50 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 
 	bt_dev_dbg(hdev, "Resuming advertising instances");
 
+	/* A discoverable timeout while paused can leave the identity
+	 * address programmed even though the cached RPA is still valid.
+	 */
+	if (hdev->adv_addr_update)
+		hci_dev_set_flag(hdev, HCI_RPA_EXPIRED);
+
 	if (ext_adv_capable(hdev)) {
+		bool global = hci_dev_test_and_clear_flag(hdev, HCI_LE_ADV_0);
 		u8 ids[U8_MAX];
 		size_t i, n;
 
+		/* Program the global random address before enabling other
+		 * sets, since HCI_LE_ADV would defer LE Set Random Address.
+		 */
+		if (global) {
+			if (hdev->adv_addr_update)
+				err = hci_start_ext_adv_sync(hdev, 0x00);
+			else
+				err = hci_enable_ext_advertising_sync(hdev, 0x00);
+		}
+
 		n = adv_instance_list_copy(hdev, ids);
 
 		/* Call for each tracked instance to be re-enabled */
 		for (i = 0; i < n; i++) {
-			err = hci_enable_ext_advertising_sync(hdev,
-							      ids[i]);
-			if (!err)
+			int ret;
+
+			/* Instance 1 shares handle 0 with global advertising
+			 * on controllers supporting only one set.
+			 */
+			if (global && hdev->le_num_of_adv_sets == 1 && ids[i] == 1)
+				continue;
+
+			ret = hci_enable_ext_advertising_sync(hdev, ids[i]);
+			if (!ret)
 				continue;
 
+			if (!err)
+				err = ret;
+
 			/* If the instance cannot be resumed remove it */
 			hci_remove_ext_adv_instance_sync(hdev, ids[i],
 							 NULL);
 		}
-
-		/* If current advertising instance is set to instance 0x00
-		 * then we need to re-enable it.
-		 */
-		if (hci_dev_test_and_clear_flag(hdev, HCI_LE_ADV_0))
-			err = hci_enable_ext_advertising_sync(hdev, 0x00);
 	} else if (hdev->cur_adv_instance) {
 		/* Schedule for most recent instance to be restarted and begin
 		 * the software rotation loop
@@ -3070,7 +3080,7 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 		err = hci_start_adv_sync(hdev, 0x00);
 	}
 
-	hdev->advertising_paused = false;
+	hdev->adv_addr_update = false;
 
 	return err;
 }
@@ -6290,6 +6300,8 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	flush_work(&hdev->tx_work);
 	flush_work(&hdev->rx_work);
 
+	cancel_delayed_work_sync(&hdev->discov_off);
+	hdev->adv_addr_update = false;
 	if (hdev->discov_timeout > 0) {
 		hdev->discov_timeout = 0;
 		hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
@@ -6889,6 +6901,13 @@ int hci_update_discoverable_sync(struct hci_dev *hdev)
 		 * address in limited privacy mode.
 		 */
 		if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY)) {
+			if (hdev->advertising_paused) {
+				hdev->adv_addr_update = true;
+				return 0;
+			}
+
+			/* The identity address may have replaced a valid RPA. */
+			hci_dev_set_flag(hdev, HCI_RPA_EXPIRED);
 			if (ext_adv_capable(hdev))
 				err = hci_start_ext_adv_sync(hdev, 0x00);
 			else
@@ -6901,6 +6920,12 @@ int hci_update_discoverable_sync(struct hci_dev *hdev)
 
 static int update_discoverable_sync(struct hci_dev *hdev, void *data)
 {
+	if (hdev->suspended) {
+		if (hdev->advertising_paused)
+			hdev->adv_addr_update = true;
+		return 0;
+	}
+
 	return hci_update_discoverable_sync(hdev);
 }
 
@@ -7268,8 +7293,12 @@ int hci_suspend_sync(struct hci_dev *hdev)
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
@@ -7386,7 +7415,9 @@ int hci_resume_sync(struct hci_dev *hdev)
 	if (!hdev->suspended)
 		return 0;
 
+	hci_dev_lock(hdev);
 	hdev->suspended = false;
+	hci_dev_unlock(hdev);
 
 	/* Restore event mask */
 	hci_set_event_mask_sync(hdev);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..569051042005 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -973,24 +973,13 @@ static struct mgmt_pending_cmd *pending_find(u16 opcode, struct hci_dev *hdev)
 
 u8 mgmt_get_adv_discov_flags(struct hci_dev *hdev)
 {
-	struct mgmt_pending_cmd *cmd;
-
-	/* If there's a pending mgmt command the flags will not yet have
-	 * their final values, so check for this first.
+	/* set_discoverable_sync() updates the flags before programming AD.
+	 * A queued command may still be rejected when suspend takes over.
 	 */
-	cmd = pending_find(MGMT_OP_SET_DISCOVERABLE, hdev);
-	if (cmd) {
-		struct mgmt_mode *cp = cmd->param;
-		if (cp->val == 0x01)
-			return LE_AD_GENERAL;
-		else if (cp->val == 0x02)
-			return LE_AD_LIMITED;
-	} else {
-		if (hci_dev_test_flag(hdev, HCI_LIMITED_DISCOVERABLE))
-			return LE_AD_LIMITED;
-		else if (hci_dev_test_flag(hdev, HCI_DISCOVERABLE))
-			return LE_AD_GENERAL;
-	}
+	if (hci_dev_test_flag(hdev, HCI_LIMITED_DISCOVERABLE))
+		return LE_AD_LIMITED;
+	if (hci_dev_test_flag(hdev, HCI_DISCOVERABLE))
+		return LE_AD_GENERAL;
 
 	return 0;
 }
@@ -1058,7 +1047,54 @@ static void rpa_expired(struct work_struct *work)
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
@@ -1069,22 +1105,19 @@ static void discov_off(struct work_struct *work)
 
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
@@ -1236,7 +1269,6 @@ static void mgmt_init_hdev(struct sock *sk, struct hci_dev *hdev)
 
 	BT_INFO("MGMT ver %d.%d", MGMT_VERSION, MGMT_REVISION);
 
-	INIT_DELAYED_WORK(&hdev->discov_off, discov_off);
 	INIT_DELAYED_WORK(&hdev->service_cache, service_cache_off);
 	INIT_DELAYED_WORK(&hdev->rpa_expired, rpa_expired);
 	INIT_DELAYED_WORK(&hdev->mesh_send_done, mesh_send_done);
@@ -1641,7 +1673,6 @@ static void mgmt_set_discoverable_complete(struct hci_dev *hdev, void *data,
 	if (err) {
 		u8 mgmt_err = mgmt_status(err);
 		mgmt_cmd_status(cmd->sk, cmd->hdev->id, cmd->opcode, mgmt_err);
-		hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
 		goto done;
 	}
 
@@ -1661,12 +1692,56 @@ static void mgmt_set_discoverable_complete(struct hci_dev *hdev, void *data,
 
 static int set_discoverable_sync(struct hci_dev *hdev, void *data)
 {
-	if (!mgmt_pending_listed(hdev, data))
+	struct mgmt_pending_cmd *cmd = data;
+	struct mgmt_cp_set_discoverable cp;
+	bool discoverable, limited;
+	u16 timeout;
+	int err;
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
+	discoverable = hci_dev_test_flag(hdev, HCI_DISCOVERABLE);
+	limited = hci_dev_test_flag(hdev, HCI_LIMITED_DISCOVERABLE);
+	timeout = hdev->discov_timeout;
+	assign_bit(HCI_DISCOVERABLE, hdev->dev_flags, cp.val);
+	assign_bit(HCI_LIMITED_DISCOVERABLE, hdev->dev_flags, cp.val == 0x02);
+	hci_dev_unlock(hdev);
 
 	BT_DBG("%s", hdev->name);
 
-	return hci_update_discoverable_sync(hdev);
+	err = hci_update_discoverable_sync(hdev);
+
+	/* discov_off runs on the same ordered request workqueue. Keep its
+	 * original deadline and any queued expiry until the change succeeds.
+	 */
+	hci_dev_lock(hdev);
+	if (err) {
+		assign_bit(HCI_DISCOVERABLE, hdev->dev_flags, discoverable);
+		assign_bit(HCI_LIMITED_DISCOVERABLE, hdev->dev_flags, limited);
+		/* A failed Write Scan Enable clears the timeout. */
+		hdev->discov_timeout = timeout;
+	} else {
+		cancel_delayed_work(&hdev->discov_off);
+		hci_dev_clear_flag(hdev, HCI_DISCOV_UPDATE);
+		hdev->discov_timeout = le16_to_cpu(cp.timeout);
+	}
+	hci_dev_unlock(hdev);
+
+	return err;
 }
 
 static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
@@ -1719,7 +1794,7 @@ static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto failed;
 	}
 
-	if (hdev->advertising_paused) {
+	if (hdev->suspended || hdev->advertising_paused) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_SET_DISCOVERABLE,
 				      MGMT_STATUS_BUSY);
 		goto failed;
@@ -1773,24 +1848,6 @@ static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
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

