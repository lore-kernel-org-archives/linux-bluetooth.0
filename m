Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577888;
	b=UoQm6xARe66PP+hyzkA6QBfHQfweDfeic4R+oPYd+vytU1SYoa4VlydmOk/tWd30OnjJ
	 S6BkhoTwtdGalq0B6RbyOU8LUIKBLf1XsQy+T6BJG23RdLevcwVkQy7BPAcNvpFfM/eZA
	 /E2O6wGbE9hyDGm82JQPZKHm/XYOLEcsnqemR4dzFVJGg/yRq3kSDYmNHYp+WzegF7ZRM
	 iAe7iu05FlbPk2/fRGneuF4NY4OvdX/JY05km/16X3HczqC8nmrQCWR69BJ345p3yqQst
	 sF4tOmmGaG6O3nemR3iWCB8JoE2rZq0+ssweoja+RxMnZO/2mNhvlOsvaJ+mYZFYHMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6GpN5w27ApL3lAiyrjUXQftSBbgUOgGxTIFvLPC/6cQ=;
	b=UhnC8zjeSgtwzjacwWae0bKOZJjJ0z0idCvQTVPjJucU2wrEHEZ26++oSAAV50lczcRA
	 ebORHkTcvAhxr+UhnAfT+sl8DvoopTNR9WN5V26UTyiMzLiFelgNwjM2OAaLDUv99UBr5
	 bzmx5Y09aSB/lP830FBkZ8zmyB+PLuxjoEMQJ1+LDi8zuZbDVAylS2SxI7jpLQGaA29eX
	 uQDLE2g1LFwD0dn8fPjpoCMDk3fSNhW8+eII669jx35feK+z7mwF3kHM/PTBz8Rwp7zyT
	 AsCVvJBGIP4Jxfqy8SsDvqG8twj/7gsZKOBSNvLuw8dZwnI358ojDBKVWD5Ggv0oJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9MVp2PJ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD22606A335
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 20:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD22606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9MVp2PJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf3a71ad5aso950525e9.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577886; x=1799182686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6GpN5w27ApL3lAiyrjUXQftSBbgUOgGxTIFvLPC/6cQ=;
        b=s9MVp2PJn8ipNUgvPkldvFB1NQ93gIyyXMCpPcrKs3tf71RhaXbcaor23s/PoYBCKW
         3b3WgPuEu1Zk/Jilj5c19cUWnF9NnB3DmVY5Grj68sDbGlLPezs3mjunQSJiL6G5kx5t
         R8PdID3bcXDHqGd8yRN4SVvUNP27OGUVhVgqXsEhi7tClpmrCJTSdKp1Vb+PklBqNHep
         J/KVJzAypyjdi3ovlagbrPHa4UBhK6TZWKWeBjTT34mjEe+ZubX+Qz0I3jHo+aMJFjsS
         q8th6aHsvYyqKNKxM+MmFzM+RnDf37O1880ksca6nG6N7Ye1mW60/3lL8OFuY0F0f3Nq
         ZODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577886; x=1799182686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6GpN5w27ApL3lAiyrjUXQftSBbgUOgGxTIFvLPC/6cQ=;
        b=UfrTZlvb4yAvLSGrQl8RQhDIGYhKTBvg1DRJR0JbSiyKX5upLeSKuo3Mmm1A3YOSnu
         jtyoiIa8vMPcoae6r+T5neDZAZTWqkPyooTWv/sDfH8BOfJAfhMvYWQ7pPCx/kcR4sN0
         9/zpZjCleXYp9rExvFQWVsShnPo82GFm0iIMx7bqqBbEGZg/7uA+cjP8vKdtzr44CcaJ
         ml5D0MvepXXGQEYoew397RivQp1PD+LgGdJqt9gkW0kSDy3FyYaZGHqDU2HFMlS8xq2Q
         Pw6dyJC+QMcJ4o44LhNbaAOtPPwmk3D9bzKH2GiECZzLQKLOGnL7KzqizMTGEUrh8ozy
         gSPw==
X-Gm-Message-State: AB4q+uEf7MtIKCk674GQqs7rD4KD9CpSb2CpijxGcletUaCp5O/flwKm
	DqEFtTrjGRNl9X8yMG9BXiarnI5+QBYeDGVhJ9nqmB3MLZP/A1Kpw4Xxq/YA4KAq
X-Gm-Gg: AZFdTZfusf6whufEFl9m4Gf8/bBwWDRN47nQJB2MaHtQhwqXl23kWT3Gi9cMtLRJgRo
	fK4Vr+tpqwGFixGOdPKhn1SkmBIlY4s/3d0VvLXvFBHtibByjUiffPcO+smC1HzFJ3LGgPSnUgf
	msw/rptLkXATi016jq9Zyx3VSfSsrdLvG3nGDWoDOTquCJt4P71Z4RVcD+zWGbtDCzRMCth9erP
	0bG0QbzHbOD9bfeRmPQBpqkwx+5i0nmSXKHYYaJzrjeMCJ5eWfDFKCJNyDlBfafUIGGQ9uuUz8s
	bm1Mqd8Cspr6l0m1rAIWxAAOenIl4H638XUGGnqenPMZjg/jgSDNB1SBGBU5Qikg+tOuVCIwoCM
	8GIXox8Ys6al4DHL6Fm8nO3+qu1QpboJ6xxaQahaeo8FfbrOdjYT+NWjaAgljIzi+SeYbv1HXFe
	vqywsnvn/hKElXbf+PRTRjtFJQTSr0cA6HWhNK7rsLCsgWhqYDoNvT0tsOD2Ew18wj+8d/ivFJ7
	KOuLhoGlALf1uymd2sxHYgD2PQkmgGWrIS+KQJ7QdwI56Mck1kAcyZZTsmJqVe7BXEusq5w89Zs
	OrFuepn7jsWiq1Jce0XBXuEr2sM87XDoZmP2wxxTjxLqDCsg4eFyq/eXXkyf5k+mct2fRbEPK8c
	=
X-Received: by 2002:a05:600c:859a:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdcf808602mr279337615e9.0.1798577885887;
        Tue, 29 Dec 2026 12:58:05 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm764391165e9.15.2026.12.29.12.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:58:05 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 3/6] Bluetooth: Keep other advertising off the train of a PA socket
Date: Tue, 29 Dec 2026 21:57:50 +0100
Message-ID: <20261229205753.1380167-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229205753.1380167-1-rolandschober1968@gmail.com>
References: <20261229205753.1380167-1-rolandschober1968@gmail.com>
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
index 071f9c9945d5..4bb40fc6d424 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -251,6 +251,42 @@ void pa_train_end_sync(struct hci_dev *hdev, u8 reason)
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
@@ -332,6 +368,43 @@ bool pa_train_has_sock(struct hci_dev *hdev)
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

