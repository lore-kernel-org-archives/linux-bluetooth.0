Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898125;
	b=tlBPkIXt9yucmifL7y7iaNJP1k/01Lyxt7v9jLutXsRfPKlXWoXCUdFLfyazHMB1QTDE
	 C+ox0VZhMAhaRmKK2YM3eqnG34U/eSbBRxECqfXA9g+9YND/J9i3NCfCwGScUTxQyAFap
	 lABVV1qJ7gUy5mhv4MiroHjWRMebRvTmtbyP/t2zfAE4eW8ruEE1yQSR8Sgi3ZSCznazV
	 NT9Z/9ChxRwWJ/1xZl2JPfSNijntkNhnAu7jh2VD5luW9yn7KxojRGVoQUdlkP6O2djGy
	 fC/KD2AN3tfxkmZ90hfEHuow+Y0Fv53xGmCIH0dgg1GmNgSOux3WUbhbFHxsBxG2B4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=34Se+PdQV2BTCl3u43eqeBfW/VaLnDtQCMC4ZLC9q+8=;
	b=nfZlgICRGMseMYMBYlcx1xlP/idEfHdDoEv5yj6qFHmh/6Va1XhPIJkUDZkF1r5Lymh4
	 bseS2INPdypTaVoXpQbrkPdQqmXILGoLq7iEaCckzoNK05oJgKqKXAGCggHMwrFI5IT0N
	 83FSZlZM719OnXynHQ2zYCinGDZopkJLN5eWcFpj0u49bzWQTGtW0T1ys8XRcgfAGEefW
	 zjaGCRyKW8bxErNb2kBhoqIdLbnhW/2OYgRDKJLyf7zu5IZkDhYPGGSiUi3hSgoRRsji+
	 IL9YkD7jon/68b4nSzkTNJ/iT+YSPTvN45OERoWkIybl1SJJsu1mlrDreM8rnM55BMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cf5JzI77;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AF6606A33C
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AF6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cf5JzI77
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48df3912dd2so218155f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898124; x=1797502924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34Se+PdQV2BTCl3u43eqeBfW/VaLnDtQCMC4ZLC9q+8=;
        b=Cf5JzI77n8QWP6toyVlzB/iZINc3nJq+z3LWaTu4vJwWsZW8zxSlWpqUlSZTn/GSuh
         fu1AICkl0FEEAkvRnELdrssR52bY0dsxpCJjsFf6mZziPUAMTkgqcCkZh0PB+PWJpFkc
         UsMFJinp1Vp3/AvBhwqcwdbxaeCKV7Lx3tYA59B8lEfcd8hFkI3rHHByeWiolOVQUL0l
         o0VWsy3VbtxwvttO4TG9ArFDn+pDBYeXrTcGz+Woo4rnSdiDzYRluRZwNMT6o7J257TO
         CAvldKonVfYZBuIChD1S+rcYtFX6dVZfgnU1rWWt2Ph14OHIUBYyeWHIEJKg8yZAVzmx
         K/yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898124; x=1797502924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=34Se+PdQV2BTCl3u43eqeBfW/VaLnDtQCMC4ZLC9q+8=;
        b=ZMnAXr6W3BfagUeh40P96EKfH2CBqfN+1ctpUyEGMJ/NY62SDOOlf3FLP/pgNpVmUL
         lcFWfMhkjs+2LI2M8Ej7FZgAvy71Q1SJa8VbkVgtHqZy4Tt2sWM83jVLOfufxFOurDq7
         6YLOLTGKepRdtP61z+AfrMD8YgS3wKshIjgyVBnY0cZpNnahgntmMgaU/WAWWZmwNfj7
         cCOMjZLmMhveyo4xVcwlRHiwA9/C5GAH/+G2C6YMP9cfHKhaC5nm9TC4Ny7bkkrOTUNe
         w6RcKxCKS108n7zEVso9B1NnZv11tIMX1ZHRIaOuGZtJX5+FyDFEyIa99DGJAUe4G6Q7
         BiGQ==
X-Gm-Message-State: AB4q+uEa5Lg7V7Xfe0xO+sCXjZvQypORiEOsvxTjETNaT5uotlu5b2Hg
	GC41z8LEs8V4qyWCCehgqnjs264qWHBsWS+w//sJZLMzi8VFnNAu02jlpyS0FfK9TvJ8CQ==
X-Gm-Gg: AZFdTZdeSj37/Ynmbh++/nzMvWx3gUcGV7mq8MRG00fffvyjd2DeLo4LxQo8AZFaOYy
	K7butqKLQOC0MnhwWI8LFDDZzF3h3rEmPN5h4LLvlpmMadUg6xU5fwTKExUciuKTp6GLlBUhFVO
	VGvfOSSXBUOcM1yK1vR4/K/9YEcLKYJ9sXBhBfhG6dY7rdwVZPwmDVYYXm9TPbtqY/9ZyExaTQP
	ffV9/DvVPSMKFWatrStrSES4RIKHSz57TViPiy9Iu5rxu4LdoIyyWwN46P7HDFvGpvXIwKnOqj6
	RmDSU9LSOqDm6aFeGGdScvCC7N6W41IMAW3xgHFRQB2ZeVdbMahrdiOMMhC+dmsyOdMn9+frXOy
	lrWwLpnq8zdIT113HbSDbNu9adzAc9WYYKpEGQJFFi8f+GnKnkEQ9iWsDiKgEh8ny+byn9BcC06
	BYfN/HGwoa2TgplIgRk70YRbe4YjrSRlIJ1riDIyL8PSdPjnEMz+SmkESiLjT/Q2GcOzX9boDsA
	wOKjrskhX7ABhKj5WwPXVJZKEwgfz8+ucMoi6AEBH1YwjOUqY/ohioE/YSCcqj7Sme0rq2YfEU3
	vSavbs6j1saJm4JbDKCszMZE6alDR3ARW/g=
X-Received: by 2002:a5d:6f11:0:b0:492:3672:eea5 with SMTP id ffacd0b85a97d-4e043804941mr9249965f8f.2.1796898123716;
        Thu, 10 Dec 2026 02:22:03 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm13264360f8f.6.2026.12.10.02.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:22:03 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v14 4/5] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Thu, 10 Dec 2026 11:21:49 +0100
Message-ID: <20261210102150.609893-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210102150.609893-1-rolandschober1968@gmail.com>
References: <20261210102150.609893-1-rolandschober1968@gmail.com>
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
index d1a0bac96560..f663748b522a 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10321,6 +10322,182 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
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
@@ -10584,6 +10761,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

