Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807011;
	b=5DuvUyPwBL6KbObHzcy7wd4bpawedNdo0X5u/sOFsnEjlhEAZsW/MphRDZZ6HlNBf9+1
	 tKv/ebcfpnxBmETpgz7ihjS1CHlYevZ8KLwmrNq/706zAx/3fCoG/zS1ZywhzLtWfW+w5
	 7Rz6Z2BlidOu+FblOFWCmy5aN93HDAjxd/azl4ghOKcdHdrFFCJj5dCB4JgM/yZi8mJG/
	 1Opit3SIerNkGc0A1urz3iuH1GGuwUH2KKcleuam2HQZqEZWTTjtKMbUUnnmOukxf9Ve9
	 FgMdb9iM8b7vXneGjKutF9ZvOZVnnav/DwpkP0XprQ0G47j9RKI2uSw2T0BXH58nJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LYLhFBAgiRKOasAALjkZf2jio4NOP6eHXFQ72KYMy1g=;
	b=XQWtn29i0Wh9dB/rsSDbV2l62w1pm7QK/X+d4UfgjxxmM0YZIUhjMcMe4qtI3asqeTS1
	 fDeHX/tA7GLb8Yno58ZtQNLP2+eSj36y7O1S3dGnq/2mQqSrmxc2v2MyUULecS1TWOJIR
	 V7+vDyBPqukH+pmafNLrXAmNybKuY5qUBAH1gqovqSWQ25GQELgOqumrXaganL1zkyHLq
	 EhGmbaeMw0tXKquniXXHisNHW/8yJDLfQUNIhcFlk+3/+1yw50npXPb9bIpm/wO92GlNs
	 4YP1l9B/w6malkHqebKeXVBWpc8DGwB41mLQ5SfiLC1b7rs3t1PZwBXiraXNxTPgerg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ODCP/z+f";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936D9606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODCP/z+f
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so767485e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807009; x=1797411809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LYLhFBAgiRKOasAALjkZf2jio4NOP6eHXFQ72KYMy1g=;
        b=ODCP/z+flnIW/LEAZz/3IaR8cjLcHhErtjFYaACXLZVtxGGW6bjG+lbrqjVxAnNn0b
         jOyIVxt8lWLGzKKANnZwMrAYajnSW/GZBCavYsqSnYLiwCt2ZlRnUEOrclTMYoYN6l1+
         x+46WNcrbt3K2ylBQacNbBhvVKkDZmo9gAffZZweXgdtUWiZU8eWfjckr5FY6QKGGNeV
         lKEpWKfFN0yAF+RzC15UXPh5BtPfym8XcdWRp0bO0q3EftyoKG5dAT5uaDrb+CXihypr
         ytwLxveZxZVkJc0W/AXhe3N2yDMtmwmaeK77Kf0wW5SDx9IQYcMhFuZPvgy2WoOiGxwO
         zt5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807009; x=1797411809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LYLhFBAgiRKOasAALjkZf2jio4NOP6eHXFQ72KYMy1g=;
        b=WZGgw2I51xUMLsLScOXpudPHaNEPiTzdblPt/6h4Ga46GubX2bCk8jurwK4tLxGUaX
         Bo+kylv6g6tepozsnwpAekD2SKzRNTxYq8YBcNR5IJPenMdEfKtQ9Y0PYPuCY0Pj/mmy
         jPihEvW/06ELbW5R25smGnPk/cVxWim2n2XeV7JnZg9EFYlZAmLfz52PF2lwe1MN/xw0
         HhY4RPkuLYsSQc36e7yJuQ3B3w5x49CATOR5yLFsp70Whcp3+nkR8xFW2PGkc+TL080X
         rXyvE2kcClBrSZMm1pvtrr38ouuTIMjEgYbHN44SpLEKToF1hKe2UHkM2A3D4HzFRt5w
         dBdA==
X-Gm-Message-State: APuU4Z9NR//4rCxOCgkga5KsobyFKMWPJ4YAohPEXVn4zo6GDknGRh/d
	3Va0SecsdQLCgKpdCWN40ciVdHu7jKo/6Jei5B2fpWqINQJNr+baYSU+b+giSc4HWsI=
X-Gm-Gg: AZFdTZeE8A6SFmncLM2hdGW0ry0Wn6tNW55FP3LmJRtC2VEeap8iaQgwo1/SNjVJr7S
	s2pwdKm6pSzw2Py6svbZxZe5uf4G2Bj6itMwDIvAYmxWJ4jMS5MdaGL9hZtUwDMOMcIH0lnmRxI
	BrqIxQUAiXtyYb1jCgFzpfAKNzgFuS9Qm03YqZq7LjJsm5bIMTYMdBkXWaKzYz+9qtDovt3SnfQ
	GwzlmmT+hCxtW18l3ddMvn0j6G508Za2OW6m4KEZ2jfNMBCW1OQEUcAMo/YThaT0QCXD09Mt9Fi
	QNPPGyJmNFNmGTZnkxhdTa3ec+RyukFSe7hgTEFxvSEihnckAzuXqfAKl6AWM/loZc29gtYr53M
	W3vH72smKu0Q28DmZO3SfS6QBu3EDTyg0vyMPoipyP9pjVHVpCuRVgqDGbOa34RpacYmcvyfpn8
	5pPV/KX6G/iEC/2Z9jMT8yk+VdyZeyO0qBeNAcgQSCOPvjsK+CtfzN1niwal+PMSDsDD4Ue4mWO
	2U1GeHSm55nPcx9GLsJt9bC0Oeeexgr1pfjxUu8s31w39BBM2WANwurF+/6MUy5gEI5JOa4At/d
	ErVFVD39SwscO/cnboRoGWYaVoZtcdaROhc=
X-Received: by 2002:a05:600d:10:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bc11ede5a4mr7659325e9.1.1796807008456;
        Wed, 09 Dec 2026 01:03:28 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dacf82sm17823305e9.12.2026.12.09.01.03.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:03:27 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v5 4/6] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
Date: Wed,  9 Dec 2026 10:03:08 +0100
Message-ID: <20261209090310.174832-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090310.174832-1-rolandschober1968@gmail.com>
References: <20261209090310.174832-1-rolandschober1968@gmail.com>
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
parameters can be added to it. What follows them has to be 0, so that
a parameter which is not known here is not ignored silently.

The instance has to use the extended advertising PDUs and must be
neither connectable nor scannable. The command is refused with Busy
once the instance has been advertised, also while its advertising is
paused, while its train runs, while global advertising uses its
advertising set, and for the instance of a BIG.

An instance with a timeout is refused with Invalid Parameters. When
the timeout ends, the controller stops the advertising of the set only
and goes on with the train, and the instance is dropped: nothing would
stop the train then.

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
disabled again, and the train is not enabled if Set Advertising took
the set for global advertising meanwhile. Until then nothing which
enables advertising by itself (Set Advertising off, power on, resuming
after a pause, hci_start_ext_adv_sync(), hci_enable_advertising_sync())
advertises the instance: it would be advertised without its train. For
the same reason, and because the controller refuses most changes to
the set of a train:

 - Add Advertising and Add Extended Advertising Parameters are refused
   with Busy for a periodic instance, also that of a BIG. They would
   make a new instance of it. It has to be removed first. Both check
   this again when their turn in the queue has come, as a command
   queued before them may have made the instance periodic. A periodic
   instance is not dropped then: it keeps its train, or goes on
   waiting for its data.
 - Add Extended Advertising Data refuses scan response data for a
   periodic instance, and Busy is its answer while global advertising
   uses the advertising set. Its handler does not drop a periodic
   instance when it refuses a command.
 - Set Advertising is refused with Busy while a periodic instance,
   also that of a BIG, uses the advertising set with handle 0x00, as
   instance 1 does if the controller has a single advertising set.
   The controller refuses legacy advertising on a set with periodic
   advertising, which Set Advertising answered with Success and the
   setting off. It checks this again when its turn in the queue has
   come.

Remove Advertising, which is refused for the instance of a BIG, tells
that instance by its missing parameters: an instance made periodic
with this command is removed with its train.

A BIG which takes an instance over, as it can with any instance, makes
plain periodic advertising of it. If the instance still waited for its
data, it is no longer pending then: its advertising is enabled, and
resuming after a pause must not skip it.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  15 ++
 include/net/bluetooth/hci_sync.h |   2 +
 include/net/bluetooth/mgmt.h     |  29 +++
 net/bluetooth/hci_sync.c         | 129 +++++++++-
 net/bluetooth/mgmt.c             | 416 ++++++++++++++++++++++++++++++-
 5 files changed, 581 insertions(+), 10 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index ebe6c8e1e346..7c8aa39079b8 100644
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
@@ -260,6 +274,7 @@ struct adv_info {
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
index 17bdd6345d19..a669f8adcedf 100644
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
+ * The command may be longer: what follows these parameters has to be 0.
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
index 79b346b6b5a4..5c248a5015d4 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1803,10 +1803,29 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 				     data, HCI_CMD_TIMEOUT);
 }
 
+/* A periodic instance is not advertised before Add Extended Advertising
+ * Data, which also starts its train.
+ */
+static bool hci_adv_waits_for_data(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+	bool waiting;
+
+	hci_dev_lock(hdev);
+	adv = instance ? hci_find_adv_instance(hdev, instance) : NULL;
+	waiting = adv && adv->periodic && adv->pending;
+	hci_dev_unlock(hdev);
+
+	return waiting;
+}
+
 int hci_start_ext_adv_sync(struct hci_dev *hdev, u8 instance)
 {
 	int err;
 
+	if (hci_adv_waits_for_data(hdev, instance))
+		return 0;
+
 	err = hci_setup_ext_adv_instance_sync(hdev, instance);
 	if (err)
 		return err;
@@ -1968,6 +1987,81 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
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
+	bool periodic, enabled;
+	int err;
+
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, instance);
+	periodic = adv && adv->periodic;
+	enabled = adv && adv->enabled;
+	hci_dev_unlock(hdev);
+
+	if (!periodic)
+		return 0;
+
+	/* Set Advertising may have taken the advertising set for global
+	 * advertising while it was enabled: no train on it then.
+	 */
+	if (!enabled)
+		return -EBUSY;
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
@@ -2061,8 +2155,12 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 				}
 			}
 
-			/* Turn it into periodic advertising */
+			/* Turn it into periodic advertising, with the
+			 * parameters given here.
+			 */
 			adv->periodic = true;
+			adv->pending = false;
+			memset(&adv->per_adv, 0, sizeof(adv->per_adv));
 			adv->per_adv_data_len = data_len;
 			if (data)
 				memcpy(adv->per_adv_data, data, data_len);
@@ -2149,9 +2247,13 @@ int hci_enable_advertising_sync(struct hci_dev *hdev)
 	u32 flags;
 	u8 status;
 
-	if (ext_adv_capable(hdev))
+	if (ext_adv_capable(hdev)) {
+		if (hci_adv_waits_for_data(hdev, hdev->cur_adv_instance))
+			return 0;
+
 		return hci_enable_ext_advertising_sync(hdev,
 						       hdev->cur_adv_instance);
+	}
 
 	/* Snapshot the instance under hdev->lock since it may be removed
 	 * while waiting for the commands below to complete.
@@ -2389,6 +2491,14 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 		return -ENOENT;
 	}
 
+	/* A periodic instance is not advertised before Add Extended
+	 * Advertising Data, which also starts its train.
+	 */
+	if (adv->periodic && adv->pending) {
+		hci_dev_unlock(hdev);
+		return 0;
+	}
+
 	/* A zero timeout means unlimited advertising. As long as there is
 	 * only one instance, duration should be ignored. We still set a timeout
 	 * in case further instances are being added later on.
@@ -3095,6 +3205,21 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 
 		/* Call for each tracked instance to be re-enabled */
 		for (i = 0; i < n; i++) {
+			struct adv_info *adv;
+			bool skip;
+
+			/* A periodic instance is not advertised before Add
+			 * Extended Advertising Data, which also starts its
+			 * train.
+			 */
+			hci_dev_lock(hdev);
+			adv = hci_find_adv_instance(hdev, ids[i]);
+			skip = adv && adv->periodic && adv->pending;
+			hci_dev_unlock(hdev);
+
+			if (skip)
+				continue;
+
 			err = hci_enable_ext_advertising_sync(hdev,
 							      ids[i]);
 			if (!err)
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index a7c3de023175..5a24e9af8303 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -130,6 +130,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND,
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
+	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
 };
 
 static const u16 mgmt_events[] = {
@@ -6837,10 +6838,31 @@ static void set_advertising_complete(struct hci_dev *hdev, void *data, int err)
 	enable_advertising_instance(hdev, err);
 }
 
+/* Global advertising takes the advertising set with handle 0x00 from an
+ * instance which shares it. It cannot take it from a periodic instance, also
+ * that of a BIG: the controller refuses legacy advertising on a set with
+ * periodic advertising, and the train would go on without its instance.
+ */
+static bool adv_set_0_periodic(struct hci_dev *hdev)
+{
+	struct adv_info *adv;
+
+	if (!ext_adv_capable(hdev))
+		return false;
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (!adv->handle && adv->periodic)
+			return true;
+	}
+
+	return false;
+}
+
 static int set_adv_sync(struct hci_dev *hdev, void *data)
 {
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_mode cp;
+	bool periodic;
 	u8 val;
 
 	mutex_lock(&hdev->mgmt_pending_lock);
@@ -6856,6 +6878,16 @@ static int set_adv_sync(struct hci_dev *hdev, void *data)
 
 	val = !!cp.val;
 
+	/* A command queued before this one may have made the instance
+	 * periodic meanwhile.
+	 */
+	hci_dev_lock(hdev);
+	periodic = val && adv_set_0_periodic(hdev);
+	hci_dev_unlock(hdev);
+
+	if (periodic)
+		return -EBUSY;
+
 	if (cp.val == 0x02)
 		hci_dev_set_flag(hdev, HCI_ADVERTISING_CONNECTABLE);
 	else
@@ -6916,6 +6948,12 @@ static int set_advertising(struct sock *sk, struct hci_dev *hdev, void *data,
 
 	val = !!cp->val;
 
+	if (val && adv_set_0_periodic(hdev)) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_SET_ADVERTISING,
+				      MGMT_STATUS_BUSY);
+		goto unlock;
+	}
+
 	/* The following conditions are ones which mean that we should
 	 * not do any HCI communication but directly send a mgmt
 	 * response to user space (after toggling the flag if
@@ -9233,6 +9271,40 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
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
+/* The same when the turn of a queued command has come: a command queued
+ * before it may have made the instance periodic meanwhile.
+ */
+static bool adv_periodic_sync(struct hci_dev *hdev, u8 instance)
+{
+	bool periodic;
+
+	hci_dev_lock(hdev);
+	periodic = adv_periodic(hdev, instance);
+	hci_dev_unlock(hdev);
+
+	return periodic;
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
@@ -9254,6 +9326,12 @@ static void add_adv_complete(struct hci_dev *hdev, struct sock *sk, u8 instance,
 		goto unlock;
 	}
 
+	/* Add Advertising was refused for a periodic instance, which stays
+	 * as it is and waits for its data.
+	 */
+	if (adv->periodic)
+		goto unlock;
+
 	if (hdev->cur_adv_instance == instance)
 		cancel_adv_timeout(hdev);
 
@@ -9291,6 +9369,9 @@ static int add_advertising_sync(struct hci_dev *hdev, void *data)
 	struct mgmt_pending_cmd *cmd = data;
 	u8 instance = PTR_UINT(cmd->user_data);
 
+	if (adv_periodic_sync(hdev, instance))
+		return -EBUSY;
+
 	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
@@ -9339,7 +9420,7 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9464,7 +9545,13 @@ static void add_ext_adv_params_complete(struct hci_dev *hdev, void *data,
 	rp.max_adv_data_len = tlv_data_max_len(hdev, flags, true);
 	rp.max_scan_rsp_len = tlv_data_max_len(hdev, flags, false);
 
-	if (err) {
+	if (err && adv->periodic) {
+		/* The command was refused for a periodic instance, which
+		 * stays as it is: with its train, or waiting for its data.
+		 */
+		mgmt_cmd_status(cmd->sk, cmd->hdev->id, cmd->opcode,
+				mgmt_status(err));
+	} else if (err) {
 		/* If this advertisement was previously advertising and we
 		 * failed to update it, we signal that it has been removed and
 		 * delete its structure
@@ -9492,6 +9579,9 @@ static int add_ext_adv_params_sync(struct hci_dev *hdev, void *data)
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_params *cp = cmd->param;
 
+	if (adv_periodic_sync(hdev, cp->instance))
+		return -EBUSY;
+
 	return hci_setup_ext_adv_instance_sync(hdev, cp->instance);
 }
 
@@ -9544,7 +9634,7 @@ static int add_ext_adv_params(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_PARAMS,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9654,9 +9744,22 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_data *cp = cmd->param;
 	u8 instance = PTR_UINT(cmd->user_data);
+	struct adv_info *adv;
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
@@ -9665,7 +9768,14 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 		if (err)
 			return err;
 
-		return hci_enable_ext_advertising_sync(hdev, cp->instance);
+		err = hci_enable_ext_advertising_sync(hdev, cp->instance);
+
+		/* Starts the train of a periodic instance */
+		if (!err)
+			err = hci_enable_per_adv_instance_sync(hdev,
+							       cp->instance);
+
+		return err;
 	}
 
 	return hci_schedule_adv_instance_sync(hdev, instance, true);
@@ -9714,16 +9824,27 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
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
@@ -9794,7 +9915,284 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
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
+	/* The subevents fit into the periodic advertising interval, whichever
+	 * the controller selects: "The Subevent_Interval shall be less than
+	 * or equal to the Periodic_Advertising_Interval_Min divided by the
+	 * Num_Subevents". A single subevent has no interval of its own: its
+	 * response slots are checked against Periodic_Advertising_Interval_Max
+	 * instead.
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
+	/* When the timeout of an instance ends, the controller stops only
+	 * the advertising of its set and goes on with the train, which
+	 * nothing would stop then: no train for an instance with a timeout.
+	 */
+	if (adv->timeout)
+		return -EINVAL;
+
+	/* An instance which has been advertised is busy also while its
+	 * advertising is paused. One which is not advertised yet may have
+	 * been enabled all the same, when advertising was resumed after a
+	 * pause: setting its parameters disables it again.
+	 */
+	if (!adv->pending || adv->periodic_enabled ||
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
+	 * it. What follows has to be 0: a parameter which is not known here
+	 * is refused unless it has the value which leaves all as it is.
+	 */
+	if (!per_adv_params_valid(cp) ||
+	    memchr_inv(data + sizeof(*cp), 0, data_len - sizeof(*cp)))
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
+			       sizeof(*cp));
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
@@ -9835,7 +10233,7 @@ static bool adv_of_big(struct hci_dev *hdev, u8 instance)
 		if (instance && adv->instance != instance)
 			continue;
 
-		if (adv->periodic)
+		if (adv->periodic && !adv_per_adv_params_set(adv))
 			return true;
 	}
 
@@ -10094,6 +10492,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 	{ mgmt_hci_cmd_sync,       MGMT_HCI_CMD_SYNC_SIZE, HCI_MGMT_VAR_LEN },
 	{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

