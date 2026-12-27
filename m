Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367200;
	b=kJ/vPcHtab969kjFdvE5bDmyi3V8I4E/iPyK+DBnYlYDVnIBQRhKzhmiOKhhe7gU+wMz
	 jrX79C21uZZ0n/eiJfMhAQ9pcxvaNrB5XBOyjuSahCVD/azHPkE6XPZkMk1rf2vVNoL6Q
	 f+R2Uc1v4grDh9UUu+CklHqCyh+62EhthJXX50BVwfxNHTpl3rHfPXTWXp9fFDGQCsf11
	 2vQdc0poW2v3hV5QbYs90DvJ51MDmNim2mGtm0/ZPgVYaCYwdyozDQ9FRoJ59vvKsCK9M
	 5DEBXCgb6gTV7ysA3fe9HmlnZyc+4udsbV13Kef2H6ck9Fl4e42jlAVuM9fvOQ0i7cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DU+ZPwgWqlLJwaK5ltuVRNcuTobJFjpA8KfnbRsIidw=;
	b=IVgmPmiNqRoDupIvmxgUr8EYlLTf56fm10+BA3QKZlzfyeSWzMsVNad9LWIeiKiYOBGB
	 9V5uOvkHM4bYCDZqXDa3yfQvFGieOkowHfXXpRSZcKZDc5e8pmnf3ztFh6Yr2yC+Q3A06
	 Y+NRAU1Jl/+Is7xp7jdO6Tg1aMkcrlu/znncvgo1t+2Lx5FLu9XCe4GnGP4ffBmotO6+7
	 hcnS7/plMs0hpYPFLV3SMBJlwRtDaiQurMtn/V+yeqCXmlOUj7qBnIgNbcAms1eIq3mOa
	 eeURDUBqSW33dESxTRu15+u38gt40WGmBxYhmElOOafGozvfcJWHpvRJJWd06u/RAdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UYN3gWD;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A1A606A320
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A1A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UYN3gWD
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8a4f9e8dso2496785e9.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 02:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367199; x=1798971999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DU+ZPwgWqlLJwaK5ltuVRNcuTobJFjpA8KfnbRsIidw=;
        b=0UYN3gWDhcOmHN+kGU/HMWomR23LC0SRR1+rDjADLCgMpMoy08RCnebNKLc2N80xoQ
         F/B4NviwoQUVnaEEriJsDvxf6S4Q1aQ/Qqi7gdpZ4GBT1h1yoK03wG28E4frhaJGLUd9
         LnamrOjjkoZSuteVLgAUpEG4LYbC/ppI7QxbElLh2McsfO/M8ZRlUxg4MzJPFWf9B7/y
         vibhMNCiCobJRE6TBoLJbN3fgejGlnVm6NESJJyr8MpC67Ppcd46OzPMrIIjIsi9XGjM
         F4lKSzb45qF8gjJJeP9flnusorsjciikzLSy6qczs+SmQXYCXUzXpLQlo37ZLQWa1mwP
         5CLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367199; x=1798971999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DU+ZPwgWqlLJwaK5ltuVRNcuTobJFjpA8KfnbRsIidw=;
        b=ncQ/Gp0kIxyJVBE8J/cladWh0yuEomHj0wuS9USYxcmScAQk9d3WQJFls1ein16hsh
         JqbqmTsRba0ZQ3yXhXOIoy0zMHgVre60wMn78LC+5NljYfOm4vIzomjtbxrNN9DDw8Nf
         Qa0jSrdn/lxrpDQt47YdQdDmOYRyeIlUHBIRePxcyhooda2udRGfnuDbIYXxm6xl6fFu
         Aea2yWbg1ALMkntLZDMTs0eBC6MGkpRF3kTpXTWdoKVSrX9j2Qf9fn2gT4q7DuuL3VVV
         Odnl3R2XJb9uAuBAju2uNV2jsjxDJ4omx877VlbWJ/6ovmp0CwmfOqeDKyWlJ7b6AilM
         5dYA==
X-Gm-Message-State: AB4q+uGVZrwbVjeEFHBeFqOGDDRWPalms6gWU+RFgrlSNBKmLe/aJLpk
	fsWX7APQx8iGzfsbppXjJiBWF4lWCsCMAdt15C40k72NSeW7MET2ue1t2QyOedAS
X-Gm-Gg: AZFdTZeBmiVWQda9B/FNnA/q+plWlmk2dfIyzDqgt4V1Vra8pDZMmhug8nCNegT68G6
	1mp4BT2QpPAG9B4GkwI6ClJqcnaJrCOO8UrlnivMxaoOiXSnPRscrwW0TJ9E+ySbILq8LrYdU9M
	q7n98PscVl/BJuAMHfuLpYR3pz5D5bvZSW3NXeVnMy7XZ7zkoZ/U5LLlJjlN4V/5gPp9LeAuRz4
	/sQTu8AL1U7zGiT7AL2STL6de7SLc6h4GLqzb69obIUVjzWDy4mL4NuMD2gGOTh9IM+SZ10DpMm
	lSqUj3Fm8HjcxPa91MgQbbgtlFfdEj7R0ISU/pnimkby65ejlGXecburHxaS9CmnpbcmnHUuVYs
	B2rAP2DsJPZPjAUpC7baDnL/11UYD6H5MvzEgd1XcOLnpD7UiulhruOToL5GRYiz5fEGJI/CfEP
	ULtlVS+5RGIvaaI1AmrmgrpjIUpB5dbX8kBH6TNTGBgC1XEG8o26sKEviBizJsY7FJf6raZ5LFB
	R2auiK1XeT7U6Gm2rwCjp2ihwD289fCnWi7xq1uwX1oofh6DDB6gOmwYfi0ztkz26kHFqJihCg3
	A0eaTFNY2P4Rbd80JvKxVVGwxXqRzQOrTcdQhMdteQ+SxZPGpIyLc3a0mcGgqB6wL7z9zD0sAAE
	xXtOXswi/EsTuatimRIIh
X-Received: by 2002:a05:6000:144e:b0:4eb:6b22:7a05 with SMTP id ffacd0b85a97d-4effb74fc8fmr29888195f8f.0.1798367198582;
        Sun, 27 Dec 2026 02:26:38 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b387:6e00:9abb:9b4e:2a14:9e95])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm35638844f8f.33.2026.12.27.02.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:26:38 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 4/6] Bluetooth: Keep other advertising off the train of a PA socket
Date: Sun, 27 Dec 2026 11:26:21 +0100
Message-ID: <20261227102623.3485585-5-rolandschober1968@gmail.com>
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

A PA socket starts its train only on a controller which advertises
nothing else, and uses advertising instance 1 for it. Keep it that way
while the train exists, which HCI_LE_PA_TRAIN tells:

 - Set Advertising on, Add Advertising, Add Extended Advertising
   Parameters and Add Extended Advertising Data are refused with Busy.
   The first two would advertise next to the train, and Add Advertising
   for instance 1 would turn the instance of the train into its own.
   Add Extended Advertising Data drops the instance it is called for
   when it fails, so it is refused before it looks at the instance.
 - Remove Advertising is refused with Busy. For instance 1 or for all
   instances it would remove the set of the train, and the socket would
   not get to know of it.
 - hci_bind_bis() fails with -EBUSY, so an ISO broadcast socket cannot
   set up a BIG. A BIG takes the first advertising instance no other
   BIG has, which is instance 1.
 - Mesh Send is refused with Busy. A transmission adds an instance of
   its own next to the train.
 - Set Advertising off sends no command. It is off next to a train, but
   Set Low Energy off leaves its connectable setting set, and turning
   that off disables the advertising set with handle 0x00, which is the
   set of the train on a controller with one set.

The checks are made under hdev->lock, as the checks of the socket are,
so of two requests the one which comes first stays. Set Advertising
removes its command from the pending list and writes its setting under
that lock as well, once it has run. connect() is refused while the
command is pending or the setting is on, and would pass between the two
after a peer has connected to the advertising set, which clears
HCI_LE_ADV: the start of the train then fails, and if the peer
disconnects before that, the advertising is not enabled again although
the setting is on.

The stack restarts advertising on its own after a disconnection, after
a scan, for Set Connectable and for a new resolvable private address,
for Set Advertising or for the advertising instances, and it updates
the advertising data of instance 0 where its flags change. With a train
the only instance is the one of the train, which is left alone: it
would be set up again, or instance 0 enabled next to it, or the data of
instance 0 written to the set of the train on a controller with one
set.

The end of a peripheral connection also makes the instance of the
connection the current one, which owns the advertising set with handle
0x00 where instances share it. With a train nothing is enabled again
and the current instance stays: a set which is just enabled for the
train would count as the set of instance 0 otherwise, and would neither
be disabled nor removed with the train.

These paths are not checked one by one. They all end where an
advertising set is set up, gets its advertising data or its scan
response data, or is enabled, and pa_train_keeps() is asked there. Once
the train has its set, no other instance gets that far, and the set of
the train is neither set up again while the train runs nor enabled
while the advertising is paused. Before that, what was queued ahead of
the start of the train runs as without a train, and the start fails
with -EBUSY if it has left advertising behind.

The advertising set of the train is disabled while advertising is
paused and enabled again afterwards, as any other set is. Its periodic
advertising goes on meanwhile. If the set cannot be enabled again, the
train ends, as the set of another instance is removed then, also if its
socket is closed and its set could not be removed before. Only its own
set ends it: the set of an instance which was removed while the
advertising was resumed does not end a train which started meanwhile.
If the command which enables the set of the train again is cancelled or
times out, the controller may run it all the same. The set counts as
enabled then, so that it is disabled before it is removed. An instance
of MGMT is removed as before.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/bluetooth.h | 21 ++++++++++
 net/bluetooth/hci_conn.c          |  7 ++++
 net/bluetooth/hci_event.c         | 14 ++++++-
 net/bluetooth/hci_sync.c          | 26 +++++++++++--
 net/bluetooth/mgmt.c              | 54 +++++++++++++++++++++++--
 net/bluetooth/pa.c                | 65 +++++++++++++++++++++++++++++++
 6 files changed, 179 insertions(+), 8 deletions(-)

diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/bluetooth.h
index fa8acfb9b04b..eb2ec3554bad 100644
--- a/include/net/bluetooth/bluetooth.h
+++ b/include/net/bluetooth/bluetooth.h
@@ -779,12 +779,21 @@ static inline bool iso_inited(void)
 }
 #endif
 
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
+bool pa_train_keeps(struct hci_dev *hdev, u8 instance, enum pa_adv_op op);
 #else
 static inline int pa_init(void)
 {
@@ -805,9 +814,21 @@ static inline void pa_train_end_sync(struct hci_dev *hdev, u8 reason)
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
index 31cbb4031b91..ba4aa87851df 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -2839,7 +2839,11 @@ static void hci_cs_disconnect(struct hci_dev *hdev, u8 status)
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
@@ -3668,8 +3672,14 @@ static void hci_disconn_complete_evt(struct hci_dev *hdev, void *data,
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
index 087453e3b684..e087adfae382 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1395,6 +1395,10 @@ static int hci_set_ext_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv = NULL;
 	int err;
 
+	/* Left as it is for the train of a PA socket */
+	if (pa_train_keeps(hdev, instance, PA_ADV_DATA))
+		return 0;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -1499,6 +1503,10 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv;
 	bool secondary_adv;
 
+	/* Left as it is for the train of a PA socket */
+	if (pa_train_keeps(hdev, instance, PA_ADV_SETUP))
+		return 0;
+
 	/* Updating parameters of an active instance will return a
 	 * Command Disallowed error, so disable it before taking a snapshot.
 	 */
@@ -1661,6 +1669,10 @@ static int hci_set_ext_scan_rsp_data_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv = NULL;
 	int err;
 
+	/* Left as it is for the train of a PA socket */
+	if (pa_train_keeps(hdev, instance, PA_ADV_DATA))
+		return 0;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -1754,6 +1766,10 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 	u8 handle = instance;
 	u32 duration = 0;
 
+	/* Left as it is for the train of a PA socket */
+	if (pa_train_keeps(hdev, instance, PA_ADV_ENABLE))
+		return 0;
+
 	if (instance > 0) {
 		struct adv_info *adv;
 
@@ -3177,9 +3193,13 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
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
index 3f908cede49f..4cee5a575647 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -2725,6 +2725,13 @@ static int mesh_send(struct sock *sk, struct hci_dev *hdev, void *data, u16 len)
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
 
@@ -6855,10 +6862,23 @@ static void set_advertising_complete(struct hci_dev *hdev, void *data, int err)
 	struct adv_info *adv_instance;
 	u8 status = mgmt_status(err);
 
-	if (err == -ECANCELED || !mgmt_pending_valid(hdev, data))
+	if (err == -ECANCELED)
 		return;
 
+	/* A PA socket starts its train only if Set Advertising is neither
+	 * pending nor on, which it checks under hdev->lock: the command is
+	 * unlisted and its setting written under the lock as well. Not taken
+	 * for -ECANCELED, which a dequeued entry may get with the lock held.
+	 */
+	hci_dev_lock(hdev);
+
+	if (!mgmt_pending_valid(hdev, data)) {
+		hci_dev_unlock(hdev);
+		return;
+	}
+
 	if (status) {
+		hci_dev_unlock(hdev);
 		mgmt_cmd_status(cmd->sk, cmd->hdev->id, cmd->opcode, status);
 		mgmt_pending_free(cmd);
 		return;
@@ -6874,6 +6894,8 @@ static void set_advertising_complete(struct hci_dev *hdev, void *data, int err)
 	else
 		hci_dev_clear_flag(hdev, HCI_ADVERTISING);
 
+	hci_dev_unlock(hdev);
+
 	settings_rsp(cmd, &match);
 	mgmt_pending_free(cmd);
 
@@ -7014,14 +7036,28 @@ static int set_advertising(struct sock *sk, struct hci_dev *hdev, void *data,
 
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
@@ -9311,9 +9347,14 @@ static bool requested_adv_flags_are_valid(struct hci_dev *hdev, u32 adv_flags)
 	return true;
 }
 
+/* The train of a PA socket has the advertising of its controller to
+ * itself: it uses the first instance, and Remove Advertising would end it
+ * without its socket knowing.
+ */
 static bool adv_busy(struct hci_dev *hdev)
 {
-	return pending_find(MGMT_OP_SET_LE, hdev);
+	return pending_find(MGMT_OP_SET_LE, hdev) ||
+	       hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN);
 }
 
 /* Global advertising, enabled with MGMT_OP_SET_ADVERTISING, uses instance 0
@@ -9792,6 +9833,13 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 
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
@@ -9961,7 +10009,7 @@ static int remove_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (pending_find(MGMT_OP_SET_LE, hdev)) {
+	if (adv_busy(hdev)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_REMOVE_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
index 788e152b84d1..43d02165d5ba 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -236,6 +236,39 @@ void pa_train_end_sync(struct hci_dev *hdev, u8 reason)
 	pa_train_end(hdev, reason, true);
 }
 
+/* The advertising set of @instance could not be enabled again after a pause,
+ * with hci_req_sync_lock() held. If it is the set of the train, the train
+ * ends, also one which has no socket anymore, as its set could not be
+ * removed; the set of a train whose start has not run yet is not.
+ *
+ * With @enabled the controller may have enabled the set all the same, as
+ * the command was cancelled or has timed out: the set of the train counts
+ * as enabled then, so that its removal disables it. Another instance is
+ * left as it is: on a controller with one advertising set it shares handle
+ * 0x00 with Set Advertising, which is enabled again after it.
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
+	if (adv && enabled)
+		adv->enabled = true;
+	hci_dev_unlock(hdev);
+
+	if (has_set)
+		pa_train_end(hdev, HCI_ERROR_LOCAL_HOST_TERM, true);
+
+	return has_set;
+}
+
 /* The controller is closed, without power off before: the set is gone with
  * the reset of the controller when it is opened again.
  */
@@ -244,6 +277,38 @@ void pa_train_drop(struct hci_dev *hdev)
 	pa_train_end(hdev, HCI_ERROR_LOCAL_HOST_TERM, false);
 }
 
+/* Whether the advertising set of @instance is left as it is, with
+ * hci_req_sync_lock() held. Once the train has its set, whichever path
+ * asks: no other instance is set up, gets data or is enabled, and the set
+ * of the train is neither set up again while the train runs nor enabled
+ * while the advertising is paused.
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
+	if (instance != PA_INSTANCE)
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
 /* A BIS of a BIG which the controller sends, in any state: a BIG takes its
  * advertising set when it is set up, not when it is bound.
  */
-- 
2.47.3

