Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029632;
	b=YyGyC6AtpFGuHuz0eS3wMiZ3MZ8LUl6S+lUimbqwUb2Ux9rmm4W3DO11tlEEo1Xy/dgP
	 v9eOn7N2Wbx5QJSP5s8igahT5Nus0cp1+TYByHs/SsSLHBXwG3cnUn34VSxLovSfSqzuY
	 UdUriejc3dg/tzPiucM/rLXa5jWDfT7QpOq5+IjkXQlxDcuxa55fqLvjGJjlN94BGcV7B
	 kVp8f/+wEH3YULPRS5AhKla1YBLB5FUX/WJdbmY+caC4VvG3IszG/K2vMSJK6vJhJBUfz
	 4Pi3603fn7cHFRupVxAFWGlVk2xMa0QZK7omd9dtio2BUkj/Ub4/madj+h0f2FPtdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZsNTuDzg6/WgO23dyIESAlzWuUEpXWHzDdphc7VGYuY=;
	b=A1kxSLd0NlTK98wI48NuCCVvTvfDG0YqRhoMIRNablNdgO4aDW3s3c/2ubkJow4xp3bo
	 YoD3kN6W4dRDre751AGOTnKGgHsn4LjfzsuVlQnco7WuTjjJHVT/WydwYI9ojjBrj4BWD
	 uk/Z/k0mvfxF23k6RgUhaymzgN0WdwNMfSEHfPAOrX7rMF+rcUjDUdSLcRRD/8bMQ5liD
	 weDhT5WppjF5zBS6B4Iq3pvDlG/MPWkepdTpF3Lj6MrKxBL1suZqECaEOnW8DOFAV5y+0
	 t7N1PsQ/YgPXoTKcn4D3Wavresfko5RaUC+3OUKN99u7JtEJ9JiLyGrqLKtUxr6873A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRUCznkl;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F1A606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRUCznkl
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc6fa7d7eso116543f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 04:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029630; x=1798634430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsNTuDzg6/WgO23dyIESAlzWuUEpXWHzDdphc7VGYuY=;
        b=vRUCznklIHYclmPOe0qgnKEzZZf5H9zG+h0rEDxy4AweT9XIg0j66a5z8rCFwGdbTb
         DT0PJwEDDLeKw7Ywe9XGpJmwRGwSVdcTvuAvv+70yi+pG5COSjOlJyK8GJTZBFayjWHs
         lNEDy5bXOIdejRaJ83iy1ANQouWt9X7HP22bXj4F5Pc7eDE0kouLeYiqWE+XAiZBUf7I
         D64C+w2QTkORu+ua+Jq8NtQBNE9Z2Z9kLESHdszTQeNpfTfUOm0BzT8r/8IeY9qmAmzq
         K3a097ByfFfEouO0qFO4e9jyKfdDkogig7t76ucOrZL6gKp6wA58ItFMSMbbyIk/OKvR
         JytQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029630; x=1798634430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsNTuDzg6/WgO23dyIESAlzWuUEpXWHzDdphc7VGYuY=;
        b=RGUP13Vnk6NA4x2/cN1FyzSjHEqF9gLYLww+FpsdoEEKVukGnXZm0KPv9/DLJHsm4V
         REU8JYp1sFEG95Wj4ZnV48cEsHZ51lm/560mrlYy8IwxGLlGieak8+DXC+6DsL4n0vqj
         YXIj+udRWabY0bPE5fl5ZAHaquDsyaFeMh6RxI61pCiKWLI70JIo0Xs1hl7xZyaV4Auq
         AMZfenN2hcFI9jtTS5RDG9B/mh30FrqrTPvZ+9qviLd4UEG7BUCTRHNQly5sCyIEHQX9
         y0PwWr61OLPs76sszYeDqWVl43dnAux6xocTvmdbTeh8epcXjC+Rcyh8tZnXjKEvPT4h
         9Dow==
X-Gm-Message-State: AB4q+uGsRGUAcUASPDutACbxApb2MgAwsV8Lnof+wiZ0hW1UyjFKBDvm
	mbYc7DtKirf4GqApu7KLXID5uia/JhPvgzziQ/S3T3RBfLAXjctyIRvy4jjGcEcd
X-Gm-Gg: AZFdTZdOIB29g6zhQ4pTGJCVE1HtkAnC+B94WYEMIdZxkRKv04SysodpgSOBp1ixoPZ
	F4xW0mUXBIpi1/t6O80fLir3Npu3zvqM8PXGuscEb1eMwuIMofOaBpZUbXUNxOEXXd+qSPSD7Yp
	LIL6er4WH4XDeMW56pZnPHCpJrev7uLK7RS0PHRSKWO0ewk4DGI1+ugpnfwlSclrjpwIYYZFsqM
	xGUJG+5hPfg+17mxGxpkFUtFEcKpq40aFCDQMvMvtbCY2eKi7NxXT+eycwspBh0xFSDAW/5k77Q
	RGDwvHkPBAycGZPjWiiUi1s/ROvIAWOEduXK2by4G71z+DHZJoawTeIQcirHbDMk0RZMVPZYkBG
	Ze0Z21Ba+IhFYmMZ4l0NUV+lWuR3fzfQ+yZm1BdUzfl4CVhnNA6nhugo9PtS+cMsFY8bKmSn5hq
	dW0POhfCG3rYiclctnnX5mtcZiNAZcvr/mCoLZksrA8y5zU181++gGKQvLv9g8X1ooC8dCCw1se
	l8KoSDihoYDwybcFMvO60qR2STYmSb9fr7CwnsBJfKy24yv1wejvY1Yc+0TbW6orpVCmB2ORYAe
	YCtUAdd+qzhuxJH6FQ/4xyZthEOkwe+86cfcEH+vsaaen4kKDAbLDlxkCEOkMtQPrO6LZlnLqll
	6QTHn3kXMT3kgymVVAulunw==
X-Received: by 2002:a05:6000:230a:b0:4ef:88e1:cea2 with SMTP id ffacd0b85a97d-4effbb9498amr10253020f8f.2.1798029630306;
        Wed, 23 Dec 2026 04:40:30 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:c900:ec0f:ed9a:49d5:69e7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm5732930f8f.0.2026.12.23.04.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:40:29 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v2 4/6] Bluetooth: Keep other advertising off the train of a PA socket
Date: Wed, 23 Dec 2026 13:40:18 +0100
Message-ID: <20261223124020.355308-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223124020.355308-1-rolandschober1968@gmail.com>
References: <20261223124020.355308-1-rolandschober1968@gmail.com>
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
 - Set Advertising off answers without commands: nothing advertises
   for it then.

The checks are made under hdev->lock, as the checks of the socket are,
so of two requests the one which comes first stays.

The stack restarts advertising on its own after a disconnection, after
a scan and for Set Connectable, for Set Advertising or for the
advertising instances. With a train the only instance is the one of the
train, which is left alone: it would be set up again, or instance 0
enabled next to it. After a disconnection the instance of the
connection does not become the current one either: without BR/EDR,
Set Connectable would then write the data of instance 0, which goes to
the set of the train on a controller with one set.

The advertising set of the train is disabled while advertising is
paused and enabled again afterwards, as any other set is. Its periodic
advertising goes on meanwhile. If the set cannot be enabled again, the
train ends, as the set of another instance is removed then.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_conn.c  |  7 +++++++
 net/bluetooth/hci_event.c |  9 +++++++--
 net/bluetooth/hci_sync.c  | 29 ++++++++++++++++++++---------
 net/bluetooth/mgmt.c      | 31 +++++++++++++++++++++++++++++--
 4 files changed, 63 insertions(+), 13 deletions(-)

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
index 31cbb4031b91..60b8ea06bb50 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -2839,7 +2839,9 @@ static void hci_cs_disconnect(struct hci_dev *hdev, u8 status)
 		mgmt_disconnect_failed(hdev, &conn->dst, conn->type,
 				       conn->dst_type, status);
 
-		if (conn->type == LE_LINK && conn->role == HCI_ROLE_SLAVE) {
+		/* The instance of a PA train stays the current one */
+		if (conn->type == LE_LINK && conn->role == HCI_ROLE_SLAVE &&
+		    !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
 			hdev->cur_adv_instance = conn->adv_instance;
 			hci_enable_advertising(hdev);
 		}
@@ -3668,8 +3670,11 @@ static void hci_disconn_complete_evt(struct hci_dev *hdev, void *data,
 	 * Advertising_Enable set to 0x00 (Advertising is disabled)
 	 * or until a connection is created or until the Advertising
 	 * is timed out due to Directed Advertising."
+	 *
+	 * The instance of a PA train stays the current one.
 	 */
-	if (conn->type == LE_LINK && conn->role == HCI_ROLE_SLAVE) {
+	if (conn->type == LE_LINK && conn->role == HCI_ROLE_SLAVE &&
+	    !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
 		hdev->cur_adv_instance = conn->adv_instance;
 		hci_enable_advertising(hdev);
 	}
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index f59d9dcc7513..3412be35f8cc 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -441,8 +441,10 @@ static int reenable_adv_sync(struct hci_dev *hdev, void *data)
 {
 	bt_dev_dbg(hdev, "");
 
-	if (!hci_dev_test_flag(hdev, HCI_ADVERTISING) &&
-	    list_empty(&hdev->adv_instances))
+	/* The only instance next to the train of a PA socket is its own */
+	if ((!hci_dev_test_flag(hdev, HCI_ADVERTISING) &&
+	     list_empty(&hdev->adv_instances)) ||
+	    hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
 		return 0;
 
 	if (hdev->cur_adv_instance) {
@@ -2245,8 +2247,10 @@ static int enable_advertising_sync(struct hci_dev *hdev, void *data)
 
 int hci_enable_advertising(struct hci_dev *hdev)
 {
-	if (!hci_dev_test_flag(hdev, HCI_ADVERTISING) &&
-	    list_empty(&hdev->adv_instances))
+	/* The only instance next to the train of a PA socket is its own */
+	if ((!hci_dev_test_flag(hdev, HCI_ADVERTISING) &&
+	     list_empty(&hdev->adv_instances)) ||
+	    hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
 		return 0;
 
 	return hci_cmd_sync_queue(hdev, enable_advertising_sync, NULL, NULL);
@@ -3083,9 +3087,15 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 			if (!err)
 				continue;
 
-			/* If the instance cannot be resumed remove it */
-			hci_remove_ext_adv_instance_sync(hdev, ids[i],
-							 NULL);
+			/* If the instance cannot be resumed remove it. The
+			 * train of a PA socket, the only instance then, ends
+			 * with it.
+			 */
+			if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+				pa_train_end_sync(hdev, HCI_ERROR_UNSPECIFIED);
+			else
+				hci_remove_ext_adv_instance_sync(hdev, ids[i],
+								 NULL);
 		}
 
 		/* If current advertising instance is set to instance 0x00
@@ -6977,8 +6987,9 @@ int hci_update_connectable_sync(struct hci_dev *hdev)
 		err = hci_update_adv_data_sync(hdev, hdev->cur_adv_instance);
 
 	/* Update the advertising parameters if necessary */
-	if (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
-	    !list_empty(&hdev->adv_instances)) {
+	if ((hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
+	     !list_empty(&hdev->adv_instances)) &&
+	    !hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
 		if (ext_adv_capable(hdev))
 			err = hci_start_ext_adv_sync(hdev,
 						     hdev->cur_adv_instance);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 41e05992a951..75074b06a19f 100644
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
 
@@ -6985,12 +6992,20 @@ static int set_advertising(struct sock *sk, struct hci_dev *hdev, void *data,
 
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
 	 */
 	if (!hdev_is_powered(hdev) ||
+	    hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN) ||
 	    (val == hci_dev_test_flag(hdev, HCI_ADVERTISING) &&
 	     (cp->val == 0x02) == hci_dev_test_flag(hdev, HCI_ADVERTISING_CONNECTABLE)) ||
 	    hci_dev_test_flag(hdev, HCI_MESH) ||
@@ -9282,9 +9297,14 @@ static bool requested_adv_flags_are_valid(struct hci_dev *hdev, u32 adv_flags)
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
@@ -9763,6 +9783,13 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 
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
@@ -9932,7 +9959,7 @@ static int remove_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (pending_find(MGMT_OP_SET_LE, hdev)) {
+	if (adv_busy(hdev)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_REMOVE_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
-- 
2.47.3

