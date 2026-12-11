Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981220;
	b=ddME49JYlGrF+fLPJSsgAsnlIgy979hl7QWeaWlH0qQxZtTTX4r224ulG5GtHwReNpN8
	 r2Ih8aEJ4JNys98pkIRrx44xce3y4Ip1s/ws2XmUrfvZFEsasNUfuMt8brJJ66SvHqvEl
	 7lx5dnewwZfFPzhu7Cgkt+C92EQ7X2Tb/ICw2EqrfQiz0ry/2fALo/Hv8K4cxJD7R5RAS
	 95Zxu5bIXHvHn86033kDW/+UgCfGwnv4tderia5+letsCyYTU3Tax/t5hOv9T0YnPB/Y4
	 KrSKvXV96+l7uO8LBldPFUcbnDKu2UOdl0E/8IybyaaNB03umZ9YjPWbvZKzVAgi7yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z+fYyyLi/NrblAXdXhBs6XOI6RfExexfVOo3qws/ZZs=;
	b=49EGoP7ET8IwLC2P+NSP/qpMOBYu+XGLYS4i0TH8foiaL6tVQVoRaZ9O11EEQF6zAbp5
	 RefPEP8gRfkBTNltrCpXljZo+71FV6zu2I4OBTqLscy1VKQhReDX3wqCZivu/Ft6x/WXB
	 JZc/k6ZLEz+4R4tTkTlYd2iRX9RVsxuUyaiBMxDXrN44M6jwdwcDtGmin6LQayDt3xFYp
	 ckrCvZUHGgJIV99o8dO85xomY0sxCOR8t8bf1iTpwOFh0mVeKYB2WnlP52xHOknaz7pR4
	 chREcI5MgA2jbahd2+F0PvZVWCEmj9FY2YuiP17wgX5iwtmhWOboNSHHDBME8MJY+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFqrscG8;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385A5606A335
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385A5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFqrscG8
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso465775e9.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981219; x=1797586019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+fYyyLi/NrblAXdXhBs6XOI6RfExexfVOo3qws/ZZs=;
        b=SFqrscG80aj0n7Ci3kSN4J7dVd2SlWw9bWbjbjeQlaQ/as9+ZwxRclydgnYn/AaPTD
         ekXvsgAsp9A9oWthABHUBn53vet093dF6hlFyuUEBtA/YvNS19C2gDdLkPx9+zMeZcND
         qkwensnbMZ4g5HrNvY55Kuiptc4+AM1Z+IH9CRg2qI7HanzIAhZ09DWyHFuA1SwR+Cqn
         lb4PvVT4usTTao3Jymfmh3ADrmjYe+p45KyTsFSziVrJP4RbBmOYvWqAp69kVrToQHX0
         45WZMwcjJhnQP81HrwoR/kRfldKDP4ObSxnTCp9fd2I8Ln4X4pSn3F1Nmj8mVZU/am2Z
         Rz4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981219; x=1797586019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z+fYyyLi/NrblAXdXhBs6XOI6RfExexfVOo3qws/ZZs=;
        b=eGnXBMfIZ0gblz8HLuMTwXQr6ejWbfqIQyM+oOV5tKDtpUaeq78MqZiyblllrKxK+A
         kBn70+b1NxM2ofviFxRBsNkxl5BEfcchjyYnd1YM63ide7tF7dusFY0LNS1dKTX0sPBv
         5o8F8hSMLXmrq878OHuIpzHq2Blj13ncZhxnlpObpmDNKjVdrGQwUQx6gPgkF3wZlpVd
         FiIB6/DE2wE8I7USMo85c0q3EV2imEUHESLQCjUXE1OJl2dkZJdZqFnI/P8Fid/HT627
         kdyq5v6uv0uKfU8upUN+QJDYdZsEkoY806s99vaTyGoETf/oBSgMci+jyC2Ie6gmCH8B
         eeTA==
X-Gm-Message-State: APuU4Z8heyohtoSqd0kdm2BRuX+QHbk/jVt+7fi9kqYMWt87sq+lLyyI
	xV1onfffnr5t2f75IVpxHJHDPz1vDwHJAtSgndgdVfz/hil3hiq5huCQGI99tqNjXVw=
X-Gm-Gg: AZFdTZdebZ3uPRhvPU95q+iSw8fLQsR0XMavRwE5XHFNCKJchwBKr2XXFrnB/UBrs3W
	UpTmEPJ/2jmSfGIGZlrs4mNmgyEOhCmhn34+1jsr3WTNB00EM6te8CiYiWKZ033oQSnl+kTkXtA
	duExIhnvAybA82LhLNaFwZuam+Ae9qNYrIfMfJZo5uLqKz9e4iO+bWXUMs/d6JLM0C7025kY+A+
	75VzTVeeG5CcLIaYgwT89MVoqaU/lleXCsF9HQID9VrJMXvWj9u/pcvr4wZEJSg7yIEf/DzL6m2
	36E5orC+EU07C+7DtGktL/UPO7T9y+NUBU6ss6EXyA8vYMrZ0XaBGA/AqvMfcQu9qnUoSRfBrW7
	DT0cw+J038H2vnVV1VeWGjH/3dM51wjRzSbEN0Qs9TStgNHZDBa5ucZsf1A0wcaV2I8h5CYbKRV
	fm2EwHhe+R896SdApl8kUczGYl82UGIgfaYH0zN+znkM8J2BgK0wh1iYXw18MJsJSLpdip52BQt
	gyOSoTJxcNIN7HJUuN0zpdhxLuqq4OgODTFMRWTJmLWD2O+twMwwa5zdm9AixAhUDmsJISZAQgg
	Ozkkh4B4zOLQO5hIy0pvSJWjp2apIrHix+o=
X-Received: by 2002:a05:600c:c10f:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bc279e907dmr24661055e9.2.1796981218515;
        Fri, 11 Dec 2026 01:26:58 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm34573635e9.0.2026.12.11.01.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:26:58 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v20 4/5] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Fri, 11 Dec 2026 10:26:44 +0100
Message-ID: <20261211092645.139008-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211092645.139008-1-rolandschober1968@gmail.com>
References: <20261211092645.139008-1-rolandschober1968@gmail.com>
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
runs. A controller with a single advertising set is refused with Not
Supported, as by Add Periodic Advertising Parameters.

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
 net/bluetooth/mgmt.c             | 180 +++++++++++++++++++++++++++++++
 4 files changed, 197 insertions(+), 2 deletions(-)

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
index cc50ce61bf63..d968cdc73f5f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1928,7 +1928,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
@@ -1942,7 +1942,7 @@ static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 		adv = hci_find_adv_instance(hdev, instance);
 		if (!adv || !adv->periodic) {
 			hci_dev_unlock(hdev);
-			return 0;
+			return -EINVAL;
 		}
 	}
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 6810d26d3642..a91c9ffc9dd9 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10353,6 +10354,183 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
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
+	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev) ||
+	    hdev->le_num_of_adv_sets < 2)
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
@@ -10616,6 +10794,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

