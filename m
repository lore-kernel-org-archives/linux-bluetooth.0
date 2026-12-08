Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735599;
	b=z4CNkletRiFKjyP87Qp+QE4q48PWPDRndmvBRY1xiVEb7W6uREgcG/jkREfRH9acOkwM
	 j1GSUvCQijoWbzVjNoNTuLrZb8wVR5ELgq4fk7Xj/J0Dd0U7eAPBevjhlVzSD1jOEXEvM
	 o90MO5o3KZOZHUmcfKXF9j0zFJUL5xlNTavN9HNYVpzQZOYRgx4sSPYNSxY31Xv5NQ+dj
	 eDeuY7Q+J3Zxht0Q9+UOvwpqLbAi8Xh+T4u+KiTXgY+RyWO7FWD+8F5uiUp+R1EieN3th
	 jqZtEmCaOaeDdEGeQOLGupB1TJw1wN6mfLkrump4gbGHmQmfu48dV83DIE7wjg/5Rag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hsgUw230NV3nn9Hor9kaDOmtpoamscvmaek/hZZfPY0=;
	b=vaUj39sjer4gXRphuDnrJS9/WgsVvtkRPgn0DPux4WnkKhF4z+ilbEZvK7oH42pITLks
	 fw3kM+In0oGysSV9GjAyS8U2eOgRBb8Ud9XSJIoZ8RFoz9s8rAsBAnn6lIqNJtOs6f7zK
	 HWAB3ul8cPY7197vqNXGOUaTcCInsVgpkfG2f3xqOHlilYG7lJu4YBzBYMuoFUnfbR/Ed
	 l6amqteas45WnebvVXGoKRFwx/Bsewuh7mAt3r/iQF/JecEqtWFYRCYaHhusQnBy7uq7b
	 AjQ/ieH06xsvwi+x6AHJ7q0zuKUv1MbwXQMnNNgCjzmpNtB142/IP+CoOq1FOZj5A6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huc2nHxb;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C232606A33C
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C232606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huc2nHxb
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso11468305e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735597; x=1797340397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsgUw230NV3nn9Hor9kaDOmtpoamscvmaek/hZZfPY0=;
        b=huc2nHxbhJQSNLFbezftNczhImDXuzX8jd6fC9lvawaxWxL9WODfYKPCtZQc0wWqIO
         H9YkxZoMCobh1m/NI3MsneEs51w9Vm2lU3eU2TKVBleLsOoYGzG6P9cEHE7TIrorUAY7
         UICS2/tcZJcKNpMbPy1s8QTI7MpDhdi4LIZBKMjmyEr2qspEcsFB7sZZsyGrmzNbygV9
         WkLK1Drj0rQfUViN+t44TkE3nQYnZepqUUQIjFnHtwWkQApmQLaKpcOSDxuulPI66P4d
         N0E7gE+gipAphja+QPky9sX35aAQ6Zp3Z4Ty7Z9EIEmqlhd18m0KSDoE2x8TIT70GSnM
         krnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735597; x=1797340397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsgUw230NV3nn9Hor9kaDOmtpoamscvmaek/hZZfPY0=;
        b=CUIfywAZRB1iOM14Xc4x4YEc1/PTLF0Le2wMTYxEmiOa6fFeDYiLZCo3d7luXnU81N
         pdWJa6sEb7Z1FF7o3SBRQH2y5lM84ryw3bOg6+itTtZYG8s93bgQ4eVYXyHQjzTfQWX0
         Kvf2r4eNsFTlhEeThlURazT2DbwlidDSY/YJebcFuJaAxP+fAB+8qTSKsMzFkAv3QPfe
         QN0dK1GIxKR1lR8BB/h80ODBefJ9/AsgNpeOSO0ZelDaiCJhKR3YZ/mATqjln0d2KJaD
         JyvtW0868N/G8zPE5oiGJ2NZrc1YBY0WTXZvURGZRYEYqt9rNxa6rHKPo7z2bwXRwK9f
         gLfA==
X-Gm-Message-State: APuU4Z/5wYjEtHhYrRF6WZR3fOD433olqyvTbjum8rUZA7czoPcluihY
	cI9Nvvjw7oofjgRhSAUeMNNOT147nrmiTuXOknjFOTel+bGvgHATHRiVzLtM9e8m
X-Gm-Gg: AZFdTZfaqzRn/wVqJjz//UhkkLrutmYq16x2TLsK38ReLaoHK0ZFoVNPA2YnPVcLjBs
	WA0X26sm0Oy834kYPScTXRKZfqC9NJpRgH1QWQljwL/g/FwPkf9EesjdOTAUsH44p5j88jmlvWs
	oPNIJ/g8+qn4IL/MBxvilYJ+t9k4rfcEMyMlgenhPftbOEmd7o8lqOKKL1ND45KXzxo+gBxa02b
	Q6MTQ/EGNkfmPQ5PsId/Bu2bmj4bWvlKQjChNqW35LMbxPrAlKCpvkEp80IF4RIDcQdcTkteVEk
	aUD4gxBorXqiafrznfSTVxoR7rGK4ru2wLbaC/lSYy7Acf2h9znwxFgmZIJkQGe56x+4jCZXUQQ
	VnaV8bRD1EdQrJV9+rsYeSn5TpRhWEoELAKBImgKvLRoVsGGgaIALDRXEacPn9HTiMUmATQcXbk
	beyiRPH2s3xDTKfeyy8COjOef6Y3z0bPzK566uam49A3K1B54a2sWSCvmUewiy49Dfbg5Ym43Fy
	2TorkNkaGmS4UhCR67bvsVRgrjTfmJoIlXqLtf68NGQGUjnINYTB7QKkEg9JIPCvmDYe/S9hFSx
	lDkVWAHTTuvQizMVFeDinHX2KvC/QXGKZENY69olslJCxIvkYnc=
X-Received: by 2002:a05:600c:3f18:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbf10a980fmr211781885e9.2.1796735597277;
        Tue, 08 Dec 2026 05:13:17 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c52957sm51694305e9.2.2026.12.08.05.13.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:17 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 2/7] Bluetooth: hci_sync: Disable PA before removing an advertising set
Date: Tue,  8 Dec 2026 14:12:56 +0100
Message-ID: <20261208131301.362874-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131301.362874-1-rolandschober1968@gmail.com>
References: <20261208131301.362874-1-rolandschober1968@gmail.com>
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

The controller answers LE Remove Advertising Set and LE Clear Advertising
Sets with Command Disallowed while periodic advertising is enabled on
a set (Core specification, Vol 4, Part E, 7.8.59 and 7.8.60). Both are
sent without disabling periodic advertising first.

A BIG is the one user of periodic advertising so far. Its own removal
disables periodic advertising, but powering the controller off does not:
hci_power_off_sync() clears the advertising sets before the connections
are terminated, so with a BIG running the command fails and the power
off with it:

  Bluetooth: hci0: Opcode 0x203d failed: -16

  # btmgmt power off
  Set Powered for hci0 failed with status 0x0a (Busy)

The BlueZ emulator accepts both commands in that state, which is why no
tester shows it. With the emulator following the specification [1] the
BAP broadcast cases of test-functional fail, as the controller is power
cycled between two cases.

Disable periodic advertising in the removal itself, for one set in
hci_remove_ext_adv_instance_sync() and for all of them before LE Clear
Advertising Sets. If disabling it fails the removal goes on and its own
result counts: an instance can have the mark for a set the controller
no longer has, after it was closed without being powered off, and LE
Clear Advertising Sets is what gets rid of such an instance.

An instance sharing handle 0x00 with global advertising is the
exception: its set is not removed while global advertising is on, so
nothing tells there that the train may still run. Return the error of
the disabling then and keep the instance.

hci_remove_ext_adv_instance_sync() is also called with instance 0 to
remove the set with handle 0x00, which instance 1 uses if the controller
has a single set: disable the periodic advertising of that instance
then. The instances are listed with adv_instance_list_copy(), which
is moved up for it, as a controller can have more sets than
HCI_MAX_ADV_INSTANCES.

Set LE off forgets the instances without a command to the controller,
and with them which sets have periodic advertising enabled. The next
power off then fails as above. Disable periodic advertising there
before the instances are forgotten.

Link: https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/ [1]
Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |  1 +
 net/bluetooth/hci_sync.c         | 99 +++++++++++++++++++++++++-------
 net/bluetooth/mgmt.c             |  6 ++
 3 files changed, 86 insertions(+), 20 deletions(-)

diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index eab827dfa829..844f60eaa729 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -117,6 +117,7 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u8 data_len, u8 *data, u32 flags, u16 min_interval,
 			   u16 max_interval, u16 sync_interval);
 
+void hci_disable_per_advertising_all_sync(struct hci_dev *hdev);
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..79b346b6b5a4 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2248,13 +2248,37 @@ int hci_enable_advertising(struct hci_dev *hdev)
 	return hci_cmd_sync_queue(hdev, enable_advertising_sync, NULL, NULL);
 }
 
+/* Instance 0 stands for the advertising set with handle 0x00, which an
+ * instance uses as well if the controller has a single set: disable the
+ * periodic advertising of that instance.
+ */
+static void hci_disable_per_adv_handle_0_sync(struct hci_dev *hdev)
+{
+	struct adv_info *adv;
+	u8 instance = 0;
+
+	hci_dev_lock(hdev);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (!adv->handle && adv->periodic_enabled) {
+			instance = adv->instance;
+			break;
+		}
+	}
+
+	hci_dev_unlock(hdev);
+
+	if (instance)
+		hci_disable_per_advertising_sync(hdev, instance);
+}
+
 int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 				     struct sock *sk)
 {
 	struct adv_info *adv = NULL;
 	u8 handle = instance;
 	bool global = false;
-	int err;
+	int err, pa_err = 0;
 
 	if (!ext_adv_capable(hdev))
 		return 0;
@@ -2263,6 +2287,16 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	if (err)
 		return err;
 
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled. If disabling it fails, the result
+	 * of the removal below decides: the controller may not have the set
+	 * any more.
+	 */
+	if (instance)
+		pa_err = hci_disable_per_advertising_sync(hdev, instance);
+	else
+		hci_disable_per_adv_handle_0_sync(hdev);
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -2293,6 +2327,12 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 					       HCI_CMD_TIMEOUT, sk);
 		if (err)
 			return err;
+	} else if (pa_err) {
+		/* No removal is sent, so nothing has shown whether periodic
+		 * advertising is still enabled: return the error of disabling
+		 * it, and the instance keeps its periodic_enabled mark.
+		 */
+		return pa_err;
 	}
 
 	/* hci_cc_le_remove_adv_set() removes the instance numbered as the
@@ -2392,6 +2432,42 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* Copy the instance identifiers in list order under hdev->lock.
+ * There are at most U8_MAX instances, with identifiers 1..U8_MAX.
+ * Callers can then wait for commands without retaining list pointers.
+ */
+static size_t adv_instance_list_copy(struct hci_dev *hdev, u8 *ids)
+{
+	struct adv_info *adv;
+	size_t n = 0;
+
+	hci_dev_lock(hdev);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list)
+		ids[n++] = adv->instance;
+
+	hci_dev_unlock(hdev);
+
+	return n;
+}
+
+/* The controller refuses to clear the advertising sets while one of them has
+ * periodic advertising enabled. An error does not end this: the controller
+ * may not have the set any more, and the result of LE Clear Advertising Sets,
+ * which follows, decides.
+ */
+void hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 ids[U8_MAX];
+	size_t i, n;
+
+	n = adv_instance_list_copy(hdev, ids);
+
+	/* Does nothing for an instance without periodic advertising */
+	for (i = 0; i < n; i++)
+		hci_disable_per_advertising_sync(hdev, ids[i]);
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2404,6 +2480,8 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 	if (err)
 		return err;
 
+	hci_disable_per_advertising_all_sync(hdev);
+
 	return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CLEAR_ADV_SETS,
 					0, NULL, 0, HCI_CMD_TIMEOUT, sk);
 }
@@ -2991,25 +3069,6 @@ static int hci_pause_advertising_sync(struct hci_dev *hdev)
 	return 0;
 }
 
-/* Copy the instance identifiers in list order under hdev->lock.
- * There are at most U8_MAX instances, with identifiers 1..U8_MAX.
- * Callers can then wait for commands without retaining list pointers.
- */
-static size_t adv_instance_list_copy(struct hci_dev *hdev, u8 *ids)
-{
-	struct adv_info *adv;
-	size_t n = 0;
-
-	hci_dev_lock(hdev);
-
-	list_for_each_entry(adv, &hdev->adv_instances, list)
-		ids[n++] = adv->instance;
-
-	hci_dev_unlock(hdev);
-
-	return n;
-}
-
 /* This function enables all user advertising instances */
 static int hci_resume_advertising_sync(struct hci_dev *hdev)
 {
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..7f50f81629cf 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -2241,6 +2241,12 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 	mutex_unlock(&hdev->mgmt_pending_lock);
 
 	if (!val) {
+		/* The instances are forgotten here, and with them which
+		 * advertising sets have periodic advertising to disable.
+		 */
+		if (ext_adv_capable(hdev))
+			hci_disable_per_advertising_all_sync(hdev);
+
 		hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
 
 		if (hci_dev_test_flag(hdev, HCI_LE_ADV))
-- 
2.47.3

