Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652632;
	b=aH2TDw4JGUQVD+2pKdxVgGgLdVECGMCXSI1I7MW1gx25n1JshWuiEetZR928gsFSqyoe
	 D3qoyYhGhk5YMymSmRFhyryi3cM4vOKZgEeegJWGJ5zZ8RicE2USU5jJEC1AdcTW9lMCx
	 BgF56FS/QpiVOvDS/D2bsy6gmAuo00bapWXHODrD678MRgZufj2Gukqz/Hld7ZBYsfRQ7
	 7to1dq/luCL0dztvXtPX1qrjcOlnL27WBNOdvUHwAN72ml0pNTfrshlNNEriKx0iTq/jG
	 cElAHBIVPGjC5LKz2mDqHeYy8qF76A0a0xAVQYDrmFKznZ/UI16x7aquImZQTHESihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sb4yjaAs9vy7T5l8PSVlT+upAvACguM4qHV8WmjNs9M=;
	b=Lrabi+qx1EX7HsVwIRH1Zi2yCXfD06CWOWBkL+kBqJC5WxHF3Gu4qjrLtcUE68h33rKA
	 4gQx2NguHSIcQFGBuJ16B0IIRTFZp0HzMTJdBX0pBYWNaAu8/Sl5AVB4k2mGV1OrBumEu
	 ILo7zE5MbEBDBFdPLAeByS2eLE6L1Mx0T+/YUJvIM446812mYyFysFR5iLg4fAZfzfpwD
	 zfGan+4ePKtYens8Gmj5y654T1aR2K9yW2dAnJua2jS5pgH9xi9esad1yqBub2LTkvcbb
	 NYTYIORxc+Au3TNjYhryPpj4vl0GPQE1dq9/6aDVG/1g0JGFOKQFGNbA5MpUy3Laivw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyDb4MVp;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC76606A321
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC76606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FyDb4MVp
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a41f145599so127811f8f.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652631; x=1797257431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sb4yjaAs9vy7T5l8PSVlT+upAvACguM4qHV8WmjNs9M=;
        b=FyDb4MVpHQjg2bMIxcVDfOgwf1qn/Rul59tdQ8O4ocZfmtf9kwfZSy4OFRMJcU1MjZ
         CAcZ3rCDah295OuxINijMaZeAV42VNcZhpRnfnz3qZVj0nhVCDvWn7fiHc+Wdm0SYaEv
         YiVw9yPtbVR0kOgJrac3/x+MtOcAZOuruZmgGcPFyzePws/PNJaMfgYBGLEsSoV5lKYK
         oP+LWoJ4Sge/InefKkBIeJoxtVb2Wp6WBnX3r9XduNlqWufZb6pYqbg5E6d/LIdmGpNx
         Cq+oVVMkBXjYI3SNwJXUs8wiFXx2e10bJ/SeJijMuVz+YNe8Y0+5NbXUv1forMmqtgsW
         gh2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652631; x=1797257431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sb4yjaAs9vy7T5l8PSVlT+upAvACguM4qHV8WmjNs9M=;
        b=UUd/sP10uU6zXzeUKogeICnwD1I6Z0KrT5O7ltBKXBpV4eS/OjN7MDa1IyU/PExzLq
         FSQUlelc1yLXFOZx4Ex95Lklkk9Ieg2HwO/+ULyC/3mCaVGYdcrxpbEZhNFHozkQ7lPf
         8ubolmBfTbH6wJVD8fx/IumfBQ4qYeEwyU4fIslhRIG7aSg41BBypFTrbYNUi7cpMuIU
         a4ON5Gh6yknpbKDwWZ+FkJfnEiGV0B4Ja5BMhrz+U/xATXqDJ6PwQXYa6Mc2pT1B4lmU
         HXpu5LA+ecvVHgbOLprujJAmZi4YcLcRNvC9SVIDKrhRCfABgJAQI1TFNOq/iOyeQ+yr
         99Xw==
X-Gm-Message-State: AB4q+uE5jRyqO1V+yW88A1eiA+rhAhGCZG8tr75jRniLMxcQjQJ5bN9A
	glzxiu12ceiU0aoXgYqb+Azjk2pQ4Lj0/MYRWpi5SgIBIT2dfVImlLT34thIWP84
X-Gm-Gg: AZFdTZdDjrCuA4bRfXIY8d+sv3e3yPk9OQuDm6KGrIg9bDsl/mMp6TRWCePY5zTZvtM
	MsTTt34rJk1itop8DVajEKlnN3lOTuaR3ugI8lCOnHNCNMjQb+H+8pkwJSWk8KXpEPyEckffxjJ
	Qelfu+kdQg91a5kkokLPOxjzVYjF0i7l+BLSQa49oxJ5g+pcpKthh161AAZW5p7OhhZgcydko9v
	Py1DvRATnFFIfsLnHFcttUToZLxMOhUYm/4fswVDM001pEe+THocjpb9i7fHM8Pluj1uz9mH6vd
	3qvrocXrdZvre/P3IcXPgU3fLiGAul8I4NYhF3c22+jB07xYLGpzEpWgWAECiLGz83yijLuT3mT
	nNhSOuNhTNAemwZUC0Q2JsCd8gmeYbyyj+iZJj0ij9xkaQoMlbhXnyYKfANyaGg15lWWjXtMijg
	ixK4fl+Tj1Tgwfrrp29PGSn9PXPWbMb7GCb0QWTykU5hjkLF4A8/9rHhBe1PpKp33UmueeZyLFK
	yyINtgJDho4o3vyICx8o9Mnu8dUYLkoywnHlcTZ26i+qj+tcFyG2e7JfVISt5M/4piTB+vRxOZq
	kOaFYVHLwvxFDkLwAUHiZFvDUgVoF1SYNByKxwvOCzMi0J/tun23zhxOqFGwviBS7ng9N58=
X-Received: by 2002:a05:6000:184b:b0:4a8:eed3:770 with SMTP id ffacd0b85a97d-4d42f8d6677mr16286466f8f.4.1796652630301;
        Mon, 07 Dec 2026 06:10:30 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm25668072f8f.47.2026.12.07.06.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:10:29 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 5/6] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Mon,  7 Dec 2026 15:10:09 +0100
Message-ID: <20261207141011.388219-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141011.388219-1-rolandschober1968@gmail.com>
References: <20261207141011.388219-1-rolandschober1968@gmail.com>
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

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_sync.h |   1 +
 include/net/bluetooth/mgmt.h     |  14 +++
 net/bluetooth/hci_sync.c         |   2 +-
 net/bluetooth/mgmt.c             | 174 +++++++++++++++++++++++++++++++
 4 files changed, 190 insertions(+), 1 deletion(-)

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
index 8b567aa9dcf8..21275d5245c9 100644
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
index 8946f148b99f..f72554ce8749 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1899,7 +1899,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 1c8fa4d23b8c..2bdbac63f6bd 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10126,6 +10127,177 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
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
@@ -10389,6 +10561,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

