Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367199;
	b=IjADzKQfuZPPjcUnrDsmfY8Ktv0zsk/EEHM34XNAIhzonMuQ6YmVfjPe8AaOqSubJARK
	 T+x5JLiT1ysAOG8/GDxfDPgSU/GkTrqpZ+hlDGI8aKwo8ljesbMNbE7rG8sqTFNTraR2r
	 EbWwpzvMHjfjfbmlsgqGVdzMSAobd//Eg5CDW4bYPthCk9ONEWo4GT75jnnwqIy/TyPlp
	 7gtIMbdzpbLnQoFrGcgBKeAonSpz+C9Y/fIq2hJRmQcD5zR/nobH1MQybPlAnwuJsbLgv
	 XyQJsPmdpGltA2fXiB0NlGIHitDiMbgjZusXr46k3Je7TE/Ad+eMrKdYn95x7Or7HdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7Ih1oxIqA5wXyAxMRQ3ZaulR/1E670rG1IUKXu95vfo=;
	b=ycWY00pDg+bS+WENr0YPsZEP8GUL19i6ANfv6B7gnboPHEasw9qr1BejNOVj28vODi9A
	 v/0Lv+NOIYgLzVWyVfRyYxEP1HNL65t0FS4zKsEz29gc0lG3IRt4ntonbBAInx8FVwYKi
	 /bQUlyx1avWbQaT9ddYwp88ktmfqofxy7XiBRy9KE/etP9wLk7XkR/OmgNmOqMrii+dz8
	 ki7IKCT0riux5/B9kjhOqi2Sce3C4WlGutfMt6ZPKZX6ce6wtw64BO2tzG8ugpOGnAceD
	 Yp9mSA7bvUDfalbTSsC9PX+uILLnUb4BK/zy/dCQxEBGw5ZMprDkpSZ1FkTmFmUEdYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z08gP/0s";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1279606A31F
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1279606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z08gP/0s
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso2227025e9.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 02:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367197; x=1798971997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Ih1oxIqA5wXyAxMRQ3ZaulR/1E670rG1IUKXu95vfo=;
        b=Z08gP/0sP7fwb5X5VGTcgApdT9DyxMb1xAaCCvJLbwIa5U8cbohj3m6gew7UprjA3h
         ZdS1a4+W1DSV1T8DCL+9hFFghqtpPCYA+WZc1hwADUrKztW2yGpD/gLQ72Kj0XdOd+ut
         +llMEqpsE/Ua7acXW4Xk0rejwSEI3GqZ9uVNcc92zAx/4c4wDRW8U9fVSoVEN83B8Jep
         oVY9yceKqyI24G6Har+czL74qG03kzfBpj0QFIMaW+zDH33xw2DHe5NWtByO2IooG0uh
         LBeL7B41itT3Qwfe5ZHJFKtYYkeAZX+5m38CCDTuZx8AWOy8stCqKQoEMaUhraaBE23c
         Q22w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367197; x=1798971997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Ih1oxIqA5wXyAxMRQ3ZaulR/1E670rG1IUKXu95vfo=;
        b=NwwM3CAvoPWEyxbDI8k2b60nlahwpPGtt9xFh1exnsRVMK8yJnGpG4MwQCx9uOG3ne
         NIxJFAEcDAfrA5T5xudOaXhdetRQUrtJaKGAmCqaht6pwSVlOE9eCYlheO0PTmJUs03E
         gOZRfKbkX/Fcr3FWYluxmM6W8g15wUH5jtGdS2Me1+ES9VTl3oEV5APHbHNc7BhNH3Rc
         JGxM8bKxor+ljwQTrzofrUxcLvTav0C9/WCpdUFQqJdK8N7zBeCQRNZE8KSB02J2mwfi
         P5ph+0cr9izoy50wxIZzCg5o6I1qic/m+bEaGpM7u2IHeUPWfi4wZ+m/vqQzzTd7M1nE
         lKkA==
X-Gm-Message-State: AB4q+uErv6u56+JL/W6Zh2TiKUhSOHYgcfi2fzQa2yTjsY8JvJQjjpR1
	dCze45frKiW1/MLusMpe2SzWOqjdMQlBw2QWsRJ0iTF6l8d7P5VoYObO8eywXDea
X-Gm-Gg: AZFdTZcdWTc4tyR5a+ENiZ2AQDcMREjCjcZ47UiVKwdVV2HFcQ97dkHgG+6t1o1PHGp
	bRv/Kr5B1TSjCCvcqUXNpqT0PRemBPJUHO0oNcsaYcH7dpsI0GXDTJs7zqhlx7ptWopbm6GpwCN
	lwHnjRn0gWof5EAcmNgevG3rYbKK5TkDE90Pd6gfC6iIn2+So4v0es66Q31WeXdlaIiS6b+eVu6
	1eqCu7yaXPhZ0/n4s5UsV5vH9y/oDoAWDEBdNOecIeoUJTvqEMqeGpuQ7gVoyH3CwDUFQVJfsnf
	D9Zt87g064hPt1mHMShP8oCZAsWdppCy+UatEF7drfcSEC6sRmjwUUOBuPqg5F+pdJnSOx+FdBf
	v4JrbZefPwbBHcZxDgKXZ6NIZmqCeJc46xp5EackyTaDBfdvIZeQJYWm5CZClWsdnR6rRNUaCmS
	KNeCapiBuaz1klKscovAYGQI4JnRBVvF9gR5IdYyxMRewGk+kQWCSJPxyB5i86olJOR+ic+E+Yf
	Bi+MmjHqc7cUAlIenSJGF9LT33Fwstgd4Et6wWcRRFhzDrJaPE83Ig/pjuqtF8aC1HTmN3PEfLz
	oI0Oz/hqMLJaYDjNC/G80h/BlOx1FIVl4W2Edlnjh8pMQu6w4S93eolw0w9OsmZR2oejCvZJMPk
	=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr258486085e9.1.1798367196812;
        Sun, 27 Dec 2026 02:26:36 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b387:6e00:9abb:9b4e:2a14:9e95])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm35638844f8f.33.2026.12.27.02.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:26:36 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 1/6] Bluetooth: hci_sync: Disable PA before removing an advertising set
Date: Sun, 27 Dec 2026 11:26:18 +0100
Message-ID: <20261227102623.3485585-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227102623.3485585-1-rolandschober1968@gmail.com>
References: <20261227102623.3485585-1-rolandschober1968@gmail.com>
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

Disable periodic advertising in the removal itself: for one set in
hci_remove_ext_adv_instance_sync(), before the set, as
hci_cc_le_set_per_adv_enable() expects, since the set still counts as
enabled when it checks for other trains before clearing HCI_LE_PER_ADV;
and for all sets before LE Clear Advertising Sets.

A BIG may use instance 0x00 (bis 0 in BT_ISO_QOS), which has no
adv_info: nothing knew that its periodic advertising was enabled, so
neither the end of the BIG, whose set then stays, nor the power off
disabled it. HCI_LE_PER_ADV_0 keeps that state, as HCI_LE_ADV_0 keeps
the state of the advertising on set 0x00, and is cleared with the other
volatile flags at close and reset.

The flag also tells that an instance which shares set 0x00 does not own
it. On a controller with one advertising set, instance 1 is removed
without LE Remove Advertising Set while instance 0x00 has its periodic
advertising on the set, as it is while Set Advertising is on: the
controller would refuse the command, and the instance would stay.

Directed advertising removes set 0x00 before it uses it, which the
controller has refused next to such a BIG so far. It fails with -EBUSY
while instance 0x00 has its periodic advertising on the set, so that
the BIG keeps its train.

A controller which is closed and opened again, as HCIDEVRESET does, has
lost its advertising sets, while their instances may be left. Nothing
of them counts as enabled anymore: the power off would disable the
periodic advertising of a set which is gone, and fail.

[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci.h      |  1 +
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_sync.c         | 92 ++++++++++++++++++++++++++++++--
 3 files changed, 89 insertions(+), 5 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index a189f264ddfe..89881285fccc 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -458,6 +458,7 @@ enum {
 	HCI_LE_ADV,
 	HCI_LE_ADV_0,
 	HCI_LE_PER_ADV,
+	HCI_LE_PER_ADV_0,
 	HCI_LE_SCAN,
 	HCI_SSP_ENABLED,
 	HCI_SC_ENABLED,
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaaeb7f..c3ea666960e8 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -927,6 +927,7 @@ extern struct mutex hci_cb_list_lock;
 	do {								\
 		hci_dev_clear_flag((hdev), HCI_LE_SCAN);		\
 		hci_dev_clear_flag((hdev), HCI_LE_ADV);			\
+		hci_dev_clear_flag((hdev), HCI_LE_PER_ADV_0);		\
 		hci_dev_clear_flag((hdev), HCI_LL_RPA_RESOLUTION);	\
 		hci_dev_clear_flag((hdev), HCI_PERIODIC_INQ);		\
 		hci_dev_clear_flag((hdev), HCI_QUALITY_REPORT);		\
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..b642a0a0a285 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1830,10 +1830,16 @@ int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 	u8 handle = instance;
 	int err;
 
-	/* If periodic advertising already disabled there is nothing to do. */
+	/* If periodic advertising already disabled there is nothing to do.
+	 * Instance 0x00, which a BIG may use, has no adv_info: a flag keeps
+	 * its state, as HCI_LE_ADV_0 does for its advertising.
+	 */
 	hci_dev_lock(hdev);
 	adv = hci_find_adv_instance(hdev, instance);
-	enabled = adv && adv->periodic_enabled;
+	if (instance)
+		enabled = adv && adv->periodic_enabled;
+	else
+		enabled = hci_dev_test_flag(hdev, HCI_LE_PER_ADV_0);
 	if (adv)
 		handle = adv->handle;
 	hci_dev_unlock(hdev);
@@ -1847,9 +1853,15 @@ int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 
 	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE,
 				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
-	if (err || handle == instance)
+	if (err)
 		return err;
 
+	if (!instance)
+		hci_dev_clear_flag(hdev, HCI_LE_PER_ADV_0);
+
+	if (handle == instance)
+		return 0;
+
 	/* Handle 0 is shared with global advertising, so the completion
 	 * cannot identify the software instance from the command alone.
 	 */
@@ -1957,9 +1969,16 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 
 	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE,
 				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
-	if (err || handle == instance)
+	if (err)
 		return err;
 
+	/* See hci_disable_per_advertising_sync() */
+	if (!instance)
+		hci_dev_set_flag(hdev, HCI_LE_PER_ADV_0);
+
+	if (handle == instance)
+		return 0;
+
 	/* Handle 0 is shared with global advertising, so the completion
 	 * cannot identify the software instance from the command alone.
 	 */
@@ -2263,6 +2282,14 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	if (!ext_adv_capable(hdev))
 		return 0;
 
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled. It goes first, so the set is still
+	 * counted as enabled when HCI_LE_PER_ADV is updated.
+	 */
+	err = hci_disable_per_advertising_sync(hdev, instance);
+	if (err)
+		return err;
+
 	err = hci_disable_ext_adv_instance_sync(hdev, instance);
 	if (err)
 		return err;
@@ -2278,10 +2305,13 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 			 * Advertising doesn't own the set while Global
 			 * Advertising is on, and the set may still be enabled
 			 * for it, which the controller would refuse to remove.
+			 * Neither does it own the set while instance 0x00 has
+			 * its periodic advertising on it, for a BIG.
 			 */
 			global = !handle &&
 				 (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
-				  hci_dev_test_flag(hdev, HCI_LE_ADV_0));
+				  hci_dev_test_flag(hdev, HCI_LE_ADV_0) ||
+				  hci_dev_test_flag(hdev, HCI_LE_PER_ADV_0));
 		}
 
 		hci_dev_unlock(hdev);
@@ -2396,6 +2426,36 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* The controller refuses to clear the advertising sets while one of them has
+ * periodic advertising enabled, also set 0x00 for a BIG on instance 0x00.
+ */
+static int hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 instances[U8_MAX];
+	struct adv_info *adv;
+	u8 i, n = 0;
+	int err;
+
+	err = hci_disable_per_advertising_sync(hdev, 0x00);
+	if (err)
+		return err;
+
+	hci_dev_lock(hdev);
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (adv->periodic_enabled && n < ARRAY_SIZE(instances))
+			instances[n++] = adv->instance;
+	}
+	hci_dev_unlock(hdev);
+
+	for (i = 0; i < n; i++) {
+		err = hci_disable_per_advertising_sync(hdev, instances[i]);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2408,6 +2468,10 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 	if (err)
 		return err;
 
+	err = hci_disable_per_advertising_all_sync(hdev);
+	if (err)
+		return err;
+
 	return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CLEAR_ADV_SETS,
 					0, NULL, 0, HCI_CMD_TIMEOUT, sk);
 }
@@ -6240,6 +6304,7 @@ static int hci_dev_shutdown(struct hci_dev *hdev)
 
 int hci_dev_close_sync(struct hci_dev *hdev)
 {
+	struct adv_info *adv;
 	struct hci_conn *conn;
 	bool auto_off;
 	int err = 0;
@@ -6397,6 +6462,16 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	bacpy(&hdev->random_addr, BDADDR_ANY);
 	hci_dev_lock(hdev);
 	hci_codec_list_clear(&hdev->local_codecs);
+
+	/* The controller loses its advertising sets with the reset at the
+	 * close or at the next open. An instance which is left, as after
+	 * HCIDEVRESET, has nothing enabled then: to disable its periodic
+	 * advertising would fail, and the power off with it.
+	 */
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		adv->enabled = false;
+		adv->periodic_enabled = false;
+	}
 	hci_dev_unlock(hdev);
 
 	hci_dev_put(hdev);
@@ -7425,6 +7500,13 @@ static int hci_le_ext_directed_advertising_sync(struct hci_dev *hdev,
 	bdaddr_t random_addr;
 	u8 own_addr_type;
 
+	/* Advertising set 0x00 is removed below, which the controller
+	 * refuses while a BIG has its periodic advertising on it. It is not
+	 * disabled for that: the BIG would stay without its train.
+	 */
+	if (hci_dev_test_flag(hdev, HCI_LE_PER_ADV_0))
+		return -EBUSY;
+
 	err = hci_update_random_address_sync(hdev, false, conn_use_rpa(conn),
 					     &own_addr_type);
 	if (err)
-- 
2.47.3

