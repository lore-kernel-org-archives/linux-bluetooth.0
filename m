Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820975;
	b=x3BAdmtPURwR8iMmcdjPotiYm6M14uxxmXfz2Yi7UHpQELiXp/jXAnsU2Feq2pLAV0I1
	 ioCinSyYv9oZWneNmYCoYV67Fp/nBfnhInkbit+hIFU9o9VzgoWLoG+aavlkQOywBWjUl
	 BsgJ9smgLebdqz9QH+rBFjrW6IiqLTkEV+zVE6ZaYx1NypLYcYNZi6TWxksQr+PMd+PU2
	 ROTa0vLZXCRpIgHxbHbsB2fPgYJEn106rkNH9DWf8OAy25TXwpHiykZO/7CEPAHvyTPTr
	 SwElGBbP1PUqa4Eg3PWvyf60DP0CplxXdeInQjNA/j+pE4ZOXM51UAnQDIzW0+19Vsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j2U1cPSdO99eclvIzbfrQIUOzPljFQF9EX3To3Mh9zA=;
	b=j5JdLoV49xx/WArHnVL0WsiFyoWoYcuedLxDMG2PTd+XEJhEHbEMUlHVxE88SO1fNE24
	 e4sKHxgSfEMnz3SjTuM0+qdHM/m+dVt9s5AIsSGeF9RHN+plFC1wSXkF4sz+j6YFrTk2Z
	 SJwz74VQZN5jcdwPOdSsYUdV5FWBohvlJ9yODLrQF43aTMPAmfp9RQhWDruqZoLp+GKKM
	 uC66iwqW338a1wYJ/tqlff/N99aaKSLYsnV3ro8TaIEqhgTc6/eUgvs415Xp2/tfZe+HJ
	 uX4C7+LgzTNOV0YGnuZxXyUzhpWWQzYgOkxHxxPIv9xGwpsAz7khKhTxOrKv4W4QwZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcSyhNil;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534A7606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 534A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcSyhNil
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4dd794ecbbbso63083f8f.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820974; x=1797425774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j2U1cPSdO99eclvIzbfrQIUOzPljFQF9EX3To3Mh9zA=;
        b=vcSyhNilzbgNqdJl7a3lJ15q/hvk1GSuUwPpoHRpjFb9/PFbbVcpdsFQnrj8i0khAU
         I1sb74FLAxdj7HxGEOUm8y+GzfuR9SFAyTTYwMwSCUpSMbMTiry17dZpvdvrMxTDYjnI
         P1cS5a0hFyzE/RtSbCqHqI2q6P0c1i/mMKatTr25XbtgFzLKhIcr6TBK+CtLQ9FU/jY3
         pypwTh8GV05r1rlAIZvX1zPoU1dQzpJgbtOScXl6qd+Lgxk7w/Es7tIhk+ILxLB3Am7h
         tqJfOIfFoisiWIZaPl5lKvNJDnfEDi+w+VmoGiE4n6CdUxm5Hmw8kzdx3vD1foXwUy8U
         JLAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820974; x=1797425774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j2U1cPSdO99eclvIzbfrQIUOzPljFQF9EX3To3Mh9zA=;
        b=cqsG7p6oO+ZZr1FZhFSWGR7Wk+p7fMyzZROABI+qpR2TC+8XpfvYRnDk0/TfQlttbq
         dbzNE2T/jlp5HFXnHk9hGhtkE1x93YA/kRw8bNdWpdCAULHqXtGLbqKoxpthI8d4WjOG
         Z/bmtK73yuQB387pwJv4m0UD39jnOGRX6+UQTjrQttIovBDrZeI5Moyj3NxwE7p05uP2
         AL4xg4TbyfxusnHD/NKxblbHwzg+UtBmhgr4XBXoR2w7Bby05h7ddb4Tzy5S2NMQ2mKK
         y6ZSRmw772eO7Br7MpK2Ex8zrqRtxFy7Ilc+so8s5O6aS2eJmopdTP0qntBTRIUoS8zM
         VVGQ==
X-Gm-Message-State: AB4q+uEQRVz9GCxz9BE9L2cdOgVsU95bKUatreTlDLZ696HdTb0BSbmw
	rxL0gvFXhflwVQNh2iJ4bpDyLsPK3rtYfRV/V9S/6AwfAdQJJB8A7GtQjHQka0gI
X-Gm-Gg: AZFdTZfQcO734G/qoKHuUsLd2vGtYjeTY5HuMg4Pspi2kL/oCfx78vNC09inQ3cblZx
	5VE1wyJZykgQC0Nn5NuU3Z+QVWgepvwnR41OyJ3uGF9nK4cNGPura592CaJJ57Irhoz5awG9YHm
	rmfOh086SltVyG+K22IAk2rMstPB+ue451SHxskg1rjN4QZ3Z7C1ixHMZoty9LXrYuzYru9u6ef
	gCo06uw4DtKNOBp/Jn3+4ZkuSYq6kftJWfXRieaMHsUU1758op6kNe4Jry/lyZXhRDbasPVJ8tL
	hgeWvBlQj+GszP7LU+Zyb8B2Rmt1qsWK3X6OIbGIli5aQNUm4cUdugTB2xnZTYXh53zRKhNOZqa
	dVgWsbtxm1vQfwgHARnpOCDYrLPXC3k3h9/dgTYQh3oVkXpAcTqcA2sdijR9ynEryE91rNee+nV
	ZMtXjmXEgiuf38sIPSgqcYMSFIxqsdRivCnPK5tQbn62d9s5ylv20mwU0pYmFqqgpGrh1fX4759
	lwczm/btS/8tPr4CDjxbnfJXXuvIjPwUWH/nW0jBjwp5SNRIWx5dx70ZqpBK5C2NJNZc2BPW/cD
	9FUQxk8SetOAqwTZ0T+xxDKjBAP9r3jPJJrNebAdMr+OV6IjVHhfuA==
X-Received: by 2002:a05:6000:260a:b0:48e:eb:56a5 with SMTP id ffacd0b85a97d-4e0f813d134mr2361135f8f.4.1796820973604;
        Wed, 09 Dec 2026 04:56:13 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm6237805f8f.4.2026.12.09.04.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:13 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 5/6] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Wed,  9 Dec 2026 13:55:56 +0100
Message-ID: <20261209125557.602048-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125557.602048-1-rolandschober1968@gmail.com>
References: <20261209125557.602048-1-rolandschober1968@gmail.com>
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
end within it. An instance with subevents is
refused: the controller does not allow the command for it. So is the
instance of a BIG, whose data is its BASE, and, with Busy, an instance
whose advertising set global advertising uses.

As for the parameters, the handler only checks and queues the command.
The instance is checked again when the command runs, and gets the data
of the command then: two commands for one instance do not see each
other's data. If the controller refuses the data the instance keeps
the data it had.

hci_set_per_adv_data_sync() returns -EINVAL when the instance is gone or
not periodic, as hci_set_per_adv_instance_params_sync() does. It
returned 0 without sending the data, which this command would answer
with Success if the instance is removed between its own check and the
call.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |   1 +
 include/net/bluetooth/mgmt.h     |  14 +++
 net/bluetooth/hci_sync.c         |   4 +-
 net/bluetooth/mgmt.c             | 174 +++++++++++++++++++++++++++++++
 4 files changed, 191 insertions(+), 2 deletions(-)

diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index e55dbdef6cc3..326d0a897b7d 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -122,6 +122,7 @@ int hci_disable_per_advertising_all_sync(struct hci_dev *hdev, bool mgmt);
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
index 4d02814aeaf7..b5abc44ad9a7 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1935,7 +1935,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
@@ -1949,7 +1949,7 @@ static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 		adv = hci_find_adv_instance(hdev, instance);
 		if (!adv || !adv->periodic) {
 			hci_dev_unlock(hdev);
-			return 0;
+			return -EINVAL;
 		}
 	}
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index baec685c973d..59095457c020 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10247,6 +10248,177 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
 	return err;
 }
 
+/* The data of a train can be set, also while the train runs, for an instance
+ * made periodic before. The data of an instance with subevents is that of its
+ * subevents: the controller does not allow the command for it.
+ */
+static int per_adv_data_allowed(struct hci_dev *hdev, struct adv_info *adv)
+{
+	/* Not the data of a BIG, which is its BASE */
+	if (!adv || !hci_adv_per_adv_params_set(adv) ||
+	    adv->per_adv.num_subevents)
+		return -EINVAL;
+
+	if (adv_overridden_by_global(hdev, adv))
+		return -EBUSY;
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
+	err = per_adv_data_allowed(hdev, adv);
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
+	/* The controller has kept the data it had */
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
+	 * command when its turn has come, see add_periodic_adv_params().
+	 */
+	err = per_adv_data_allowed(hdev,
+				   hci_find_adv_instance(hdev, cp->instance));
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
@@ -10510,6 +10682,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

