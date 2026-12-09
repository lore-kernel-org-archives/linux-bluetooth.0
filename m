Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824763;
	b=X5dCn2QCVfPdwEi8BFQP4roVnoy8E8tD9dvvmNI3dGo9x6br2nfyreDcd6gpVKlCrTFH
	 4RIIOZqaOpMJTWfdmYlzjFn3UU/W2FMGnAp8VTOJkg8Hb5OPtrnHe+icU+C9hh5z9jg7A
	 bMKH0UWMimp5XSzdQOr5L1C0xOmGFm/yPMLngg+h7SoYD5nPg0jYjb+BfQ4aLHso75sly
	 LI8I0WBnggZ7hW8L8WWvL47DIFkFU+2BiMrX/CbuBkMsnwE7ep2uQ97VTBBVcjfE7QXxr
	 ERphmX/M6NXylF0wJKLzBQHoBSNvtYxHHvUPnYelE3ru6GsvlWU+Uwkt5v8JyXlGZ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aN6Prcxs5vz3jcgqSomzLccUpstWUq49pCy1yO2alQ0=;
	b=gxbUVJ39rS6h3q+6rqI9xI6ZqOr2mHcjZw06GB98g/QBXOZiwBDmvLeuRzBC87dry+FB
	 jqh3uUJd4cCvkmUkwf7Sz2LH/R4o2ZD2pUyMVYohvqNFJ0Q0cvRdK82xK4TQpTmfFz6nH
	 BlkZz1dtmi5NLKxkIFiItBoeP325mOudczO0a85sQz+7rfHLsdYgcd2kVN6CfhQdQECbF
	 pqytaCxRAKQOcFJjOKtubZ0orKNaS1Grsm/b7CDojE4Z+9Sn3ZWsbUNEV6d+esR70usNF
	 rRzsjFOZYfeQ8xqqoBQcnuEBsrwfvZKbtMZzc/VEtnlW5F97E2sfWfbeDZpixJmDN2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L82S65KC;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356CF606A335
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356CF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L82S65KC
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so1287515e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 05:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824762; x=1797429562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aN6Prcxs5vz3jcgqSomzLccUpstWUq49pCy1yO2alQ0=;
        b=L82S65KC2xGBC95cMIfwoOEU3i1YE6ndpbt+ZcYp5263BsQKm8YIdnQQ+1ExsBlKiN
         /n1kIkTbNg8puHVzL04srPnXDwKvcf7Fsd+2pk+CF9SlVvalozCwJRVICH5rxVuWStwm
         ntJtrH6BqmRZZthEDQgWwEQbCWUZjwxT481eCqOddh3IN/K0r2PfDaedQ/6VRSSQF6+m
         gKgn1s2ehpW6MhDcMS+uM2EUPPDtnOJbkmgCOj6iTAS8dyLVKcMJ1hRdR3AhcQfet48k
         RdKrkjtoWR4Z1cumLuTN+nkQJXqmpBfcdvPmEote5XiVa/9PWwglZqFROBBeJH5A1uhS
         j52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824762; x=1797429562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aN6Prcxs5vz3jcgqSomzLccUpstWUq49pCy1yO2alQ0=;
        b=XVQLI0F1ONIkqlvpFTRNLAoWP3xmvZD2hC6I5cc41Bie1cHURbdjJAeHMpzH/vjai3
         5JmEK9u8l6iV3Eo2iOK0tae0Q4XhmNTKht1w1Yj3zj8kGhLLrnHDL5iloEkhXZDrFY+S
         nUCSc6KyaMXIroeRAp6VeBldWAw187x5h5TfqrhBPBeVK9pFdrYHQPPTJbx6h2EFrwML
         9hjPtePTqzWZ4Nz32HZlsSmzwMmQ/DeTcVDpsMtxsP1ZPRqamIGbBAJ6V2uf+CbnkY/3
         1aPOsk7/Gjbk1QgunGS4OgcO9/VrVfNa7MdVI5DVJ5RnKl4LTtUBsKrjnb9YHZybwL8h
         aX/w==
X-Gm-Message-State: APuU4Z94xcH3woxz+XNxxy8XHBLR4IQ4Aqy/KH6WBdFf51uqOm7PG0Tu
	DRl7SPReh+WMArMpPs9V3XDR38lVEMl/nqrU0PtKebtfweH3xwDWlUasc/gxRkb0mLU=
X-Gm-Gg: AZFdTZe/x5Da40evldC+Eaf3cbROKiXyX4ywSNRo0O+NN5OaH7KE4vucI1rg9frHNIH
	uxD2SFHa6Mm7wacpf9vfDwSUdcyqeeRlEldbKn9lKr3Ayh6qdd+E3XnAAePWfyeIBLB/dl7mjPi
	PiL5gQK6tEbwG4eIWX2bLRNxbhavZlHVyPSRJJHomY4j9ZhlBj009O0gv9nHFas5nFj0SFG+vD1
	hnaZWZa0lSbbey02FzTcjJVYtrpQ1AtqAuMcEcFZq9dSQSGcd0q8GQPBHzNMEqhrF3awOkrgp7i
	EGFrUvextbIuTTtfkvvJmlvcwLVw8vNigrRMWd/o1B+kCxfdc3c/T36EPweJKbhE0fGUlFaxdwr
	JUMHfQXYGVX7JY3hKJ9VR4+YxdlgcctgqHnlOnt+AyhdT5DrAcmEbShdZpSkUBY8UJihUP1NUX8
	x7S2jynJuQddDfsQ27r7Y/STP3j8cdGSWJMndJfIToiDSb2U8temxaRmZd+BvfFQX57cqa66cAX
	x2UpcjxgHtP5p9dBoJo4vxuO2/IsFEKX8sMhy83TnbYv/fO/KrSe9NrH7NUTdfUL7MkYpDKn4ZY
	Z0590RwaKjNkJK39fSMQH12Lm5cXkIW6MbhVKNouqIlqXwYOo3b0
X-Received: by 2002:a05:600c:5343:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bc11e2c971mr18931605e9.0.1796824761461;
        Wed, 09 Dec 2026 05:59:21 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ceaa10sm36897445e9.6.2026.12.09.05.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:59:21 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 5/6] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Wed,  9 Dec 2026 14:58:46 +0100
Message-ID: <20261209135847.692804-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209135847.692804-1-rolandschober1968@gmail.com>
References: <20261209135847.692804-1-rolandschober1968@gmail.com>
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
index c9be27ec8d90..203d73eaf5aa 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -124,6 +124,7 @@ int hci_disable_per_advertising_all_sync(struct hci_dev *hdev, bool mgmt);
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
index 9cf327e77c63..9a331ba204d2 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1944,7 +1944,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
@@ -1958,7 +1958,7 @@ static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 		adv = hci_find_adv_instance(hdev, instance);
 		if (!adv || !adv->periodic) {
 			hci_dev_unlock(hdev);
-			return 0;
+			return -EINVAL;
 		}
 	}
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 6406071748c4..1ef6f1ae114d 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10227,6 +10228,177 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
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
@@ -10490,6 +10662,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

