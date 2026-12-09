Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824761;
	b=yQno6zjSjq5W4zp34Wq4fdOmUKak08e61KkTFdLMsc703xsRy/XiJoRWRdXM7H+pT9AO
	 ApHsKwf2tD3u7lIv47edTUCy4cCjUy09oN/3Y+GrCAFVMrvdzFkXBl3xvlf7ibmB40sHB
	 Lfpsbz2Gqi9KwYioXjcGqC38yq/FfwugYqFtiuoIL1LZ8M/d5jt0dvednNOpddQiBgUc2
	 pEOknbkJdOdyT0q8nG9+0BbQLnQfUtmIYhfTn2igb1nnFtrL31LqpenYvHtBPRbRT6rf0
	 /mVAAnt1snZ6u0Z1i44CBR8JaH6ArR43+XpetmQkkh0bJOz138/AFDQtPZpKi5K5tvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z5BwJC/Q0xmhObIKepUVXAzTs03CdyJFvAQFStM0nQY=;
	b=jOyr9488QQFHThxTrDWtxCJtMrOM+wJVJ3Jm6UJWfd15OKrgvj44xu8wuCjjmlzNAZxw
	 nkxGzK8PgHVf2vKXqDQc6hk9DhMR+iBykrEWSVJ7VMsMFRteRSjGOOUCK6KbuMDQ4MWiQ
	 EfcWwzuK1XLCL6Lg29qL7C5hVZsK+n4YDvzqoTSptwwVlKg7V8U1VuqN7EBboSOuufa05
	 kV1aude4I+SdxqbVMHhp0KLbL5Hkx1TysFKvyVhMj4C6oh3A1ZjQ3shUbc4vCtunYcWxs
	 l7tqMb3PfTk4FvFAOsnXJ+PJcDEA8arPQ/E15dG/MTx9KQ1fW+Lgq9tdTI5s6TLy7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlNs5TFi;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1114606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1114606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlNs5TFi
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so1097735e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 05:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824759; x=1797429559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z5BwJC/Q0xmhObIKepUVXAzTs03CdyJFvAQFStM0nQY=;
        b=JlNs5TFi5r/w48VUD5RlP98is4sJ+I4OTeF0wUB3+rDbvdm9AiZrCODiDbwuUftLuE
         4EwW5+M8ELjHRAlFQcrX/uCOHDY2pGvV1KvcpEc9KYABTob7c8kVTuJngLhLh3OgabjH
         JooMXp/qB2wtMEdL1iCfmqPvG+ArLBOWhNU70rU1F6kpGGHnGGZKm8PDeQ7gSLfYZBay
         vkdVsLuaPmVTRL259UEJUjufNmaFvST2y70Mra28FU4M8KDO6170ATApnvKokY1TxNNw
         4htODDafTDNNaCU//V78hwKFbj4F5h68fgzBo1gLeSmIMrF4bAG78us2xSMZ/84hg4Bh
         L6qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824759; x=1797429559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z5BwJC/Q0xmhObIKepUVXAzTs03CdyJFvAQFStM0nQY=;
        b=W1fvd7ICME8/h4t6s+3CqTIR0GSUZcDnfsBV9An1rNCM7cebjdzGebzAgsPvDODoS3
         2MP04wVpVd/2Cy0btxwif7IhlV2a6Sy0LmxGsqBEHKPg96Fs/GlpaX347Pn8Qyt3j2uc
         3Bsm6KAgzJL3Ho6f7jwB/HwTIXSh0OnaNjYLCPeDWw9/AcaTBvLRQ9AWqbY1s6opLRNh
         5aY4wv5svNSRqAwRv6fw3OAIdZ+UbIjMy0SufzWVM2KAnbd4K6xuhgsrv6Qm90DsNQR6
         /b6DRqp+t17bSd52VcwxCk/ljdye67fVfS2XlRy2AgpXzRfGHd4jdp6tZjnkAisXGuqh
         sFug==
X-Gm-Message-State: APuU4Z+rcZAlxaVgvuh3iW84X6qDD8XI/+YcVrbdRsTPfDaLpdZFlNKP
	u6n0bRhapGvlWTwutIZ6NMzfARSAS5QOV0DFV4LP8PcMRy+8uUjV5uEeuh7Xk/exToM=
X-Gm-Gg: AZFdTZd6teALwkElYfiCFpIjWjjpWpMuLwMVhpGdblov9ljt/uMSbRuTFGpZ2B82T9H
	fAM+50Ps4cJi8u6FcCveImLsK16Dgf4WbWDr+98hqvdB4gQVLdPR1rcXX9Ua3mQFpxGmMJLhZpy
	SjaE0HTkXZZtBrmLgRazYqMhS2xFVDFx/L2hePTlcLhD7FLycI566ZWtROpx8luyQmyj1RmP00l
	9WacJN/MWACNzyT9FCp6Mtn3lZPhZjwTpkHSXflHQOqs1OXU/+ANHbSV6+4Aql1XRTddaylGBdh
	PsTTO3LdoXJ6WeIe5tAHqH7HBb3CVDrBQdmXpUiV3cIOMPtu2tK0+mC4umnUnN4ixAAvmQrMHz/
	6L4dlTXsGBrUOWp1ejg9GnxpCYhZNl3lzWrogzdQjokidzJ97e/1vUldEMu+rCiHAly50qUFOra
	D9ENpmJ0E+ozB7qNlJ4GCbsx7B1Fm2XtTTjZH4IxDzssmRV2jZ33NVbUR8MNVuhTqRf9pDbVCR4
	tbsVCNhUtHs4WB2H4jfEt6lA6AyiLx/GunrXkcGbhg+thnweoK1MEFnDTp4Nl+D0jr6E4VrXMaf
	R/207iPg/COT+GaVg1G7DP2CdktmOynOl2FAbM8BVlGe9rMxOvvt
X-Received: by 2002:a05:600d:10:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bc11ede5a4mr18617355e9.1.1796824759035;
        Wed, 09 Dec 2026 05:59:19 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ceaa10sm36897445e9.6.2026.12.09.05.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:59:16 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 2/6] Bluetooth: hci_sync: Disable PA before power off clears the sets
Date: Wed,  9 Dec 2026 14:58:43 +0100
Message-ID: <20261209135847.692804-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209135847.692804-1-rolandschober1968@gmail.com>
References: <20261209135847.692804-1-rolandschober1968@gmail.com>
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

The controller answers LE Clear Advertising Sets with Command Disallowed
while periodic advertising is enabled on a set (Core specification,
Vol 4, Part E, 7.8.60). hci_power_off_sync() clears the advertising
sets before the connections are terminated. A BIG is the one user of
periodic advertising so far: while one runs the command fails, and the
power off with it:

  Bluetooth: hci0: Opcode 0x203d failed: -16

  # btmgmt power off
  Set Powered for hci0 failed with status 0x0a (Busy)

The BlueZ emulator accepts the command in that state, which is why no
tester shows it. With the emulator following the specification [1] the
BAP broadcast cases of test-functional fail, as the controller is power
cycled between two cases.

Disable the periodic advertising of all instances before the sets are
cleared at power off. If the controller refuses that for an instance
the power off goes on and the result of LE Clear Advertising Sets
counts: an instance can have the mark for a set the controller no
longer has, after it was closed without being powered off. A command
which did not get through, for a timeout, a signal or a controller
which is being removed, ends the power off there: the next one would
only wait for the same.

The periodic advertising of a BIG carries its BIGInfo. Where a BIG is
closed, the BIG is terminated first, as some controllers want it, since
commit 8b55108e8ebf ("Bluetooth: hci_conn: Terminate a BIG before its
periodic advertising").
At power off that is queued when the connections are terminated, behind
the power off itself. Terminate the BIGs which have been created before
the periodic advertising is disabled, and delete their BISes then, also
one which is kept open for a socket to bind to it again, as
hci_disconnect_all_sync() does later: the controller has them no more,
also if a later step of the power off fails, and the queued work finds
no BIG to terminate again. A BIG whose command did not get through
stays as it is, and the power off ends there.

Three cases stay as they are today: a BIG whose last BIS was closed
just before the power off, as its termination is queued behind the
power off, a BIG whose LE Create BIG has not completed yet, and a BIG
on the advertising set 0x00. That one has no instance which would
record its periodic advertising, which is not disabled when the BIG is
closed either.

Nothing but the power off is changed. Remove Advertising for the
instance of a BIG, and for all instances while one of them is that of
a BIG, is still sent to the controller, which refuses it, so that the
BIG keeps the train which carries its BIGInfo.

Link: https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/ [1]
Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_sync.c | 157 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 138 insertions(+), 19 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..4bf6746b031f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2392,6 +2392,134 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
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
+/* The controller refuses LE Clear Advertising Sets while one of the sets has
+ * periodic advertising enabled. A status of the controller does not end
+ * this: it may not have the set any more, and the result of LE Clear
+ * Advertising Sets, which follows, decides. A command which did not get
+ * through does: the next one would not either, and would only wait for its
+ * timeout as well.
+ */
+static int hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 ids[U8_MAX];
+	size_t i, n;
+	int err;
+
+	if (!ext_adv_capable(hdev))
+		return 0;
+
+	n = adv_instance_list_copy(hdev, ids);
+
+	/* Does nothing for an instance without periodic advertising */
+	for (i = 0; i < n; i++) {
+		err = hci_disable_per_advertising_sync(hdev, ids[i]);
+		if (err < 0)
+			return err;
+	}
+
+	return 0;
+}
+
+/* The first BIG which has been created and is not terminated yet */
+static u8 hci_find_created_big(struct hci_dev *hdev)
+{
+	struct hci_conn *conn;
+
+	lockdep_assert_held(&hdev->lock);
+
+	list_for_each_entry(conn, &hdev->conn_hash.list, list) {
+		if (conn->type == BIS_LINK && conn->role == HCI_ROLE_MASTER &&
+		    test_bit(HCI_CONN_BIG_CREATED, conn->flags))
+			return conn->iso_qos.bcast.big;
+	}
+
+	return BT_ISO_QOS_BIG_UNSET;
+}
+
+/* The controller has terminated the BIG, or does not know it: its BISes are
+ * gone, as after hci_disconnect_all_sync(), and none of them is left with a
+ * BIG to terminate. That includes one which is kept open for a socket to
+ * bind to it again. Deleting one may delete others which are linked to it:
+ * look for the next one from the start.
+ */
+static void hci_big_terminated(struct hci_dev *hdev, u8 big)
+{
+	struct hci_conn *conn;
+	bool found;
+
+	lockdep_assert_held(&hdev->lock);
+
+	list_for_each_entry(conn, &hdev->conn_hash.list, list) {
+		if (conn->type == BIS_LINK && conn->role == HCI_ROLE_MASTER &&
+		    conn->iso_qos.bcast.big == big)
+			clear_bit(HCI_CONN_BIG_CREATED, conn->flags);
+	}
+
+	do {
+		found = false;
+
+		list_for_each_entry(conn, &hdev->conn_hash.list, list) {
+			if (conn->type != BIS_LINK ||
+			    conn->role != HCI_ROLE_MASTER ||
+			    conn->iso_qos.bcast.big != big)
+				continue;
+
+			hci_conn_failed(conn, HCI_ERROR_LOCAL_HOST_TERM);
+			found = true;
+			break;
+		}
+	} while (found);
+}
+
+/* A BIG is terminated before the periodic advertising which carries its
+ * BIGInfo is disabled, see terminate_big_sync(). That one is queued when the
+ * last BIS of the BIG is closed, which is too late for power off: terminate
+ * here what has been created. A BIG stays as it is if the command did not
+ * get through, and the power off ends there.
+ */
+static int hci_terminate_bigs_sync(struct hci_dev *hdev)
+{
+	u8 big;
+	int err;
+
+	while (1) {
+		hci_dev_lock(hdev);
+		big = hci_find_created_big(hdev);
+		hci_dev_unlock(hdev);
+
+		if (big == BT_ISO_QOS_BIG_UNSET)
+			return 0;
+
+		err = hci_le_terminate_big_sync(hdev, big,
+						HCI_ERROR_LOCAL_HOST_TERM);
+		if (err < 0)
+			return err;
+
+		hci_dev_lock(hdev);
+		hci_big_terminated(hdev, big);
+		hci_dev_unlock(hdev);
+	}
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2991,25 +3119,6 @@ static int hci_pause_advertising_sync(struct hci_dev *hdev)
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
@@ -6774,6 +6883,7 @@ static int hci_disconnect_all_sync(struct hci_dev *hdev, u8 reason)
 
 /* This function perform power off HCI command sequence as follows:
  *
+ * Disable Periodic Advertising
  * Clear Advertising
  * Stop Discovery
  * Disconnect all connections
@@ -6796,6 +6906,15 @@ static int hci_power_off_sync(struct hci_dev *hdev)
 			goto out;
 	}
 
+	/* A BIG goes before its periodic advertising, and periodic advertising
+	 * before the advertising sets are cleared.
+	 */
+	err = hci_terminate_bigs_sync(hdev);
+	if (!err)
+		err = hci_disable_per_advertising_all_sync(hdev);
+	if (err)
+		goto out;
+
 	err = hci_clear_adv_sync(hdev, NULL, false);
 	if (err)
 		goto out;
-- 
2.47.3

