Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005896;
	b=Eb5n3wgmUz15aHvF7zP+dXX6H8O8RbvLDozIH+lmUNVP45DhEZ1XJhsrnJ3yYxe25SUv
	 7grlW8JMxtN2bJurZzRcieRXlUB4Wo660AjcSQNZ/iPwT5jYk0Y1ZwKT3ARx2alzIXbfj
	 KJ06iKrcqZqskoMdR1CTQWYoOPYNaZmq3D5v6oxTP0dCvqVTwLCkk4GdE/noDKCBnAWZD
	 MH1mu8O8oibZcQgbtrP1xYnwoYpv3DRW/5CvaLw9ZNqOVRT5G9NJuB7WcFF0LEvF6QzT3
	 oyYNLU//BOtsLyjEx4kkBoD3a5W7HBLKkrwkZCUjfc9uQuCUEw730mm4Nq+2TGUR8Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zrhk375oFxC/9kLH/rNFDcAC7DoMIY1R/isP20179Q=;
	b=V0GFSsxJeATbgyWBgG4V2r3w/1aP9eHOfdn7nbm1ci9JsbYD75swU0uWzCleqB+VYo6a
	 ZyZwCp18SUrqdV3in4g7LfUhR4Ip1jPBu7h0aStrjc63CA/Z1DiNIe9RZT2Up0d4G1d7B
	 dIhdDnv9KH2pdW73D84InsdOfbfwYTj4x4w4/b80YJ/jVEcWs7nFR5qTvdQ+w438ktOVt
	 jEhtrCBK1I/gQPJny1is44gbi/3fp798ckrgORIeIFHAxpkIVCiZcZwdbRLT4IqArT13j
	 qk04OmHX5xgBuXsbrB4xPTYFK43WXGBvr4N/wvJlWD4PTJfjuw12j+elgC4DPVCdOaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGGAR0OJ;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6491606A6A0
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6491606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGGAR0OJ
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7db1113ab5eso628073137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005895; x=1797610695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0zrhk375oFxC/9kLH/rNFDcAC7DoMIY1R/isP20179Q=;
        b=FGGAR0OJP+gmqXwf/Dqznyp1jWPV+HnOPFwriSTIcu0dUEAFl2F5LpkLORo6/Pl8kA
         Pe56FiEHODpLoc4kiHd/h8spZ0NxhJnAYJBp5rI3vG67nK7yjE9DFOIq2TlD1avk6osW
         W/FRy92g0ozmQHBjn6aj5EVPc83MWdCtKyyHwzAAOcDa8yVRCs00dtODOAObGVLEEDR0
         8YzY2gUKgN6fU7pOh6I6dv3WacnavErYMcPecibIITdHjwtQ4mkz0hAjxi+GUqgtBJAv
         akLdtKgeQdJ69B66iyBBwCfturBtKxTqi7E5ZL5W8/w3LOm9DBUSSwZqB3HRQ6pIM6Mi
         ebQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005895; x=1797610695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0zrhk375oFxC/9kLH/rNFDcAC7DoMIY1R/isP20179Q=;
        b=ixqIBvEThXWII0MrXcZCKM/tzb11UbET+INOZiiVS/RSahvmXm3b/ugqg/F26r2iyz
         0vphu8hQAjCCTF2IZgwTIYs3Db0ddTsJXt9ScZOStP3Pg0cVzxn/CX+AXCJLxJXIAq4Z
         pNtOTmnxqkD/dLdaf5NJnZAnlQQSt99Ikpgwr4U2v+HHzPwKAlNiwhrJQwYl4HuuYBiy
         fi6isqpTiNbCRhjaQYSUiX9qTNtK2yiBiEwFyZuBTCBm/GgnFaxCPBdR450s3eWUbStF
         kykv/EMVF/MT2g6pjUHu/IKRDbAsmzFh/iyL/dTDghRxzIrJBiGFt3Iwz63Nt/0EPR/a
         QIKw==
X-Gm-Message-State: AB4q+uE6LccZmGaP3E8Jqa2ZL3XN6T7pxp7I3lZHM4dcOiKxyCFLyogF
	6uQtm3VzCThNuQRe/CCqtlXa88iBlPX+VERZxB6vTVSPrxHafwhleoteHQ/zg/26
X-Gm-Gg: AZFdTZcxuesqccMqrJFvcg9v/KrXflyj4/Nx8H7m/aNFIwNm9a0nHKYLB9DD5bber5A
	WdEOZD7hNWoy4cCflFWCSqEPYy7r7h2CyxSWu5n4G3rHhblLLu9sTA4b/1YZHbcPTP2TCulbHd7
	LUPzIcbZT+mk9AGIwMkh0i8fXuIvrznKkuY/tZZJwRQMZYlC2TXAUC/zbJ/Q+2FQ8Kn4CJQTG9i
	8JR9dct4XKxkvoSvvqxYkBBIxnw0TxSCkCxmOdzdhPz0KErSGh+m6KOgGQo+GwJsw6jpiJuP8DX
	Zi8hh9cDCcHWUuei4iWsnrZpu9DujjusNp6Nh2sQNWtEsQuu9cdbmOg2YGztjKVE7ao4PnSQDUU
	mdUDlO/X5qSBBrJ7D24thdlC+iy7uOyRZYIomy4t4WvnaUVkALOHT/x0Hij6XrHo0FEofcw6nPH
	SyD8AqRzqzZlcxAIncDbxjIFIopPQOdVgPTMQshShXpAjpoxDiakxcgNLoiLZUEGnEzrdar7BlW
	fMsWWe8UXGAG85/nvg/dgqvH8Vaq3xHSbXLFHX8+Am6CssWjMzvH50kGwcmSTGLL0JDpwtc4U0c
	dXc44911+XbmXQevz02/HNX0lJumI2zBV2ViSe941TemQGj9O3dwTJGasFaZlKLxjm05Cqt0QOL
	BLRqZUFe6IkufKm76nVC8sIHUWQeMEw4Llys1Rhm9q3bMyL6dyelvq9o=
X-Received: by 2002:a05:6102:2d09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db72d62077mr2474430137.4.1797005894878;
        Fri, 11 Dec 2026 08:18:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.14
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:14 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 28/39] emulator: Make receivers lose a broadcast on broadcaster reset
Date: Fri, 11 Dec 2026 11:17:32 -0500
Message-ID: <20261211161743.4125097-29-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

