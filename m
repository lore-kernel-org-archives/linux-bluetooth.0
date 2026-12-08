Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735601;
	b=o54wLoMSuxTzBqbGCkKjzZXQgl2csgdFTK6zJSxnaets5NOwQ2WwrQUg6kWWgwfiwyt8
	 V4L7cmQTvlOJwDQ4qbN/enSdF0D8W7z+14BaRFbQsaTu0i9IqI6a2VaXk4lJJmQZhISfw
	 lK0/J/l7e1bzO42dEemXtWWM6SExQT2AcLqWnmHRmWTsvI83gMg3eOi3fm/qbr5rmHBtp
	 vhYIKWf5VlBob4jYzHqy2skOjub0viOmhFfk2JOgIc+SsYJuKQkmdLZWlu7rzfE4CqDwA
	 KgCLBWxH0s0sSxfBFTW0LjGGZVjHHKLcUadjy1QZRvPeKy3K2937gcJUYOxlKTRoY6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LOaY99A5SeUv6m32MIrH1Kg6NWNGywio/xpJ4HhIryA=;
	b=wYLuFwAl3pg6xZdRGcsaeVJWgv5GFYEO7sDnSGxprsxYSvu00C3pR/xpbqW1x2Qm3X3T
	 3sqAdJm7kwiTC5aRASAgsIYkaBolJG8NL1mDg/QymBqw3AjNCNNP52RqJRDJmWOvMtvHj
	 IZr3CfbMYp/ZEsvitheDGQXQUReHt+FDuIsnxqHFhT3RX33RHjOM+ftryflyxZf1bcyA8
	 9J+1pfjG8MDN+fIVQLsa+Dbxhl20cVxDXeuIq36pj2+buOpyvJqPmuyLRTfN1G6JvexeS
	 JVzLP81apnrgE0ReypaAY145L4sGDgEuoS0R2WSUtoDacht0F9BvUGET0DXUcnR/UdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8AuB0gk;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D009606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D009606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8AuB0gk
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso11468475e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735600; x=1797340400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LOaY99A5SeUv6m32MIrH1Kg6NWNGywio/xpJ4HhIryA=;
        b=Q8AuB0gkgxjQraGY1NXTZ2sr6c4yDn41pXKuTPuvh2oF3WWasPn1nc/S8550ITb6mk
         6K2F8iHxGzVUfRjNjkJpdIt41XJDJXfK+sVDm+gYMgKs7c/Zc6qoOVzpHcyjWw/h/zUf
         qJXiUOxI0pDXKQ1fxviVsnnTbjev4Bv3UU6L4zqipRTJKe6uHdzpmnElTV4E1W0DihPq
         nswF3eqTfs8Q2eOdhNYab9RS5K1MENnK/uZPs7+L2gYHXz6CS3DZDqu+Qz0y8rPEJutt
         UgDkwEROuwGRxE/h1dRDfnDfSX2J41d/YP+8baGvo8Ea3KuOeyxAUsCrHzFiuktZU4Xj
         Fm7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735600; x=1797340400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LOaY99A5SeUv6m32MIrH1Kg6NWNGywio/xpJ4HhIryA=;
        b=12E+Bjm+UyfHWtCp0rxIVfG9BhwJijOJLxwAzHKibuM4fbuV6wvD+plThHoA9W5Awz
         J4V+WOL73Ew13PxgS0XTfgGjSbE7xnvMY6SLdECxgA2nIvOC7FwoMlXvVaBRaskrxIJY
         UvNiV9gEs1Uz0e5/DhPGIjaY3bMXYnuWgW335SiWCEUSlp4HG3i+ZsQ7oUUvfDTxw066
         HozlujNAV8dYUrUYUScCLonqYOflsUBFqi5FbhVBhs9UH1ffd+KUaeA0bEpvjfrILDgK
         sZHtLq37M0GGg1XpStWvMpVd4DFPgy1/kX2+1NYezML9dAqry1P6WflgGRa1QhXsfH2Y
         0WEw==
X-Gm-Message-State: APuU4Z8m03sCqxo5Jibur1U4LVz3j+MdiKyWouumQySg12rVOs1HcDOg
	TODRhMbeQVvbdz2djvkqpqJVKl/5ObnyMOnvIB7T5rJRFlXLeC8BRuqtBZylVnBf
X-Gm-Gg: AZFdTZfQZhwqlMoIbFz+3jlWxQvYfjVofkwqSv9YdJ6ugVoeoxU5XZLzN7rEg9pZ6nH
	u9NY5lXvk1lOUlf4rxXxqMB/LOF+3mMYZy5E8CDWn9I+YcWZvMrq2mDZjRb2Ofl8oeAkm7Je84x
	QD0Ih9ufCojX1BouKO5okaA/w1zlA5BSwYRjd1Cwqv1JqyUjPs/f27M1P50UI2HF8CUCM/lLztn
	F7B8bPd1HERzROUyMxET5Pc5RwTKepGlgz2/MdD1E3oDyYFeR3tvcH7mGi1dk3Qk1vrEKVNr2+x
	QR4VnNpXtrYRnDGjWKDcMPY++5nZ6TAOi2RPrta7aWK+H7XfCQNlJ6dwjy9cGSRRWHY+C/AJJ+2
	XTSglmHdXWaFslr39iiBbTrG4Vo9We1zcR1OW6AFRuQ7JlmxATRk9JH6a0y3rM5LtjKBTQMzWnu
	RoRx/7F/l7C/JunFSsi/MvEprc0PZ9C9bLIiT+KiNQ5lPEIAlF8oZP0jI2fNELU9TT6KxTS72z7
	3NgtXkx3ER55Hpa966M9kkMPEIZSZddqAyESCxCnvpXwPZ5MfD33L6OpRsdBxWDMao9zMgn0aiD
	WuqfOaPZ/XspNm7R7NYz3cNkV60aOQoMFDODOgz4s26Zu48rahHUXkXrVp7gYpq13/OKXp0=
X-Received: by 2002:a05:600c:3f18:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbf10a980fmr211784155e9.2.1796735599820;
        Tue, 08 Dec 2026 05:13:19 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c52957sm51694305e9.2.2026.12.08.05.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:19 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 6/7] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Tue,  8 Dec 2026 14:13:00 +0100
Message-ID: <20261208131301.362874-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131301.362874-1-rolandschober1968@gmail.com>
References: <20261208131301.362874-1-rolandschober1968@gmail.com>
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
index 33253c144bab..8fdf5e13dde1 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -121,6 +121,7 @@ void hci_disable_per_advertising_all_sync(struct hci_dev *hdev);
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
index 5182b439f1af..26ef180484d2 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1912,7 +1912,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
@@ -1926,7 +1926,7 @@ static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 		adv = hci_find_adv_instance(hdev, instance);
 		if (!adv || !adv->periodic) {
 			hci_dev_unlock(hdev);
-			return 0;
+			return -EINVAL;
 		}
 	}
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 018c27492b79..eda5f9211c44 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10208,6 +10209,177 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
 	return err;
 }
 
+/* The data of a train can be set, also while the train runs, for an instance
+ * made periodic before. The data of an instance with subevents is that of its
+ * subevents: the controller does not allow the command for it.
+ */
+static int per_adv_data_allowed(struct hci_dev *hdev, struct adv_info *adv)
+{
+	/* Not the data of a BIG, which is its BASE */
+	if (!adv || !adv_per_adv_params_set(adv) ||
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
@@ -10471,6 +10643,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

