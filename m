Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912092;
	b=SLDVGpZNUxaw5jYbAf6tSK8MOsHwRQ73HFoX/6/XL5rb73/yZMr/jUCeCQ/qrutEoejz
	 zOeq8UURtKf4GZUm+AbdfTzTXTgXeFRx/o6fHFH2Ncz1lxfgbrLgF6kanGZzBJseckfxa
	 iAAqt9xG7YfKpzl6Zse7frasv229QeTzu9djvTIDBFTzJBTF33oA7uzS8mfD2GujSpjL1
	 QL2K7jN6KRr/dF1t1s+Yks0W+EpLhx5gD9qjHQWdlmUIc9r3R8yEcxTFudDDb2xhc5DCm
	 hbBrma89rbGkyrpDS/7oy88yxenYHRZjJR1v+YfmC4RshHHwRQmb56bnAcQ6wpW+tvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gOJnwVFtOIwu6XuZY+7nZi9UdC5zHL3D+l7ZxUt9ps8=;
	b=IncBcyYgITFqdc6kXSGDkMjPdDu8Vf1J2rbCB9Q9p/GD0G0WmqKTqSOVtLSsMJkovZ7U
	 tyBpJPze43GtqnRJ35okNsmym8V4sDaVbHOWO1ZGJY4GSS/sFZKdHkuh6ruxg99DWhS0m
	 ZoxfQHgchYIIkHiBwecZzcvAmjAGOKFz2o7DuQNU8B1fC7D+0I6cSpaBNamckj6FZftUy
	 r90W6PmMuwTIUmTrMtXM9SoGHl4s8BKH+TlDgaJ8yTFd9SbpiNEuCaG4K9ISj9MVF6n8I
	 l9ZsMtbzQP2ogEiJbDwXA8IDFejkoTUxL+Tm2RtuuU8qHfnfEnyu28lxEiaQLJHqlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/87ce0l";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63496606A680
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 14:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63496606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/87ce0l
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so2005555e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912090; x=1797516890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gOJnwVFtOIwu6XuZY+7nZi9UdC5zHL3D+l7ZxUt9ps8=;
        b=g/87ce0l+jJclmdYcJYP1ryMLnsFGD7ZmQa3ran3jKQLFuCaRHDj0tBj/uEamP79sz
         ZdNWc0VLQM1QvdZp1dedv0HmxQVUr1Sl+ltU9Hjs9eDF2T0CJiKIvts0AWbCwNH1CGFe
         Wl52D8K3FuYnlLiUX5nBvta3x4lahpBKRhAesOPETB28G7VJWoNU9aesMLYKXj3IEb2l
         A3rlDuxe/o7ImBemQ1YZ4aVQ8sW3LO8IKg1J8FQkRuVoJsOiZCI+7wNDyCuNW91YcPfY
         g3E5dFtmykflnJeH33rzrsRrdYAGxjtNOx45jSzhXIkwIUicZ0HTnHVZLwkJCCnxWy7T
         1gdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912090; x=1797516890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gOJnwVFtOIwu6XuZY+7nZi9UdC5zHL3D+l7ZxUt9ps8=;
        b=XxljvphberLMdwEG7yJ1akTS8n1PIoSvvdSApaMazsHwuShKjtZdPD1aUzQsd4tk0O
         s0IxPOMs2ZF3Fx2SQFRPoLyHjRNlRRR0vcI3qJElpinovKsIcB5s+XxlHYLoUVeYP8TR
         xXx+pCNU9lYUsfGKCHvSdG4f1GUKGrVHZ7GEsdD1gON1XKi2J64wHvQq3Tuw0rmHUqQO
         qeRukeyd51QNZmnhpBRdR4RDrnsZlh9uOj3C/c4AFbMKO82D9+hwWUCUROXLz40RyBcc
         /k17FAZWWmXoEbj4uIELa/vck5DlC1t5FAdMfNifWKk403ctreJK8aIaNTGwGThqq9yg
         Bavw==
X-Gm-Message-State: APuU4Z9vrIxB6586TogtdDBfX8XQ1AB74gHOw8c8Oeyl93iUNz7N4wAQ
	LJ2e/7tZ0tsxgC4BLXjj9L/ajCtym45wiT5MTWCX+Jt36ydrh+yaU1RdLBF3b50xJy0=
X-Gm-Gg: AZFdTZfQkWSwXhP2U01U0+LicCmqGAYIaC9MaBKyW0o/mAPt1SMg6O0s4UggRVb0uKo
	34lZpRwFM2hBspQmVh+0ylsDcCoPQQvFvmO6/HSnaU89iAGKNWeKAfMdOlziePDe6Pe6nXSRnG/
	eyl5tYaNQjjB5dbFc+FDASWayUJdfAMs14Q2ezktnIKHQgJpLPCjQMN/bihrZZ4HrVaGpoMYn9z
	IzODpB1Ol+704wp2OdV8dmwMRrKuQ6s96u70zJ1kS5o6TKmzpZYaNlfs+oH1E8a6F8VPHZNWuxj
	Hfk/scRaMzpxo5NNtDR896cZeXH5LavIfCIMvybEQjSnWtD32z20iGar0M8aOa58jxRHlHaSEpo
	QL7SftL+Mo5EMLLq7azlXwFGF7wo+5TJYS59u7iO70W7G+8XxC+5xoKzyOKDD7fW2AyOuRAtBD/
	aAvVJbMWT28UrsAPpuvzjBfYiTiU7Euw+EpFsTwtFCyi3uywkU6a8p6rlE9Sf4xxwIv+4RN3QjQ
	Ey1XYBDwbeyljltfuwIQS1n+Skg23JiU4HcL69HdQ7ZrAzSBsaYsB8QmD54mAzDZYYMr77YVsPG
	kssI94C2RFat4V3QXDElKfQMqsTjlO8SN5w=
X-Received: by 2002:a05:600c:870b:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc11eec37dmr74005175e9.2.1796912088815;
        Thu, 10 Dec 2026 06:14:48 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm63033165e9.9.2026.12.10.06.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:48 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v16 3/5] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
Date: Thu, 10 Dec 2026 15:14:25 +0100
Message-ID: <20261210141427.878046-4-rolandschober1968@gmail.com>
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

Periodic advertising can only be started by an ISO broadcast socket so
far. Add a MGMT command which makes an advertising instance periodic:

  Add Extended Advertising Parameters    creates the instance
  Add Periodic Advertising Parameters    makes it periodic (new)
  Add Extended Advertising Data          enables it, and its train

The command takes the periodic advertising interval and the parameters
of Periodic Advertising with Responses (PAwR): number of subevents,
subevent interval, response slot delay and spacing, number of response
slots. With a number of subevents of 0 the instance is plain periodic
advertising; otherwise the controller has to support the PAwR advertiser
feature and LE Set Periodic Advertising Parameters [v2] is used. The
values are those of the HCI command, in its units. Values which cannot
be right are refused before anything is sent: values out of the ranges
of the HCI command, also those which the controller ignores (the
subevent interval of a single subevent, the slot spacing of a single
response slot), subevents which do not fit into the interval, response
slots which do not fit into a subevent. The command may be longer than
its parameters, as Add Extended Advertising Parameters may, so that
parameters can be added to it. What follows them has to be 0, so that a
parameter which is not known here is not ignored silently.

Two limits keep the command apart from what exists:

 - A BIG and periodic advertising which was set up with this command
   do not run on one controller at the same time. The command is Busy
   while a BIS of a BIG which the controller sends exists, in any
   state. An ISO broadcast socket gets -EBUSY from hci_bind_bis()
   while an instance is periodic by this command or waits for it.
   Nothing in how a BIG picks, takes over and removes its advertising
   set is changed.
 - On a controller with a single advertising set, instance 1 shares the
   set with handle 0x00 with global advertising, and only one of the two
   has it. Set Advertising on is Busy while that instance is periodic or
   waits for this command. This command is Busy for that instance while
   Set Advertising is on or is being switched, while the set is
   advertised for instance 0x00 without it, and while an LE connection
   as peripheral is queued or set up, which advertises directed on that
   set. Set Advertising which was accepted before advertising was
   paused, and has its turn while it is, sets what it asked for, and
   resuming restores that: global advertising came back after Set
   Advertising off before, also on that set.

These checks are done under hdev->lock when the request comes in, so
of two requests the one which comes first stays. hci_le_create_conn_sync()
sets the state of the connection without hdev->lock, now with
WRITE_ONCE(), and the check reads it once.

The command is also Busy while another command for the instance is
pending: Add Extended Advertising Parameters or Add Extended Advertising
Data which is queued, and Add Advertising for any instance until it is
answered, as the instance can be removed and added again meanwhile.
Those commands find the instance as it was when they were accepted, and
the step of Add Advertising would not set up an instance which waits to
be made periodic. The commands which follow this one are refused by its
mark, see below. The first limit can be lifted later without a change to
the interface.

What else uses instance 0x00 (Set Connectable, power on, resuming
after a pause) leaves the set with handle 0x00 as it is while it is
that of a periodic instance: instance 0x00 is not set up, given data
or enabled on it, and not disabled for it. Directed advertising, which
uses that set as well, fails with -EBUSY meanwhile.

The instance has to use the extended advertising PDUs and must be
neither connectable nor scannable. The command is refused with Busy
once the instance has been advertised, also while its advertising is
paused, and while its train runs.

An instance with a timeout is refused with Invalid Parameters. When
the timeout ends, the controller stops the advertising of the set only
and goes on with the train, and the instance is dropped: nothing would
stop the train then.

The handler checks this, marks the instance and queues the command. The
instance is checked again and made periodic when the command runs, with
the parameters of the command, and is left as it was if the controller
refuses them, in the host only if a command did not get through. Its
extended advertising parameters are set again then, since they were
chosen before the instance was periodic, and it gets an advertising SID
which no other instance has at that time. The mark is there for the
commands which follow before the turn of this one has come: they would
set up the instance again, and it would become periodic with what they
left. The mark names its command: if the instance was removed and added
again meanwhile, the command of the one before does not make the new one
periodic and fails with Invalid Parameters, and does not take the mark
of a later command.

Periodic advertising is enabled by Add Extended Advertising Data, once
the advertising set is enabled, and not here: an instance which is
dropped because a later step fails then has no train which would go on
without it. If the train cannot be enabled, it is disabled, in case the
controller enabled it although the command was cancelled, and the
advertising set is disabled again, unless the disable of the train did
not get through either. Nothing is sent after a timeout or for a
controller which is being removed: the command timer of a command which
was not answered cancels the next command as well, whose answer may then
be taken for that of the one after it. Until the train is enabled,
nothing which enables advertising by itself, also while the instance
only has the mark (Set Advertising off, power on, resuming after a
pause, hci_start_ext_adv_sync(), hci_enable_advertising_sync())
advertises the instance: it would be advertised without its train. For
the same reason, and because the controller refuses most changes to the
set of a train:

 - Add Advertising and Add Extended Advertising Parameters are refused
   with Busy for an instance which is periodic by this command and
   for an instance with the mark. They would make a new instance of
   it. It has to be removed first.
 - Add Extended Advertising Data refuses scan response data for such
   an instance. Its handler does not drop a periodic instance when it
   refuses a command. If the command fails later, the instance is
   dropped as any other, a periodic one with its advertising set (see
   below). One which was accepted behind this command
   fails with Invalid Parameters if this command failed, instead of
   starting the instance without the train its data was meant for.

A train which was set up with this command ends with its instance:
Remove Advertising, for the instance or for all of them, power off and
Set Low Energy off disable it before the advertising set is removed or
the instance forgotten. The controller refuses LE Remove Advertising Set
and LE Clear Advertising Sets while a set has periodic advertising
enabled (Core specification, Vol 4, Part E, 7.8.59 and 7.8.60). If it
refuses to disable a train, the removal goes on and its result counts. A
command which did not get through, for a timeout, a signal, power off or
suspend, or a controller which is being removed, ends it there. Set Low
Energy off removes the advertising sets of these instances as well, as
it forgets them, and so does Add Extended Advertising Data when it
cannot start one, unless the controller did not answer: the controller
keeps the periodic advertising parameters and data of a set, which an
instance set up on it again would send.

The controller loses its trains when it is closed, and nothing sets
them up again when it is opened, so the instances which were made
periodic with this command are removed then, with Advertising Removed.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  43 +++
 include/net/bluetooth/hci_sync.h |  13 +
 include/net/bluetooth/mgmt.h     |  29 ++
 net/bluetooth/hci_conn.c         |  25 ++
 net/bluetooth/hci_sync.c         | 289 ++++++++++++++-
 net/bluetooth/mgmt.c             | 609 ++++++++++++++++++++++++++++++-
 6 files changed, 985 insertions(+), 23 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index ebe6c8e1e346..02f40a5eb0b5 100644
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
@@ -620,6 +644,7 @@ struct hci_dev {
 	__u8			cur_adv_instance;
 	bool			adv_instance_timeout;
 	struct delayed_work	adv_instance_expire;
+	unsigned int		adv_cmd_queued; /* Add Advertising not answered */
 
 	struct idr		adv_monitors_idr;
 	unsigned int		adv_monitors_cnt;
@@ -2007,6 +2032,24 @@ int hci_remove_remote_oob_data(struct hci_dev *hdev, bdaddr_t *bdaddr,
 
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
index eab827dfa829..09a769f80f56 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -86,6 +86,16 @@ void hci_cmd_sync_cancel_entry(struct hci_dev *hdev,
 bool hci_cmd_sync_dequeue(struct hci_dev *hdev, hci_cmd_sync_work_func_t func,
 			  void *data, hci_cmd_sync_work_destroy_t destroy);
 
+/* The command did not get through: the device is going away, power off or
+ * suspend cancelled it, the wait was interrupted or the controller did not
+ * answer. The operation is aborted.
+ */
+static inline bool hci_cmd_sync_lost(int err)
+{
+	return err == -ENODEV || err == -EHOSTDOWN || err == -EINTR ||
+	       err == -ETIMEDOUT;
+}
+
 int hci_update_eir_sync(struct hci_dev *hdev);
 int hci_update_class_sync(struct hci_dev *hdev);
 
@@ -117,7 +127,10 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u8 data_len, u8 *data, u32 flags, u16 min_interval,
 			   u16 max_interval, u16 sync_interval);
 
+int hci_remove_per_adv_instances_sync(struct hci_dev *hdev);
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
index ece4d8e44713..e27766c1fab1 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1183,6 +1183,23 @@ int hci_update_random_address_sync(struct hci_dev *hdev, bool require_privacy,
 	return 0;
 }
 
+/* The advertising set with handle 0x00 stays that of an instance which is
+ * periodic over MGMT: instance 0x00 is not set up, given data or enabled on
+ * it, and it is not disabled for it. Turning Set Advertising on is refused
+ * meanwhile, and what else uses instance 0x00 (Set Connectable, power on,
+ * resume) leaves the set as it is.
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
 /* Check if the advertising set with handle 0x00 is in use, either by instance
  * 0 or by an instance sharing its advertising set.
  */
@@ -1214,7 +1231,7 @@ int hci_disable_ext_adv_legacy_instance_sync(struct hci_dev *hdev)
 	u8 data[sizeof(*cp) + sizeof(*set) * 1];
 	u8 size;
 
-	if (!hci_ext_adv_handle_0_enabled(hdev))
+	if (hci_adv_set_0_kept(hdev) || !hci_ext_adv_handle_0_enabled(hdev))
 		return 0;
 
 	memset(data, 0, sizeof(data));
@@ -1395,6 +1412,9 @@ static int hci_set_ext_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv = NULL;
 	int err;
 
+	if (!instance && hci_adv_set_0_kept(hdev))
+		return 0;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -1495,6 +1515,9 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv;
 	bool secondary_adv;
 
+	if (!instance && hci_adv_set_0_kept(hdev))
+		return 0;
+
 	/* Updating parameters of an active instance will return a
 	 * Command Disallowed error, so disable it before taking a snapshot.
 	 */
@@ -1657,6 +1680,9 @@ static int hci_set_ext_scan_rsp_data_sync(struct hci_dev *hdev, u8 instance)
 	struct adv_info *adv = NULL;
 	int err;
 
+	if (!instance && hci_adv_set_0_kept(hdev))
+		return 0;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -1750,6 +1776,9 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 	u8 handle = instance;
 	u32 duration = 0;
 
+	if (!instance && hci_adv_set_0_kept(hdev))
+		return 0;
+
 	if (instance > 0) {
 		struct adv_info *adv;
 
@@ -1803,10 +1832,33 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 				     data, HCI_CMD_TIMEOUT);
 }
 
+/* An instance made periodic over MGMT, or marked by the command which is
+ * about to make it so, is not advertised before Add Extended Advertising Data,
+ * which also starts its train.
+ */
+static bool hci_adv_waits_for_data(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+	bool waiting;
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, instance);
+	waiting = adv && adv->pending &&
+		  (hci_adv_per_adv_params_set(adv) || adv->per_adv_cmd);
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
@@ -1968,6 +2020,100 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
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
+	int err, status;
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
+	/* No command gets through if the device is closed or going away. If
+	 * the controller did not answer, the command timer of that command
+	 * cancels the next one as well, whose answer may then be taken for
+	 * that of the one after it.
+	 */
+	if (err == -ENODEV || err == -ETIMEDOUT)
+		return err;
+
+	/* The controller may have enabled the train all the same, if the
+	 * command was cancelled. The caller drops the instance, and nothing
+	 * would disable the train then.
+	 */
+	status = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE,
+				       sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	if (!hci_cmd_sync_lost(status))
+		status = hci_disable_ext_adv_instance_sync(hdev, instance);
+
+	/* The caller sends nothing more then either */
+	if (status == -ENODEV || status == -ETIMEDOUT)
+		return status;
+
+	return err;
+}
+
 /* Checks if periodic advertising data contains a Basic Announcement and if it
  * does generates a Broadcast ID and add Broadcast Announcement.
  */
@@ -2149,9 +2295,14 @@ int hci_enable_advertising_sync(struct hci_dev *hdev)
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
@@ -2253,7 +2404,7 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 {
 	struct adv_info *adv = NULL;
 	u8 handle = instance;
-	bool global = false;
+	bool global = false, train = false;
 	int err;
 
 	if (!ext_adv_capable(hdev))
@@ -2278,6 +2429,7 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 			global = !handle &&
 				 (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
 				  hci_dev_test_flag(hdev, HCI_LE_ADV_0));
+			train = hci_adv_per_adv_params_set(adv);
 		}
 
 		hci_dev_unlock(hdev);
@@ -2287,6 +2439,18 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 			return -EINVAL;
 	}
 
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled. A train set up over MGMT ends with
+	 * its instance; that of a BIG is disabled where the BIG is
+	 * terminated. If the controller refuses to disable it, the result of
+	 * the removal decides: the controller may not have the set any more.
+	 */
+	if (train) {
+		err = hci_disable_per_advertising_sync(hdev, instance);
+		if (hci_cmd_sync_lost(err))
+			return err;
+	}
+
 	if (!global) {
 		err = __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_REMOVE_ADV_SET,
 					       sizeof(handle), &handle, 0,
@@ -2349,6 +2513,15 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 		return -ENOENT;
 	}
 
+	/* An instance made periodic over MGMT is not advertised before Add
+	 * Extended Advertising Data, which also starts its train.
+	 */
+	if (adv->pending &&
+	    (hci_adv_per_adv_params_set(adv) || adv->per_adv_cmd)) {
+		hci_dev_unlock(hdev);
+		return 0;
+	}
+
 	/* A zero timeout means unlimited advertising. As long as there is
 	 * only one instance, duration should be ignored. We still set a timeout
 	 * in case further instances are being added later on.
@@ -2392,6 +2565,68 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* The controller refuses LE Clear Advertising Sets while a set has periodic
+ * advertising enabled. Disable that of the instances which were made periodic
+ * over MGMT: their trains end with them. If the controller refuses that for
+ * an instance, go on: it may not have the set any more, and the result of LE
+ * Clear Advertising Sets, which follows, decides. A command which did not get
+ * through ends this.
+ */
+static int hci_disable_per_adv_instances_sync(struct hci_dev *hdev)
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
+		if (hci_cmd_sync_lost(err))
+			return err;
+	}
+
+	return 0;
+}
+
+/* Remove the instances made periodic over MGMT with their advertising sets.
+ * The controller keeps the periodic advertising data of a set which stays,
+ * and would send it for an instance set up on it again.
+ */
+int hci_remove_per_adv_instances_sync(struct hci_dev *hdev)
+{
+	struct adv_info *adv;
+	u8 ids[U8_MAX];
+	size_t i, n = 0;
+	int err;
+
+	hci_dev_lock(hdev);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (hci_adv_per_adv_params_set(adv) && n < ARRAY_SIZE(ids))
+			ids[n++] = adv->instance;
+	}
+
+	hci_dev_unlock(hdev);
+
+	for (i = 0; i < n; i++) {
+		err = hci_remove_ext_adv_instance_sync(hdev, ids[i], NULL);
+		if (hci_cmd_sync_lost(err))
+			return err;
+	}
+
+	return 0;
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2404,6 +2639,11 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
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
@@ -3036,6 +3276,9 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 
 		/* Call for each tracked instance to be re-enabled */
 		for (i = 0; i < n; i++) {
+			if (hci_adv_waits_for_data(hdev, ids[i]))
+				continue;
+
 			err = hci_enable_ext_advertising_sync(hdev,
 							      ids[i]);
 			if (!err)
@@ -6234,6 +6477,32 @@ static int hci_dev_shutdown(struct hci_dev *hdev)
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
@@ -6306,6 +6575,8 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 		hci_dev_unlock(hdev);
 	}
 
+	hci_remove_per_adv_instances(hdev);
+
 	/* A delayed work whose timer was armed before close would queue
 	 * itself while the workqueue is draining. Disable the connection
 	 * works so that hci_conn_drop() and the timers can no longer queue
@@ -7421,6 +7692,10 @@ static int hci_le_ext_directed_advertising_sync(struct hci_dev *hdev,
 	bdaddr_t random_addr;
 	u8 own_addr_type;
 
+	/* Directed advertising uses the advertising set with handle 0x00 */
+	if (hci_adv_set_0_kept(hdev))
+		return -EBUSY;
+
 	err = hci_update_random_address_sync(hdev, false, conn_use_rpa(conn),
 					     &own_addr_type);
 	if (err)
@@ -7617,7 +7892,7 @@ static int hci_le_create_conn_sync(struct hci_dev *hdev, void *data)
 	bt_dev_dbg(hdev, "conn %p", conn);
 
 	clear_bit(HCI_CONN_SCANNING, conn->flags);
-	conn->state = BT_CONNECT;
+	WRITE_ONCE(conn->state, BT_CONNECT);
 
 	/* If requested to connect as peripheral use directed advertising */
 	if (conn->role == HCI_ROLE_SLAVE) {
@@ -7627,7 +7902,7 @@ static int hci_le_create_conn_sync(struct hci_dev *hdev, void *data)
 		if (hci_dev_test_flag(hdev, HCI_LE_SCAN) &&
 		    hdev->le_scan_type == LE_SCAN_ACTIVE &&
 		    !hci_dev_test_flag(hdev, HCI_LE_SIMULTANEOUS_ROLES)) {
-			conn->state = BT_OPEN;
+			WRITE_ONCE(conn->state, BT_OPEN);
 			hci_abort_conn_sync(hdev, conn,
 					    HCI_ERROR_REJ_LIMITED_RESOURCES);
 			return -EBUSY;
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 107d0b1c3dd2..4c0fa9b1e477 100644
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
+		hci_remove_per_adv_instances_sync(hdev);
+
 		hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
 
 		if (hci_dev_test_flag(hdev, HCI_LE_ADV))
@@ -6750,6 +6756,7 @@ static void set_advertising_complete(struct hci_dev *hdev, void *data, int err)
 	u8 instance;
 	struct adv_info *adv_instance;
 	u8 status = mgmt_status(err);
+	bool val;
 
 	if (err == -ECANCELED || !mgmt_pending_valid(hdev, data))
 		return;
@@ -6760,12 +6767,30 @@ static void set_advertising_complete(struct hci_dev *hdev, void *data, int err)
 		return;
 	}
 
-	/* With extended advertising global advertising (instance 0) has its
-	 * own advertising set so only consider its state, other instances may
-	 * still be enabled.
+	/* A command accepted before advertising was paused may have its turn
+	 * while it is, when the state of the controller does not tell: the
+	 * setting is what the command asked for, and resuming restores it.
+	 * HCI_LE_ADV_0 tells resuming to enable instance 0x00 again. Global
+	 * advertising which came back after Set Advertising off would also
+	 * take the set with handle 0x00 from a periodic instance of MGMT.
 	 */
-	if (ext_adv_capable(hdev) ? hci_dev_test_flag(hdev, HCI_LE_ADV_0) :
-				    hci_dev_test_flag(hdev, HCI_LE_ADV))
+	if (hdev->advertising_paused) {
+		val = !!((struct mgmt_mode *)cmd->param)->val;
+		hdev->advertising_old_state = val;
+
+		if (!val)
+			hci_dev_clear_flag(hdev, HCI_LE_ADV_0);
+	} else {
+		/* With extended advertising global advertising (instance 0)
+		 * has its own advertising set so only consider its state,
+		 * other instances may still be enabled.
+		 */
+		val = ext_adv_capable(hdev) ?
+		      hci_dev_test_flag(hdev, HCI_LE_ADV_0) :
+		      hci_dev_test_flag(hdev, HCI_LE_ADV);
+	}
+
+	if (val)
 		hci_dev_set_flag(hdev, HCI_ADVERTISING);
 	else
 		hci_dev_clear_flag(hdev, HCI_ADVERTISING);
@@ -6910,6 +6935,18 @@ static int set_advertising(struct sock *sk, struct hci_dev *hdev, void *data,
 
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
@@ -9227,6 +9264,20 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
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
@@ -9277,6 +9328,13 @@ static void add_advertising_complete(struct hci_dev *hdev, void *data, int err)
 
 	add_adv_complete(hdev, cmd->sk, cp->instance, err);
 
+	/* Answered or cancelled, and add_adv_complete() has left the
+	 * instance as it stays: see adv_cmd_pending()
+	 */
+	hci_dev_lock(hdev);
+	hdev->adv_cmd_queued--;
+	hci_dev_unlock(hdev);
+
 	mgmt_pending_free(cmd);
 }
 
@@ -9333,7 +9391,7 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9424,6 +9482,8 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 				 add_advertising_complete);
 	if (err < 0)
 		mgmt_pending_free(cmd);
+	else
+		hdev->adv_cmd_queued++;
 
 unlock:
 	hci_dev_unlock(hdev);
@@ -9538,7 +9598,7 @@ static int add_ext_adv_params(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_PARAMS,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9621,6 +9681,12 @@ static int add_ext_adv_params(struct sock *sk, struct hci_dev *hdev,
 	return err;
 }
 
+/* Set in the user_data of Add Extended Advertising Data, next to the instance
+ * to schedule, if the command was accepted behind Add Periodic Advertising
+ * Parameters for its instance
+ */
+#define EXT_ADV_DATA_PERIODIC	BIT(8)
+
 static void add_ext_adv_data_complete(struct hci_dev *hdev, void *data, int err)
 {
 	struct mgmt_pending_cmd *cmd = data;
@@ -9643,23 +9709,74 @@ static void add_ext_adv_data_complete(struct hci_dev *hdev, void *data, int err)
 	mgmt_pending_free(cmd);
 }
 
+/* add_adv_complete() drops the instance which waited for its data when the
+ * start fails. The controller keeps the periodic advertising parameters and
+ * data of its set, which an instance set up on it again would send: remove
+ * the set of a periodic instance with it. Also if a command was cancelled, as
+ * hci_enable_per_adv_instance_sync() goes on then as well, but not if the
+ * device is closed or the controller did not answer.
+ */
+static void add_ext_adv_data_failed(struct hci_dev *hdev, struct sock *sk,
+				    u8 instance, int err)
+{
+	struct adv_info *adv;
+	bool remove;
+
+	if (err == -ENODEV || err == -ETIMEDOUT)
+		return;
+
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, instance);
+	remove = adv && adv->pending && hci_adv_per_adv_params_set(adv);
+	hci_dev_unlock(hdev);
+
+	if (remove)
+		hci_remove_ext_adv_instance_sync(hdev, instance, sk);
+}
+
 static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 {
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_data *cp = cmd->param;
 	u8 instance = PTR_UINT(cmd->user_data);
+	struct adv_info *adv;
+	bool periodic;
 	int err;
 
 	if (ext_adv_capable(hdev)) {
+		/* If Add Periodic Advertising Parameters failed, the instance
+		 * is not started without the train the data was meant for.
+		 * Not adv_periodic(): another such command may be queued by
+		 * now, which would not make this one periodic.
+		 */
+		if (PTR_UINT(cmd->user_data) & EXT_ADV_DATA_PERIODIC) {
+			hci_dev_lock(hdev);
+			adv = hci_find_adv_instance(hdev, cp->instance);
+			periodic = adv && hci_adv_per_adv_params_set(adv);
+			hci_dev_unlock(hdev);
+
+			if (!periodic)
+				return -EINVAL;
+		}
+
 		err = hci_update_adv_data_sync(hdev, cp->instance);
-		if (err)
-			return err;
+		if (!err)
+			err = hci_update_scan_rsp_data_sync(hdev, cp->instance);
+
+		if (!err)
+			err = hci_enable_ext_advertising_sync(hdev,
+							      cp->instance);
+
+		/* Starts the train of a periodic instance */
+		if (!err)
+			err = hci_enable_per_adv_instance_sync(hdev,
+							       cp->instance);
 
-		err = hci_update_scan_rsp_data_sync(hdev, cp->instance);
 		if (err)
-			return err;
+			add_ext_adv_data_failed(hdev, cmd->sk, cp->instance,
+						err);
 
-		return hci_enable_ext_advertising_sync(hdev, cp->instance);
+		return err;
 	}
 
 	return hci_schedule_adv_instance_sync(hdev, instance, true);
@@ -9708,11 +9825,12 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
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
@@ -9768,7 +9886,12 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto clear_new_instance;
 	}
 
-	cmd->user_data = UINT_PTR(schedule_instance);
+	/* Behind Add Periodic Advertising Parameters the data is for a
+	 * periodic instance: see add_ext_adv_data_sync()
+	 */
+	cmd->user_data = UINT_PTR(schedule_instance |
+				  (adv_instance->per_adv_cmd ?
+				   EXT_ADV_DATA_PERIODIC : 0));
 
 	err = hci_cmd_sync_queue(hdev, add_ext_adv_data_sync, cmd,
 				 add_ext_adv_data_complete);
@@ -9788,7 +9911,459 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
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
+	 * Num_Subevents". A single subevent has no interval of its own: the
+	 * controller ignores the value, which still has to be in its range,
+	 * and its response slots are checked against
+	 * Periodic_Advertising_Interval_Max instead.
+	 */
+	if (subevent_interval < 0x06)
+		return false;
+
+	if (cp->num_subevents == 1)
+		subevent_interval = max_interval;
+	else if (cp->num_subevents * subevent_interval > min_interval)
+		return false;
+
+	/* There is at least one response slot. The spacing of a single one
+	 * is ignored as well, and is in its range all the same. The command
+	 * (Core Vol 4 Part E 7.8.61) has no value 0x00 for Num_Response_Slots,
+	 * Response_Slot_Delay or Response_Slot_Spacing: "Periodic Advertising
+	 * without responses" for 0x00 is only in the LE Periodic Advertising
+	 * Sync Established event (7.7.65.14), on the side of a scanner.
+	 */
+	if (!cp->num_response_slots || cp->response_slot_spacing < 0x02)
+		return false;
+
+	/* The response slots follow the subevent packet and end with the
+	 * subevent.
+	 */
+	if (!cp->response_slot_delay || cp->response_slot_delay > 0xfe ||
+	    cp->response_slot_delay >= subevent_interval)
+		return false;
+
+	/* "The Response_Slot_Spacing shall be less than or equal to 10 x
+	 * (Subevent_Interval - Response_Slot_Delay) / Num_Response_Slots"
+	 * (Core Vol 4 Part E 7.8.61), the spacing in units of 0.125 ms, the
+	 * subevent interval and the delay in units of 1.25 ms. Each response
+	 * slot takes one spacing, the last one included, and all of them end
+	 * before the next subevent.
+	 */
+	if (cp->num_response_slots > 1 &&
+	    cp->response_slot_spacing * cp->num_response_slots >
+	    10 * (subevent_interval - cp->response_slot_delay))
+		return false;
+
+	return true;
+}
+
+/* A connection attempt as peripheral, which advertises directed on the set
+ * with handle 0x00 until it ends: BT_CONNECT once it runs and, if queued is
+ * set, also one which hci_connect_le() has queued, in BT_OPEN without a
+ * handle. An incoming connection which is dropped stays in BT_OPEN with its
+ * handle for a while. Requires hdev->lock.
+ */
+static bool le_peripheral_connecting(struct hci_dev *hdev, bool queued)
+{
+	struct hci_conn *conn;
+	bool found = false;
+	u16 state;
+
+	rcu_read_lock();
+
+	list_for_each_entry_rcu(conn, &hdev->conn_hash.list, list) {
+		if (conn->type != LE_LINK || conn->role != HCI_ROLE_SLAVE)
+			continue;
+
+		/* hci_le_create_conn_sync() sets BT_CONNECT without
+		 * hdev->lock: read once, so that the attempt is seen in one
+		 * state or the other
+		 */
+		state = READ_ONCE(conn->state);
+		if (state == BT_CONNECT ||
+		    (queued && state == BT_OPEN &&
+		     HCI_CONN_HANDLE_UNSET(conn->handle))) {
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
+/* Add Advertising, Add Extended Advertising Parameters or Add Extended
+ * Advertising Data is still to set up or enable the instance. The instance is
+ * pending meanwhile, as one which waits for its data, and a periodic one is
+ * not advertised by the step of Add Advertising. The instance is made periodic
+ * once these commands are answered: then it is as they left it.
+ *
+ * Add Advertising is counted on the controller, for any instance, from the
+ * moment it is queued until it is answered or cancelled and add_adv_complete()
+ * has left the instance as it stays, so also while it has left the queue and
+ * runs. An instance can be removed and added again meanwhile, so the count is
+ * not kept on the instance. The other two are searched in the queue: one which
+ * has left the queue leaves the instance as the check of
+ * add_periodic_adv_params_sync() expects it, or advertises it, which that
+ * check refuses.
+ */
+static bool adv_cmd_pending(struct hci_dev *hdev, struct adv_info *adv)
+{
+	struct hci_cmd_sync_work_entry *entry;
+	struct mgmt_pending_cmd *cmd;
+	bool found = hdev->adv_cmd_queued;
+
+	/* The instance is the first field of both commands */
+	BUILD_BUG_ON(offsetof(struct mgmt_cp_add_ext_adv_params, instance) ||
+		     offsetof(struct mgmt_cp_add_ext_adv_data, instance));
+
+	mutex_lock(&hdev->cmd_sync_work_lock);
+
+	list_for_each_entry(entry, &hdev->cmd_sync_work_list, list) {
+		if (found)
+			break;
+
+		if (entry->func != add_ext_adv_params_sync &&
+		    entry->func != add_ext_adv_data_sync)
+			continue;
+
+		cmd = entry->data;
+		found = *(u8 *)cmd->param == adv->instance;
+	}
+
+	mutex_unlock(&hdev->cmd_sync_work_lock);
+
+	return found;
+}
+
+/* Periodic advertising needs an advertising set which uses the extended PDUs
+ * and is neither connectable nor scannable. Its parameters are set before the
+ * instance is advertised: not while its advertising or its train runs. On a
+ * controller with a single advertising set the instance shares the set with
+ * global advertising and directed advertising, and only one of them has it:
+ * not while Set Advertising is on or is being switched, nor while a
+ * connection as peripheral is set up.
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
+	/* On a controller with a single set, the set with handle 0x00 is also
+	 * that of global advertising and of directed advertising, which a
+	 * connection attempt as peripheral uses.
+	 */
+	if (!adv->handle && (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
+			     hci_dev_test_flag(hdev, HCI_LE_ADV_0) ||
+			     le_peripheral_connecting(hdev, false)))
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
+	/* The set has the parameters of a periodic instance, or a new SID.
+	 * Not after a command which did not get through: this one would wait
+	 * for the same.
+	 */
+	if (adv && (!periodic || new_sid != sid) && !hci_cmd_sync_lost(err))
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
+	/* Not while another command for the instance is pending, in either
+	 * order: a command which adds the instance or sets it up, queued
+	 * before this one, is refused here, and one which follows is refused
+	 * by the mark. Other commands queued before this one may still change
+	 * the instance: the check is done again, and the instance made
+	 * periodic, when the turn of this one has come.
+	 */
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	err = per_adv_params_allowed(hdev, adv);
+	if (!err && (adv->per_adv_cmd || adv_cmd_pending(hdev, adv)))
+		err = -EBUSY;
+
+	/* Set Advertising which is being switched on takes the set with
+	 * handle 0x00 when its turn has come. One which follows this command
+	 * is refused.
+	 */
+	if (!err && !adv->handle && pending_find(MGMT_OP_SET_ADVERTISING, hdev))
+		err = -EBUSY;
+
+	/* The same for a connection attempt as peripheral which is queued,
+	 * checked in one pass with one which runs. One which follows this
+	 * command fails, see hci_le_ext_directed_advertising_sync().
+	 */
+	if (!err && !adv->handle && le_peripheral_connecting(hdev, true))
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
@@ -10057,6 +10632,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 	{ mgmt_hci_cmd_sync,       MGMT_HCI_CMD_SYNC_SIZE, HCI_MGMT_VAR_LEN },
 	{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

