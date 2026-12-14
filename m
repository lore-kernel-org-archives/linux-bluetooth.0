Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269613;
	b=dP+1LzKnH5AXUUbJ7koDbBpCzHSVj74ajbO6K0B9zW6JRuas5WrOVg+3A9OTbIpBj/0n
	 FM5K4ydzsbyoDWGU/k7DkuKwT7JP6lbdwjKlE5TtD/tVXuf+aWgH7Atiub0H0QELZAxV2
	 W1QkatqVoTkvGlnzp4hbUXoit1ycSpePm8KNKTCz95Tr4C7UjJ6ibEobycqwsZEvHrRjE
	 3fIACsgd+OqQxqCd/glt5qdIb8LyZG0qiK+kSPwWRxCdT8XXSoCFJ6VYrdMbQGxHfonbU
	 AhdX01em4jWGEgU+S2+hhfmdQO8C+9o7bZIHPFPKkDCt2HFlHagQPzgKalezzEtXD2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9wvtdWOt4fiQDAeQUWVmHckg+xo+3pyWj4v4XfMD3sA=;
	b=tGKz3dvjX/+JO1yGG6S0nsGj2YpMPn9nOpBjCnZeSlSIZLQhiKQlcz7MLjuyvRnEK/ph
	 GB165BKmM/jHkIdoZ0saFLe//qppOvGeaPq+owzHfyARKx98cs7ybnCJrspkuDHV0HZ3s
	 8XAvnM8WxlgtNBDWkqbUOwjCNEP4E9/7PEsih79orzQ2bWkpjx53TX82pBFYi9rUXhNpk
	 7Z0cg9+68oFFXi2pXykrYL7EUAzZPTYhHgVaS8OEAqf2pdXJSPGR6/B8TepcnZZmHjHDL
	 OD4c+tUlCdqUbzGHz3EVzRBncwMUWs7nQUml0oWRsUcYValtKmPhvIiLKcW4BDPFZqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Rd6S+/m5";
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEEB606A69E
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEEB606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd6S+/m5
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f17ac6b797so1962835e0c.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269608; x=1797874408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9wvtdWOt4fiQDAeQUWVmHckg+xo+3pyWj4v4XfMD3sA=;
        b=Rd6S+/m5m9WpyVg2GI1l46dvz2XBp8RBwrxjWbiiw1xMkHnRSrsaLqlXI7Pb0bqttX
         mbW9jgDTeyJC36C6cczBQsFRqN+kx43cA2TvZhu9yn+ae57Ymsdwzdfi1F/ucEK2GqTW
         VGFXO2rvZO8TmgVMwR60SaoVVkr1yDIrs2mZUI4GK+JP2n85tvmierd7M34LNy990tNX
         OelwojabxQHGGm8KlVyqq752Mg2KSWRCslxciLDwVW0g+6f1vW9cm1LqCCo4ka9RbFdr
         nEwIS1Yh8pMslM1kmT8XzMQt7uROoqixsnA6KqDKJ5gAvu5zr5/HfoA4mFqnXW0yXf9Y
         /X4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269608; x=1797874408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9wvtdWOt4fiQDAeQUWVmHckg+xo+3pyWj4v4XfMD3sA=;
        b=Yji1TcoE2t1In2GHnoGuzw1es9sEWMpJrnLo+Hx24FViXQXX2RHKww58HYQ+INarES
         qIr/11gPLyyHlKYrC1ZHqrWOcArvDnsMUBYlMfG6Un6M3qafoRTog2TNrXcuyM6FkxNr
         q3DilpsDSAGWsd1WVZid4TROLPKhdlrcYjGlnOu+nZazLbRT0MPnyXHuL3QFhPfUsat/
         5Ka5ECmnhL1qozlavelpDnvAj2L1kYuPRXpLdOmSaw0I1O596aEBCt8vR79GOkZd9ACh
         opEpnXkO8B04jp4tuptFyTqOxEGDsa7bqVtYktUH7eGmSejED/3XOoldAiY7pQa2j0fm
         HWdw==
X-Gm-Message-State: AB4q+uHig9lPhX1R07RphQC+SJt7VTuY1PalCp9QInUx0dkKdsBur9Oe
	cXX2ehePj2+Qa2bu30mNmrIGOSOebz1mtrQrU6iM1chy2auRVVd9N0GMLf93qRoi
X-Gm-Gg: AZFdTZfLOPImNA/BfbBEQWdHG9uzCzAjD8WqKKLY0iJxe26pALfsxAXd2QzZ2CFSxVP
	IOtiNb0F+x/7L3YmSkRcO7I3NOEr5lkOD+0AAhe/EkVuKfCAYbOiAww6w69dHymRzP56jRl9Q7u
	yoShTUehyxo6sYQcpvnaqNhii2XQlzmV8ApZvFpMZIEQVPQxCug0ywX1bpVJaufvHyelv4Z4Mam
	YHodHxCsN9V/9H5tkus6bHmgs1I75Nw/pwYBU4IxOpZgz+jUjCUXqgQ78LU9Jc5LNOW5clAKRPs
	rp6wN3fIj4B9Mi2MiAam+EqztVrlHOW7MI2CFqNntrxYVb0hH1zscZgAbhkYizxisOmlBFD+fbN
	WVZ2weGqJNiWTwjCFQ/48dUhT/YugUjTpcLIZ8EUVqOtTJ9+rv8sCxY3CFyvmZViUO6b5HOMQeA
	xWCxPHI+XV23jwKPAPFktdQ4u8zt8LW34C0+t2Mb1W+J6+h7IJXJsbo8EC+4XEOH1uG4rcnbgK3
	E0zh5BYvYpCFIBRrcbKBlk/PMm9ZBx7SrA6ved9IB1fI4Hwp68oXY7B2Mn+IMCK7Deo+kvytAfM
	kReEucY1Mj1Uec1vEc1F+NPhW2IaDgyNLcd8YlULoZEK5pELY2u/FQ377Yk9L2hT8nK3PNiO1a+
	cq0IGOIxt/he2MpOHjIEwVrhTyBorb746FUF4xjI0uB2upuwUZVwXKSQ=
X-Received: by 2002:a05:6122:e166:b0:5ee:70e1:55c6 with SMTP id 71dfb90a1353d-5f1800a82aamr3783048e0c.3.1797269608308;
        Mon, 14 Dec 2026 09:33:28 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:27 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 28/39] emulator: Make receivers lose a broadcast on broadcaster reset
Date: Mon, 14 Dec 2026 12:32:43 -0500
Message-ID: <20261214173255.1070867-29-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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
its periodic advertising. Report the loss of a BIG to every receiver
synchronized to its BIS, rather than only to the first one, which also
applies to LE Terminate BIG.

Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 134 ++++++++++++++++++++++++++++++++++-------------
 monitor/bt.h     |   1 +
 2 files changed, 98 insertions(+), 37 deletions(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index fdcbc1a0cab4..b9f126c58e7c 100644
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
@@ -7794,14 +7827,72 @@ static bool match_bis(const void *data, const void *match_data)
 	return queue_find(big->bis, NULL, conn);
 }
 
+/* Terminate a BIG of the broadcaster, the synchronized receivers losing it */
+/* Report the loss of its BIG to a receiver, once per device */
+static void le_big_sync_lost(struct btdev_conn *conn, uint8_t reason,
+						struct queue *notified)
+{
+	struct btdev *remote = conn->dev;
+	struct bt_hci_evt_le_big_sync_lost evt;
+	struct le_big *rbig;
+
+	conn->link = NULL;
+
+	if (queue_find(notified, NULL, remote))
+		return;
+
+	queue_push_tail(notified, remote);
+
+	rbig = queue_find(remote->le_big, match_bis, conn);
+	if (!rbig)
+		return;
+
+	memset(&evt, 0, sizeof(evt));
+	evt.big_handle = rbig->handle;
+	evt.reason = reason;
+	le_meta_event(remote, BT_HCI_EVT_LE_BIG_SYNC_LOST, &evt, sizeof(evt));
+	queue_remove(remote->le_big, rbig);
+	le_big_free(rbig);
+}
+
+static void le_big_terminate(struct btdev *dev, struct le_big *big,
+							uint8_t reason)
+{
+	struct queue *notified = queue_new();
+	struct btdev_conn *conn, *link;
+
+	/* Cleanup existing connections */
+	while ((conn = queue_pop_head(big->bis))) {
+		/* The BIS may already be gone, e.g. removed along with the
+		 * connection of a receiver which reset.
+		 */
+		if (!queue_find(dev->conns, NULL, conn))
+			continue;
+
+		/* Every receiver synchronized to the BIS loses it */
+		if (conn->link) {
+			le_big_sync_lost(conn->link, reason, notified);
+			conn->link = NULL;
+		}
+
+		while ((link = queue_pop_head(conn->links)))
+			le_big_sync_lost(link, reason, notified);
+
+		conn_remove(conn);
+	}
+
+	queue_destroy(notified, NULL);
+
+	queue_remove(dev->le_big, big);
+	le_big_free(big);
+}
+
 static int cmd_term_big_complete(struct btdev *dev, const void *data,
 							uint8_t len)
 {
 	const struct bt_hci_cmd_le_term_big *cmd = data;
 	struct bt_hci_evt_le_big_terminate rsp;
-	struct le_big *big, *rbig;
-	struct btdev_conn *conn;
-	struct btdev *remote = NULL;
+	struct le_big *big;
 
 	memset(&rsp, 0, sizeof(rsp));
 	rsp.reason = cmd->reason;
@@ -7814,40 +7905,7 @@ static int cmd_term_big_complete(struct btdev *dev, const void *data,
 	if (!big)
 		return 0;
 
-	/* Cleanup existing connections */
-	while ((conn = queue_pop_head(big->bis))) {
-		if (!conn->link) {
-			conn_remove(conn);
-			continue;
-		}
-
-		/* Send BIG Sync Lost event once per remote device */
-		if (conn->link->dev != remote) {
-			struct bt_hci_evt_le_big_sync_lost evt;
-
-			remote = conn->link->dev;
-
-			rbig = queue_find(remote->le_big, match_bis,
-							conn->link);
-			if (rbig) {
-				memset(&evt, 0, sizeof(evt));
-				evt.big_handle = rbig->handle;
-				evt.reason = cmd->reason;
-				le_meta_event(remote,
-						BT_HCI_EVT_LE_BIG_SYNC_LOST,
-						&evt, sizeof(evt));
-				queue_remove(remote->le_big, rbig);
-				le_big_free(rbig);
-			}
-		}
-
-		/* Unlink conn from remote BIS */
-		conn_unlink(conn, conn->link);
-		conn_remove(conn);
-	}
-
-	queue_remove(dev->le_big, big);
-	le_big_free(big);
+	le_big_terminate(dev, big, cmd->reason);
 
 	return 0;
 }
@@ -7934,6 +7992,8 @@ static int cmd_big_create_sync_complete(struct btdev *dev, const void *data,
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

