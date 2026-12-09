Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807008;
	b=vBxm4SHGx+HruUjzuuc57LEIEDeW8d5VeWiRCejHeeYkAs3YHexNP3gX5oqD9l8apfqt
	 2Bbc2/CyeCUIZsbvU6sC0VQ58Ey1RHxKeMtciVLmW+w4wcJrFeJ2I8JGGNKlDeezuf6dh
	 B+u7b8HNtjsfgyqehxctzQhnVpXURudqth3olgSRPBjr5hvc98+6QieBzYsybXgz2ieKB
	 YUpqQJ3Dv3IjQj+9JT01uxv6SGFL5Xwcs4Ysup1TlcObKqt5VZQj1dzpXUvYiM5Y1VBze
	 MB75A8BrTqiquN4ojhz3o6RrEFp4AdbElMQUTJunqlqLFplZHbiqegBMm/7wo4gnDzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BDqoUYAFDeQIsi6DnayYOK1haS/S6hi4vskVzcBuqyw=;
	b=2dCPImjX+pELlLWOHe6SDrcPa2zRge5zHBgCiv9SRxqvPbdk1MDBdZHXbC6CKvBmUPFB
	 D1lYmZrzIIbeSMdkNShRWezGSjXCQJ8yLgBSsSVy/P1g+y0Bpe9Kz3FMAbRWfNc6oMJGa
	 Tm91+p8A116rdjl85nz9NQdRiMKaykyHdd9DQ1WAGVYCnjDMkJtcLMxwsCUiGqjr/Z04J
	 eXqG4lJoo2NWARpr05jcU8wxw/mNC8LMbOqhcZp89WvYXlfv1YRGCW0sfRpaq7DpNSyP9
	 kNAVR2NiAF5q9gFMYeB/5vt72QJutRZYY/Fg4fwuz82vigDagIWuUgCzROw9d5vjX3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1KoN7C4;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432B1606A68B
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432B1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1KoN7C4
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490b7266f7bso88920f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807006; x=1797411806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDqoUYAFDeQIsi6DnayYOK1haS/S6hi4vskVzcBuqyw=;
        b=c1KoN7C4MhrBZhOshk3VY4w5uunuDM1273oXibQknrI0pnv4eGlZu8jjWmtyWD/CE8
         GqpKHP3iCNcr+mDOfIDPsFE7Fnu1S/y0aKQUbXYMJIpxT5UReLMCTIsuH/nWN40r46Z7
         yvy2JfDjKM+UqbMdFbvJpqtdFAK+5vCKwiEyLDMw4CcwglAne5E9bzEcge1RY4s1HkcF
         j07zX4sNz5iNNXBkrG7ZNxXKK1sJN/1q+n+cn7P4WvTj2E/3L3zmerNMab/jdVYJaPm5
         I6AH6vuiqyRCknooyC3TVnNwpd2MAyq3Q6z39YSHGEDgUQZGXJSMiyxbbn3A+Ks5F/6D
         F9ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807006; x=1797411806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BDqoUYAFDeQIsi6DnayYOK1haS/S6hi4vskVzcBuqyw=;
        b=m5J3jzPaZ1DIgljGJUctZhuPufzC0HbLzRPT9F5zK8P7NNLv4YOc05sohh7KKXJVi0
         5l5bpC7JLoCMaGtYRs6pJYr63NGYUx1isjLTegMCpIcKS0uo6aKnxZMVAfM4X9fhCfvm
         ARak3waNXM9tmU+kIMzog3eb2JchkxG71gDwWipE/CGoLFTB9f40r0Yy//K2cgCUiZvC
         DgENNWY1gf8gj7XGkqNhdBV6jnaWWu/3RZy8a0/b5qH4YOtkJSHhHDbdNcTv3MeG2sVF
         P8na+DurjnpSUOJr2SaWruCSog50WxSaP2dnwjYHtO5LUdcSrAFdaFb/GdUieDLk3H5n
         vp/A==
X-Gm-Message-State: APuU4Z+zzQ2mQlI+6pkzJk2DpAYRiWipDSZD/IAbXk9N3ZT7U35e+eox
	gz+5cHDXUkYOTI+Iw7bcSDt1OdqadRWCCP0nWmgtWsqC1yX5u51+i/PJmqA6e8im1to=
X-Gm-Gg: AZFdTZdtWJiP2BKus20fpnk/FKp8dIrUoLq8yWCPXcGMsE8fMyrYhG6M6exFROXk+5l
	GqxKN1h6tlyWi/CnQNjKS7n8HayTSMkHku7jnRDfi/oDT+Zys+CxmVBV7hq4/QUzlF0LmbN9/cX
	Dqa4At12ORND7R7t3mJ4iuA/YyQ0Cx37uUeF5ORWOv6DKF4dp8Hp8JuI436dysXnEa45MDb+G+T
	iYrqA5ki1tX22SeUCtQ1YotqKIvXLRhViGnMofKRo6ZtYJKy44DA7U/9kjLyUP2al5+RYSnNfrU
	Fs4KG0K2R3PDwe/p4j8ZgGdrgQU/Ya6hohF0yRnjkTTsLoIHAU4IN7QGd27LDOMAjKeb0rxd55m
	wlrzLzOtHuHNvgN+JLU8HzKdMo3Fem2sCE0PVcCSQWmggUyKpnhGF/4pK1gzCmI+LihbNMRO7nM
	yefKQJD4wPAzuFtQLsY2Im6GtWqTqV6sBSI6yHRk7LRJ0cg2l5nCkn4AD928VC+FuiigZdB2NtR
	9u3LjJnZWktzuKv4KRU5lu4ZvTcdXCsdGYg3A1P79aiOvnX2+J6h62+V+UWXetW6atIONpo+pXV
	nm8zbcl5ZXIMR7pkV0zhhUmXHeB0IhBXw2c=
X-Received: by 2002:a05:600c:e556:10b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc0ef0fb6dmr21140605e9.1.1796807006184;
        Wed, 09 Dec 2026 01:03:26 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dacf82sm17823305e9.12.2026.12.09.01.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:03:25 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v5 2/6] Bluetooth: hci_sync: Disable PA before removing an advertising set
Date: Wed,  9 Dec 2026 10:03:06 +0100
Message-ID: <20261209090310.174832-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090310.174832-1-rolandschober1968@gmail.com>
References: <20261209090310.174832-1-rolandschober1968@gmail.com>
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

With periodic advertising disabled first, Remove Advertising would
also remove the advertising set of a BIG, which the controller refused
so far, and leave the BIG without the train which carries its BIGInfo.
Refuse the command with Busy for the instance of a BIG, and for all
instances while one of them is that of a BIG, also when its turn in
the queue has come. The set is removed when the BIG is terminated,
after the BIG since commit 8b55108e8ebf ("Bluetooth: hci_conn:
Terminate a BIG before its periodic advertising").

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
 net/bluetooth/mgmt.c             | 39 ++++++++++++-
 3 files changed, 118 insertions(+), 21 deletions(-)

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
index 24bab42e28ef..da53d1718e13 100644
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
@@ -9819,12 +9825,39 @@ static void remove_advertising_complete(struct hci_dev *hdev, void *data,
 	mgmt_pending_free(cmd);
 }
 
+/* The periodic advertising of a BIG carries its BIGInfo and ends with the
+ * BIG. Instance 0 stands for all instances.
+ */
+static bool adv_of_big(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (instance && adv->instance != instance)
+			continue;
+
+		if (adv->periodic)
+			return true;
+	}
+
+	return false;
+}
+
 static int remove_advertising_sync(struct hci_dev *hdev, void *data)
 {
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_remove_advertising *cp = cmd->param;
+	bool big;
 	int err;
 
+	/* A BIG may have been created since the command was queued */
+	hci_dev_lock(hdev);
+	big = adv_of_big(hdev, cp->instance);
+	hci_dev_unlock(hdev);
+
+	if (big)
+		return -EBUSY;
+
 	err = hci_remove_advertising_sync(hdev, cmd->sk, cp->instance, true);
 	if (err)
 		return err;
@@ -9857,7 +9890,11 @@ static int remove_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (pending_find(MGMT_OP_SET_LE, hdev)) {
+	/* Removing the advertising set of a BIG would leave the BIG without
+	 * its periodic advertising: it is removed when the BIG is terminated.
+	 */
+	if (pending_find(MGMT_OP_SET_LE, hdev) ||
+	    adv_of_big(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_REMOVE_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
-- 
2.47.3

