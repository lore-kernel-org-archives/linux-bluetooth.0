Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200951;
	b=ljuG7u4gkH3YKPgYlIO6G48NbDz7wYWtg4XU4JKkJyI2qqUEsYH0q5k/EBq1Tx/k0i6t
	 O5RDogPSBQsyltBd2rl9UJhCmhC4yLwqxqn5L1UtzJrX06IzPrrik1X6TVnvOjAAr2RFL
	 U3PxpIkAsbJVBAdidwxBxCKiMrmp26a3RXN0J7LVLAvT3M+UGSEqdRId/xwvhJOHo8U/V
	 htgU2wLyRn17pqa0uRjdiPi/hVID8LxqZ3RAL/QIhdyvX/C35hh4CAJWTVNXD89Pzr1F2
	 ns/TMfwobXHodcdCgtlT1Wlhy9HbMso8nGTV/CGZQEYnCxpwMuqJIlsO6KnlsV2JQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SV820it+LVfutrkxnyQjD0F1nxuSVsY+1KNC3Fjvdkw=;
	b=T/bw63JNtruMbhN3q9/VFerlN9mJL6BNZLrdOIHqeV3p1REENq+26TRyt9MbVgbCldtz
	 dBc3ODki29o6NEhW61rLtTQsiDmHLa8wR8TEtP5LpNSdSneWvnC2sWFlGJkqVOQ3nMe/2
	 nfiubCyPx9A5uVxbGZ+W3zyRtApX1WKy46JTJk/Xo2NmJ2wlbrPJyeL/KRYLP/T8oSc1Q
	 hT8hgJ6d40dG/P4r8n9rOmz7ENDDB8r5UHqib8wX4sFFesVV60xpzj3x6w30Q5JasM25N
	 R4XFnvvXhIwEgf+2TMTOO4OKHXMIJ2XRKM47SoZwhCcj6cT/521+yhNFA69eCr1CTTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0Nz34GP;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8331D606A321
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 12:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8331D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0Nz34GP
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1382ac248so308878f8f.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 04:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798200948; x=1798805748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SV820it+LVfutrkxnyQjD0F1nxuSVsY+1KNC3Fjvdkw=;
        b=O0Nz34GPOa5dDOmaynWJNLp6v55YGPP11WabxShI/WPbHdYuRM17g3B7Q6njk8twp9
         BvoLYx130uTCQSAQy/pu8MWR3GDNBnE+MeVdajOdFhGarDkNpq9DCTV+EcXefrnk0MLX
         0MrmvBeg5mFsffPrDs5QlvywkkjIXV8+ItEalkdtN+Cybb7FLU5Kk9rk3mAIDQKCIAPA
         ThOIqJxMYVNLlvO1BguIQF8NwDB2srZAZ82Ym+3uec+pt70bdK2taJPpS1cO5EarCryo
         WeRgAjgLOe/RlnKdlP2ItPdK9XXdT36l5h9fm3Nvf+pvOWyvnY5TiAbyY0TDDBI7GKeI
         coVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798200948; x=1798805748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SV820it+LVfutrkxnyQjD0F1nxuSVsY+1KNC3Fjvdkw=;
        b=LwWxHqBn+Xk4Va+CMT9/C2nwhEj4ws6Gzz+ksAAYWAozevfbRLqRvwvsIqOYJcbEas
         8znGexe+pjIAxQCpYJG8cBubsmRod/nR8oAlmK2eJi3G3eQuz16xPLMnalG4R/35tAhx
         f2WZpta8FpGqrQvb4Tdq3Famdt/Bzgb3DjH6cGGT+7Jxcvf9qPLXUZ7FFHHhIGAH5kSO
         IrZIqLnXiQca0sUh3uBtmxi9x5tLXzUM+KJ5A5TJV7XqbTh9RsIzdXnexXoEJci95dbf
         qLTkJvQN0oWcnRmSiPcSfpFwQlK0nQrVXbmWtt6T0+Aj4a9cXuigFIZM/YKn4ldhyxaA
         10fA==
X-Gm-Message-State: AB4q+uE5VnbVEgn6DdvbwpER/ilXLsi+0+S5lkhS4WQjyjqrwP9klqMk
	ZRTvplwNEAmw4N0wnQc/BA8bNYeGXUKO1HvE2B7nlMb7EIquAY7npRsfcFRjCZxb
X-Gm-Gg: AZFdTZfMpyVqw6O8Rw4iH8GwKSL0EDVkn2mWnZjmsp3J+FQ9u3eqzIUEvtZvaEqIK1Z
	XxOuCD264nD3XA/im1AaPeCmbRPMOgpgwiwCIeFPIu3+qK76/yFHvH3iO1Gr1x+26IuojAZaENq
	9VXSM4cE0+4AQWs7lpSLNNts/XTnYLpFtHABpbk4qJVbU6AUftmwgIvQp8ZJgs8yT8QJojhIT0o
	ib+E2BFRJXs/Bwk3lHQeqIBPU9orMnC7XHDKWhBq3xjsV79fGmI1/z7og4ihqctd7H0u28bYSHk
	DThYbGxGgY9QQGTziQnSIU9bIxwjdQYdey74sXJVNcZzGjWWaCj2h5RkNMbCUkbX/y8Iq6dRoYi
	N+R2JO5tDy4LkVrZVhD4doL3zrYHr7hT/GUEwt/fFHyTlTjbt2xhJ64uFWGNYxUD6rEFg6algeh
	rULHoI+jzPGoEgE0VFTc83WNUq0+ulIgKzB3ZrDrGqU2eQLJgg5FE7GGwSPMaA4+tMrmnSVNI26
	VK6DenaWRANqoT6dRFIQ4U3j9iJj7xdmT1mY3GtpQt8ueIO4lVKjkhC5liB+ieRC/KVrlq7i6D8
	M9dpvNbkvUkMfOsf/c2HDNbaW58JF3xRRQGjs5QwiP63D/St3YooXlL3QDVAP8377Pdt/lYpBqo
	=
X-Received: by 2002:a05:6000:2381:b0:4ed:d73d:6557 with SMTP id ffacd0b85a97d-4effe8b94c2mr20360198f8f.6.1798200948437;
        Fri, 25 Dec 2026 04:15:48 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a3:5600:2d9e:cf0d:4543:2d54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm38907580f8f.58.2026.12.25.04.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:15:48 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 5/7] Bluetooth: Keep other advertising off the train of a PA socket
Date: Fri, 25 Dec 2026 13:15:31 +0100
Message-ID: <20261225121533.2049115-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225121533.2049115-1-rolandschober1968@gmail.com>
References: <20261225121533.2049115-1-rolandschober1968@gmail.com>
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

The checks are made under hdev->lock, as the checks of the socket are,
so of two requests the one which comes first stays.

The stack restarts advertising on its own after a disconnection, after
a scan, for Set Connectable and for a new resolvable private address,
for Set Advertising or for the advertising instances, and it updates
the advertising data of instance 0 where its flags change. With a train
the only instance is the one of the train, which is left alone: it
would be set up again, or instance 0 enabled next to it, or the data of
instance 0 written to the set of the train on a controller with one
set.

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
If the command which enables a set again is cancelled or times out, the
controller may run it all the same. The set counts as enabled then, so
that it is disabled before it is removed, also for an instance of MGMT.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/bluetooth.h | 20 +++++++++++
 net/bluetooth/hci_conn.c          |  7 ++++
 net/bluetooth/hci_sync.c          | 26 +++++++++++++--
 net/bluetooth/mgmt.c              | 30 +++++++++++++++--
 net/bluetooth/pa.c                | 55 +++++++++++++++++++++++++++++++
 5 files changed, 133 insertions(+), 5 deletions(-)

diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/bluetooth.h
index fa8acfb9b04b..3b49c7254f9f 100644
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
+bool pa_train_end_set(struct hci_dev *hdev, u8 instance);
 void pa_train_drop(struct hci_dev *hdev);
+bool pa_train_keeps(struct hci_dev *hdev, u8 instance, enum pa_adv_op op);
 #else
 static inline int pa_init(void)
 {
@@ -805,9 +814,20 @@ static inline void pa_train_end_sync(struct hci_dev *hdev, u8 reason)
 {
 }
 
+static inline bool pa_train_end_set(struct hci_dev *hdev, u8 instance)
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
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 2fdb04f360c7..efdf91c4eb9c 100644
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
 
@@ -3182,9 +3198,13 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 			if (!err)
 				continue;
 
-			/* If the instance cannot be resumed remove it */
-			hci_remove_ext_adv_instance_sync(hdev, ids[i],
-							 NULL);
+			/* If the instance cannot be resumed remove it, or
+			 * end the train of a PA socket if it is its set.
+			 */
+			hci_adv_enable_failed(hdev, ids[i], err, false);
+			if (!pa_train_end_set(hdev, ids[i]))
+				hci_remove_ext_adv_instance_sync(hdev, ids[i],
+								 NULL);
 		}
 
 		/* If current advertising instance is set to instance 0x00
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 41e05992a951..fad2bfa76517 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -2703,6 +2703,13 @@ static int mesh_send(struct sock *sk, struct hci_dev *hdev, void *data, u16 len)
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
 
@@ -6985,6 +6992,13 @@ static int set_advertising(struct sock *sk, struct hci_dev *hdev, void *data,
 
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
@@ -9282,9 +9296,14 @@ static bool requested_adv_flags_are_valid(struct hci_dev *hdev, u32 adv_flags)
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
@@ -9763,6 +9782,13 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 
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
@@ -9932,7 +9958,7 @@ static int remove_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (pending_find(MGMT_OP_SET_LE, hdev)) {
+	if (adv_busy(hdev)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_REMOVE_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
index 7051932b8dde..03ae7f1200bc 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -235,6 +235,29 @@ void pa_train_end_sync(struct hci_dev *hdev, u8 reason)
 	pa_train_end(hdev, reason, true);
 }
 
+/* The advertising set of @instance could not be enabled again after a pause,
+ * with hci_req_sync_lock() held. If it is the set of the train, the train
+ * ends, also one which has no socket anymore, as its set could not be
+ * removed; the set of a train whose start has not run yet is not.
+ */
+bool pa_train_end_set(struct hci_dev *hdev, u8 instance)
+{
+	struct sock *sk;
+	bool has_set;
+
+	hci_dev_lock(hdev);
+	sk = pa_train_sk(hdev);
+	has_set = instance == PA_INSTANCE &&
+		  hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN) &&
+		  (!sk || pa_pi(sk)->has_set);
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
@@ -243,6 +266,38 @@ void pa_train_drop(struct hci_dev *hdev)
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

