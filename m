Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845171;
	b=ysryXtt6YiXmzrG/61g6YEIvZkAPs0Y0y41XNEdoxiWXAV34+2lKT6e1mRX/3jB+u8nh
	 wZcctWTjOQvCQwsaRfOMzMpw+EJh946v3dCqtvDr7Pd2GbvnU77bXr+GMiTX8mMlmZNGI
	 wyDUBZPyEr3yh837KlmrQ5RYiiecRa8ZPJ1D7X/JlC5Q1sm7ay6vwT/9zgvnO+sdFD8iN
	 ZQ2RGLDWXx5WcAaSw1wEc9axhPUfwxENUoDsExr8RmUONWB1xonbjsC8c5z2vWishrdVt
	 V1IlEt54+bUuHzZuaTUUR2734Fc9jwPeJ38EjmCCA0bOJFnQcdEZrvGxfMF0zWdZcsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E3BqFiyFeZY7q5ucm68MMWz3/TSzPYIANRWOM+BS844=;
	b=SMm1esNjOffKqui0nD/RteFDvzL8SoSezf9N9zENJQ0NkfF846gbn5VJtk+krX+teCvK
	 h/Z1aSdAZSX3BiM6XP6ASkppABSWlrmyo1l5Vldxm1KbapaxGdLJq8kBBQZ7tr91Km1Ou
	 4a9nXUW+R+V3ABZPYSk+GfBEbq47PDbUzKjztlgGp/ImWvD6H/h9rN3NibsKtiXMgYT7e
	 3ZVhbyu41QfjpziOMonaf1yfMlK9KgkFQWdTWp/lLVf5faXPfZi1x8PzQ0rCZ29eoXUhI
	 ALc6diO/C4W6jFrHbjUn0s3kpzuCBKZUhqCcLfhqTg3xEKodeGSSWlDEZKIe6ltEESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oQ/P7jgf";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D276606A338
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 19:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D276606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQ/P7jgf
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4af52002471so1274955e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 11:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796845168; x=1797449968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3BqFiyFeZY7q5ucm68MMWz3/TSzPYIANRWOM+BS844=;
        b=oQ/P7jgfWg3O2L0eiAoIqe04Z31H2VjC9erCA0f7GQI9Ar33+uZHYJbAeqp0IFr3xW
         nh8ZoGD/NkQtrxKWtMAXJvg5iX3RSG9zrcCQHY5Jp+StU9Vx/8Ss2I5isUyGkhiu9P5t
         FoagmRqBO1dhLBqdlaE+yNie65XuJ/3Yn368rpPQZ8iX/E4HKXC5Eu3m4ojWfVfwd5mS
         1BM/pxfgfXnoBBaFnUNRj6tcuHGSr5pyySBnkDCvkk+6nH1kQE3455Tgzo3Q6aGReJfu
         7KYDMSGjCt5IZKkmVa4GgA48xCnFxE5umkZm+6YKG7rYIvH4+jXjXvmrI8naJEdmtRjh
         VX/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796845168; x=1797449968;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3BqFiyFeZY7q5ucm68MMWz3/TSzPYIANRWOM+BS844=;
        b=KhWWIC5lkwPfbIvUf0Rrtdmsl8abnPzWQy+bukJ18DE1TLhRfkZjxAreJril0ccjqD
         YIM0xgt5andavXujFK5IHr1EFkFpSsJRgGoVbrvcB8Op7ohpqTCfa125mHGHUT0FrbWL
         Grvz9eQuPKq6GIafXN+GWqyFJtkrwEZvXxgXrYC9yDRRA8bG1esh1WsFd2q1mW2rp2v/
         BK+UxQ/W6tr9awirTodephdlKdcmAehah0MvU4vPFwIpav/pzUeMuKzMH8SNVnuClVPY
         PqIwLfNI7ZVsI5EQiE0bI69dEbz7YO7ml6eiTr8fxxlVuzx4KGP6jdiMg7r+lIiLLyJL
         5TYA==
X-Gm-Message-State: APuU4Z9ZXa5esf4vWiI8hP6syCxgH8S3r/oDSYsBIsjH0HXBc+yGYclF
	HQ2iXk1KnRM/x9kUeOsXNOVDjD4r2aKUpp+ZoYVsbTM1FjGhaXz8usUzQV+yCOGPGfY=
X-Gm-Gg: AZFdTZcPQ5Ohie2HnsHX2qSFx+rWJBFZIXmMu4bUOlA4NJMTZtVAOVwI3umXt+yDtjy
	Vq6Bfg5ILHfejSaQsbV983AF96sGLntA7S5PKSGY7WIrBbMY5T9rRP19L5Y3g57u7/Nr3pxefW8
	hc87I1RK7S6D0RTjCJsbOlgp0wzItUfgq0cgBw5WzvAjDdMSpZaBBcrdPOGhErjGySyh62qR9m6
	h+sK0AXtznI2wAED+d2NZAtw5h9YKfxQ7Tp7D7Wm8SXUCpLRbwnGFjiLK3jum8mBnWLvOi5Q9xW
	Bf+aSR3SKPYq7bvNI9ScTVOgdM9hX/na8NNehuJh2Mnaiu6I2BVGb6vvJKDzwGMoAi5Wqal8mYS
	Ux91xILvhtgnjLJmplyr5LDzi9hW06gx+Kft/bnSbVFLClYsm3qxrzsyU4nyBJxc5hHNiM+t78I
	AvRorbF96tKjxBiM5EZKVYo9+8oIqmym3xJOySWTJn4+MV6+iibLlwHQV7TWsXbVg9Hgjzmop1d
	GbK3FLqXpXXcEOoMG0Zv0/NSqLsHX3HARUMczcEDyMNGH2mjF7ZVJlBZb+dJ8BOBeB7f81P3Djr
	HM4umRHf/z++Nz+ameQsPYVBNt9wi9eMGKJu/BE9KSvIjuB7I3sIH13mUUbv9soHrvwQyJjbOw=
	=
X-Received: by 2002:a05:600d:4443:10b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc0ee4b33dmr44761715e9.0.1796845167938;
        Wed, 09 Dec 2026 11:39:27 -0800 (PST)
Received: from localhost.localdomain (mail.stadtwerke-dachau.de. [37.156.81.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff53e7sm9740255e9.14.2026.12.09.11.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:39:27 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 3/5] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
Date: Wed,  9 Dec 2026 20:39:06 +0100
Message-ID: <20261209193908.90002-4-rolandschober1968@gmail.com>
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

Two limits keep the command apart from what exists:

 - A BIG and periodic advertising which was set up with this command
   do not run on one controller at the same time. The command is Busy
   while a BIS of a BIG which the controller sends exists, in any
   state. An ISO broadcast socket gets -EBUSY from hci_bind_bis()
   while an instance is periodic by this command or waits for it.
   Nothing in how a BIG picks, takes over and removes its advertising
   set is changed.
 - On a controller with a single advertising set, instance 1 shares
   the set with handle 0x00 with global advertising, and only one of
   the two has it. Set Advertising on is Busy while that instance is
   periodic or waits for this command. This command is Busy for that
   instance while Set Advertising is on or is being switched, and
   while the set is advertised for instance 0x00 without it.

These checks are done under hdev->lock when the request comes in, so
of two requests the one which comes first stays. The first limit can
be lifted later without a change to the interface.

What else uses instance 0x00 (Set Connectable, power on, resuming
after a pause) leaves the set with handle 0x00 as it is while it is
that of a periodic instance: instance 0x00 is not set up, given data
or enabled on it. Directed advertising, which uses that set as well,
fails with -EBUSY meanwhile.

The instance has to use the extended advertising PDUs and must be
neither connectable nor scannable. The command is refused with Busy
once the instance has been advertised, also while its advertising is
paused, and while its train runs.

An instance with a timeout is refused with Invalid Parameters. When
the timeout ends, the controller stops the advertising of the set only
and goes on with the train, and the instance is dropped: nothing would
stop the train then.

The handler checks this, marks the instance and queues the command.
The instance is checked again and made periodic when the command runs,
with the parameters of the command, and is left as it was if the
controller refuses them. Its extended advertising parameters are set
again then, since they were chosen before the instance was periodic,
and it gets an advertising SID which no other instance has at that
time. The mark is there for the commands which follow before the turn
of this one has come: they would set up the instance again, and it
would become periodic with what they left. The mark names its command:
if the instance was removed and added again meanwhile, the command of
the one before does not make the new one periodic and fails with
Invalid Parameters, and does not take the mark of a later command.

Periodic advertising is enabled by Add Extended Advertising Data, once
the advertising set is enabled, and not here: an instance which is
dropped because a later step fails then has no train which would go
on without it. If the train cannot be enabled, it is disabled, in
case the controller enabled it although the command was cancelled or
timed out, and the advertising set is disabled again. Until then
nothing which enables advertising by itself
(Set Advertising off, power on, resuming after a pause,
hci_start_ext_adv_sync(), hci_enable_advertising_sync()) advertises
the instance: it would be advertised without its train. For the same
reason, and because the controller refuses most changes to the set of
a train:

 - Add Advertising and Add Extended Advertising Parameters are refused
   with Busy for an instance which is periodic by this command and
   for an instance with the mark. They would make a new instance of
   it. It has to be removed first.
 - Add Extended Advertising Data refuses scan response data for such
   an instance. Its handler does not drop a periodic instance when it
   refuses a command. If the command fails later, the instance is
   dropped as any other.

A train which was set up with this command ends with its instance:
Remove Advertising, for the instance or for all of them, power off and
Set Low Energy off disable it before the advertising set is removed or
the instance forgotten. The controller refuses LE Remove Advertising
Set and LE Clear Advertising Sets while a set has periodic advertising
enabled (Core specification, Vol 4, Part E, 7.8.59 and 7.8.60). If it
refuses to disable a train, the removal goes on and its result counts.
A command which did not get through, for a timeout, a signal or a
controller which is being removed, ends it there.

The controller loses its trains when it is closed, and nothing sets
them up again when it is opened, so the instances which were made
periodic with this command are removed then, with Advertising Removed.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  42 ++++
 include/net/bluetooth/hci_sync.h |   3 +
 include/net/bluetooth/mgmt.h     |  29 +++
 net/bluetooth/hci_conn.c         |  25 ++
 net/bluetooth/hci_sync.c         | 234 +++++++++++++++++-
 net/bluetooth/mgmt.c             | 392 ++++++++++++++++++++++++++++++-
 6 files changed, 715 insertions(+), 10 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index ebe6c8e1e346..cadebf3708dc 100644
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
@@ -260,6 +274,8 @@ struct adv_info {
 	bool	scan_rsp_changed;
 	__u16	per_adv_data_len;
 	__u8	per_adv_data[HCI_MAX_PER_AD_LENGTH];
+	struct hci_per_adv_params per_adv;
+	void	*per_adv_cmd;	/* The queued command which sets per_adv */
 	__s8	tx_power;
 	__u32   min_interval;
 	__u32   max_interval;
@@ -268,6 +284,14 @@ struct adv_info {
 	struct delayed_work	rpa_expired_cb;
 };
 
+/* Periodic advertising which Add Periodic Advertising Parameters has set up,
+ * and not that of a BIG, which has none of these parameters
+ */
+static inline bool hci_adv_per_adv_params_set(const struct adv_info *adv)
+{
+	return adv->periodic && adv->per_adv.max_interval;
+}
+
 struct tx_queue {
 	struct sk_buff_head queue;
 	unsigned int extra;
@@ -2007,6 +2031,24 @@ int hci_remove_remote_oob_data(struct hci_dev *hdev, bdaddr_t *bdaddr,
 
 void hci_adv_instances_clear(struct hci_dev *hdev);
 struct adv_info *hci_find_adv_instance(struct hci_dev *hdev, u8 instance);
+
+/* On a controller with a single advertising set, instance 1 uses the set
+ * with handle 0x00, as instance 0x00 (Set Advertising) does. True while that
+ * instance is periodic over MGMT, or waits for the command which makes it so.
+ * Requires hdev->lock.
+ */
+static inline bool hci_adv_set_0_periodic(struct hci_dev *hdev)
+{
+	struct adv_info *adv;
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (!adv->handle &&
+		    (hci_adv_per_adv_params_set(adv) || adv->per_adv_cmd))
+			return true;
+	}
+
+	return false;
+}
 struct adv_info *hci_find_adv_sid(struct hci_dev *hdev, u8 sid);
 struct adv_info *hci_get_next_instance(struct hci_dev *hdev, u8 instance);
 struct adv_info *hci_add_adv_instance(struct hci_dev *hdev, u8 instance,
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index eab827dfa829..b81a7450860c 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -117,7 +117,10 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u8 data_len, u8 *data, u32 flags, u16 min_interval,
 			   u16 max_interval, u16 sync_interval);
 
+int hci_disable_per_adv_instances_sync(struct hci_dev *hdev);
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
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb78585c4..cfd871c57184 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -2352,6 +2352,23 @@ static void create_big_complete(struct hci_dev *hdev, void *data, int err)
 	hci_conn_put(conn);
 }
 
+/* An instance was made periodic with Add Periodic Advertising Parameters, or
+ * waits for that command, which is queued.
+ */
+static bool hci_per_adv_over_mgmt(struct hci_dev *hdev)
+{
+	struct adv_info *adv;
+
+	lockdep_assert_held(&hdev->lock);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (hci_adv_per_adv_params_set(adv) || adv->per_adv_cmd)
+			return true;
+	}
+
+	return false;
+}
+
 struct hci_conn *hci_bind_bis(struct hci_dev *hdev, bdaddr_t *dst, __u8 sid,
 			      struct bt_iso_qos_ext *qos,
 			      __u8 base_len, __u8 *base, u16 timeout)
@@ -2361,6 +2378,14 @@ struct hci_conn *hci_bind_bis(struct hci_dev *hdev, bdaddr_t *dst, __u8 sid,
 	__u8 eir[HCI_MAX_PER_AD_LENGTH];
 	struct hci_link *link;
 
+	/* A BIG and periodic advertising which was set up over MGMT do not
+	 * run on one controller at the same time. Add Periodic Advertising
+	 * Parameters checks the other way round, also under hdev->lock, so
+	 * the one which comes first stays.
+	 */
+	if (hci_per_adv_over_mgmt(hdev))
+		return ERR_PTR(-EBUSY);
+
 	/* Look for any BIS that is open for rebinding */
 	conn = hci_conn_hash_lookup_big_state(hdev, qos->bcast.big, BT_OPEN,
 					      HCI_ROLE_MASTER);
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..556427b2268f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1386,6 +1386,22 @@ hci_set_ext_adv_params_sync(struct hci_dev *hdev, u8 instance,
 	return rp->status;
 }
 
+/* The advertising set with handle 0x00 stays that of an instance which is
+ * periodic over MGMT: instance 0x00 is not set up, given data or enabled on
+ * it. Set Advertising is refused meanwhile, and what else uses instance 0x00
+ * (Set Connectable, power on, resume) leaves the set as it is.
+ */
+static bool hci_adv_set_0_kept(struct hci_dev *hdev)
+{
+	bool kept;
+
+	hci_dev_lock(hdev);
+	kept = hci_adv_set_0_periodic(hdev);
+	hci_dev_unlock(hdev);
+
+	return kept;
+}
+
 static int hci_set_ext_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	__context_unsafe(/* conditional locking */)
 {
@@ -1395,6 +1411,9 @@ static int hci_set_ext_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv = NULL;
 	int err;
 
+	if (!instance && hci_adv_set_0_kept(hdev))
+		return 0;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -1495,6 +1514,9 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv;
 	bool secondary_adv;
 
+	if (!instance && hci_adv_set_0_kept(hdev))
+		return 0;
+
 	/* Updating parameters of an active instance will return a
 	 * Command Disallowed error, so disable it before taking a snapshot.
 	 */
@@ -1657,6 +1679,9 @@ static int hci_set_ext_scan_rsp_data_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv = NULL;
 	int err;
 
+	if (!instance && hci_adv_set_0_kept(hdev))
+		return 0;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -1750,6 +1775,9 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 	u8 handle = instance;
 	u32 duration = 0;
 
+	if (!instance && hci_adv_set_0_kept(hdev))
+		return 0;
+
 	if (instance > 0) {
 		struct adv_info *adv;
 
@@ -1803,10 +1831,31 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 				     data, HCI_CMD_TIMEOUT);
 }
 
+/* An instance made periodic over MGMT is not advertised before Add Extended
+ * Advertising Data, which also starts its train.
+ */
+static bool hci_adv_waits_for_data(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+	bool waiting;
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, instance);
+	waiting = adv && hci_adv_per_adv_params_set(adv) && adv->pending;
+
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
@@ -1968,6 +2017,87 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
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
+	struct hci_cp_le_set_per_adv_enable cp;
+	struct adv_info *adv;
+	bool periodic;
+	int err;
+
+	memset(&cp, 0, sizeof(cp));
+
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, instance);
+	periodic = adv && hci_adv_per_adv_params_set(adv);
+	if (adv)
+		cp.handle = adv->handle;
+	hci_dev_unlock(hdev);
+
+	if (!periodic)
+		return 0;
+
+	err = hci_enable_per_advertising_sync(hdev, instance);
+	if (!err)
+		return 0;
+
+	/* The controller may have enabled the train all the same, if the
+	 * command was cancelled or timed out. The caller drops the instance,
+	 * and nothing would disable the train then.
+	 */
+	__hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE, sizeof(cp),
+			      &cp, HCI_CMD_TIMEOUT);
+	hci_disable_ext_adv_instance_sync(hdev, instance);
+
+	return err;
+}
+
 /* Checks if periodic advertising data contains a Basic Announcement and if it
  * does generates a Broadcast ID and add Broadcast Announcement.
  */
@@ -2149,9 +2279,14 @@ int hci_enable_advertising_sync(struct hci_dev *hdev)
 	u32 flags;
 	u8 status;
 
-	if (ext_adv_capable(hdev))
-		return hci_enable_ext_advertising_sync(hdev,
-						       hdev->cur_adv_instance);
+	if (ext_adv_capable(hdev)) {
+		u8 instance = hdev->cur_adv_instance;
+
+		if (hci_adv_waits_for_data(hdev, instance))
+			return 0;
+
+		return hci_enable_ext_advertising_sync(hdev, instance);
+	}
 
 	/* Snapshot the instance under hdev->lock since it may be removed
 	 * while waiting for the commands below to complete.
@@ -2253,7 +2388,7 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 {
 	struct adv_info *adv = NULL;
 	u8 handle = instance;
-	bool global = false;
+	bool global = false, train = false;
 	int err;
 
 	if (!ext_adv_capable(hdev))
@@ -2278,6 +2413,7 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 			global = !handle &&
 				 (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
 				  hci_dev_test_flag(hdev, HCI_LE_ADV_0));
+			train = hci_adv_per_adv_params_set(adv);
 		}
 
 		hci_dev_unlock(hdev);
@@ -2287,6 +2423,15 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 			return -EINVAL;
 	}
 
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled. A train set up over MGMT ends with
+	 * its instance; that of a BIG is disabled where the BIG is
+	 * terminated. If disabling it fails, the result of the removal
+	 * decides: the controller may not have the set any more.
+	 */
+	if (train)
+		hci_disable_per_advertising_sync(hdev, instance);
+
 	if (!global) {
 		err = __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_REMOVE_ADV_SET,
 					       sizeof(handle), &handle, 0,
@@ -2349,6 +2494,14 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 		return -ENOENT;
 	}
 
+	/* An instance made periodic over MGMT is not advertised before Add
+	 * Extended Advertising Data, which also starts its train.
+	 */
+	if (hci_adv_per_adv_params_set(adv) && adv->pending) {
+		hci_dev_unlock(hdev);
+		return 0;
+	}
+
 	/* A zero timeout means unlimited advertising. As long as there is
 	 * only one instance, duration should be ignored. We still set a timeout
 	 * in case further instances are being added later on.
@@ -2392,6 +2545,39 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* The controller refuses LE Clear Advertising Sets while a set has periodic
+ * advertising enabled. Disable that of the instances which were made periodic
+ * over MGMT: their trains end with them. If the controller refuses that for
+ * an instance, go on: it may not have the set any more, and the result of LE
+ * Clear Advertising Sets, which follows, decides. A command which did not get
+ * through ends this: the next one would only wait for the same.
+ */
+int hci_disable_per_adv_instances_sync(struct hci_dev *hdev)
+{
+	struct adv_info *adv;
+	u8 ids[U8_MAX];
+	size_t i, n = 0;
+	int err;
+
+	hci_dev_lock(hdev);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (hci_adv_per_adv_params_set(adv) && adv->periodic_enabled &&
+		    n < ARRAY_SIZE(ids))
+			ids[n++] = adv->instance;
+	}
+
+	hci_dev_unlock(hdev);
+
+	for (i = 0; i < n; i++) {
+		err = hci_disable_per_advertising_sync(hdev, ids[i]);
+		if (err == -ENODEV || err == -EINTR || err == -ETIMEDOUT)
+			return err;
+	}
+
+	return 0;
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2404,6 +2590,11 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 	if (err)
 		return err;
 
+	/* The trains set up over MGMT end with their instances */
+	err = hci_disable_per_adv_instances_sync(hdev);
+	if (err)
+		return err;
+
 	return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CLEAR_ADV_SETS,
 					0, NULL, 0, HCI_CMD_TIMEOUT, sk);
 }
@@ -3036,6 +3227,9 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 
 		/* Call for each tracked instance to be re-enabled */
 		for (i = 0; i < n; i++) {
+			if (hci_adv_waits_for_data(hdev, ids[i]))
+				continue;
+
 			err = hci_enable_ext_advertising_sync(hdev,
 							      ids[i]);
 			if (!err)
@@ -6234,6 +6428,32 @@ static int hci_dev_shutdown(struct hci_dev *hdev)
 	return err;
 }
 
+/* The controller loses its periodic advertising when it is closed, and
+ * nothing sets it up again when it is opened: an instance made periodic over
+ * MGMT goes with its train. After a power off there is none left.
+ */
+static void hci_remove_per_adv_instances(struct hci_dev *hdev)
+{
+	struct adv_info *adv, *n;
+
+	hci_dev_lock(hdev);
+
+	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
+		u8 instance = adv->instance;
+
+		if (!hci_adv_per_adv_params_set(adv))
+			continue;
+
+		/* As where the advertising sets are cleared, also for an
+		 * instance which Advertising Added was not sent for yet.
+		 */
+		if (!hci_remove_adv_instance(hdev, instance))
+			mgmt_advertising_removed(NULL, hdev, instance);
+	}
+
+	hci_dev_unlock(hdev);
+}
+
 int hci_dev_close_sync(struct hci_dev *hdev)
 {
 	struct hci_conn *conn;
@@ -6306,6 +6526,8 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 		hci_dev_unlock(hdev);
 	}
 
+	hci_remove_per_adv_instances(hdev);
+
 	/* A delayed work whose timer was armed before close would queue
 	 * itself while the workqueue is draining. Disable the connection
 	 * works so that hci_conn_drop() and the timers can no longer queue
@@ -7421,6 +7643,10 @@ static int hci_le_ext_directed_advertising_sync(struct hci_dev *hdev,
 	bdaddr_t random_addr;
 	u8 own_addr_type;
 
+	/* Directed advertising uses the advertising set with handle 0x00 */
+	if (hci_adv_set_0_kept(hdev))
+		return -EBUSY;
+
 	err = hci_update_random_address_sync(hdev, false, conn_use_rpa(conn),
 					     &own_addr_type);
 	if (err)
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 107d0b1c3dd2..c01c5688e325 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -130,6 +130,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND,
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
+	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
 };
 
 static const u16 mgmt_events[] = {
@@ -2241,6 +2242,11 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 	mutex_unlock(&hdev->mgmt_pending_lock);
 
 	if (!val) {
+		/* The instances are forgotten here, and with them which
+		 * advertising sets have a train that was set up over MGMT.
+		 */
+		hci_disable_per_adv_instances_sync(hdev);
+
 		hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
 
 		if (hci_dev_test_flag(hdev, HCI_LE_ADV))
@@ -6910,6 +6916,18 @@ static int set_advertising(struct sock *sk, struct hci_dev *hdev, void *data,
 
 	val = !!cp->val;
 
+	/* Global advertising uses the advertising set with handle 0x00. It
+	 * cannot take it from an instance which is periodic over MGMT, or
+	 * about to be, on a controller with a single set: the controller
+	 * refuses legacy advertising on a set with periodic advertising.
+	 * Add Periodic Advertising Parameters checks the other way round.
+	 */
+	if (val && ext_adv_capable(hdev) && hci_adv_set_0_periodic(hdev)) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_SET_ADVERTISING,
+				      MGMT_STATUS_BUSY);
+		goto unlock;
+	}
+
 	/* The following conditions are ones which mean that we should
 	 * not do any HCI communication but directly send a mgmt
 	 * response to user space (after toggling the flag if
@@ -9227,6 +9245,20 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
 	return !ext_adv_capable(hdev) || !adv->handle;
 }
 
+/* Adding an instance again makes a new instance of it, with the same
+ * advertising set. A periodic instance would lose its train, which nothing
+ * would stop any more, and the controller refuses most changes to its set: it
+ * has to be removed first. The same holds while Add Periodic Advertising
+ * Parameters waits for its turn, which makes the instance periodic as it was
+ * when the command was accepted. The instance of a BIG is not meant.
+ */
+static bool adv_periodic(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv = hci_find_adv_instance(hdev, instance);
+
+	return adv && (hci_adv_per_adv_params_set(adv) || adv->per_adv_cmd);
+}
+
 static void add_adv_complete(struct hci_dev *hdev, struct sock *sk, u8 instance,
 			     int err)
 {
@@ -9333,7 +9365,7 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9538,7 +9570,7 @@ static int add_ext_adv_params(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_PARAMS,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9659,7 +9691,14 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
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
@@ -9708,11 +9747,12 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto clear_new_instance;
 	}
 
-	/* Validate new data */
+	/* Validate new data. A periodic instance cannot be scannable. */
 	if (!tlv_data_is_valid(hdev, adv_instance->flags, cp->data,
 			       cp->adv_data_len, true) ||
 	    !tlv_data_is_valid(hdev, adv_instance->flags, cp->data +
-			       cp->adv_data_len, cp->scan_rsp_len, false)) {
+			       cp->adv_data_len, cp->scan_rsp_len, false) ||
+	    (adv_periodic(hdev, cp->instance) && cp->scan_rsp_len)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_DATA,
 				      MGMT_STATUS_INVALID_PARAMS);
 		goto clear_new_instance;
@@ -9788,7 +9828,345 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 	goto unlock;
 
 clear_new_instance:
-	hci_remove_adv_instance(hdev, cp->instance);
+	/* A periodic instance stays: it may have a train, which nothing would
+	 * stop any more. So does one which is about to be made periodic.
+	 */
+	if (!adv_periodic(hdev, cp->instance))
+		hci_remove_adv_instance(hdev, cp->instance);
+
+unlock:
+	hci_dev_unlock(hdev);
+
+	return err;
+}
+
+/* A BIS of a BIG which this controller sends, in any state */
+static bool adv_has_big(struct hci_dev *hdev)
+{
+	struct hci_conn *conn;
+	bool found = false;
+
+	rcu_read_lock();
+
+	list_for_each_entry_rcu(conn, &hdev->conn_hash.list, list) {
+		if (conn->type == BIS_LINK && conn->role == HCI_ROLE_MASTER) {
+			found = true;
+			break;
+		}
+	}
+
+	rcu_read_unlock();
+
+	return found;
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
+ * instance is advertised: not while its advertising or its train runs. On a
+ * controller with a single advertising set the instance shares the set with
+ * global advertising, and only one of the two has it: not while Set
+ * Advertising is on or is being switched.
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
+	if (!adv->pending || adv->periodic_enabled)
+		return -EBUSY;
+
+	if (!adv->handle && (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
+			     hci_dev_test_flag(hdev, HCI_LE_ADV_0)))
+		return -EBUSY;
+
+	return 0;
+}
+
+/* An advertising SID which no other instance uses at this time, so that a
+ * scanner can tell two trains from the same address apart. The SID of the
+ * instance is kept if no other instance has it. An instance which is added
+ * later has the SID 0, as every instance without a train.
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
+	struct adv_info *adv;
+
+	bt_dev_dbg(hdev, "err %d", err);
+
+	/* Here also if the command was cancelled before its turn */
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	if (adv && adv->per_adv_cmd == cmd)
+		adv->per_adv_cmd = NULL;
+
+	hci_dev_unlock(hdev);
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
+	/* The instance may have changed since the command was queued, or
+	 * have been removed and added again: that one is not marked for this
+	 * command.
+	 */
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	err = per_adv_params_allowed(hdev, adv);
+	if (!err && adv->per_adv_cmd != cmd)
+		err = -EINVAL;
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
+	/* Leave the instance as it was, unless it is another one by now */
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	if (adv && adv->per_adv_cmd != cmd)
+		adv = NULL;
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
+	struct adv_info *adv;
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
+	/* The commands queued before this one may still change the instance:
+	 * the check is done again, and the instance made periodic, when the
+	 * turn of this one has come. From here on the instance is marked, so
+	 * that no command which follows sets it up again meanwhile.
+	 */
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	err = per_adv_params_allowed(hdev, adv);
+	if (!err && adv->per_adv_cmd)
+		err = -EBUSY;
+
+	/* Set Advertising which is being switched on takes the set with
+	 * handle 0x00 when its turn has come. One which follows this command
+	 * is refused.
+	 */
+	if (!err && !adv->handle && pending_find(MGMT_OP_SET_ADVERTISING, hdev))
+		err = -EBUSY;
+
+	/* Not while the controller has a BIG, or one is being set up: its
+	 * periodic advertising is that of the BIG then. A BIG which follows
+	 * this command is refused, see hci_bind_bis().
+	 */
+	if (!err && adv_has_big(hdev))
+		err = -EBUSY;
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
+	else
+		adv->per_adv_cmd = cmd;
 
 unlock:
 	hci_dev_unlock(hdev);
@@ -10057,6 +10435,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 	{ mgmt_hci_cmd_sync,       MGMT_HCI_CMD_SYNC_SIZE, HCI_MGMT_VAR_LEN },
 	{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

