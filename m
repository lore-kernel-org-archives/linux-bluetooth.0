Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845170;
	b=Plxoh62+/hn7Ezf4QQK3LMwO4+9AoA4k9KqcopD22dfWavtk6dwH0aXKeNqypcnevfOy
	 sT4+UniLHZOhaP6eLlN9qhbrtAntNYCL2BjfUe+6V6T1FV9XS9g7EVoiJlLb0yWjhpuG1
	 462X4G+czEGCkaI9zsPy31vM0IcfuLkE5kAVM7k0I7K0+6/mZED33BrbMmvKSUTGe8R3w
	 CXE+hzcvndU0tS2xiC0phFVQUQDN+AVoXJe1J+BLnkjo5mabqwJ9EYql+CKmkdiLnMwYr
	 fNrEr0+DS/2xnD+dS7BtOrAKtswfOL6V4nw8uIRCUJUa8BZEcgdV7lH+CGUQq2lBUfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M1oU0K3L58fI3vMzrtBtQacCioLw5oJTmNVHMmWoOyM=;
	b=KJlH8b943RBkJa8hDOk6+QIW6RcVMqK0ttmrFvak+aUDgRzy+/x5fR2GyRjTN74DLvH6
	 NHpzPVxTxa95EFfgeJw5moXhSB/5eM1U3YgGy9QywLXy7WTyH0yZZKFOONAZSyAlqapSb
	 +YQ5g+QGfRXd3eO6db3ycIwIczP4HnoD49tpuJWT4pYqBiv04gXfkUuGsjAGwjvyjokOF
	 cYwEY3DvIa5yE/iqu9+lhPfMnII669LnqktjbIzhwdRLKwFa2L8xq4gP8uH3B+flsRra/
	 pqwU8dFFQqY4NC2aOnz7e+tYOvQ/rxGxOmF/uf67i5GqrdpZRI2fjCQwnMFd/tJKQtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o+5RGBKU;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821F8606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 19:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821F8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o+5RGBKU
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4af52002471so1274975e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 11:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796845169; x=1797449969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1oU0K3L58fI3vMzrtBtQacCioLw5oJTmNVHMmWoOyM=;
        b=o+5RGBKUGuGC2g0gU3SV26Sb1BC0EJmQ49YRqRhqFKbqTgFmaW9DSdd9i7UHh6TYmk
         nu/k03Ijm+iy6XgUyyySiFFqIbOZP462E6Bb6qRlIkIFLqxcGQNSmV2EQss6hJXDypVS
         7C5fKZIiPf0axkwCqnr5nlioIBTiB5Jcq4ZKAj7FxMiOOhoWVc5B/5AM6oe+0+K9bYwq
         FH/6P9CVE1n+xd+x7j6fDtOfIz8/LPcXmAbZlBDL7JoCaMnEE84+YbStX3g1lX0DMFOT
         4t/b0qD17xJ1rcdEy6QUCEZCnj/U0w7vDvePht+9D52nisKbOWYgY99w6skwEBmFBqjG
         H3eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796845169; x=1797449969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M1oU0K3L58fI3vMzrtBtQacCioLw5oJTmNVHMmWoOyM=;
        b=BtRuUsZAe5W9uTWp07aK0ltM3BLzjHjQI8dV0I8WsJ5hkHUX4laXi6n7rJ8LgfGuz4
         qLZzid4Z13Yzbtm52hK/b3jcAywRFvYimh1zy4+5TfL8Fj9bSyQIz+nYkmZbLgwIdX0m
         iVqBiRcF3oVvTNS5IQnuvWijkkW6oISr6kkA6ak/K3QrBgqTdSCcohzUyhgxX4F5f4Ky
         ThAMy7ZjpubQqKvNUTRwagFRlCpnwRzQRhuPEETBDJA6JqSYg5DNVtIavMHC8Je2Vba1
         r95TsSydlrbhELzAeRI36AFDYR6Wf/IpfhOIz8QmHOwBLpB6LEhA85bsXV01EYqQGm21
         NvSg==
X-Gm-Message-State: APuU4Z+Tx7k+4+hf+3FUhwbzKYYaG9hFW8hMRg8Bu0gZRab5mRH4khPX
	TIO3PgJPsZmmC9HDohr9CKmNQo/nBrl04/lBjg0IxIEX+Xw1xf+OWXLHQNJHZY1yJMg=
X-Gm-Gg: AZFdTZd40/jnq4CBDrTBt5z1NwofXMwb1XdLpblYuCbbFlBIHQpLZd4Dkdqu9Gihcp6
	O2yMVfRrP+vyykyyR1RAxHA48mYg6MM8EBLkMN5DVz0cDL2oXok2GpgJXe+wBj11d9ipdcHSIYf
	fdavr09u+NHOwQ0E6R5SdOIpFStU5rUqUp42muX2cs/Bh89Y+UdpXI0UUfRLwTXcn470ENM0N5D
	i5NfbeHDVrLcIw4y0SElQlxIXh7tnhjUCVK71Ow4ETZ66ZsUFICtIYkrewMjPml7nGrOpAF5Tkf
	iW97CI4vkA9JxSub64Tj0HI6rBpbV/vpmQic1oszktoIO+slpWydprl0LC58dLl5NiycTeLx/9f
	3vgGctaLGaJpZPuVXz9pqyIgCRiLs2RmtkH9xCgCjKzoS8Ojkxb6qtpjndWpi0XEpbfoAnjX7t3
	qbA54G8D0VHsPA/3oCv8BjinH1fEyWE/BmE7tDVI7FVFldhIhfe+SiaC6Hp4ZOyEDnhMO6oQFVD
	PzBe+USDMu7uaPhHAg2mHEkMge0RnkF0qItLa7faaBHQ7R5CLnlgD+7aUhvVCJSwrZjuvOqdM2c
	UJjDPmjBtEOZ5tqJ6Fq3aivHJSX7dRrUp8Va9bF5lcPo3JdnQcBfnQ1DCaQYWoxGurXFgXrFng=
	=
X-Received: by 2002:a05:600c:e556:10b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bc0ef0fb6dmr44386305e9.1.1796845168654;
        Wed, 09 Dec 2026 11:39:28 -0800 (PST)
Received: from localhost.localdomain (mail.stadtwerke-dachau.de. [37.156.81.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff53e7sm9740255e9.14.2026.12.09.11.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:39:28 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 4/5] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Wed,  9 Dec 2026 20:39:07 +0100
Message-ID: <20261209193908.90002-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209193908.90002-1-rolandschober1968@gmail.com>
References: <20261209193908.90002-1-rolandschober1968@gmail.com>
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
instance of a BIG, whose data is its BASE.

As for the parameters, the handler only checks and queues the command.
The instance is checked again when the command runs, and gets the data
of the command then: two commands for one instance do not see each
other's data. If the controller refuses the data the instance keeps
the data it had.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |   1 +
 include/net/bluetooth/mgmt.h     |  14 +++
 net/bluetooth/hci_sync.c         |   2 +-
 net/bluetooth/mgmt.c             | 171 +++++++++++++++++++++++++++++++
 4 files changed, 187 insertions(+), 1 deletion(-)

diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index b81a7450860c..28bb73d9b269 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -121,6 +121,7 @@ int hci_disable_per_adv_instances_sync(struct hci_dev *hdev);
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
index 556427b2268f..0eaddf28a96c 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1945,7 +1945,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index c01c5688e325..646a0f38632f 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10174,6 +10175,174 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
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
@@ -10437,6 +10606,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

