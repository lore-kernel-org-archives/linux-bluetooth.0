Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921440;
	b=1MYv9wVo6LAWA5w+WFuxjbtebz52FPa/PTprAfnY8TfP56P9B3dELQG8KiopyZqGriTI
	 5Xegu+sqN244A5VXvaF5Rd2kXVO1q4G9jR8e/DIJCxoMIZhhrZSUqhW86uYreTgQ7KKJj
	 5fB8ZctufsltJxRlmXxXmTB48bWX3EFynHQDChHsP6uN1Qhl6KxmeN/mWcP1Jn4wXBjMl
	 Xi+m0kBQLnFEaAQkrly8tJMPo9dDTu4pbjuPmoXRJeidsbtSEU1xvK6kXsbWtil7RC30V
	 e6LOZoU+siVSC+2oydLH7SQ5ruBZvyg1Lvp7nDdQL2pkaYEt+AfstfValwYAAtuwzSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zrhk375oFxC/9kLH/rNFDcAC7DoMIY1R/isP20179Q=;
	b=jP8b+SSwy/LJvPnP5nbk567ijzMrovrbPLKfTBdFy5T66JpDScNqPrdXfE4j7bFjMPIE
	 70on9hPYThFrfCUez/Lc7o50hXHBeuRV5FUglp8EQ6lCVX0zrblum+nhQsRKFACkC21Vx
	 XnZ6Hfq8rc2mA+KtooYTv5gAXUzMas588KGOZtDurS9mWK/v/4I1pgQeuZeRFTeJuekvQ
	 aiamjds0ovXHA4Uln4QSSC8V3U6wbFn2yrdYWjW6G9mET1QvXAWRWDk1dLW18ezzJzO9D
	 J9crTwqQqkaDwbGbLovHtWDBv1uzwjRsNhFkKheX8kqVt2wPOXsdi27MSYgOuyHe/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmIp73Gb;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD7A606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD7A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmIp73Gb
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-74ab99038afso52637137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921439; x=1797526239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0zrhk375oFxC/9kLH/rNFDcAC7DoMIY1R/isP20179Q=;
        b=gmIp73GbpPRRx21GBJXEdeO/wp2mMTl/kt2aF0M4Wsj1jt78ogwJaAslTbux1GlQ6L
         FaeawI4ZzxpNdB3ojOBXJBlIlm0GPpXakMFLPecaqrJS96jig3PXCvH/qokGBQa51C0t
         qWrvEuKzAbwC06FMfeoZnkmnD8RCRny5K86LY/aYK6TJkHTMNbBVvbKIu/+sJeyki+U3
         DtfiqkucrRvH1T4QKZAWthlCa+C7h+0HSQqxT07QihyWOeHfKkBfR5HOltbSVIK2Lkkt
         qveddQD4vn9nchFzoUoYspojxPTVRZbBA/gnDcR5mXZDI+ZHBLudKxUPDyc1S0B0vLQc
         EKOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921439; x=1797526239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0zrhk375oFxC/9kLH/rNFDcAC7DoMIY1R/isP20179Q=;
        b=eQw1e72e1aOtR3TE5MEGkC4d/qo5D2jnVT4r439IutMHnevZj1g/UjEBs2L6Dk05Zw
         S0mKUSF/AeIqf/81/a7dS7mYmGnwJ42IbZboqHrjI+8D4XqieS+0U6Q99j5a75g3wDDl
         nteqFO9gHzoYxG1bs4+aMpH58TPmjbT5nyYFR/7FQDWMjgndlMMxbzC5VGmQqInczbtL
         QWUPwHnFONZ21gDt+ncgLau/TJi3hATG/coEqwzuZBlGX5RluVaqxMvhfAmWU9A/z2B0
         JyUhSRwnQmQVWUXaKuDPqAb4+p957tz2HT9SLVygmxBIWPNh6sAmSLSDUIZIlt/vzR1/
         WZJw==
X-Gm-Message-State: AB4q+uFD7SofKVaOjzmmkpjyubrgGfHAznm4ka04HrAXiFjo46zzKH8I
	QeVTH7/Z9hhiHOP5H5yVs4ybsI/0RBiY4lquoM/rVfiktcVFrK08x8gADTGmu+qJ
X-Gm-Gg: AZFdTZc70ik0IOOCWHoYlrPGb8f97etmTT9rGx8QZRfpdCkIE8lFCuwvDtDNBkxqoas
	wus+jfZOodlq4x3iEZIx44sHXlVe2vT8fJSOg/c3aM0pSe4bgXPo7rV4F1GfFkeIuW2B5CgOrYL
	Jk4VkqFV+hmKH0AQPr0/H1wNcsSrQnqOneUQLyY9sblhkaVl8H56TtjAlOWp4hqlTItOl/wdoip
	1P++9OLxgk6J2herE8vQIHVOiZIYbJDFtFk8vd/dl/9lMvcx/HNe01FIQ5j6uAqQMHwRQ4zP2ZD
	YscxRiRc/jIIfGI3y6qVDJtFC9SGGaHiAyVOd8T5JdpLkOpnMQfa4jY3/Sk/yNOfJliN/psG5nx
	ZDK0mPKgcAZmNhHsaMspJJ2sDbEHpwwTx/WOPOQkAPJJ4+JvqiHCm2fww/R8IVNfGug53LNWV9m
	o2UQ+mRlZLynSOUTDKR05qlQ98K5X6ajhnkhTu1pfgzck/pPtxFDDv1FdaKuyZBtwt/7v0lZxSA
	hf0XZ69cyh3eWAWUUUE1ZVzFA6rk5UgfP6OPZ/qcG8bxCj3KGB/We1uFU55HKM/EFP6vgvLNKpq
	RYRjbtn4xcTSOHrU3yvuaGik06rLfRYpgK4qVejk8Wes2zIBY21ul4hI8ZKIWnXJepqsDorUZHu
	g0v6X0bPLii1A7AwKpHLusKsCPJqnCI0oCFTb1q3z/AnHg/CqBPypWK0=
X-Received: by 2002:a05:6102:f83:b0:7cc:1192:5636 with SMTP id ada2fe7eead31-7db48ed2640mr4489254137.12.1796921439094;
        Thu, 10 Dec 2026 08:50:39 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.38
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 28/39] emulator: Make receivers lose a broadcast on broadcaster reset
Date: Thu, 10 Dec 2026 11:49:52 -0500
Message-ID: <20261210165003.3579200-29-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

A broadcaster resetting, e.g. as its adapter is powered off, removed its
BIGs and periodic advertising without the receivers synchronized to them
being told, so they stayed synchronized forever instead of getting LE
BIG Sync Lost and LE Periodic Advertising Sync Lost as with a real
controller once the broadcast is gone.

Terminate the BIGs of the broadcaster on reset as when it terminates
them, reporting the loss with Connection Timeout, and report the loss of
its periodic advertising.

Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 84 ++++++++++++++++++++++++++++++++++++++----------
 monitor/bt.h     |  1 +
 2 files changed, 68 insertions(+), 17 deletions(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index fdcbc1a0cab4..54d2d7231c0a 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -143,6 +143,7 @@ struct le_per_adv {
 struct le_big {
 	struct btdev *dev;
 	uint8_t handle;
+	bool sync;
 	struct queue *bis;
 };
 
@@ -684,8 +685,23 @@ static void btdev_init_param(struct btdev *btdev)
 	btdev->country_code = 0x00;
 }
 
+static void le_big_terminate(struct btdev *dev, struct le_big *big,
+							uint8_t reason);
+static void le_pa_sync_lost(struct le_per_adv *pa);
+static bool match_remote(const void *data, const void *match_data);
+
+static bool match_big_broadcaster(const void *data, const void *match_data)
+{
+	const struct le_big *big = data;
+
+	return !big->sync;
+}
+
 static void btdev_reset(struct btdev *btdev)
 {
+	struct le_big *big;
+	int i;
+
 	/* FIXME: include here clearing of all states that should be
 	 * cleared upon HCI_Reset
 	 */
@@ -695,6 +711,23 @@ static void btdev_reset(struct btdev *btdev)
 		btdev->inquiry_id = 0;
 	}
 
+	/* The receivers synchronized to a BIG of the broadcaster lose it */
+	while ((big = queue_find(btdev->le_big, match_big_broadcaster, NULL)))
+		le_big_terminate(btdev, big, BT_HCI_ERR_CONN_TIMEOUT);
+
+	/* As do the receivers synchronized to its periodic advertising */
+	for (i = 0; i < MAX_BTDEV_ENTRIES; i++) {
+		struct btdev *remote = btdev_list[i];
+		struct le_per_adv *pa;
+
+		if (!remote || remote == btdev)
+			continue;
+
+		while ((pa = queue_remove_if(remote->le_per_adv, match_remote,
+								btdev)))
+			le_pa_sync_lost(pa);
+	}
+
 	queue_remove_all(btdev->conns, NULL, NULL, conn_remove);
 	queue_remove_all(btdev->le_ext_adv, NULL, NULL, le_ext_adv_free);
 	queue_remove_all(btdev->le_per_adv, NULL, NULL, free);
@@ -7794,28 +7827,22 @@ static bool match_bis(const void *data, const void *match_data)
 	return queue_find(big->bis, NULL, conn);
 }
 
-static int cmd_term_big_complete(struct btdev *dev, const void *data,
-							uint8_t len)
+/* Terminate a BIG of the broadcaster, the synchronized receivers losing it */
+static void le_big_terminate(struct btdev *dev, struct le_big *big,
+							uint8_t reason)
 {
-	const struct bt_hci_cmd_le_term_big *cmd = data;
-	struct bt_hci_evt_le_big_terminate rsp;
-	struct le_big *big, *rbig;
+	struct le_big *rbig;
 	struct btdev_conn *conn;
 	struct btdev *remote = NULL;
 
-	memset(&rsp, 0, sizeof(rsp));
-	rsp.reason = cmd->reason;
-	rsp.handle = cmd->handle;
-
-	le_meta_event(dev, BT_HCI_EVT_LE_BIG_TERMINATE, &rsp, sizeof(rsp));
-
-	big = queue_find(dev->le_big, match_big_handle,
-			UINT_TO_PTR(cmd->handle));
-	if (!big)
-		return 0;
-
 	/* Cleanup existing connections */
 	while ((conn = queue_pop_head(big->bis))) {
+		/* The BIS may already be gone, e.g. removed along with the
+		 * connection of a receiver which reset.
+		 */
+		if (!queue_find(dev->conns, NULL, conn))
+			continue;
+
 		if (!conn->link) {
 			conn_remove(conn);
 			continue;
@@ -7832,7 +7859,7 @@ static int cmd_term_big_complete(struct btdev *dev, const void *data,
 			if (rbig) {
 				memset(&evt, 0, sizeof(evt));
 				evt.big_handle = rbig->handle;
-				evt.reason = cmd->reason;
+				evt.reason = reason;
 				le_meta_event(remote,
 						BT_HCI_EVT_LE_BIG_SYNC_LOST,
 						&evt, sizeof(evt));
@@ -7848,6 +7875,27 @@ static int cmd_term_big_complete(struct btdev *dev, const void *data,
 
 	queue_remove(dev->le_big, big);
 	le_big_free(big);
+}
+
+static int cmd_term_big_complete(struct btdev *dev, const void *data,
+							uint8_t len)
+{
+	const struct bt_hci_cmd_le_term_big *cmd = data;
+	struct bt_hci_evt_le_big_terminate rsp;
+	struct le_big *big;
+
+	memset(&rsp, 0, sizeof(rsp));
+	rsp.reason = cmd->reason;
+	rsp.handle = cmd->handle;
+
+	le_meta_event(dev, BT_HCI_EVT_LE_BIG_TERMINATE, &rsp, sizeof(rsp));
+
+	big = queue_find(dev->le_big, match_big_handle,
+			UINT_TO_PTR(cmd->handle));
+	if (!big)
+		return 0;
+
+	le_big_terminate(dev, big, cmd->reason);
 
 	return 0;
 }
@@ -7934,6 +7982,8 @@ static int cmd_big_create_sync_complete(struct btdev *dev, const void *data,
 		return 0;
 	}
 
+	big->sync = true;
+
 	for (i = 0; i < cmd->num_bis; i++) {
 		conn = conn_link_bis(dev, remote, i);
 		if (!conn)
diff --git a/monitor/bt.h b/monitor/bt.h
index 59bc90ccd30d..0e4746f06f28 100644
--- a/monitor/bt.h
+++ b/monitor/bt.h
@@ -4614,6 +4614,7 @@ struct bt_hci_evt_le_big_complete_v2 {
 #define BT_HCI_ERR_AUTH_FAILURE			0x05
 #define BT_HCI_ERR_PIN_OR_KEY_MISSING		0x06
 #define BT_HCI_ERR_MEM_CAPACITY_EXCEEDED	0x07
+#define BT_HCI_ERR_CONN_TIMEOUT			0x08
 #define BT_HCI_ERR_CONN_ALREADY_EXISTS		0x0b
 #define BT_HCI_ERR_COMMAND_DISALLOWED		0x0c
 #define BT_HCI_ERR_UNSUPPORTED_FEATURE		0x11
-- 
2.56.1

