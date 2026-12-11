Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975062;
	b=0r38gjoIOTrgJEXa+8EMd6hahiegRiWwLQa6hrKs+61ityMWvdPlRVuu1XF9VUjZ/fr3
	 5IK1IAyJIo5N+AJlCjpZiPGharP9E9ZNNSLMQptWg/+JomkXS61vUXBtECbjqXrARYy1F
	 uUe1XOhKdwCwvgSh14HBpdfXBYZKnO+zq6Ot+LUunR6Jhwpo2EEg+Ruh42UobQq84KrTv
	 TN/289eFKzY05VhjbwJOpaKP8suh2CoMh3gY9J811L4IkgnNmCLKUc9pF1apLsrAUNvzj
	 1qBjD4wTb7yCMCf5Bw2+XU8VrhhcCXkmqYfYoUHLzkOGUNRu1468nIT8A0qmLFCNJwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sskZM1+5r5yN+0N/hf54M9Lzo+oI1C84DnYry/APUUU=;
	b=LoGlXGAGlPUeF18jC8IvdTA08lYfSSrckRDRKLRkmOIEHm+DzdPiHPivuDbYevgMUxy8
	 NoMaoqXm6n5Mo0enhBlpmYV4M/Or9gaa9GXALNfiras9RGrXDMF8uV82M8OQ+TPKa+ocH
	 EUxbJJ9w9mYjJ0Ox+Hc4A95z7KXz2tYt/jIYW37UMO0+mG7UrNhEGL3jR1sxB5zI8sEpx
	 tX6RoQHRjfJXU1fvT5LoDr4w+T7HKeY9bQ+P8khviirj8pHtoHfhkvBgEZEKkgerKrv/T
	 9vkC8lmAE0BIHkaZeZUKCcVqClD44V8qyA02/MesxLo8EocsXIBdjxjnyOP8OsviLyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OH/IrX3Z";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F29C606A695
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F29C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OH/IrX3Z
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49355a50d11so73413f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 23:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975058; x=1797579858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sskZM1+5r5yN+0N/hf54M9Lzo+oI1C84DnYry/APUUU=;
        b=OH/IrX3ZGtlCrMGKIo4pZpZG0Wys6Lj8uvlnIgaYIV76yv8/8OleJO3yJJVJTz3Fqb
         b1++G6uFz87posRAT4R58TKqxunHM7MLt+t9kVdHlRR1UcmiSMVd8f6jiMwX4CbzTVTd
         qVWPQC3n132GFf9XI3KiX2MfZI6hclNuA8ZjGaJ39xUN2JVX7D9xmV86khBYtWNbNgKh
         DParXAhJ6WiIvJ26ceRQ0PBJ3rkjyh85WgGUIaLGv/+cZJeQyC6g3AINUM4Tfn6Tz7tO
         BLhg0G+8EJkUWu3BWAfJbQOWgQr2SVYI5SrsSVxjajBROItCgOMdDwqcxeDajpAORoWO
         Dtrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975058; x=1797579858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sskZM1+5r5yN+0N/hf54M9Lzo+oI1C84DnYry/APUUU=;
        b=XtTlzu4djq0lSaWq3fJd8r2SReAxdPRJY1yYarj3aDslS2mKLviyLlvtb4spHGbTzi
         NPDYvpfWoQR4pORkShdVF1NPKE/qbHOGGeMohG6SmFLZud00aiOWf3DHBk9CW8Xhee7L
         iu4tlTAUvZQj8MRrX328qSYNJeDVbXFssT0JmO9hREHxIxP9vDCuu+gCeyP9aM0hehqo
         EAGlYOpM9pNbIKZ8YCMGOzdhf+b4sGLaVTYdJmlXR+/dDsZ1j2PuWiW+d+OBnirNioVM
         6gJQYD24QZMOH5fm85ocEksKq7CZ9MFnDVD0JOCCHxqGWLQ0AnJAE6cfCxadHAjaFh9C
         X2QQ==
X-Gm-Message-State: APuU4Z+7XorxCHOZJyO8o2Tn6XrB01v+amjRT5MQVHYYGiLPqZ8cQqPS
	A1wsnyMvjElhPgjIWoNUU6WUcTa+PLFFIpy8BjfIn9n1Xj5vt/6BLQsLykwCehfhYQA=
X-Gm-Gg: AZFdTZd/obg+Ju5kkWu0RbNjMxKou+4HPRlDFhEnHtZ9char6DifvikAQOsphZ/OzsG
	xiSbs5jKlYWtCYlX2H1oZkg0j7G6WHQE3DpMGY+omGy1DvtwNR+8jxuLvA1qSvqPewSoG3EHZJK
	HumIIW1/HtzIDRIBIA+btpZsDAfNsZHO9l6c2XX4Io5bEZBjE+xdwaKb1Jjd0b6kV0b6pSewMi8
	XCSGnV/b7VGVk882NGQuxcKSwE4cM8nnzwei6qK05YfmlrVve6+3G9LjV4YpRFRdAWJpsAKSVZ5
	6NOvnE67kZzILp5NyPSozZPqHH2gP4yqaO4u3JBhfj/fQvtCXmNxOQs/gXIE7cuH3RGjT/7s1A0
	casgh/17tFZxrjo3k0VnO9uC/iHz6zAfQlJHonz3uyo1mjPI1uIb0DtooGvPPAZZBpR4K1y2aMU
	Y5y6m4T9sIqG6gaZV/1QBHs3m0yVWgiArOGKicWMIS0e2whTjdpNXRaG26w92kOmyuThsGJT8XW
	JTe7Z1hAsLseD9XOh9rqToaRUK/RbMAwYyyUNsuLyBICPUIuUvpZ0CkZ7IkNEuZfexLRDSmGTGB
	uDr+THVgmz2ei2TkjsGIZuwLurm80GlUDcDQzo8+jxxllrq2Xz2P
X-Received: by 2002:a05:600c:58c1:b0:4bc:25a5:ae30 with SMTP id 5b1f17b1804b1-4bc279debc4mr18780535e9.1.1796975057483;
        Thu, 10 Dec 2026 23:44:17 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c1d:59d1:bd72:ae32:b939:b1e4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm31588165e9.2.2026.12.10.23.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:44:17 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v19 4/5] Bluetooth: MGMT: Add Add Periodic Advertising Data command
Date: Fri, 11 Dec 2026 08:44:00 +0100
Message-ID: <20261211074401.50950-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211074401.50950-1-rolandschober1968@gmail.com>
References: <20261211074401.50950-1-rolandschober1968@gmail.com>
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
index 8064565033c2..ec67e40f2708 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1919,7 +1919,7 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
-static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
+int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
 	DEFINE_FLEX(struct hci_cp_le_set_per_adv_data, pdu, data, length,
@@ -1933,7 +1933,7 @@ static int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance)
 		adv = hci_find_adv_instance(hdev, instance);
 		if (!adv || !adv->periodic) {
 			hci_dev_unlock(hdev);
-			return 0;
+			return -EINVAL;
 		}
 	}
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index eca11f781126..55c34fd0ef9c 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -131,6 +131,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	MGMT_OP_ADD_PERIODIC_ADV_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -10348,6 +10349,183 @@ static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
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
@@ -10611,6 +10789,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

