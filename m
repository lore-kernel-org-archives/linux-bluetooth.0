Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820973;
	b=SfnocpnEpw7egWukSJHPCMRZHVuEn9EOIJGTcp4cWVd5Ske26LbViuOv0gMrPLvv16Hn
	 fQ9CTe7LtilLSLI+zOQqANTUg3Tqy/AYvTVgyLcgDOeHRkC11dTLDOOKqK+Ivfax60vZm
	 t5TLqbdWiH0zHTToYVYUzg0XGBOTD3jeInGVe0r5sxfRgqeK0HcREqh+iNpOgNZ6vTOU5
	 3n4/A3RRuSpT63AO62NOnr08s7ZkhYxGRLTmcKrfM9CSb/XXuY36am4t7a8QVw0JVf1l2
	 fMp7DGqKGCmlWGumjwKLMVbLJeP/7qM71m1hWqCt6ECrYBvYY5rH+FnAv6lLPGbkBqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K2oDFFxKfF8rGfEP00D2Kt/qFNt73Xji4jl7TNOv38c=;
	b=wTk0Ethg7u4KLiPyrKhGCN22Vq1KkkNkBhuYuLSvjtlwm0MUdqERWqC8dWv/xNwHqmtv
	 96cEnlCmTz910iLJRHb86GfSZfh+0dlKuDJ2Gj2Sungq+86HaQ5fSxEN94ZhDckzO5rOO
	 4JYVqYznc5/LrrXOG/GZE6bp2DZmrsP5BKn3qRmPtSsCv/ReObidQ3gGXVN/PQdFCAC6j
	 dPs8oTiQM1Lv2HI4orM53jONggtC/1Rcwd1YFxR2e91qYUbFcGoe9WV778BmE9tqc1fj+
	 YyguRFB4keLY8HYr4NzYx/KbgFQfLxnz1exU5jOxA9rEY8f+aqziZ1FRYNM8Ck9DMyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS1tyZxk;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B800B606A33F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B800B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS1tyZxk
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4dd794ecbbbso63077f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820971; x=1797425771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2oDFFxKfF8rGfEP00D2Kt/qFNt73Xji4jl7TNOv38c=;
        b=jS1tyZxkNLulIgxKLVF/Tv/kMFpSkrcJkNmu8QT98Syg6c92CNezbEO+ZU61VFfhoJ
         eMS+rZxoGiqml6iUedBo3rnIOkmDiWCj+5si7zHwnnR/lC7oCRq7h7e4lKHCEbXow0q1
         mjw4cPHurLpoEItFyyvXKTTAyaeu8+UUxgBhGf5QYS5sFyuUUxYfyW4Ku/qL+T0KgVCi
         WJUc/hjysw/sko58JexitFDQfQbQTlYdu8dRmY6PCuZpx8mR7F0sN/M7cWOuz+79VnUr
         +0i0eGHiNd/bdPcm/D0BgEjW06w1rg7DHsgnvnKgm/ck5zeFn168B7jvDNczXK8TYN3L
         +ITA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820971; x=1797425771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2oDFFxKfF8rGfEP00D2Kt/qFNt73Xji4jl7TNOv38c=;
        b=lwH6ToPLlHYoqyCKDoALIVG4s7yYZ0QWrxEPEa6g3RSJUexROSSAeJRo6rIV346ZqA
         bskSRnT8vGnjN4UJQ0Lq4yd034z2tXP8sZz8CCQU5bxudpGjDOpyiNEufPQAoUf3P1pk
         VfNheHO4k1le7wao8UdlKYYS49I4VNB5HbusLkvYnSuMCi4muQEliSdXwwcIOY0qwLqz
         n2vlp3Eio9MFJzWiI3vkyRM7ZrlkyoEbTfNk7DuO1tWXYnJOfeqH5yYqko5zPno7hkdm
         mUYarHr2e9DmAU2C68Payd9veMTYmMaAM7aDV1Rc9oy8PB3UwI0DxSHrtYBLwPPKAxvr
         9UtA==
X-Gm-Message-State: AB4q+uHu/cGL/8DRxfUcoEdNcnOt6AMrDdpaYeMdOphb/TGeIaMUwppd
	C01ui4mkGZPBaKEaOdCBv3PyoFG6S8u4t1rL0eDekdmW4AC8dzYXeV7Znc9nFNUV
X-Gm-Gg: AZFdTZdqkpYTBLHmE1mukAqFhaoIUVCtllJjojm53xDSCnO/QvKobfWNhoFXSo/Eoj/
	kgvcxSeN/DDJXG+87FiUmzYMhOBQVzufe1NaX9N6kWP+WXgf+8VV2++wxp5BjGHPlScMfE2bjPk
	A+1rZFm1C7SGs+CbhZmv2HRRyOzMwVvdIhjqHjAD4KGgWeg9VP031zA4CdPLZPYJQ0P3bqnGPtu
	tq5Po5gAB1zrrtvvNJW964BCOfNE4fBTqyY/cWBW8APjKNwRo8N8fFPDul0BtLxLi7NBSDul0oE
	18/MqnACnnfbuglM3PdWxbYlO7sO8ExPAXE3WuUsRiEetnERWUaCB2SzprIsENquiinOEGONNI3
	Snq4LjeirqU47R3c+2dMYCnNXQGBsoTSxIMEyJTLXoh/mFdb6EwnPIPCLdkQZhTRoIpW91Pllp/
	v8YQhI/D/hkNLQx0yyEz9V0JBAIlhWyRTEFa88R8X1IDumQw2sNRxMf9zWCGUU+M33E8njlVx0G
	zi3gAxXtkb70EP1TKAkCuW2WyZx++dJZMJRoeQeeLK4EKbyJA01OPBK+rtqWgtn1knSddSn69eJ
	h0a3b7ZylHs1tF805g/e3aRF6liXlvNyDfjOlvt5lk7bAcNcCR1z
X-Received: by 2002:a05:6000:981:b0:491:2367:1dca with SMTP id ffacd0b85a97d-4e0f7b74323mr2338310f8f.3.1796820970909;
        Wed, 09 Dec 2026 04:56:10 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm6237805f8f.4.2026.12.09.04.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:10 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 2/6] Bluetooth: hci_sync: Disable PA before power off clears the sets
Date: Wed,  9 Dec 2026 13:55:53 +0100
Message-ID: <20261209125557.602048-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125557.602048-1-rolandschober1968@gmail.com>
References: <20261209125557.602048-1-rolandschober1968@gmail.com>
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
cleared at power off. If that fails for an instance the power off goes
on and the result of LE Clear Advertising Sets counts: an instance can
have the mark for a set the controller no longer has, after it was
closed without being powered off. Only -ENODEV ends the power off
there: the controller is being removed, and each further command would
wait for its timeout.

The periodic advertising of a BIG carries its BIGInfo. Where a BIG is
closed, the BIG is terminated first, as some controllers want it, since
commit 8b55108e8ebf ("Bluetooth: hci_conn: Terminate a BIG before its
periodic advertising").
At power off that is queued when the connections are terminated, behind
the power off itself. Terminate the BIGs which have been created before
the periodic advertising is disabled, and clear HCI_CONN_BIG_CREATED so
that the queued work does not terminate them again.

Nothing but the power off is changed. Remove Advertising for the
instance of a BIG, and for all instances while one of them is that of
a BIG, is still sent to the controller, which refuses it, so that the
BIG keeps the train which carries its BIGInfo.

Link: https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/ [1]
Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_sync.c | 113 ++++++++++++++++++++++++++++++++-------
 1 file changed, 94 insertions(+), 19 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..fe61527d31bd 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2392,6 +2392,90 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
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
+ * periodic advertising enabled. An error does not end this: the controller
+ * may not have the set any more, and the result of LE Clear Advertising Sets,
+ * which follows, decides. No command gets through once the controller is
+ * gone: each would only wait for its timeout.
+ */
+static int hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 ids[U8_MAX];
+	size_t i, n;
+
+	if (!ext_adv_capable(hdev))
+		return 0;
+
+	n = adv_instance_list_copy(hdev, ids);
+
+	/* Does nothing for an instance without periodic advertising */
+	for (i = 0; i < n; i++) {
+		if (hci_disable_per_advertising_sync(hdev, ids[i]) == -ENODEV)
+			return -ENODEV;
+	}
+
+	return 0;
+}
+
+/* A BIG is terminated before the periodic advertising which carries its
+ * BIGInfo is disabled, see terminate_big_sync(). That one is queued when the
+ * last BIS of the BIG is closed, which is too late for power off: terminate
+ * here what has been created, and leave nothing to terminate for it.
+ */
+static int hci_terminate_bigs_sync(struct hci_dev *hdev)
+{
+	struct hci_conn *conn;
+	u8 big;
+
+	while (1) {
+		big = BT_ISO_QOS_BIG_UNSET;
+
+		rcu_read_lock();
+
+		list_for_each_entry_rcu(conn, &hdev->conn_hash.list, list) {
+			if (conn->type != BIS_LINK ||
+			    conn->role != HCI_ROLE_MASTER ||
+			    !test_bit(HCI_CONN_BIG_CREATED, conn->flags))
+				continue;
+
+			if (big == BT_ISO_QOS_BIG_UNSET)
+				big = conn->iso_qos.bcast.big;
+
+			if (conn->iso_qos.bcast.big == big)
+				clear_bit(HCI_CONN_BIG_CREATED, conn->flags);
+		}
+
+		rcu_read_unlock();
+
+		if (big == BT_ISO_QOS_BIG_UNSET)
+			return 0;
+
+		if (hci_le_terminate_big_sync(hdev, big,
+					      HCI_ERROR_LOCAL_HOST_TERM) ==
+		    -ENODEV)
+			return -ENODEV;
+	}
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2991,25 +3075,6 @@ static int hci_pause_advertising_sync(struct hci_dev *hdev)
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
@@ -6774,6 +6839,7 @@ static int hci_disconnect_all_sync(struct hci_dev *hdev, u8 reason)
 
 /* This function perform power off HCI command sequence as follows:
  *
+ * Disable Periodic Advertising
  * Clear Advertising
  * Stop Discovery
  * Disconnect all connections
@@ -6796,6 +6862,15 @@ static int hci_power_off_sync(struct hci_dev *hdev)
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

