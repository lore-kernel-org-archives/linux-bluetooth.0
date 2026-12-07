Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652632;
	b=CUtYtg8XGi78KvHDc76FUY+at8pRDqtOtSI1XPbfSp8tpA70BVBqgV2HcuzIT1w3Ikab
	 FzIpU4gQFK0XoiIWACZiMUZzjyxZhAKEBWJl4W+r/uEzIllJUufiHeCPt65HqyS3DXItQ
	 o3xab4WGGemWLjXuMbqyeGY6TCROtF1wcicEaKo5mSH/Gxx2FAAzD6D6hKYyEtGH5gA0K
	 G920y6SOqTJbSllddJG1arWkVN5zj62lDNUTqUaJ7k4ClNsQ8RHotpIyQyOzgbHZXFA9s
	 WcfWdl1xwo2YhoSjZdYjJDGZOPjCkQJFfGwpxslORLgPlzgzIH/zRceVJ/cZ2owGu5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y05OfdfEuzv7Um8cu3YDU7Y9BfFzM3KqH6vFuKGNu24=;
	b=BsTa3/dUcAMLkdJeYJF2MhxpE2qm7tHx+1+AhPQxHzvWvCDYQ5nrJQnWmPrfZ4l1IboB
	 3ZNgw6flkgeQ5nB+OhOx8Zc9yO2hsJqYPSJayLcKx9rRiabE6WxBBGRPBsRvaNYmjHZG9
	 mncUHXZPjovDf93yl6L6afdKV7sJUjjTU42efwBOxugH27QDF0rs5tnHJKhZ0juCp3r+I
	 3BYsJE/srQ4Kr20vFXfh5tcIVu9O7ofp6GrYdU015Ezn+IHCA/z++gj+1cDT1/HGf9mCp
	 l5yBndcWR/es6H56/vYSckthCLFnD9s3uech9pAXlPt8J/zpXsJTcjh1k1KMT9omVdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WCqEChPb;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A030D606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A030D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WCqEChPb
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a3dd785f65so385689f8f.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652630; x=1797257430; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y05OfdfEuzv7Um8cu3YDU7Y9BfFzM3KqH6vFuKGNu24=;
        b=WCqEChPbqFhTQNYPefBiGOYhew8DCu36tF2qGsshB4iZvO4zd+cNY6KmqXNus27LGr
         AekuvhCiP0yVgVeQBt9dvPdO4QoUc1Ymd/CdPBTmOyfaLsuWOxfB8Q08zo/S7EkiRnMr
         pnAJxsdIuQToC4/kTcH3sM4a/JhNqYUwfifGguy3qcMkl8O78H/GyKi0oY9mAozWagBJ
         LpocMxAABxYDNNQ4/wdKXRvvBHzCeZy7mIXn5PjMf+bJsj1Gu/3McN0RWkFBw2VcgCTk
         7OwSsDVwGhACf5soiErHii/6LixWP6xXYaoyRmH2fNOtNkwoUf4kS/fgIwjZNPwycM3c
         jAkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652630; x=1797257430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y05OfdfEuzv7Um8cu3YDU7Y9BfFzM3KqH6vFuKGNu24=;
        b=ku0/HF8QUGFUyRZHIzh6Vp83T34XaxowZQQPcMb0eQyKreqNCWiRpB/l+4mhNI8yJK
         cAE3Piv2DRHZQ65ApgUv+ZInU3en7G5p6zg2V/UvjyyYsHSgdQ0jpqjExkGmYew0YnDg
         jzwTrOkI+noq3L4L+2MTALcD/kXw8u3bcCPhwvLhUf1iX+Pll1PUsUYtZda8KLEdtSnB
         Apz8QIPRjBAcD5pOh/5kU84KzBsSF80Sjc40OF7LGVK6FB1gsWyN4IRakhM06kKf77/e
         P9I3F6/65SVemt1AEQd/z9yuGqeI4k2BsLKeOS/W1SfYV12NpTk1n8ihf4K5vJxvwZG/
         NVtQ==
X-Gm-Message-State: AB4q+uFIJ0txokp9o97kbfUKSChmS5wU1zdB7Y1rboaIivmz9drU5A3I
	+DMbOl4RJIgb1FtjFYmzyJZyn0aOYw9QNb4UUmU3MX6f573AB8vk3pbAJZ0aFmvj
X-Gm-Gg: AZFdTZfLX84wiqJaJIJDTghvCluVOJKecPERdPG/KIdGclahGweexLz1266guj/bxQz
	S41lfPyT4R6WtRRxeRqqzN9JVGVzkFnnUZoVJyOdNOLDNxzddeDD/fbACBycySBpA/+mX88lWXm
	o4pcF/XV5VTV9ij9tLLN6howKx6ZtL4y+E4sOQ0J/dFqb0636QlN85HiExjz+L9V7X5gxj/xuEM
	HV3qpbhf/VZ/sDkEG5FL/hZ8vK5CgrKozrbDIIAEI2dR/JVV+SqStEC/x1RmvKeF5cmFPDEWNqM
	DbZCu1tbhuDSsE95qqMdvv+4A4PbXCI4shEjKmbkWP+8HK2i8J6bwAtcPU09/nTHQPTu8et42Gw
	GQVOTcZcWTROz1c8I5DcrK1WbijFzwkQwUi0fFRoHv74Xtr3LqhW7K9ppdtfn8YMudSzep1xizq
	JmQK+5aJ0XY7mii9wRyXVdYwoyzOLC3cmwMpZBb7JWhTFzXbAHO4LbnpRLxIcCu30LzwS4DwRVY
	VN83xjJjFmh+4LThyBF3woSa8qLLf/zIVfxAlT1INhVfo3KxBPIP6V2jQ/fYSYCsXha2+yRwWm0
	YdKGMqkcxaHcJN6Dm5nuX9TusJ6vMeKQ2Qu6nEJKessUQ4pUug==
X-Received: by 2002:a05:6000:4815:b0:4aa:8fc3:28fc with SMTP id ffacd0b85a97d-4d427d75548mr15682788f8f.1.1796652628212;
        Mon, 07 Dec 2026 06:10:28 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm25668072f8f.47.2026.12.07.06.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:10:27 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 4/6] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
Date: Mon,  7 Dec 2026 15:10:08 +0100
Message-ID: <20261207141011.388219-5-rolandschober1968@gmail.com>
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

Periodic advertising can only be started by an ISO broadcast socket so
far. Add a MGMT command which makes an advertising instance periodic:

  Add Extended Advertising Parameters    creates the instance
  Add Periodic Advertising Parameters    makes it periodic (new)
  Add Extended Advertising Data          enables it, and its train

The command takes the periodic advertising interval and the parameters
of Periodic Advertising with Responses (PAwR): number of subevents,
subevent interval, response slot delay and spacing, number of response
slots. With a number of subevents of 0 the instance is plain periodic
advertising; otherwise the controller has to support the PAwR
advertiser feature and LE Set Periodic Advertising Parameters [v2] is
used. The values are those of the HCI command, in its units. Values
which cannot be right are refused before anything is sent: intervals
out of range, subevents which do not fit into the interval, response
slots which do not fit into a subevent. The command may be longer than
its parameters, as Add Extended Advertising Parameters may, so that
parameters can be added to it.

The instance has to use the extended advertising PDUs and must be
neither connectable nor scannable. The command is refused with Busy
while the advertising or the train of the instance runs, while global
advertising uses its advertising set, and for the instance of a BIG.
The handler only checks this and queues the command. The instance is
checked again and changed when the command runs, with the parameters
of the command, and is left as it was if the controller refuses them.
Its extended advertising parameters are set again then, since they
were chosen before the instance was periodic, and it gets an
advertising SID which no other instance has at that time.

Periodic advertising is enabled by Add Extended Advertising Data, once
the advertising set is enabled, and not here: an instance which is
dropped because a later step fails then has no train which would go
on without it. If the train cannot be enabled, the advertising set is
disabled again. For the same reason, and because the controller
refuses most changes to the set of a train:

 - Add Advertising and Add Extended Advertising Parameters are refused
   with Busy for a periodic instance, also that of a BIG. They would
   make a new instance of it. It has to be removed first.
 - Add Extended Advertising Data refuses scan response data for a
   periodic instance, and Busy is its answer while global advertising
   uses the advertising set. Its handler does not drop a periodic
   instance when it refuses a command.

A BIG which takes an instance over, as it can with any instance, makes
plain periodic advertising of it.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  15 ++
 include/net/bluetooth/hci_sync.h |   2 +
 include/net/bluetooth/mgmt.h     |  29 +++
 net/bluetooth/hci_sync.c         |  73 ++++++-
 net/bluetooth/mgmt.c             | 327 ++++++++++++++++++++++++++++++-
 5 files changed, 439 insertions(+), 7 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index a1354b8d86a5..4a3726783e45 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -238,6 +238,20 @@ struct oob_data {
 	u8 rand256[16];
 };
 
+/* The periodic advertising parameters of an instance made periodic over MGMT,
+ * in the units of the HCI command. With num_subevents not 0 it is Periodic
+ * Advertising with Responses.
+ */
+struct hci_per_adv_params {
+	__u16	min_interval;
+	__u16	max_interval;
+	__u8	num_subevents;
+	__u8	subevent_interval;
+	__u8	response_slot_delay;
+	__u8	response_slot_spacing;
+	__u8	num_response_slots;
+};
+
 struct adv_info {
 	struct list_head list;
 	bool	enabled;
@@ -261,6 +275,7 @@ struct adv_info {
 	bool	scan_rsp_changed;
 	__u16	per_adv_data_len;
 	__u8	per_adv_data[HCI_MAX_PER_AD_LENGTH];
+	struct hci_per_adv_params per_adv;
 	__s8	tx_power;
 	__u32   min_interval;
 	__u32   max_interval;
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index 844f60eaa729..33253c144bab 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -119,6 +119,8 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 
 void hci_disable_per_advertising_all_sync(struct hci_dev *hdev);
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
+int hci_set_per_adv_instance_params_sync(struct hci_dev *hdev, u8 instance);
+int hci_enable_per_adv_instance_sync(struct hci_dev *hdev, u8 instance);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
diff --git a/include/net/bluetooth/mgmt.h b/include/net/bluetooth/mgmt.h
index 17bdd6345d19..8b567aa9dcf8 100644
--- a/include/net/bluetooth/mgmt.h
+++ b/include/net/bluetooth/mgmt.h
@@ -912,6 +912,35 @@ struct mgmt_cp_load_conn_subrate {
 } __packed;
 #define MGMT_LOAD_CONN_SUBRATE_SIZE	2
 
+/* Turn an instance added with Add Extended Advertising Parameters into
+ * periodic advertising; with num_subevents not 0, into Periodic Advertising
+ * with Responses.  The train starts with Add Extended Advertising Data.  The
+ * values are those of the HCI command, in its units:
+ *
+ *   min_interval, max_interval	1.25 ms (0x0006 to 0xffff)
+ *   subevent_interval		1.25 ms
+ *   response_slot_delay	1.25 ms
+ *   response_slot_spacing	0.125 ms
+ *   num_subevents, num_response_slots	counts
+ *
+ * The command may be longer: what follows these parameters is ignored.
+ */
+#define MGMT_OP_ADD_PERIODIC_ADV_PARAMS	0x005D
+struct mgmt_cp_add_periodic_adv_params {
+	__u8	instance;
+	__le16	min_interval;
+	__le16	max_interval;
+	__u8	num_subevents;
+	__u8	subevent_interval;
+	__u8	response_slot_delay;
+	__u8	response_slot_spacing;
+	__u8	num_response_slots;
+} __packed;
+#define MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE	10
+struct mgmt_rp_add_periodic_adv_params {
+	__u8	instance;
+} __packed;
+
 #define MGMT_EV_CMD_COMPLETE		0x0001
 struct mgmt_ev_cmd_complete {
 	__le16	opcode;
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 50136198fca2..8946f148b99f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1971,6 +1971,74 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 	return 0;
 }
 
+/* Set the periodic advertising parameters of an instance made periodic over
+ * MGMT. An instance with subevents is Periodic Advertising with Responses and
+ * takes the [v2] command.
+ */
+int hci_set_per_adv_instance_params_sync(struct hci_dev *hdev, u8 instance)
+{
+	struct hci_cp_le_set_per_adv_params_v2 cp;
+	struct adv_info *adv;
+	u16 min_interval, max_interval;
+
+	memset(&cp, 0, sizeof(cp));
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, instance);
+	if (!adv || !adv->periodic) {
+		hci_dev_unlock(hdev);
+		return -EINVAL;
+	}
+
+	min_interval = adv->per_adv.min_interval;
+	max_interval = adv->per_adv.max_interval;
+
+	cp.handle = adv->handle;
+	cp.min_interval = cpu_to_le16(min_interval);
+	cp.max_interval = cpu_to_le16(max_interval);
+	cp.periodic_properties = 0x0000;
+	cp.num_subevents = adv->per_adv.num_subevents;
+	cp.subevent_interval = adv->per_adv.subevent_interval;
+	cp.response_slot_delay = adv->per_adv.response_slot_delay;
+	cp.response_slot_spacing = adv->per_adv.response_slot_spacing;
+	cp.num_response_slots = adv->per_adv.num_response_slots;
+
+	hci_dev_unlock(hdev);
+
+	if (!cp.num_subevents)
+		return hci_set_per_adv_params_sync(hdev, instance, min_interval,
+						   max_interval);
+
+	return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_PARAMS_V2,
+				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+}
+
+/* Enable the periodic advertising of an instance made periodic over MGMT,
+ * once its advertising set is enabled. If that fails the set is disabled
+ * again: the instance is not advertised without its train.
+ */
+int hci_enable_per_adv_instance_sync(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+	bool periodic;
+	int err;
+
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, instance);
+	periodic = adv && adv->periodic;
+	hci_dev_unlock(hdev);
+
+	if (!periodic)
+		return 0;
+
+	err = hci_enable_per_advertising_sync(hdev, instance);
+	if (err)
+		hci_disable_ext_adv_instance_sync(hdev, instance);
+
+	return err;
+}
+
 /* Checks if periodic advertising data contains a Basic Announcement and if it
  * does generates a Broadcast ID and add Broadcast Announcement.
  */
@@ -2064,9 +2132,12 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 				}
 			}
 
-			/* Turn it into periodic advertising */
+			/* Turn it into periodic advertising, with the
+			 * parameters given here.
+			 */
 			adv->periodic = true;
 			adv->expired = false;
+			memset(&adv->per_adv, 0, sizeof(adv->per_adv));
 			adv->per_adv_data_len = data_len;
 			if (data)
 				memcpy(adv->per_adv_data, data, data_len);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 692383d785c7..1c8fa4d23b8c 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -130,6 +130,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND,
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
+	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
 };
 
 static const u16 mgmt_events[] = {
@@ -9233,6 +9234,26 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
 	return !ext_adv_capable(hdev) || !adv->handle;
 }
 
+/* Adding an instance again makes a new instance of it, with the same
+ * advertising set. A periodic instance, also that of a BIG, would lose its
+ * train, which nothing would stop any more, and the controller refuses most
+ * changes to its set: it has to be removed first.
+ */
+static bool adv_periodic(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv = hci_find_adv_instance(hdev, instance);
+
+	return adv && adv->periodic;
+}
+
+/* Periodic advertising which Add Periodic Advertising Parameters has set up,
+ * and not that of a BIG, which has none of these parameters
+ */
+static bool adv_per_adv_params_set(struct adv_info *adv)
+{
+	return adv->periodic && adv->per_adv.max_interval;
+}
+
 static void add_adv_complete(struct hci_dev *hdev, struct sock *sk, u8 instance,
 			     int err)
 {
@@ -9340,7 +9361,7 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9545,7 +9566,7 @@ static int add_ext_adv_params(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_PARAMS,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9659,6 +9680,18 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 	int err;
 
 	if (ext_adv_capable(hdev)) {
+		/* Global advertising may have taken the advertising set since
+		 * the command was queued.
+		 */
+		hci_dev_lock(hdev);
+		adv = hci_find_adv_instance(hdev, cp->instance);
+		if (adv && adv->periodic &&
+		    adv_overridden_by_global(hdev, adv)) {
+			hci_dev_unlock(hdev);
+			return -EBUSY;
+		}
+		hci_dev_unlock(hdev);
+
 		err = hci_update_adv_data_sync(hdev, cp->instance);
 		if (err)
 			return err;
@@ -9676,7 +9709,12 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 			adv->expired = false;
 		hci_dev_unlock(hdev);
 
-		return hci_enable_ext_advertising_sync(hdev, cp->instance);
+		err = hci_enable_ext_advertising_sync(hdev, cp->instance);
+		if (err)
+			return err;
+
+		/* Starts the train of a periodic instance */
+		return hci_enable_per_adv_instance_sync(hdev, cp->instance);
 	}
 
 	return hci_schedule_adv_instance_sync(hdev, instance, true);
@@ -9725,16 +9763,27 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto clear_new_instance;
 	}
 
-	/* Validate new data */
+	/* Validate new data. A periodic instance cannot be scannable. */
 	if (!tlv_data_is_valid(hdev, adv_instance->flags, cp->data,
 			       cp->adv_data_len, true) ||
 	    !tlv_data_is_valid(hdev, adv_instance->flags, cp->data +
-			       cp->adv_data_len, cp->scan_rsp_len, false)) {
+			       cp->adv_data_len, cp->scan_rsp_len, false) ||
+	    (adv_instance->periodic && cp->scan_rsp_len)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_DATA,
 				      MGMT_STATUS_INVALID_PARAMS);
 		goto clear_new_instance;
 	}
 
+	/* The train of a periodic instance starts with its advertising, which
+	 * cannot be enabled while global advertising uses the advertising set.
+	 */
+	if (adv_instance->periodic &&
+	    adv_overridden_by_global(hdev, adv_instance)) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_DATA,
+				      MGMT_STATUS_BUSY);
+		goto clear_new_instance;
+	}
+
 	/* Set the data in the advertising instance */
 	hci_set_adv_instance_data(hdev, cp->instance, cp->adv_data_len,
 				  cp->data, cp->scan_rsp_len,
@@ -9805,7 +9854,271 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 	goto unlock;
 
 clear_new_instance:
-	hci_remove_adv_instance(hdev, cp->instance);
+	/* A periodic instance stays: it may have a train, which nothing would
+	 * stop any more.
+	 */
+	if (!adv_instance->periodic)
+		hci_remove_adv_instance(hdev, cp->instance);
+
+unlock:
+	hci_dev_unlock(hdev);
+
+	return err;
+}
+
+/* The ranges of LE Set Periodic Advertising Parameters, for an instance with
+ * subevents those of its [v2] (Core Specification, Vol 4, Part E, 7.8.61):
+ * intervals and response slot delay in units of 1.25 ms, response slot
+ * spacing in units of 0.125 ms.
+ */
+static bool per_adv_params_valid(struct mgmt_cp_add_periodic_adv_params *cp)
+{
+	u16 min_interval = __le16_to_cpu(cp->min_interval);
+	u16 max_interval = __le16_to_cpu(cp->max_interval);
+	u16 subevent_interval = cp->subevent_interval;
+
+	if (min_interval < 0x0006 || min_interval > max_interval ||
+	    cp->num_subevents > 0x80)
+		return false;
+
+	/* Without subevents it is plain periodic advertising */
+	if (!cp->num_subevents)
+		return !cp->subevent_interval && !cp->response_slot_delay &&
+		       !cp->response_slot_spacing && !cp->num_response_slots;
+
+	/* The subevents fit into the periodic advertising interval. A single
+	 * subevent has no interval of its own: its response slots are checked
+	 * against the periodic advertising interval instead.
+	 */
+	if (cp->num_subevents == 1)
+		subevent_interval = max_interval;
+	else if (subevent_interval < 0x06 ||
+		 cp->num_subevents * subevent_interval > min_interval)
+		return false;
+
+	if (!cp->num_response_slots)
+		return true;
+
+	/* The response slots follow the subevent packet and end with the
+	 * subevent.
+	 */
+	if (!cp->response_slot_delay || cp->response_slot_delay > 0xfe ||
+	    cp->response_slot_delay >= subevent_interval)
+		return false;
+
+	if (cp->num_response_slots > 1 &&
+	    (cp->response_slot_spacing < 0x02 ||
+	     cp->response_slot_spacing * cp->num_response_slots >
+	     10 * (subevent_interval - cp->response_slot_delay)))
+		return false;
+
+	return true;
+}
+
+/* Periodic advertising needs an advertising set which uses the extended PDUs
+ * and is neither connectable nor scannable. Its parameters are set before the
+ * instance is advertised: not while its advertising or its train runs, not
+ * while global advertising uses its advertising set, and not for the instance
+ * of a BIG.
+ */
+static int per_adv_params_allowed(struct hci_dev *hdev, struct adv_info *adv)
+{
+	if (!adv || !(adv->flags & MGMT_ADV_FLAG_SEC_MASK) ||
+	    (adv->flags & (MGMT_ADV_FLAG_CONNECTABLE |
+			   MGMT_ADV_PARAM_SCAN_RSP)) ||
+	    hci_adv_instance_is_scannable(hdev, adv->instance))
+		return -EINVAL;
+
+	/* An instance which is not advertised yet may have been enabled all
+	 * the same, when advertising was resumed after a pause: setting its
+	 * parameters disables it again.
+	 */
+	if ((adv->enabled && !adv->pending) || adv->periodic_enabled ||
+	    (adv->periodic && !adv_per_adv_params_set(adv)) ||
+	    adv_overridden_by_global(hdev, adv))
+		return -EBUSY;
+
+	return 0;
+}
+
+/* An advertising SID which no other instance uses, so that a scanner can tell
+ * the train from the advertising of the other instances, which use the same
+ * address. The SID of the instance is kept if no other instance has it.
+ */
+static u8 per_adv_sid(struct hci_dev *hdev, struct adv_info *adv)
+{
+	struct adv_info *tmp;
+	u16 used = 0;
+
+	list_for_each_entry(tmp, &hdev->adv_instances, list) {
+		if (tmp != adv && tmp->sid <= 0x0f)
+			used |= BIT(tmp->sid);
+	}
+
+	if (adv->sid > 0x0f || !(used & BIT(adv->sid)) || used == 0xffff)
+		return adv->sid;
+
+	return ffz(used);
+}
+
+static void add_periodic_adv_params_complete(struct hci_dev *hdev, void *data,
+					     int err)
+{
+	struct mgmt_pending_cmd *cmd = data;
+	struct mgmt_cp_add_periodic_adv_params *cp = cmd->param;
+	struct mgmt_rp_add_periodic_adv_params rp;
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
+static int add_periodic_adv_params_sync(struct hci_dev *hdev, void *data)
+{
+	struct mgmt_pending_cmd *cmd = data;
+	struct mgmt_cp_add_periodic_adv_params *cp = cmd->param;
+	struct hci_per_adv_params old;
+	struct adv_info *adv;
+	bool periodic;
+	u8 sid, new_sid;
+	int err;
+
+	hci_dev_lock(hdev);
+
+	/* The instance may have changed since the command was queued */
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	err = per_adv_params_allowed(hdev, adv);
+	if (err) {
+		hci_dev_unlock(hdev);
+		return err;
+	}
+
+	periodic = adv->periodic;
+	old = adv->per_adv;
+	sid = adv->sid;
+
+	adv->periodic = true;
+	adv->per_adv.min_interval = __le16_to_cpu(cp->min_interval);
+	adv->per_adv.max_interval = __le16_to_cpu(cp->max_interval);
+	adv->per_adv.num_subevents = cp->num_subevents;
+	adv->per_adv.subevent_interval = cp->subevent_interval;
+	adv->per_adv.response_slot_delay = cp->response_slot_delay;
+	adv->per_adv.response_slot_spacing = cp->response_slot_spacing;
+	adv->per_adv.num_response_slots = cp->num_response_slots;
+	adv->sid = per_adv_sid(hdev, adv);
+	new_sid = adv->sid;
+
+	hci_dev_unlock(hdev);
+
+	/* The extended advertising parameters of the set were chosen before
+	 * the instance was periodic. Set them again: a periodic instance is
+	 * not connectable, whatever the global setting, does not use a
+	 * non-resolvable private address, and has its SID.
+	 */
+	err = hci_setup_ext_adv_instance_sync(hdev, cp->instance);
+	if (!err)
+		err = hci_set_per_adv_instance_params_sync(hdev, cp->instance);
+	if (!err)
+		return 0;
+
+	/* Leave the instance as it was */
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	if (adv) {
+		adv->periodic = periodic;
+		adv->per_adv = old;
+		adv->sid = sid;
+	}
+
+	hci_dev_unlock(hdev);
+
+	/* The set has the parameters of a periodic instance, or a new SID */
+	if (adv && (!periodic || new_sid != sid))
+		hci_setup_ext_adv_instance_sync(hdev, cp->instance);
+
+	return err;
+}
+
+static int add_periodic_adv_params(struct sock *sk, struct hci_dev *hdev,
+				   void *data, u16 data_len)
+{
+	struct mgmt_cp_add_periodic_adv_params *cp = data;
+	struct mgmt_pending_cmd *cmd;
+	u8 status;
+	int err;
+
+	bt_dev_dbg(hdev, "sock %p", sk);
+
+	status = mgmt_le_support(hdev);
+	if (status)
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_ADD_PERIODIC_ADV_PARAMS, status);
+
+	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev) ||
+	    (cp->num_subevents && !pawr_adv_capable(hdev)))
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+				       MGMT_STATUS_NOT_SUPPORTED);
+
+	/* As for Add Extended Advertising Parameters, the command may be
+	 * longer than what is known here, so that parameters can be added to
+	 * it: what follows is ignored.
+	 */
+	if (!per_adv_params_valid(cp))
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+				       MGMT_STATUS_INVALID_PARAMS);
+
+	hci_dev_lock(hdev);
+
+	if (!hdev_is_powered(hdev)) {
+		err = mgmt_cmd_status(sk, hdev->id,
+				      MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+				      MGMT_STATUS_REJECTED);
+		goto unlock;
+	}
+
+	if (adv_busy(hdev)) {
+		err = mgmt_cmd_status(sk, hdev->id,
+				      MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+				      MGMT_STATUS_BUSY);
+		goto unlock;
+	}
+
+	/* Nothing of the instance is changed here. The commands queued before
+	 * this one may still change it: the check is done again, and the
+	 * instance changed, when the turn of this one has come.
+	 */
+	err = per_adv_params_allowed(hdev,
+				     hci_find_adv_instance(hdev, cp->instance));
+	if (err) {
+		err = mgmt_cmd_status(sk, hdev->id,
+				      MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+				      mgmt_status(err));
+		goto unlock;
+	}
+
+	cmd = mgmt_pending_new(sk, MGMT_OP_ADD_PERIODIC_ADV_PARAMS, hdev, data,
+			       data_len);
+	if (!cmd) {
+		err = -ENOMEM;
+		goto unlock;
+	}
+
+	err = hci_cmd_sync_queue(hdev, add_periodic_adv_params_sync, cmd,
+				 add_periodic_adv_params_complete);
+	if (err < 0)
+		mgmt_pending_free(cmd);
 
 unlock:
 	hci_dev_unlock(hdev);
@@ -10074,6 +10387,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 	{ mgmt_hci_cmd_sync,       MGMT_HCI_CMD_SYNC_SIZE, HCI_MGMT_VAR_LEN },
 	{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

