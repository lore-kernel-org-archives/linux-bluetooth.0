Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540287;
	b=hcTUZOkeLlXd2bI2ugZDyDok2YE0xAh1xVpKCb/bDq2uch7hcjbtBRr46rU4U11QhjJC
	 NUorBwru8pIbKt4gmyzZdHg9w8ZDMdGiM4lFk07e4ZVFQzHANptwVAoWZ4mKV4uMXvTuJ
	 1MPLM+FunkK0QsnvKZIAQVYE0zZ4hIvh/83eS5e0XEi1scOCn817DQFgjAaKFF846a2ei
	 41lpHharIPOv04kf1P3/yUvKMVAEhxkcV8tS4JZS4y9dzG3FPjxep7XkXS7dF05yUncFQ
	 vznTIrrOsF1ttl3UOyB2+aBfygFoNggTmHwH7V6/hoAp+1XBf/ReY8J/Uj0DiUyWlKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ycl45Zi0jy2tKqjImiZEDENhDxCyMEWf8TH4PiFNG8o=;
	b=2XdlRrLxbqyB2gPQFYjIdl9OwA5NegcKtc3CD6hYVvP3hvj9wOD2dNJcw0L5UiWFR7pP
	 yG3OtBd/bzPrrgJ1ollDwRSZTablpAHj+M4SAReCf5aBxJsJZkRZITkOnooS7zgucl7/Y
	 dxqSNQRkoUOwrukpV1Asj7rP+x3UNERUyck9zMlpVCWXBlvGylSEealQht1uDVBD0S0F3
	 Ko0tU/YkuplxFHwpWv9adqqlBt3yeIEHPuwpUC/8W95p60E5rXuk2YYpPDvzZAju0U6sM
	 2X2d8+HyxTR7vG1t/7qEN8tyXnVH7tPoZfWhhhC3/H8YwBPD16aZ6OgxgHeBpy9rrWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+sO9wUy;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BF9606A335
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BF9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+sO9wUy
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f076c2b102so560687f8f.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 02:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540285; x=1799145085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycl45Zi0jy2tKqjImiZEDENhDxCyMEWf8TH4PiFNG8o=;
        b=u+sO9wUyHdBvp/aFs8OEJW0pyKWeO8psCdIifr4wd+Xz8nsbj0Ah3mMJWfNx+Anmll
         8hcgYDplAziK8uBxPJpn585sjN1xh9QRqulXwlOh7e+nT7JTLwk1kEwCvIZwJp7H13To
         7z121Cj/QKBt1Q77FrjLPo2+n7bqkAjDeoNvVtOsJEdE7w78xu2IphixE2c2e+66KR+b
         FqFGsZ19qlvkSvUAqEsK17gMIng/Dr72xw0TJePizcjD5aDwkLdfs2U04OUDQaS+eL9d
         2/qu1o061dAEN8uLzUgZy5eBlLAKMx7lxU4i5DixwEDYmkokV/HSzbN2gceSy8gV94K3
         MT9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540285; x=1799145085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycl45Zi0jy2tKqjImiZEDENhDxCyMEWf8TH4PiFNG8o=;
        b=YDF0Y5CcDxM9pu7wLHlxHIiV9dBNy9wT6AxbCXnDeuXFLoy6VZPPzU1AIi/v7IeV9s
         rWz1WR4lzYN0nZSvJdSGRFcGkYhoTT5VLZsreD7IsbaV81va7GyX2kvkb20j1rrZ83OL
         UhBmApewOJv/9hpUg9bycyjyh/anSgLGX3mw0hKRCiVReUF9lLgzXsD1KcTb0lvS1drN
         bkL+ZbIQFk5XxofA+m1KRqnYobkswduBHPl/gNte7mkqNQeTYBli3LAbWylE6qYeUnrz
         qIN78rDKjpIQ8cngMj9sI9QqNocsGdy+BMIYmhQdb6l66hvWU5CugwgsfnUAcpnL3311
         4Kiw==
X-Gm-Message-State: AB4q+uGrSzxNlpxOt30Dpr8oDtn8dbSvYD5iywXEa6IKGLkcmDwvXUhB
	Q1t8V6p0xHJCUxaBJhfGf7rUARz5iL9WGGLar42phFVOJnSSQTgYXz+6i29Civnp
X-Gm-Gg: AZFdTZcvYK5FrURi+qAdfNHGZOcCoj7qt4c8BdmIb0ud50mf0IXOBC2NlbhfaZZ6OV4
	J/O/aA8dHxEJfc2uueNGf/XSfZKiR7KpAPudfgyokwCVozoRS1msMvhLAgpYkg3pNCWiYApuIkD
	WAPuL8cRnBaRsclmkF6bLMi1DILWnaz/XcYjPo09OyZifuagh8STiqerAnzM3H3/dzt2j3MWltD
	rzeh6fPk/dWJQzcwqAgblCraYXyAK/+SCagZyfC6Xe1NrI3rPcjdnyRMoA8Pv4SL/SIl3YFDU70
	Z27ZKF1uWbxRErZdpTYt8k5en/wNlSn6JnB5FfwMYLWL8Po1bwmpiNeu/ymmNU/ERnLGeFJcpkQ
	1TlWfyExyJEGvgqT+1ZU6i8n/r5aHc1w79Hn8v71Mvy7IeoDbXcVIzxGCOdyUMy2k7XA/CEA7PV
	Ag9Vy4aLRuODVy2IB1MVyjHyFOGcUcPvJ0Rrq75w8s6LsW++6B5TlpY3jem3mEO6uv7D6asunRe
	u9CjgaDzZogqkahqdT35HT4+nUqjFRWTMadQLJyLLbD0lGUZrx45FTxKtp8aqArAThAR/0D85Nf
	HxTu6hhTgTRnx7SVkBwx+wtBq+7gv0FyNGRHuPKOC3qCisxJzPU2IBKlccGHl/w1O3fXVRNGxzE
	=
X-Received: by 2002:a5d:5d85:0:b0:4f1:566d:e6cc with SMTP id ffacd0b85a97d-4f1566de76fmr24318589f8f.1.1798540284918;
        Tue, 29 Dec 2026 02:31:24 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm53568892f8f.31.2026.12.29.02.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:31:23 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 3/6] Bluetooth: Keep other advertising off the train of a PA socket
Date: Tue, 29 Dec 2026 11:31:08 +0100
Message-ID: <20261229103112.1236630-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229103112.1236630-1-rolandschober1968@gmail.com>
References: <20261229103112.1236630-1-rolandschober1968@gmail.com>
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

A PA socket starts its train only on a controller which advertises
nothing else, and uses advertising instance 1 for it. Keep it that way
while HCI_LE_PA_TRAIN is set. The rule: wherever an advertising set is
set up, gets its advertising or scan response data, or is enabled,
pa_train_keeps() is asked. Once the train has its set, no other instance
gets that far, and the set of the train is neither set up again while
the train runs nor enabled while advertising is paused.

What a caller would notice is refused before that, under hdev->lock, as
the checks of the socket are:

 - Set Advertising on, Add Advertising, Add Extended Advertising
   Parameters, Add Extended Advertising Data, Remove Advertising and
   Mesh Send answer Busy.
 - hci_bind_bis() fails with -EBUSY: a BIG would take instance 1.
 - Set Advertising off sends no command: on a controller with one set
   it would disable the set of the train.

Set Advertising removes its pending command and writes its setting under
hdev->lock as well, so that connect() cannot pass between the two.

The stack also restarts advertising on its own: after a disconnection or
a scan, for Set Connectable and for a new resolvable private address.
With a train these paths do nothing, with two exceptions. If a discovery
with LL privacy ends by its timeout while an inquiry follows, the pause
of advertising is ended there. And the end of a peripheral connection
does not change the current instance, so that the set of the train is
not taken for the one of instance 0.

A pause disables the set of the train as any other set, and its periodic
advertising goes on. If the set cannot be enabled again, the train ends
and the socket gets the error. If that command is cancelled or times
out, the set counts as enabled, so that it is disabled before it is
removed, unless the controller was reset meanwhile.

With privacy on a controller without LL privacy the set of a train keeps
its address past the timeout, as an advertising instance does.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/bluetooth.h | 21 +++++++++
 net/bluetooth/hci_conn.c          |  7 +++
 net/bluetooth/hci_event.c         | 14 +++++-
 net/bluetooth/hci_sync.c          | 35 +++++++++++++--
 net/bluetooth/mgmt.c              | 54 +++++++++++++++++++++--
 net/bluetooth/pa.c                | 73 +++++++++++++++++++++++++++++++
 6 files changed, 196 insertions(+), 8 deletions(-)

diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/bluetooth.h
index e5938aba1ec4..5a70f1b74fb0 100644
--- a/include/net/bluetooth/bluetooth.h
+++ b/include/net/bluetooth/bluetooth.h
@@ -784,15 +784,24 @@ static inline bool iso_inited(void)
  */
 #define PA_INSTANCE	0x01
 
+/* What is done with an advertising set, for pa_train_keeps() */
+enum pa_adv_op {
+	PA_ADV_DATA,
+	PA_ADV_SETUP,
+	PA_ADV_ENABLE,
+};
+
 #if IS_ENABLED(CONFIG_BT_LE)
 int pa_init(void);
 int pa_exit(void);
 bool pa_inited(void);
 void pa_train_end_sync(struct hci_dev *hdev, u8 reason);
+bool pa_train_end_set(struct hci_dev *hdev, u8 instance, bool enabled);
 void pa_train_drop(struct hci_dev *hdev);
 void pa_train_reset(struct hci_dev *hdev);
 bool pa_train_terminated(struct hci_dev *hdev, u8 instance);
 bool pa_train_has_sock(struct hci_dev *hdev);
+bool pa_train_keeps(struct hci_dev *hdev, u8 instance, enum pa_adv_op op);
 #else
 static inline int pa_init(void)
 {
@@ -813,6 +822,12 @@ static inline void pa_train_end_sync(struct hci_dev *hdev, u8 reason)
 {
 }
 
+static inline bool pa_train_end_set(struct hci_dev *hdev, u8 instance,
+				    bool enabled)
+{
+	return false;
+}
+
 static inline void pa_train_drop(struct hci_dev *hdev)
 {
 }
@@ -830,6 +845,12 @@ static inline bool pa_train_has_sock(struct hci_dev *hdev)
 {
 	return false;
 }
+
+static inline bool pa_train_keeps(struct hci_dev *hdev, u8 instance,
+				  enum pa_adv_op op)
+{
+	return false;
+}
 #endif
 
 int mgmt_init(void);
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 1556cc3a2cf9..7836a424c321 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -2365,6 +2365,13 @@ struct hci_conn *hci_bind_bis(struct hci_dev *hdev, bdaddr_t *dst, __u8 sid,
 	__u8 eir[HCI_MAX_PER_AD_LENGTH];
 	struct hci_link *link;
 
+	/* The train of a PA socket has the advertising of its controller to
+	 * itself. The socket checks the other way round, also under
+	 * hdev->lock, so of the two the one which comes first stays.
+	 */
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		return ERR_PTR(-EBUSY);
+
 	/* Look for any BIS that is open for rebinding */
 	conn = hci_conn_hash_lookup_big_state(hdev, qos->bcast.big, BT_OPEN,
 					      HCI_ROLE_MASTER);
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 69a41ad96543..5191e9ffd983 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -2842,7 +2842,11 @@ static void hci_cs_disconnect(struct hci_dev *hdev, u8 status)
 		mgmt_disconnect_failed(hdev, &conn->dst, conn->type,
 				       conn->dst_type, status);
 
-		if (conn->type == LE_LINK && conn->role == HCI_ROLE_SLAVE) {
+		/* See hci_disconn_complete_evt() for the train of a PA
+		 * socket.
+		 */
+		if (conn->type == LE_LINK && conn->role == HCI_ROLE_SLAVE &&
+		    !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
 			hdev->cur_adv_instance = conn->adv_instance;
 			hci_enable_advertising(hdev);
 		}
@@ -3671,8 +3675,14 @@ static void hci_disconn_complete_evt(struct hci_dev *hdev, void *data,
 	 * Advertising_Enable set to 0x00 (Advertising is disabled)
 	 * or until a connection is created or until the Advertising
 	 * is timed out due to Directed Advertising."
+	 *
+	 * Nothing else advertises next to the train of a PA socket, and
+	 * the train stays the owner of an advertising set which it shares
+	 * with the instance of the connection: the set may just be enabled
+	 * for it.
 	 */
-	if (conn->type == LE_LINK && conn->role == HCI_ROLE_SLAVE) {
+	if (conn->type == LE_LINK && conn->role == HCI_ROLE_SLAVE &&
+	    !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
 		hdev->cur_adv_instance = conn->adv_instance;
 		hci_enable_advertising(hdev);
 	}
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 35067cf39088..c190e49043ae 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -437,6 +437,8 @@ static void le_scan_disable(struct work_struct *work)
 static int hci_le_set_scan_enable_sync(struct hci_dev *hdev, u8 val,
 				       u8 filter_dup);
 
+static int hci_resume_advertising_sync(struct hci_dev *hdev);
+
 static int reenable_adv_sync(struct hci_dev *hdev, void *data)
 {
 	bt_dev_dbg(hdev, "");
@@ -445,6 +447,13 @@ static int reenable_adv_sync(struct hci_dev *hdev, void *data)
 	    list_empty(&hdev->adv_instances))
 		return 0;
 
+	/* While the advertising is paused, pa_train_keeps() leaves the set of
+	 * the train of a PA socket disabled. End the pause: the scan is over.
+	 */
+	if (hdev->advertising_paused &&
+	    hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		return hci_resume_advertising_sync(hdev);
+
 	if (hdev->cur_adv_instance) {
 		return hci_schedule_adv_instance_sync(hdev,
 						      hdev->cur_adv_instance,
@@ -1395,6 +1404,10 @@ static int hci_set_ext_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv = NULL;
 	int err;
 
+	/* Left as it is for the train of a PA socket */
+	if (pa_train_keeps(hdev, instance, PA_ADV_DATA))
+		return 0;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -1499,6 +1512,10 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv;
 	bool secondary_adv;
 
+	/* Left as it is for the train of a PA socket */
+	if (pa_train_keeps(hdev, instance, PA_ADV_SETUP))
+		return 0;
+
 	/* Updating parameters of an active instance will return a
 	 * Command Disallowed error, so disable it before taking a snapshot.
 	 */
@@ -1661,6 +1678,10 @@ static int hci_set_ext_scan_rsp_data_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv = NULL;
 	int err;
 
+	/* Left as it is for the train of a PA socket */
+	if (pa_train_keeps(hdev, instance, PA_ADV_DATA))
+		return 0;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -1754,6 +1775,10 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 	u8 handle = instance;
 	u32 duration = 0;
 
+	/* Left as it is for the train of a PA socket */
+	if (pa_train_keeps(hdev, instance, PA_ADV_ENABLE))
+		return 0;
+
 	if (instance > 0) {
 		struct adv_info *adv;
 
@@ -3139,9 +3164,13 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 			if (!err)
 				continue;
 
-			/* If the instance cannot be resumed remove it */
-			hci_remove_ext_adv_instance_sync(hdev, ids[i],
-							 NULL);
+			/* If the instance cannot be resumed remove it, or
+			 * end the train of a PA socket if it is its set.
+			 */
+			if (!pa_train_end_set(hdev, ids[i],
+					      hci_cmd_result_unknown(err)))
+				hci_remove_ext_adv_instance_sync(hdev, ids[i],
+								 NULL);
 		}
 
 		/* If current advertising instance is set to instance 0x00
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 713e76a6380e..31142940d542 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -2735,6 +2735,13 @@ static int mesh_send(struct sock *sk, struct hci_dev *hdev, void *data, u16 len)
 		goto done;
 	}
 
+	/* A transmission would add an instance next to the train */
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_MESH_SEND,
+				      MGMT_STATUS_BUSY);
+		goto done;
+	}
+
 	memset(&rp, 0, sizeof(rp));
 	rp.max_handles = MESH_HANDLES_MAX;
 
@@ -6796,10 +6803,23 @@ static void set_advertising_complete(struct hci_dev *hdev, void *data, int err)
 	struct adv_info *adv_instance;
 	u8 status = mgmt_status(err);
 
-	if (err == -ECANCELED || !mgmt_pending_valid(hdev, data))
+	if (err == -ECANCELED)
+		return;
+
+	/* A PA socket starts its train only if Set Advertising is neither
+	 * pending nor on, which it checks under hdev->lock: the command is
+	 * unlisted and its setting written under the lock as well. Not taken
+	 * for -ECANCELED, which a dequeued entry may get with the lock held.
+	 */
+	hci_dev_lock(hdev);
+
+	if (!mgmt_pending_valid(hdev, data)) {
+		hci_dev_unlock(hdev);
 		return;
+	}
 
 	if (status) {
+		hci_dev_unlock(hdev);
 		mgmt_cmd_status(cmd->sk, cmd->hdev->id, cmd->opcode, status);
 		mgmt_pending_free(cmd);
 		return;
@@ -6815,6 +6835,8 @@ static void set_advertising_complete(struct hci_dev *hdev, void *data, int err)
 	else
 		hci_dev_clear_flag(hdev, HCI_ADVERTISING);
 
+	hci_dev_unlock(hdev);
+
 	settings_rsp(cmd, &match);
 	mgmt_pending_free(cmd);
 
@@ -6955,14 +6977,28 @@ static int set_advertising(struct sock *sk, struct hci_dev *hdev, void *data,
 
 	val = !!cp->val;
 
+	/* Nothing else advertises next to the train of a PA socket */
+	if (val && hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_SET_ADVERTISING,
+				      MGMT_STATUS_BUSY);
+		goto unlock;
+	}
+
 	/* The following conditions are ones which mean that we should
 	 * not do any HCI communication but directly send a mgmt
 	 * response to user space (after toggling the flag if
 	 * necessary).
+	 *
+	 * Set Advertising is off next to the train of a PA socket. Turning
+	 * it off then only clears the connectable setting, which Set Low
+	 * Energy off leaves set: no command, as the advertising set of
+	 * instance 0 may be the set of the train.
 	 */
 	if (!hdev_is_powered(hdev) ||
 	    (val == hci_dev_test_flag(hdev, HCI_ADVERTISING) &&
 	     (cp->val == 0x02) == hci_dev_test_flag(hdev, HCI_ADVERTISING_CONNECTABLE)) ||
+	    (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN) &&
+	     !hci_dev_test_flag(hdev, HCI_ADVERTISING)) ||
 	    hci_dev_test_flag(hdev, HCI_MESH) ||
 	    hci_conn_num(hdev, LE_LINK) > 0 ||
 	    (hci_dev_test_flag(hdev, HCI_LE_SCAN) &&
@@ -9253,9 +9289,14 @@ static bool requested_adv_flags_are_valid(struct hci_dev *hdev, u32 adv_flags)
 	return true;
 }
 
+/* The train of a PA socket has the advertising of its controller to
+ * itself: it uses the first instance, and Remove Advertising would disable
+ * its set without its socket knowing.
+ */
 static bool adv_busy(struct hci_dev *hdev)
 {
-	return pending_find(MGMT_OP_SET_LE, hdev);
+	return pending_find(MGMT_OP_SET_LE, hdev) ||
+	       hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN);
 }
 
 /* Global advertising, enabled with MGMT_OP_SET_ADVERTISING, uses instance 0
@@ -9734,6 +9775,13 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	/* The instance of the train of a PA socket is not dropped below */
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_DATA,
+				      MGMT_STATUS_BUSY);
+		goto unlock;
+	}
+
 	adv_instance = hci_find_adv_instance(hdev, cp->instance);
 
 	if (!adv_instance) {
@@ -9903,7 +9951,7 @@ static int remove_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (pending_find(MGMT_OP_SET_LE, hdev)) {
+	if (adv_busy(hdev)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_REMOVE_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
index 3ff2d26909aa..eb5cb6ddfe97 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -245,6 +245,42 @@ void pa_train_end_sync(struct hci_dev *hdev, u8 reason)
 	pa_train_end(hdev, reason, true);
 }
 
+/* The advertising set of @instance could not be enabled again after a pause,
+ * with hci_req_sync_lock() held. If it is the set of the train, the train
+ * ends, also one whose socket was closed while the set was being enabled;
+ * the set of a train whose start has not run yet is not.
+ *
+ * With @enabled the controller may have enabled the set all the same, as
+ * the command was cancelled or has timed out: the set of the train counts
+ * as enabled then, so that its removal disables it. Another instance is
+ * left as it is: on a controller with one advertising set it shares handle
+ * 0x00 with Set Advertising, which is enabled again after it. Nor is a set
+ * which the controller has lost in a reset meanwhile.
+ */
+bool pa_train_end_set(struct hci_dev *hdev, u8 instance, bool enabled)
+{
+	struct adv_info *adv;
+	struct sock *sk;
+	bool has_set;
+
+	hci_dev_lock(hdev);
+	sk = pa_train_sk(hdev);
+	has_set = instance == PA_INSTANCE &&
+		  hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN) &&
+		  (!sk || pa_pi(sk)->has_set);
+	adv = has_set ? hci_find_adv_instance(hdev, instance) : NULL;
+	if (adv && enabled && !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN_LOST)) {
+		adv->enabled = true;
+		hci_dev_set_flag(hdev, HCI_LE_ADV);
+	}
+	hci_dev_unlock(hdev);
+
+	if (has_set)
+		pa_train_end(hdev, HCI_ERROR_LOCAL_HOST_TERM, true);
+
+	return has_set;
+}
+
 /* The controller is closed without power off before: the set is gone with the
  * reset, which may follow only when it is opened again.
  */
@@ -326,6 +362,43 @@ bool pa_train_has_sock(struct hci_dev *hdev)
 	return has_sock;
 }
 
+/* Whether the advertising set of @instance is left as it is, with
+ * hci_req_sync_lock() held. Once the train has its set, whichever path
+ * asks: no other instance is set up, gets data or is enabled, and the set
+ * of the train is neither set up again while the train runs nor enabled
+ * while the advertising is paused.
+ *
+ * The set of a train which has no socket anymore is only removed: after
+ * close() until its removal has run, and for as long as the controller
+ * refuses the removal. Nothing sets it up, gives it data or enables it
+ * again then, as the resume after a pause would.
+ */
+bool pa_train_keeps(struct hci_dev *hdev, u8 instance, enum pa_adv_op op)
+{
+	struct adv_info *adv = NULL;
+	bool keeps = false;
+
+	hci_dev_lock(hdev);
+
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+
+	if (!adv)
+		goto unlock;
+
+	if (instance != PA_INSTANCE || !pa_train_sk(hdev))
+		keeps = true;
+	else if (op == PA_ADV_SETUP)
+		keeps = adv->periodic_enabled;
+	else if (op == PA_ADV_ENABLE)
+		keeps = hdev->advertising_paused;
+
+unlock:
+	hci_dev_unlock(hdev);
+
+	return keeps;
+}
+
 /* A connection for which the controller advertises: a BIS of a BIG which it
  * sends, in any state, as a BIG takes its advertising set when it is set up,
  * not when it is bound, or an LE connection which is attempted as peripheral,
-- 
2.47.3

