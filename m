Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902925;
	b=lAmfzx2lO1UJktHd5tq17ZE3mK5NZb4VwuZwofgFIwwbHMlAAmr0/yQRr6mW1us0GshF
	 KbtyciykzBWzzuUeYv10ImGJEb1jbYMm9LrR6ATdA4jFFfhtec3P+q+Ta19b90L/RjnNq
	 qcgyhejZeIOjzkiALXQuqdV2Ur4mRelZL0gp9gOvIxRoEqS2pzGdldu2RUmx7EOzKYS+L
	 Ju7HCX2oqN63JgbXRh+fxq22uvjLUze3TNkFifAPFZxWUOs97V0QFOKF8Qcq+b6QdQwg0
	 bIRqN8aGhhKVQ1NngDbIYVYgrQPttKCacGPNg9DjRi9JtaIY8eN5jDOA89uCTFqRwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WqerMN3G01f4eHh1A/VdexcYnSKbmcpi3Lv5IDwVnhg=;
	b=S5gfjNZZdXtfjEihoi9Nlpb29x8nOcYY+XuxPMETh6h5hems5WrL+RAntv5Cf5h9UnHA
	 zK9pNq0E5ddLO6R5oWGNHHk6D3Xqo0W4riWEfaMhBmqlNd7hK1/qc0ZkL0oN9vJJXVPjP
	 +FRSw8OosV4SsIobLMWqaxWA32HpNT2n0FTdT53cdl79HgxRFB3Cn8+w7RGd6XavQLlH1
	 Q2KZUnNMUzwekC/sguHgtdwYlWnlBPTIrxZbCCxld1xGrT9sEQ8BXbgyZGhrh9Y94fn/j
	 ZKSLDVxnvbHSd5Nn9vqcSGOz2bB2j7ikwm9jK/z+hWXPwsD6GW4pJyWGaBiumPMndHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvJfJjx2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627AC606A685
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 627AC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvJfJjx2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so2669985e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 03:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902921; x=1797507721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WqerMN3G01f4eHh1A/VdexcYnSKbmcpi3Lv5IDwVnhg=;
        b=JvJfJjx2QNizoi85qATTbUSJNG1o7crhl8j8+YcBgqJ83LQJRKA83zvcwBO0W3rgHz
         i5OkEGpWet/Pe+zbEESy6emoYXDfyc+GQN5FCh7IjonEBsrNuswz8ptk39bCadWAzOrl
         2v7hZk1cdVuRsvpJdNg5pbySq2xDUPaU/0WN+mS1JShO3I5dO2k23sZzjZcZ3rbUWs0M
         xvFeyliA7J0BVfBIJPPJmP7W/+Ya7N64yL8in1ujpWSp7hzgdT0jnoYg6S5ycpHbrkZ8
         8HFFLg2L4bJ9D6gRI1q0zJ6d59SypsfBlQHUE0vAsApjuyUJRq0/BHEwp4wOrQ4bFg+F
         K9XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902921; x=1797507721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WqerMN3G01f4eHh1A/VdexcYnSKbmcpi3Lv5IDwVnhg=;
        b=o/hqZJqQCAtidsSwjleKtF5Tq6grPLRX95fTLHFX+g71ToaZ11HpMLnAp+BKYJQ4fp
         IrELRdVWrDLdNBnn9PaIh+pl6uPFIebVz7d4i8O6mWuHMmpO3tGkTs9OlSE0bRnJgL+A
         PxnrNlAirt6gUeWlywhffizOhrqhu6uqfRPjJdfP0Bpvl45nCNZuyCKE1v77gxCZ5/qe
         UtbLmS/wC4L97bEHlYHoyDzzgHiZJdfJk8O9lTKbOjRVnZqVmIVm+jw8RLNdPFpNbcOu
         4qbjATC+aGwIxKzXx/vteLIRzJKuWBynQg3r5I6B8eaO9nTpVQfLw8BVg6S85fWaw9iS
         x+nA==
X-Gm-Message-State: APuU4Z89dhpIMApykKordV3JvwZ0Zq4wjDXpeeTD2OEQ46D5jOfC8PiL
	jOmNN0CNd0Erdtzli8cqvcFXxO8GAQrZpxU3cXdVRLNb7WsQld3NjLfyGkR3tVaEl3i+rg==
X-Gm-Gg: AZFdTZcVfdo4qRQK4rPmzixvffT7UbI7M/dD5bRBLHvZjQT32x2Y24ZU5dLPqkOmqg7
	eMJXgVzgoain6SLtyO8wUw6pHNnnwC1turw4DXwCH7A0gQbbD1v0llbQ8NnaqoefZP7LKtOat9s
	U0X+wWN7DqkUlLQWx7KFQ5bqFvqhUFlvwyVK5zdMVmUumDD4c9xEHWUUQcAwOyRFg4YmeL2LSra
	uRNkbikQIdE9dwf6XjLtaXXtXQKNLBOQ7ZNMrqhQNqMglW+UrtbtJqKeLqhldjAXJKolTnamqI0
	O5gN5c4yh8ZeBKnLcrMzNwmebiQojc8rAWBspBeZS3xmk5Xdsh6VZB0B7OrmboM56kH1Pb5DFuN
	+g0x5YDwTBA9rNKQFrCq6h3Tn1kaSSLVg+eOLt4bZdtLO0jB0tBBUyG8cMj+pj6ui7qKYe1SEVZ
	+inWcDy5B6tSkvwfdpDgGEsjb4B2sDyz8dmmyu5xpc5QVZTj2UvEQHtdb4VpnlqIEI1V+pY/KMG
	gajMuYl9+mSzIkozjDHka7GevqRnrTXUoFkbE19776AeNLjifjCP8gnkoiG6ZAoV0bmUcuQAxoB
	TAEBedP9J1Nh5lBOwvm10Ulu5MeHw5vhYIo=
X-Received: by 2002:a05:600c:5343:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bc11e2c971mr53112045e9.0.1796902920587;
        Thu, 10 Dec 2026 03:42:00 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm53899135e9.6.2026.12.10.03.42.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:42:00 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v15 4/5] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Thu, 10 Dec 2026 12:41:44 +0100
Message-ID: <20261210114145.656249-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210114145.656249-1-rolandschober1968@gmail.com>
References: <20261210114145.656249-1-rolandschober1968@gmail.com>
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

Add a MGMT command which sets the data of the periodic advertising
train of an instance made periodic with Add Periodic Advertising
Parameters. It can be sent again to change the data while the train
runs.

The data is limited to what one LE Set Periodic Advertising Data
command takes, as the data of a BIG is, and its AD structures have to
end within it. An instance with subevents is refused: the controller
does not allow the command for it. So is the instance of a BIG, whose
data is its BASE.

As for the parameters, the handler only checks and queues the command.
The instance is checked again when the command runs, and gets the data
of the command then: two commands for one instance do not see each
other's data. If the controller refuses the data the instance keeps
the data it had. If the command did not get through, the controller
may have taken the new data, and the instance keeps it as well.

If the instance is gone or not periodic when the data is to be sent,
hci_set_per_adv_data_sync() returns -EINVAL instead of 0, so that the
command does not answer Success for data which was not sent. A BIG
sees this only when the instance it was asked for is not periodic
while it is set up: it fails then instead of starting its train
without its data.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |   1 +
 include/net/bluetooth/mgmt.h     |  14 +++
 net/bluetooth/hci_sync.c         |   4 +-
 net/bluetooth/mgmt.c             | 179 +++++++++++++++++++++++++++++++
 4 files changed, 196 insertions(+), 2 deletions(-)

diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index 09a769f80f56..b89b421cb86a 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -131,6 +131,7 @@ int hci_remove_per_adv_instances_sync(struct hci_dev *hdev);
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
 int hci_set_per_adv_instance_params_sync(struct hci_dev *hdev, u8 instance);
 int hci_enable_per_adv_instance_sync(struct hci_dev *hdev, u8 instance);
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
diff --git a/include/net/bluetooth/mgmt.h b/include/net/bluetooth/mgmt.h
index a669f8adcedf..46916727f35b 100644
--- a/include/net/bluetooth/mgmt.h
+++ b/include/net/bluetooth/mgmt.h
@@ -941,6 +941,20 @@ struct mgmt_rp_add_periodic_adv_params {
 	__u8	instance;
 } __packed;
 
+/* The data of the periodic advertising train of an instance made periodic
+ * with Add Periodic Advertising Parameters.
+ */
+#define MGMT_OP_ADD_PERIODIC_ADV_DATA	0x005E
+struct mgmt_cp_add_periodic_adv_data {
+	__u8	instance;
+	__u8	data_len;
+	__u8	data[] __counted_by(data_len);
+} __packed;
+#define MGMT_ADD_PERIODIC_ADV_DATA_SIZE	2
+struct mgmt_rp_add_periodic_adv_data {
+	__u8	instance;
+} __packed;
+
 #define MGMT_EV_CMD_COMPLETE		0x0001
 struct mgmt_ev_cmd_complete {
 	__le16	opcode;
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 43a1dbb758bc..ad5ba5ac49c3 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1948,7 +1948,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
@@ -1962,7 +1962,7 @@ static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 		adv = hci_find_adv_instance(hdev, instance);
 		if (!adv || !adv->periodic) {
 			hci_dev_unlock(hdev);
-			return 0;
+			return -EINVAL;
 		}
 	}
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 906f2b6dc663..7ec13bfb7ab4 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10350,6 +10351,182 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
 	return err;
 }
 
+/* The data of a train can be set, also while the train runs, for an instance
+ * made periodic before. The data of an instance with subevents is that of its
+ * subevents: the controller does not allow the command for it.
+ */
+static int per_adv_data_allowed(struct adv_info *adv)
+{
+	/* Not the data of a BIG, which is its BASE: the instance of a BIG is
+	 * periodic without the parameters of this interface, see
+	 * hci_adv_per_adv_params_set().
+	 */
+	if (!adv || !hci_adv_per_adv_params_set(adv) ||
+	    adv->per_adv.num_subevents)
+		return -EINVAL;
+
+	return 0;
+}
+
+static void add_periodic_adv_data_complete(struct hci_dev *hdev, void *data,
+					   int err)
+{
+	struct mgmt_pending_cmd *cmd = data;
+	struct mgmt_cp_add_periodic_adv_data *cp = cmd->param;
+	struct mgmt_rp_add_periodic_adv_data rp;
+
+	bt_dev_dbg(hdev, "err %d", err);
+
+	if (err) {
+		mgmt_cmd_status(cmd->sk, hdev->id, cmd->opcode,
+				mgmt_status(err));
+	} else {
+		rp.instance = cp->instance;
+		mgmt_cmd_complete(cmd->sk, hdev->id, cmd->opcode,
+				  MGMT_STATUS_SUCCESS, &rp, sizeof(rp));
+	}
+
+	mgmt_pending_free(cmd);
+}
+
+static int add_periodic_adv_data_sync(struct hci_dev *hdev, void *data)
+{
+	struct mgmt_pending_cmd *cmd = data;
+	struct mgmt_cp_add_periodic_adv_data *cp = cmd->param;
+	u8 old[HCI_MAX_PER_AD_LENGTH];
+	struct adv_info *adv;
+	u16 old_len;
+	int err;
+
+	hci_dev_lock(hdev);
+
+	/* The instance may have changed since the command was queued */
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	err = per_adv_data_allowed(adv);
+	if (err) {
+		hci_dev_unlock(hdev);
+		return err;
+	}
+
+	old_len = min_t(u16, adv->per_adv_data_len, sizeof(old));
+	memcpy(old, adv->per_adv_data, old_len);
+
+	adv->per_adv_data_len = cp->data_len;
+	memcpy(adv->per_adv_data, cp->data, cp->data_len);
+
+	hci_dev_unlock(hdev);
+
+	err = hci_set_per_adv_data_sync(hdev, cp->instance);
+	if (!err)
+		return 0;
+
+	/* The controller has kept the data it had, unless the command did not
+	 * get through: it may have taken the new data then, which the host
+	 * keeps.
+	 */
+	if (hci_cmd_sync_lost(err))
+		return err;
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	if (adv && adv->periodic) {
+		adv->per_adv_data_len = old_len;
+		memcpy(adv->per_adv_data, old, old_len);
+	}
+
+	hci_dev_unlock(hdev);
+
+	return err;
+}
+
+/* Every AD structure has to end within the data */
+static bool per_adv_data_valid(const u8 *data, u8 len)
+{
+	int i, cur_len;
+
+	for (i = 0; i < len; i += cur_len + 1) {
+		cur_len = data[i];
+
+		if (i + cur_len >= len)
+			return false;
+	}
+
+	return true;
+}
+
+static int add_periodic_adv_data(struct sock *sk, struct hci_dev *hdev,
+				 void *data, u16 data_len)
+{
+	struct mgmt_cp_add_periodic_adv_data *cp = data;
+	struct mgmt_pending_cmd *cmd;
+	u8 status;
+	int err;
+
+	bt_dev_dbg(hdev, "sock %p", sk);
+
+	status = mgmt_le_support(hdev);
+	if (status)
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_ADD_PERIODIC_ADV_DATA, status);
+
+	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev))
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_ADD_PERIODIC_ADV_DATA,
+				       MGMT_STATUS_NOT_SUPPORTED);
+
+	if (data_len != struct_size(cp, data, cp->data_len) ||
+	    cp->data_len > HCI_MAX_PER_AD_LENGTH ||
+	    !per_adv_data_valid(cp->data, cp->data_len))
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_ADD_PERIODIC_ADV_DATA,
+				       MGMT_STATUS_INVALID_PARAMS);
+
+	hci_dev_lock(hdev);
+
+	if (!hdev_is_powered(hdev)) {
+		err = mgmt_cmd_status(sk, hdev->id,
+				      MGMT_OP_ADD_PERIODIC_ADV_DATA,
+				      MGMT_STATUS_REJECTED);
+		goto unlock;
+	}
+
+	if (adv_busy(hdev)) {
+		err = mgmt_cmd_status(sk, hdev->id,
+				      MGMT_OP_ADD_PERIODIC_ADV_DATA,
+				      MGMT_STATUS_BUSY);
+		goto unlock;
+	}
+
+	/* Nothing of the instance is changed here: the data is taken from the
+	 * command when its turn has come, see add_periodic_adv_data_sync().
+	 */
+	err = per_adv_data_allowed(hci_find_adv_instance(hdev, cp->instance));
+	if (err) {
+		err = mgmt_cmd_status(sk, hdev->id,
+				      MGMT_OP_ADD_PERIODIC_ADV_DATA,
+				      mgmt_status(err));
+		goto unlock;
+	}
+
+	cmd = mgmt_pending_new(sk, MGMT_OP_ADD_PERIODIC_ADV_DATA, hdev, data,
+			       data_len);
+	if (!cmd) {
+		err = -ENOMEM;
+		goto unlock;
+	}
+
+	err = hci_cmd_sync_queue(hdev, add_periodic_adv_data_sync, cmd,
+				 add_periodic_adv_data_complete);
+	if (err < 0)
+		mgmt_pending_free(cmd);
+
+unlock:
+	hci_dev_unlock(hdev);
+
+	return err;
+}
+
 static void remove_advertising_complete(struct hci_dev *hdev, void *data,
 					int err)
 {
@@ -10613,6 +10790,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

