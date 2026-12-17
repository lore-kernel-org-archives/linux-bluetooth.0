Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528818;
	b=FFWCGwh3rqYbHowcQVELvTPpLbCpS+DBp0j5QjSKI8v0AcCylPoXEldTQhkPEUKMCJYw
	 PyNeYRxCGTsy+EsZ2Jn7ixFPyhetqittz7l08xYA5H504s4hKCqPC1QIKUqtKTW473zuJ
	 h5lLJ6cgQhll/5E+oBCX6u7K/cw6igvdz1FAd/Tbc59jm+d/8tCiK5kO0PvA6mmQdHKtL
	 0H0pU576Sl58UhDwy2mJhtd/NKtZGelXTi91SM4eWmSwU2kAiAhp10uhdeLGzYjsf5hhz
	 zwKfhj+I8C+WdL4b5KcaX33Y+sOeFn6VLDMKY1Bhkpll3ojB/TyaJMMJSGJzNRCeFMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gV6J5GwBEdRetvaGcg0GdoHSs1VsSnR1RaQ1rmEBQg4=;
	b=uOr5hGTcX4+k+ewIR9uG1sQWVzTurUXg8azZR2oRvfVWWRgAl1yWBCqorS5ffp8q/bMy
	 e9nsXWVtyhYLR0K8PygiTUXSQxWoEURfQMIp4TqDxZZKI5yQAOn+oyAL0Lp6yKoeXuZWe
	 20RfKYxoHn+lfT5wnevKdfYmv6zue6puiMDgx9OpTCA23kQJWVx9IYBxVVhYcx0m0va5G
	 KUoIaSF16Urg0j/yvMe90Fal6lUWxnCBfQolgY8qPeETJgYEcc/JkDJZUR5/z+LzBKUbJ
	 iO0ZuQeOE3ChPQzvj9aAdyAzUBlgpgFhJPk6NP0R9zfUKOuxmFRU30/b5Hp1oeZQu4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPBZxuyq;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596C5606A336
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPBZxuyq
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso613016e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528814; x=1798133614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gV6J5GwBEdRetvaGcg0GdoHSs1VsSnR1RaQ1rmEBQg4=;
        b=zPBZxuyqb/ODm1q8lFOO4SemARIBH/1qhk4RQI29xz08WAWm5xcsnEaTrXj9FcwzQu
         53NwcqWCf+ctV/l3bhFGme2UU323bzo915Dmslr+4aRiLvHWPUcSqLXJ1WbuSkmSd5k1
         W549SBFJA9hqgoMiYQ69QvrxSuvMlPudsXCKYoHm4EoyM77W9CR4G2jQcVq2hN83Rpwn
         DUhykYiIVvDCrTxGSRuO5EwZcUDk1V1dFjHJuqEwHbUWcyhPnX5aPyZXEXBPbKGuNaUD
         vp1whDBdHGQgaZrkoLrpvUxtwX2L78YYQ0o/m1cIBc4pdTES6Zje9+Q1VbjtSUC61bHD
         BHrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528814; x=1798133614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gV6J5GwBEdRetvaGcg0GdoHSs1VsSnR1RaQ1rmEBQg4=;
        b=SbM4cfQ/BULAv8jJbvdtV2RLHzzjJSUtB8Sf5JnXuFsYGP/BjyvhpDAHBPLIg2OxwB
         CA1skIxbPdiVirpIQCT/RkhbL7LpDHJW6XS8JvZM2r+pTNV+zytSRgUiygU7zii6Bu4Z
         LGrYpc2rlHkBGoRG1B11ZylSfQ1RA+Sxa6Ac2NmH8/IlcKXAB87Jcy9dDjBm8qDVwJzr
         rTgmRt3Bx7LKvNoJNpNlOcBb9mvm9F8qV1aPUk3qy4JX/UOM/fet9YNbiDBBL/Ynz8J6
         l++hzRBtQvzUtzXQ8PWVYDsuW6kguWSIavmfcYpClGFndvTlvm6CREQfSLztlrOPi5gb
         mopA==
X-Gm-Message-State: AB4q+uFDr0OFsHc16Gv5GbLKOUjzn8KNOvC48BAHSrCs5ryvtzCD4H/2
	uuWIROnnkcIEx2drdUJNyf9N5YbmtDDgPyNG1R4EE2ewWQ/h5pvIUzUPVBYjTY+w8js=
X-Gm-Gg: AZFdTZcGiLgoqR/81utHC2FiK88JFYthO31gB235L0YaqujPq2ith0P17dTpvPceqqP
	K8WxgAljAHi+oFgD1znKTtfkKPMKKlSsdwAzWXSiUrRmsug0Iu3W+GUr2h1utBbS4sBuTeZ3vTq
	bo+0ABMttUN6EQUZ16IYGZZNLfm6utupPZIXvl0udis7hmJacVtO9Altal73l2RzI7+llByEU1a
	64Tdph+ArbGoNyj1gJb4ckuNPcInOTaRPjbjtvOPCbEy6QzAg9MiFk6d4Okrdnj8PApBFZIg9rP
	Ktn6LU++PzDQnWshjIlxA/SV0lbJEfJ0dYQnLxiqNKi/oa+xQd8ScW/WmJ/FJ6lHXyBevcJHVjs
	WNqq931M7xv1ujAL7LhKAYgBURD0OWxADObJ180cCky2taW3RCvtLKaHTFMUKnPOk3UENJy87h+
	Ck8ggCyZdGB8MQF/b1K1O0mGycBFy9HF4FDV/HOCkOVJKKsDUMNQznxqCjNOj4k4oJhBB7SCI2v
	EdYTO/i2fPPdIWteF2+VUfGoamjX80+KKPG4B0fOyjUUkwHtQaWL3Cv6bY3CHVoygqNJ/vRBT8g
	8LURZo6kXn5dg2lNS02sSXoLpEVtA9ZbHwsAKtwZ/pkt5EUTgcEsUK1Z4li00ksxV3IHgxcSimw
	KIQfeMzX7QDvbWQgPZ7LTSV13P2yGuxhUnauKZLuLzoc+f1E/rKWFve9cMYr9Yg5bjnNceW0wQz
	OT
X-Received: by 2002:a05:6122:220a:b0:5ea:d2fa:c2e6 with SMTP id 71dfb90a1353d-5f1bfccdf64mr1523105e0c.14.1797528813876;
        Thu, 17 Dec 2026 09:33:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b2e2307esm1538234e0c.15.2026.12.17.09.33.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:33:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v5 1/1] Bluetooth: MGMT: Expire timed discoverability on suspend
Date: Thu, 17 Dec 2026 12:33:23 -0500
Message-ID: <20261217173323.914199-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173323.914199-1-luiz.dentz@gmail.com>
References: <20261217173323.914199-1-luiz.dentz@gmail.com>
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
suspend and close. Cancel the timer outside the device lock since the
timeout worker takes the same lock.

Use the applied settings to build advertising data. A pending command
can still be rejected by suspend. Keep the old timer and any pending
expiry until the controller accepts the new mode. Restore the previous
flags and timeout on failure and reapply them to the controller. A
failed class change, for example, can leave Inquiry Scan enabled.
Keep the update pending if rollback fails or suspend interrupts it.

Restore the global advertising set only if it was active before the
pause. Program its random address before enabling other sets, which
would defer the address change. In limited privacy mode, invalidate
the cached RPA on both immediate and deferred advertising restarts.
Remember an address change interrupted by suspend even if the device
has not paused advertising yet.

Keep handle zero current after restoring the other sets. When the
global RPA expires, pause the active sets so LE Set Random Address
can update the shared address and rearm the rotation timer.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Fixes: 182ee45da083 ("Bluetooth: hci_sync: Rework hci_suspend_notifier")
Assisted-by: OpenCode:gpt-6.3-astra
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci.h      |   1 +
 include/net/bluetooth/hci_core.h |   4 +
 include/net/bluetooth/hci_sync.h |   1 +
 net/bluetooth/hci_core.c         |   1 +
 net/bluetooth/hci_sync.c         | 153 +++++++++++++++++++-----
 net/bluetooth/mgmt.c             | 199 +++++++++++++++++++++----------
 6 files changed, 263 insertions(+), 96 deletions(-)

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
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index eab827dfa829..276b0eb143d4 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -109,6 +109,7 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 
 int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance);
 int hci_start_ext_adv_sync(struct hci_dev *hdev, u8 instance);
+int hci_update_adv_addr_sync(struct hci_dev *hdev);
 int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance);
 int hci_enable_advertising_sync(struct hci_dev *hdev);
 int hci_enable_advertising(struct hci_dev *hdev);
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
index 39db36bdf00c..c6d90c29b2ff 100644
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
 
@@ -2999,15 +2988,18 @@ static int hci_pause_advertising_sync(struct hci_dev *hdev)
  * There are at most U8_MAX instances, with identifiers 1..U8_MAX.
  * Callers can then wait for commands without retaining list pointers.
  */
-static size_t adv_instance_list_copy(struct hci_dev *hdev, u8 *ids)
+static size_t adv_instance_list_copy(struct hci_dev *hdev, u8 *ids,
+				     bool enabled_only)
 {
 	struct adv_info *adv;
 	size_t n = 0;
 
 	hci_dev_lock(hdev);
 
-	list_for_each_entry(adv, &hdev->adv_instances, list)
-		ids[n++] = adv->instance;
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (!enabled_only || adv->enabled)
+			ids[n++] = adv->instance;
+	}
 
 	hci_dev_unlock(hdev);
 
@@ -3032,29 +3024,56 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 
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
 
-		n = adv_instance_list_copy(hdev, ids);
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
+		n = adv_instance_list_copy(hdev, ids, false);
 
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
 				continue;
 
+			ret = hci_enable_ext_advertising_sync(hdev, ids[i]);
+			if (!ret)
+				continue;
+
+			if (!err)
+				err = ret;
+
 			/* If the instance cannot be resumed remove it */
 			hci_remove_ext_adv_instance_sync(hdev, ids[i],
 							 NULL);
 		}
 
-		/* If current advertising instance is set to instance 0x00
-		 * then we need to re-enable it.
+		/* Enabling each set records its owner for Command Complete.
+		 * Keep the global set current once all enables have finished.
 		 */
-		if (hci_dev_test_and_clear_flag(hdev, HCI_LE_ADV_0))
-			err = hci_enable_ext_advertising_sync(hdev, 0x00);
+		if (global && hci_dev_test_flag(hdev, HCI_LE_ADV_0))
+			hdev->cur_adv_instance = 0x00;
 	} else if (hdev->cur_adv_instance) {
 		/* Schedule for most recent instance to be restarted and begin
 		 * the software rotation loop
@@ -3070,7 +3089,53 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 		err = hci_start_adv_sync(hdev, 0x00);
 	}
 
-	hdev->advertising_paused = false;
+	hdev->adv_addr_update = false;
+
+	return err;
+}
+
+/* Refresh the global advertising address, including the random address
+ * shared with scanning. LE Set Random Address requires all sets disabled.
+ */
+int hci_update_adv_addr_sync(struct hci_dev *hdev)
+{
+	u8 ids[U8_MAX];
+	size_t i, n;
+	int err;
+
+	hci_dev_set_flag(hdev, HCI_RPA_EXPIRED);
+	if (hdev->advertising_paused) {
+		hdev->adv_addr_update = true;
+		return 0;
+	}
+
+	if (!ext_adv_capable(hdev))
+		return hci_enable_advertising_sync(hdev);
+
+	/* The single set belongs to global advertising, not instance 1. */
+	if (hdev->le_num_of_adv_sets == 1)
+		return hci_start_ext_adv_sync(hdev, 0x00);
+
+	/* Do not restart inactive instances when rotating the global RPA. */
+	n = adv_instance_list_copy(hdev, ids, true);
+	if (!n)
+		return hci_start_ext_adv_sync(hdev, 0x00);
+
+	err = hci_disable_advertising_sync(hdev);
+	if (err)
+		return err;
+
+	hci_dev_clear_flag(hdev, HCI_LE_ADV_0);
+	err = hci_start_ext_adv_sync(hdev, 0x00);
+	for (i = 0; i < n; i++) {
+		int ret = hci_enable_ext_advertising_sync(hdev, ids[i]);
+
+		if (!err)
+			err = ret;
+	}
+
+	if (hci_dev_test_flag(hdev, HCI_LE_ADV_0))
+		hdev->cur_adv_instance = 0x00;
 
 	return err;
 }
@@ -3922,7 +3987,7 @@ static int hci_powered_update_adv_sync(struct hci_dev *hdev)
 			hci_enable_advertising_sync(hdev);
 	}
 
-	n = adv_instance_list_copy(hdev, ids);
+	n = adv_instance_list_copy(hdev, ids, false);
 
 	/* Call for each tracked instance to be scheduled */
 	for (i = 0; i < n; i++)
@@ -6290,11 +6355,18 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	flush_work(&hdev->tx_work);
 	flush_work(&hdev->rx_work);
 
+	/* Wait for a timeout-only Set Discoverable which saw HCI_UP.
+	 * Its timer must be cancelled outside the lock taken by discov_off.
+	 */
+	hci_dev_lock(hdev);
+	hdev->adv_addr_update = false;
 	if (hdev->discov_timeout > 0) {
 		hdev->discov_timeout = 0;
 		hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
 		hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
 	}
+	hci_dev_unlock(hdev);
+	cancel_delayed_work_sync(&hdev->discov_off);
 
 	if (hci_dev_test_and_clear_flag(hdev, HCI_SERVICE_CACHE))
 		cancel_delayed_work(&hdev->service_cache);
@@ -6888,12 +6960,8 @@ int hci_update_discoverable_sync(struct hci_dev *hdev)
 		/* Discoverable mode affects the local advertising
 		 * address in limited privacy mode.
 		 */
-		if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY)) {
-			if (ext_adv_capable(hdev))
-				err = hci_start_ext_adv_sync(hdev, 0x00);
-			else
-				err = hci_enable_advertising_sync(hdev);
-		}
+		if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY))
+			err = hci_update_adv_addr_sync(hdev);
 	}
 
 	return err;
@@ -6901,7 +6969,22 @@ int hci_update_discoverable_sync(struct hci_dev *hdev)
 
 static int update_discoverable_sync(struct hci_dev *hdev, void *data)
 {
-	return hci_update_discoverable_sync(hdev);
+	int err = 0;
+
+	if (!hdev->suspended) {
+		err = hci_update_discoverable_sync(hdev);
+		if (err != -EHOSTDOWN)
+			return err;
+	}
+
+	/* Suspend can interrupt a bondable change before advertising is
+	 * paused. Refresh on resume or on the next advertising start.
+	 */
+	hci_dev_set_flag(hdev, HCI_RPA_EXPIRED);
+	if (hdev->advertising_paused || hci_dev_test_flag(hdev, HCI_LE_ADV))
+		hdev->adv_addr_update = true;
+
+	return err;
 }
 
 int hci_update_discoverable(struct hci_dev *hdev)
@@ -7268,8 +7351,12 @@ int hci_suspend_sync(struct hci_dev *hdev)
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
@@ -7386,7 +7473,9 @@ int hci_resume_sync(struct hci_dev *hdev)
 	if (!hdev->suspended)
 		return 0;
 
+	hci_dev_lock(hdev);
 	hdev->suspended = false;
+	hci_dev_unlock(hdev);
 
 	/* Restore event mask */
 	hci_set_event_mask_sync(hdev);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..f7835a4ee11d 100644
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
@@ -1033,14 +1022,17 @@ static void service_cache_off(struct work_struct *work)
 
 static int rpa_expired_sync(struct hci_dev *hdev, void *data)
 {
-	/* The generation of a new RPA and programming it into the
-	 * controller happens in the hci_req_enable_advertising()
-	 * function.
-	 */
-	if (ext_adv_capable(hdev))
-		return hci_start_ext_adv_sync(hdev, hdev->cur_adv_instance);
-	else
-		return hci_enable_advertising_sync(hdev);
+	if (!hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
+	    !hci_dev_test_flag(hdev, HCI_RPA_EXPIRED))
+		return 0;
+
+	if (hdev->suspended && !hdev->advertising_paused)
+		return 0;
+
+	if (ext_adv_capable(hdev) && !hci_dev_test_flag(hdev, HCI_LE_ADV_0))
+		return 0;
+
+	return hci_update_adv_addr_sync(hdev);
 }
 
 static void rpa_expired(struct work_struct *work)
@@ -1058,7 +1050,54 @@ static void rpa_expired(struct work_struct *work)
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
+static int apply_discov_update(struct hci_dev *hdev)
+{
+	int err;
+
+	if (!hdev_is_powered(hdev) ||
+	    !hci_dev_test_and_clear_flag(hdev, HCI_DISCOV_UPDATE))
+		return 0;
+
+	err = hci_update_discoverable_sync(hdev);
+	if (err)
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
+	apply_discov_update(hdev);
+}
+
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	if (hdev->suspended)
+		return 0;
+
+	return apply_discov_update(hdev);
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1069,22 +1108,19 @@ static void discov_off(struct work_struct *work)
 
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
@@ -1236,7 +1272,6 @@ static void mgmt_init_hdev(struct sock *sk, struct hci_dev *hdev)
 
 	BT_INFO("MGMT ver %d.%d", MGMT_VERSION, MGMT_REVISION);
 
-	INIT_DELAYED_WORK(&hdev->discov_off, discov_off);
 	INIT_DELAYED_WORK(&hdev->service_cache, service_cache_off);
 	INIT_DELAYED_WORK(&hdev->rpa_expired, rpa_expired);
 	INIT_DELAYED_WORK(&hdev->mesh_send_done, mesh_send_done);
@@ -1641,7 +1676,6 @@ static void mgmt_set_discoverable_complete(struct hci_dev *hdev, void *data,
 	if (err) {
 		u8 mgmt_err = mgmt_status(err);
 		mgmt_cmd_status(cmd->sk, cmd->hdev->id, cmd->opcode, mgmt_err);
-		hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
 		goto done;
 	}
 
@@ -1661,12 +1695,66 @@ static void mgmt_set_discoverable_complete(struct hci_dev *hdev, void *data,
 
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
+		hci_dev_set_flag(hdev, HCI_DISCOV_UPDATE);
+	} else {
+		cancel_delayed_work(&hdev->discov_off);
+		hci_dev_clear_flag(hdev, HCI_DISCOV_UPDATE);
+		hdev->discov_timeout = le16_to_cpu(cp.timeout);
+	}
+	hci_dev_unlock(hdev);
+
+	/* Earlier commands may have succeeded before a later one failed.
+	 * Restore the controller too, or let suspend finish the update.
+	 */
+	if (err && err != -EHOSTDOWN && apply_discov_update(hdev)) {
+		hci_dev_lock(hdev);
+		hdev->discov_timeout = timeout;
+		hci_dev_unlock(hdev);
+	}
+
+	return err;
 }
 
 static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
@@ -1674,6 +1762,7 @@ static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
 {
 	struct mgmt_cp_set_discoverable *cp = data;
 	struct mgmt_pending_cmd *cmd;
+	bool limited = cp->val == 0x02;
 	u16 timeout;
 	int err;
 
@@ -1719,7 +1808,7 @@ static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto failed;
 	}
 
-	if (hdev->advertising_paused) {
+	if (hdev->suspended || hdev->advertising_paused) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_SET_DISCOVERABLE,
 				      MGMT_STATUS_BUSY);
 		goto failed;
@@ -1751,9 +1840,9 @@ static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
 	 * value with the new value. And if only the timeout gets updated,
 	 * then no need for any HCI transactions.
 	 */
-	if (!!cp->val == hci_dev_test_flag(hdev, HCI_DISCOVERABLE) &&
-	    (cp->val == 0x02) == hci_dev_test_flag(hdev,
-						   HCI_LIMITED_DISCOVERABLE)) {
+	if (!hci_dev_test_flag(hdev, HCI_DISCOV_UPDATE) &&
+	    !!cp->val == hci_dev_test_flag(hdev, HCI_DISCOVERABLE) &&
+	    limited == hci_dev_test_flag(hdev, HCI_LIMITED_DISCOVERABLE)) {
 		cancel_delayed_work(&hdev->discov_off);
 		hdev->discov_timeout = timeout;
 
@@ -1773,24 +1862,6 @@ static int set_discoverable(struct sock *sk, struct hci_dev *hdev, void *data,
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

