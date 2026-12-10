Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937142;
	b=Ci3ZwBccfT2iRfuzVn2e/h1gVk0vdz2QDFHt5a15xHYQ0Jkyy0FzHVEnkXff/mlAGody
	 9U6SDF1w5j7wkzIl0mGnerhwq1ExNf3ThnPzu0ZYy2jZUAYDqn9y4Mroi4CD72NSrGyu0
	 +Vf345geRJjGnqdVQBVEKnZ2REJFyY7ban4Qnz8yoidUJsj3f6Ru4rkFlCs7b2U/WXOYQ
	 P4QM8d82b8adk3a8U0g6Ppv1R22b5aIewH1XALsV+2rbC+c11FUp+4/yG2JaOjGJDiYh9
	 KlU7g7S5Srwg55+uydFfG1SVnAXPITQlpXFLJq9P5RqkWxt3oZYa5AQnjPMLGf41wrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0zrhk375oFxC/9kLH/rNFDcAC7DoMIY1R/isP20179Q=;
	b=VIbb1Hlvt1Oh7wmTaLK5XjT2wnRLB6+W1PeGUaCn0XTuPtDc07QTwWNLTjVA97IdLUVB
	 04AwE27CqTDwXuoXutFLo2ypXuDAtj+fplYX7wPIgc5qfoIKVm54os43hcFYvzSdciYHT
	 octHB9HtjXrF6kwFmSH+NZa7QvnDAX1zcOr7QDDjEJt19IA3Dq68j4zYFeaAhtd7l8GQj
	 EdL/Ftz8gSh/6UIKLwV9t1SJv6ISQx+ySwx5qK5e/vGpkhNOiddmTOT9MJGrhXNKyOqyz
	 IQDD0rx7QYXPAuahSepaZ4+PnqTfXCVdaSnwLYTh0eDhC+LCEvazbuFiX9ZmEpBD39Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrJvi6lx;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2F5606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2F5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrJvi6lx
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9905d61449cso47886241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937141; x=1797541941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0zrhk375oFxC/9kLH/rNFDcAC7DoMIY1R/isP20179Q=;
        b=QrJvi6lxOyWkp+o864/Z8D9wwJFIV4xJvmdW2Zfrq1QnMPdxpfEKKU5NbJEJXj6xsc
         E0jxWm8BsSdq6m/RTuieMjxDUAzIONiea+g7QbzwfWUFOBv5fR+fZnokiA23rgkMdLFA
         wGDNc3FLebyIYQlbPF4yolK+pf57L9xiV5x4CM6CqjMygv6SVI7+tlCmhF/TJwFIvZrs
         2eJ+8rkpANcQLfRdo4KZLQljLKngslkcXFp/9RixiEDQqcWX8CYCeoz62VTu3Hk2iJvP
         heO6HifsdpMUlt5/UTPuXy3Ieb3ZMJtSSzt+c8dfXd06zb9j6HeMlSTLgR0g2U9FO0At
         CM6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937141; x=1797541941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0zrhk375oFxC/9kLH/rNFDcAC7DoMIY1R/isP20179Q=;
        b=kvEigucWWEVfOMRpaOeQH1XuDd8ZhNAQTawy2LC8rymx5+aEfeQtYdSXCBJhkJYtJl
         QAdVFqbRJ1jk3W1WWLzJ4BJiSCfQqDzS7NZPV0xonUY92QrDfXQTFvUsol49bVHumXx+
         GDEfCRnj9+XS7XJFBBM4/KW5dxLV/NKTgmiaeXT5AgIrJJaSrMv4yCjCk+X3yI/XoYvf
         W0JWcCishk/Btrl6KqLMHqAf/HcuerAHzeKTBK71VryNHD28D0EBfWTd2NoWdrgEUrUK
         FOZ0GEx0G3D/H7b66eFh0/iLanSqTz0mk59hgYYEG3L3fI62RtlSZptKQeXto4l44kvD
         VPDQ==
X-Gm-Message-State: AB4q+uFygiExbSNrJ5XiKAK7na2kZlohbpfdrQ3VDGYX7LBGdQkYiYTO
	laVkApul61gd/rzKs+YWc/FqhfG5eyL1jR29hnA5RpVRLua+4nWcsCGUxHISofdI
X-Gm-Gg: AZFdTZeS8E0FgsKCd3LfI0MRhNtg1XBBetIopMwYlGq8fZQadUPIxmt7YjaHb4gczQD
	m4JGk3EhNJnqEIjBMPD90fQm0D7HQPQGuDLTOsFDJZR36DkuD3ZGBTTi++MMk0M5MSK0mQpCJkl
	5AUbRmLCq2m1aF2aI8wxB4Xv/hwoRPJWb69EptiKXdsqMqIPbgtvTVaxZJ8C3tuYfTpIgUvdGD8
	6i0lxVogdeLV5+W+ADxZMzjmUWj+mKWbyceiAwZpULS5GlO1SA9oYBRHBDgowaQHJQX2KPRYtLE
	bSYxX9nNCP5bOzpQknPawdciM2KwdamhPkhUbIDgVGtwu/vVKl8gufLhXzS59oObxlmhSugfxIW
	01FmqR+qIHUn16CJj8XN+qNI8FMn57cLzvHmpxf7/2jMYKZGsmmEi2RVUpJ04LRWhDHJ6HsToEH
	UMalMUhDBzI2/sL0YtUh2tIihhoTEn3E7Osd61E4WA22qRJPBPOyQFUb53JH36CmK/8w79yMlOj
	P9dNd2C19j+VGQE/t9cxLS0u22KH9mFpME+AO3Cngm4jJ1Wt3A9ZCGktqqUUUb263IalAj4yRkR
	ZgBM0jvg4JFUILTdiZwuStYr+dp1GTRyuOn/AFiLbkL1IhB7qgRxtf+lSx6QqacfO/OkMe/ymbZ
	5gm8Iu0LTxPdsSHGxbPv6ATmUyChuPoHg+bLhW7kGztAXqiSVAij75JTo4qQv90fjKEqKgVuv1n
	jc
X-Received: by 2002:a05:6122:1d46:b0:5f0:4596:8a5b with SMTP id 71dfb90a1353d-5f06736deb2mr815124e0c.0.1796937141404;
        Thu, 10 Dec 2026 13:12:21 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:20 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 28/39] emulator: Make receivers lose a broadcast on broadcaster reset
Date: Thu, 10 Dec 2026 16:11:36 -0500
Message-ID: <20261210211148.3821870-29-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

