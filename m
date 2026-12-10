Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912091;
	b=lgRLXiOW676WpXfNH80Jxdtgmrh+LaZAmgEtGmO37GpcyqrvkKhikEiOvbwiQZO6oOu/
	 xhUCXoB9ra7YzmYn6BCkXp5w2QioIIdhgY3R0n77x8DQGmGqMNhMFY2ea2FHRCS1cV/An
	 3zfdbQke/+P0h5i4Ba+Kq6TjQeJ2aFaB/TeYXq168yUt82SAYPu/L3j0uqftbq6CUUOkZ
	 E73tlxTRUVnKSC7AqTN0EOoCA8un5nyh+iBEllkBdgQmVAv9XJoGgHhlgaMptAA45idqo
	 k39JGgHPIkOsnylk1YI4QkMY+44lByKWW+e6+co8DURdWyo01L6fnnr++/2I+w8/T4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=me6T/Gji5IpKp/b/GHKMzrUQ5WvtGgoN7Im/Bpfqvlg=;
	b=tsieq9uFBzuFiEWIAE+VOo94GpUUHYcMc5hOPO9cgwqtPlFtGHZ3XS6zdSRfKMKSKEcW
	 wAyLrCFuMhjE+p8SF8IxU38IXZZk23dZE6eEMbidSRHUd1qhmkmaymFE4lcT/0WfLLeC7
	 8Qsb2lireT32pMdmCrxJ5ESLpHlPSQ8hDtu1XBPgdeV6u56YTZUP5W3YY2lZAvR9z5maD
	 DvGqIZ5U1NsNRoLxszebFqbVhUm2l+AkXDW/+a7Mzs18EUZ+r/EZNKzbzByZuGHVHWTmt
	 Yyhnslw3X5db5YqcqZtGdvsXeSsKYSKJmU0A7JyoG/ry5V0bCXc3wVCo9p86eusoLbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLd5RjYb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C018606A334
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 14:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C018606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cLd5RjYb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso2692255e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912090; x=1797516890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=me6T/Gji5IpKp/b/GHKMzrUQ5WvtGgoN7Im/Bpfqvlg=;
        b=cLd5RjYbj9d/9XACrLfgSFd8SK0jN28bB3oA9ofRovd3ivcYunGN0ovz0kdGPFOpNM
         H3o2pIbGOI6emaOkjv5sS6E3P0dpmwM/OtknPlDtfDbtQuOCKI3JsMgOaLVW+OVY/3EX
         6t8RmA5bAP4IJ1YgPLZchpM9M78kXVUhTmFY+zQCmmv4xvlAdiknwUj5HZOFgA/wUc7G
         5dsP1osNUWoUepHnZCNAZIx23TxDIsVPKTbOjZK2JTcZV9+snPKrf45toM2iuRMTmAhw
         AeJ0nTN2BJSblqQ6C1TCsSV4KXuqYIurZy47LaXUElerMBFlnGYszKfZkUfMbzouKjds
         h4qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912090; x=1797516890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=me6T/Gji5IpKp/b/GHKMzrUQ5WvtGgoN7Im/Bpfqvlg=;
        b=x7xeeNDKe3hC1B4i7M29YgwZ/qsCSALIYnBQLr0AdIcXA1P4cne9zws/Zb6FosjgsK
         2HKFFRlzbHnEzluNtjc0rYoPI46B36ivAhV/n7k88Oaw6Gk/f8lEja8J6HrI6zCweX47
         4bzmT3AGc5NMQWoUCSvoGtNxQLnbGgCAxNJYMuEhwShhQb39AMQ4i+KT+gvwJMZDACoK
         5lFwMWRGU6LkxLfZJqFwRK7hVyjMeiFXwrAnxXVRxUc6FIIAeoPYikln4mrtLJF7vE+y
         gqczOSknZNZXYhl2CIgD1wkWIfXkID8cXVfDrPxXggQqhGLNJLVHb1o2SfyCbd61+OP6
         fsdg==
X-Gm-Message-State: APuU4Z/8M1dC0NeoU7uCjDmnW35JC3yJXoIXWdzOuN/2w51OaviKTop+
	kMj4SSZd6DOX5R8/vw0MThXvnS+U5m8NUotx+bNmImBXV6LYoUoU47Dmc6qnQXIMyQ0=
X-Gm-Gg: AZFdTZdqAOAm7yvDH8Aix/LGirRVq8POO7S7M20yZ1y9oczZdwDdYW4kxTVw2Mtd521
	mMyJhnMwk+eVNuuROV6cwIvsxDLvE29bQutoe3kfss6dYq4MKkJ3x9IU1Zw+EYcJDguiNrKhAh8
	m+izdgGWkklfOHttwIv20Ok4sxGrkJe8G/o1lA04njMUM4RjNP6Xt583U00wvGlqK74rKoKtWlQ
	z/Icrn5ebmfwKGiFbotbtwwVutAtCr5STH5TzNxiuB1/TsFzL630LqsxJ1RqlWZ4vW9MRUjFKl/
	/AfaAHMrDebHMQ///4BCdmoQKXruIUgeAfNsftTJj5vHMLiN327B+dqO0wVv6kpvgyATP/eXzHa
	nWKJWPf7iBntc9v+2u/5ggXRV05dkJs6TlId/9rff7AqxZsV6MHpprnVv/He4lamygPzpmfD3Vj
	qpE4vBnAVlcDzrNfFK4G+aKHe84HkJicJLcXJAuGtTvXKL9d9te8lUltZVKPIxdTmW+qUNVr4Yd
	a2Sux3Q1KDql1sNBdVDTDDCFK8AbUdgRdYLmgz3F2Gl0+ziJshOCnXFqoHBrcjj5wtX7Y3YQsDc
	9sjrT3BCs0NKwEHFvUCADsjVwYQUQgr6hnM=
X-Received: by 2002:a05:600c:a211:b0:4bb:b39d:d447 with SMTP id 5b1f17b1804b1-4bc11ef00camr56832865e9.1.1796912089278;
        Thu, 10 Dec 2026 06:14:49 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm63033165e9.9.2026.12.10.06.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:49 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v16 4/5] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Thu, 10 Dec 2026 15:14:26 +0100
Message-ID: <20261210141427.878046-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210141427.878046-1-rolandschober1968@gmail.com>
References: <20261210141427.878046-1-rolandschober1968@gmail.com>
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
index e27766c1fab1..ee4f01dbae41 100644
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
index 4c0fa9b1e477..8777a4c5e14e 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10371,6 +10372,182 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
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
@@ -10634,6 +10811,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

