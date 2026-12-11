Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981221;
	b=rxozZOBcBbug9uVRxX7urdFDLzXkSRwQZ2NVGtaGDX+BZTQpuxYTcbETLGLAxpF8JdJD
	 RG9H1mzGBoCpjOviIlwi/JPduldVqJDZQie19WtbZjfmlHmzg/HiOeAQ9EaOjrWjSDno4
	 iaC22V9DkcPgDSQ92+T+j5XONkmj/67LCzAkWwRU3eTOdX+cuC6I1qnZTQFmvlArC45re
	 qB4hPIKHUZuib43/e0NK4Z5u0KLumEdrYSwfR++zSnGPyXsWLsCytpxeZHp4nt5Te2d2Y
	 uB+vVjDEll3RAuNH30Bwkt1PxAyydOfT8gHaFMmwi9MyB1tlp0GplgFSQBbk75/DcfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4QtkkOYciFUeb/zMS/9tAvVHceJlKTmQlPv88OHaK1c=;
	b=WL/lRvxb6j4q0EqoMgMjhGn8QUmxhSpvA/l5xozuSXYdhEPr/onRcCbW8BcGpwHgpBTJ
	 ufoj7DqaN4BfpZK1gVDKRP9Ov6oTcAv8jfuo2Rjosrv/vuon0R6AUHRrCFM36CVASN5AU
	 xZ71BldA8eZ6YoAC22WxRCTofZTw5jGnk7oI02b0+zcLC58AY9Qk+sZuFd2iH9wm6D0EX
	 hvqdg8AGL8BSpzVGnzke3cZLaKOvCRATsbUK2KHC0ApDZfFSKyyY7+lKBorV8UEYCFFfr
	 NTvE++t1WcF42n/XQ28KZBgRnYvq+3JULjQ5HwnDRouxjHcl19FivC3XuRndAp92mgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF6h63xv;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385C3606A336
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385C3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rF6h63xv
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2ab0e6f9so231485e9.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981219; x=1797586019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4QtkkOYciFUeb/zMS/9tAvVHceJlKTmQlPv88OHaK1c=;
        b=rF6h63xvaI5yNUH81rRTc5Hb2xU71UxDFctmyFaMLymbJbpRYpKNo8gJFtF8zH4awY
         NQBdLd09EqVMCw0INP1hZgHA+lVXaFD1yFvb/OAmEpvR9LHUmjnrJtiKI//Zn1BZOKVm
         iBhFuz2V/oyDZLL1W+qL9vZXwleuW0fUj8RdFpzK8n+L6gj5N2TPNz/5iksLnfySztkN
         3/p8vmP3hRMUr8sGVfzfnyPt3TF9xOGvJCoaGt1QEEiKre0IwKlbRLEbj6SejLdXMT4R
         lTbvh+N1VOpm5UChvk+tLG7DCMidnGX0WiUEdhGKz+0H407P3Cn8XkiT2AUQx+b9uroC
         t9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981219; x=1797586019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4QtkkOYciFUeb/zMS/9tAvVHceJlKTmQlPv88OHaK1c=;
        b=F+W2DfIQcsXuJRN0xFX2qOWlY5XUp90TDu83UvCsOu4DHhvwNxcldwdcoyLGd476LT
         sDKauKtY0TrPWIpiyaVReOeg1EL+8SM3Ei5DglCqotdMkfOZuGRB7DqvrHjggp6limrr
         aoUbNBZcvPQO4g18fsVwcdFy2v/9cowfD8nQ3d67FDYCIQIbRb4XUyfmcBwN9J49gUQ1
         8d54G2ldTnNiwext6BlEaGJ0Ov+FOOU6NPnUatnyT+nlG5glx/z2R6x8Mi0OHApUOymZ
         qL3ok5py4ebGW9VFTcWSMrbvMHQhw4Gy8HvHuYu192G/zbu9qPYyib1hnDwAYbalyBoI
         WLRg==
X-Gm-Message-State: APuU4Z95SwlJTi32TM/crtUtU8fBpXEMv7EM81oXU4gnB+Feh6VwhuLJ
	Pi2BqIm6eqastWUsN21T3PYEFxidMJSUBGdG1Bn9whQDbPLVcGJxmyCExwz1v9kkDTA=
X-Gm-Gg: AZFdTZcUzX2Lxtt9W8E7tQaly5qsvrpszsiPPlGNFB20tUfjieLzIabkL7Va/8z2rOj
	7huq3+Hrsustvh/dulVux0Iy8UB4PUA3gG5mCBwBvdJJt4xtXjN0Dawhah1PxWKhod52UBplGsY
	vacUmbqsC0QIXpc6zzn0Qp1sefi7cQLHg7pCLmI/cQC1AWSZlrWYdotP1AJ4dS8ZT1WIXMDQHD1
	Pfb08433Fk/DOEtuZGgdSNzYmgyVwitgYREubzTQo2keb3BNhUWmswKjz2Y8zhht76GMvZD6B1N
	D5q1bn5jcKizfpNDhDlrpohvgz4KdR+623jl/SeSWHHgEuM3ei9m686dAUK7D/dQMAMJ9/HOBlM
	+KJZV3aakTpzCrEn4luDp6LV8mgxVC0+KRzSr0DLMmXUEu6xzhxPsg2cOEWQBnbq4cpQtoqZiWR
	stO7p5zSD6G/9jV06BtxWH1lqNN3OosawiAmL07RWL/MRF0wpX9PuSeQ0erR8DJkrADvT6lMKuA
	OybriM00/VpxM9jJcBR/bCBR9SRBOWIDpVjOzqSTmKx2I1MIqD4C/lHu3oVXWLZrqlaexlLRs2N
	dUQtsibIe9IhAN3ceHDxphwzRRsgXAj56HM=
X-Received: by 2002:a05:600c:47c4:b0:4bb:b39d:d447 with SMTP id 5b1f17b1804b1-4bc279ee124mr23830905e9.1.1796981218019;
        Fri, 11 Dec 2026 01:26:58 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm34573635e9.0.2026.12.11.01.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:26:57 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v20 3/5] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
Date: Fri, 11 Dec 2026 10:26:43 +0100
Message-ID: <20261211092645.139008-4-rolandschober1968@gmail.com>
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
 - A controller with a single advertising set is not supported: the
   command is refused with Not Supported. Instance 1 would share the set
   with handle 0x00 with global and directed advertising, which set it
   up for themselves whenever they need it.

The checks for a BIG are done under hdev->lock when the request comes
in, so of two requests the one which comes first stays.

The command is also Busy while another command for the instance is
pending: Add Extended Advertising Parameters or Add Extended Advertising
Data which is queued, and Add Advertising for any instance until it is
answered, as the instance can be removed and added again meanwhile.
Those commands find the instance as it was when they were accepted, and
the step of Add Advertising would not set up an instance which waits to
be made periodic. The commands which follow this one are refused by its
mark, see below. The first limit can be lifted later without a change to
the interface.

The instance has to use the extended advertising PDUs and must be
neither connectable nor scannable. The command is refused with Busy
once the instance has been advertised, also while its advertising is
paused, while its train runs, and while advertising is paused, which
would enable the set again when the pause ends.

An instance with a timeout is refused with Invalid Parameters. When
the timeout ends, the controller stops the advertising of the set only
and goes on with the train, and the instance is dropped: nothing would
stop the train then.

The handler checks this, marks the instance and queues the command. The
instance is checked again and made periodic when the command runs, with
the parameters of the command, and is left as it was if the controller
refuses them, in the host only if a command did not get through. If the
controller was powered off since the command was queued, the command is
rejected and sends nothing. Its extended advertising parameters are set
again then, since they were chosen before the instance was periodic, and
it gets an advertising SID which no other instance has at that time. The
mark is there for the commands which follow before the turn of this one
has come: they would set up the instance again, and it would become
periodic with what they left. The mark names its command: if the
instance was removed and added again meanwhile, the command of the one
before does not make the new one periodic and fails with Invalid
Parameters, and does not take the mark of a later command.

Periodic advertising is enabled by Add Extended Advertising Data, once
the advertising set is enabled, and not here: an instance which is
dropped because a later step fails then has no train which would go on
without it. If the controller refuses to enable the train, the
advertising set is disabled again. No train is started while advertising
is paused, as it is while a connection is set up: Add Extended
Advertising Data is Busy then, and the set of the instance is removed,
as when the start fails.

Nothing more is sent after a command which did not get through, for a
timeout, power off or suspend, or a controller which is being removed:
its answer may still come, and would be taken for that of the next
command. When Add Extended Advertising Data fails so, the set may be
enabled or its train may run: the instance stays, as Advertising Added
announced it, so that its removal removes the set. If that command was
the enable of the set, the set is counted as enabled, so that the
removal disables it first. If it was the enable of the train, the train
is counted as running, and Add Extended Advertising Data does not enable
it again.

Until the train is enabled, and while it is not running after such a
command, nothing which enables advertising by itself, also while the
instance only has the mark (Set Advertising off, power on, resuming
after a pause, hci_start_ext_adv_sync(), hci_enable_advertising_sync())
advertises the instance: it would be advertised without its train. Only
Add Extended Advertising Data starts both again. For the same reason,
and because the controller refuses most changes to the set of a train:

 - Add Advertising and Add Extended Advertising Parameters are refused
   with Busy for an instance which is periodic by this command and for
   an instance with the mark. They would make a new instance of it. It
   has to be removed first.
 - Add Extended Advertising Data refuses scan response data for such an
   instance, and sets its data when its turn has come: Add Periodic
   Advertising Parameters, which may be queued before it, would send the
   data with the parameters. Its handler does not drop a periodic
   instance when it refuses a command. If the command fails later, the
   instance is dropped as any other, a periodic one with its advertising
   set (see below). One which was accepted for a periodic instance, or
   behind this command, fails with Invalid Parameters if this command
   failed and left the instance without periodic parameters, or if the
   instance was removed and added again meanwhile, instead of starting
   an instance without the train its data was meant for. If the
   instance was periodic before, the failed command left its parameters
   as they were, and the train starts with those.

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
cannot start one, unless a command did not get through: the controller
keeps the periodic advertising parameters and data of a set, which an
instance set up on it again would send.

The controller loses its trains when it is closed, and nothing sets
them up again when it is opened, so the instances which were made
periodic with this command are removed then, with Advertising Removed.

A suspend of the host removes them as well, with their trains and
Advertising Removed: a train would go on while the host is suspended,
and the events of a train with responses could wake it. Nothing sets
them up again at resume, as the periodic advertising of a BIG ends with
the BIG when the host is suspended. User space sets the train up again
after the resume if it is still wanted. If a command for that does not
get through, the suspend goes on, as it does when advertising cannot be
paused.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  25 ++
 include/net/bluetooth/hci_sync.h |  13 +
 include/net/bluetooth/mgmt.h     |  29 ++
 net/bluetooth/hci_conn.c         |  25 ++
 net/bluetooth/hci_sync.c         | 257 +++++++++++++-
 net/bluetooth/mgmt.c             | 591 ++++++++++++++++++++++++++++++-
 6 files changed, 920 insertions(+), 20 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index ebe6c8e1e346..ea045fdad6a9 100644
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
index ece4d8e44713..cc50ce61bf63 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1803,10 +1803,42 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 				     data, HCI_CMD_TIMEOUT);
 }
 
+/* An instance made periodic over MGMT, or marked by the command which is
+ * about to make it so, is not advertised before Add Extended Advertising Data,
+ * which also starts its train. Nor is a periodic instance whose train is not
+ * running, as after a command which did not get through: only Add Extended
+ * Advertising Data starts it again.
+ */
+static bool hci_adv_held(const struct adv_info *adv)
+{
+	if (adv->pending)
+		return hci_adv_per_adv_params_set(adv) || adv->per_adv_cmd;
+
+	return hci_adv_per_adv_params_set(adv) && !adv->periodic_enabled;
+}
+
+static bool hci_adv_waits_for_data(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+	bool waiting;
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, instance);
+	waiting = adv && hci_adv_held(adv);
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
@@ -1968,6 +2000,93 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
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
+ * once its advertising set is enabled. If the controller refuses that, the set
+ * is disabled again: the instance is not advertised without its train.
+ *
+ * Nothing more is sent after a command which did not get through: its answer
+ * may still come, and would be taken for that of the next command. If that
+ * command was the enable, the train may run, and is counted as running: the
+ * instance stays, and its removal disables it.
+ */
+int hci_enable_per_adv_instance_sync(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+	bool periodic;
+	int err, status;
+
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, instance);
+	periodic = adv && hci_adv_per_adv_params_set(adv);
+	hci_dev_unlock(hdev);
+
+	if (!periodic)
+		return 0;
+
+	err = hci_enable_per_advertising_sync(hdev, instance);
+	if (!err)
+		return 0;
+
+	if (hci_cmd_sync_lost(err)) {
+		hci_dev_lock(hdev);
+		adv = hci_find_adv_instance(hdev, instance);
+		if (adv)
+			adv->periodic_enabled = true;
+		hci_dev_unlock(hdev);
+
+		return err;
+	}
+
+	status = hci_disable_ext_adv_instance_sync(hdev, instance);
+	if (hci_cmd_sync_lost(status))
+		return status;
+
+	return err;
+}
+
 /* Checks if periodic advertising data contains a Basic Announcement and if it
  * does generates a Broadcast ID and add Broadcast Announcement.
  */
@@ -2149,9 +2268,14 @@ int hci_enable_advertising_sync(struct hci_dev *hdev)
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
@@ -2253,7 +2377,7 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 {
 	struct adv_info *adv = NULL;
 	u8 handle = instance;
-	bool global = false;
+	bool global = false, train = false;
 	int err;
 
 	if (!ext_adv_capable(hdev))
@@ -2278,6 +2402,7 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 			global = !handle &&
 				 (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
 				  hci_dev_test_flag(hdev, HCI_LE_ADV_0));
+			train = hci_adv_per_adv_params_set(adv);
 		}
 
 		hci_dev_unlock(hdev);
@@ -2287,6 +2412,18 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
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
@@ -2349,6 +2486,12 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 		return -ENOENT;
 	}
 
+	/* See hci_adv_held() */
+	if (hci_adv_held(adv)) {
+		hci_dev_unlock(hdev);
+		return 0;
+	}
+
 	/* A zero timeout means unlimited advertising. As long as there is
 	 * only one instance, duration should be ignored. We still set a timeout
 	 * in case further instances are being added later on.
@@ -2392,6 +2535,68 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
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
@@ -2404,6 +2609,11 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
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
@@ -3036,6 +3246,9 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 
 		/* Call for each tracked instance to be re-enabled */
 		for (i = 0; i < n; i++) {
+			if (hci_adv_waits_for_data(hdev, ids[i]))
+				continue;
+
 			err = hci_enable_ext_advertising_sync(hdev,
 							      ids[i]);
 			if (!err)
@@ -6234,6 +6447,32 @@ static int hci_dev_shutdown(struct hci_dev *hdev)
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
@@ -6306,6 +6545,8 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 		hci_dev_unlock(hdev);
 	}
 
+	hci_remove_per_adv_instances(hdev);
+
 	/* A delayed work whose timer was armed before close would queue
 	 * itself while the workqueue is draining. Disable the connection
 	 * works so that hci_conn_drop() and the timers can no longer queue
@@ -7273,6 +7514,14 @@ int hci_suspend_sync(struct hci_dev *hdev)
 	/* Pause other advertisements */
 	hci_pause_advertising_sync(hdev);
 
+	/* A train set up over MGMT would go on while the host is suspended,
+	 * and the events of one with responses could wake it. It ends with
+	 * its instance, as the periodic advertising of a BIG ends with the
+	 * BIG below. The suspend goes on if that fails, as it does when
+	 * advertising is not paused.
+	 */
+	hci_remove_per_adv_instances_sync(hdev);
+
 	/* Suspend monitor filters */
 	hci_suspend_monitor_sync(hdev);
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 107d0b1c3dd2..6810d26d3642 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -130,6 +130,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_MESH_SEND,
 	MGMT_OP_MESH_SEND_CANCEL,
 	MGMT_OP_HCI_CMD_SYNC,
+	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
 };
 
 static const u16 mgmt_events[] = {
@@ -2241,6 +2242,13 @@ static int set_le_sync(struct hci_dev *hdev, void *data)
 	mutex_unlock(&hdev->mgmt_pending_lock);
 
 	if (!val) {
+		/* The instances are forgotten here, and with them which
+		 * advertising sets have a train that was set up over MGMT.
+		 */
+		err = hci_remove_per_adv_instances_sync(hdev);
+		if (hci_cmd_sync_lost(err))
+			return err;
+
 		hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
 
 		if (hci_dev_test_flag(hdev, HCI_LE_ADV))
@@ -9227,6 +9235,20 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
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
@@ -9277,6 +9299,13 @@ static void add_advertising_complete(struct hci_dev *hdev, void *data, int err)
 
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
 
@@ -9333,7 +9362,7 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9424,6 +9453,8 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 				 add_advertising_complete);
 	if (err < 0)
 		mgmt_pending_free(cmd);
+	else
+		hdev->adv_cmd_queued++;
 
 unlock:
 	hci_dev_unlock(hdev);
@@ -9538,7 +9569,7 @@ static int add_ext_adv_params(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_PARAMS,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9621,6 +9652,13 @@ static int add_ext_adv_params(struct sock *sk, struct hci_dev *hdev,
 	return err;
 }
 
+/* Set in the user_data of Add Extended Advertising Data, next to the instance
+ * to schedule, if the command was accepted for a periodic instance, or behind
+ * Add Periodic Advertising Parameters for it: its data is set in the instance
+ * when its turn has come.
+ */
+#define EXT_ADV_DATA_PERIODIC	BIT(8)
+
 static void add_ext_adv_data_complete(struct hci_dev *hdev, void *data, int err)
 {
 	struct mgmt_pending_cmd *cmd = data;
@@ -9643,23 +9681,119 @@ static void add_ext_adv_data_complete(struct hci_dev *hdev, void *data, int err)
 	mgmt_pending_free(cmd);
 }
 
+/* add_adv_complete() drops the instance which waited for its data when the
+ * start fails. The controller keeps the periodic advertising parameters and
+ * data of its set, which an instance set up on it again would send: remove
+ * the set of a periodic instance with it.
+ *
+ * Not after a command which did not get through: its answer may still come,
+ * and would be taken for that of the next command. The set may then be
+ * enabled, or its train run (see hci_enable_per_adv_instance_sync()): the
+ * instance stays, so that removing it, a suspend, power off or Set Low Energy
+ * off remove the set. A later Add Extended Advertising Data for it does not
+ * enable a train counted as running again.
+ */
+static void add_ext_adv_data_failed(struct hci_dev *hdev, struct sock *sk,
+				    u8 instance, int err)
+{
+	struct adv_info *adv;
+	bool remove;
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, instance);
+	remove = adv && adv->pending && hci_adv_per_adv_params_set(adv);
+
+	/* Advertising Added was sent when the command was queued */
+	if (remove && hci_cmd_sync_lost(err)) {
+		remove = false;
+		adv->pending = false;
+	}
+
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
-	int err;
+	unsigned long flags = PTR_UINT(cmd->user_data);
+	struct adv_info *adv;
+	int err = 0;
 
 	if (ext_adv_capable(hdev)) {
-		err = hci_update_adv_data_sync(hdev, cp->instance);
-		if (err)
+		hci_dev_lock(hdev);
+
+		adv = hci_find_adv_instance(hdev, cp->instance);
+
+		/* If Add Periodic Advertising Parameters failed, or the
+		 * instance was removed and set up again, it is not started
+		 * without the train the data was meant for. Not
+		 * adv_periodic(): another such command may be queued by now,
+		 * which would not make this one periodic.
+		 */
+		if ((flags & EXT_ADV_DATA_PERIODIC) &&
+		    !(adv && hci_adv_per_adv_params_set(adv)))
+			err = -EINVAL;
+
+		/* No train is started while advertising is paused */
+		if (!err && adv && hci_adv_per_adv_params_set(adv) &&
+		    hdev->advertising_paused)
+			err = -EBUSY;
+
+		/* The data of a periodic instance is set now: a command
+		 * queued before this one, Add Periodic Advertising Parameters
+		 * among them, would have sent it already.
+		 */
+		if (!err && (flags & EXT_ADV_DATA_PERIODIC))
+			hci_set_adv_instance_data(hdev, cp->instance,
+						  cp->adv_data_len, cp->data,
+						  cp->scan_rsp_len,
+						  cp->data + cp->adv_data_len);
+
+		hci_dev_unlock(hdev);
+
+		/* The set of a periodic instance goes with it */
+		if (err) {
+			add_ext_adv_data_failed(hdev, cmd->sk, cp->instance,
+						err);
 			return err;
+		}
+
+		err = hci_update_adv_data_sync(hdev, cp->instance);
+		if (!err)
+			err = hci_update_scan_rsp_data_sync(hdev, cp->instance);
+
+		if (!err) {
+			err = hci_enable_ext_advertising_sync(hdev,
+							      cp->instance);
+
+			/* The set may be enabled: removing the instance
+			 * disables it before the set is removed.
+			 */
+			if (hci_cmd_sync_lost(err)) {
+				hci_dev_lock(hdev);
+				adv = hci_find_adv_instance(hdev, cp->instance);
+				if (adv)
+					adv->enabled = true;
+				hci_dev_unlock(hdev);
+			}
+		}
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
@@ -9708,20 +9842,33 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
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
 	}
 
-	/* Set the data in the advertising instance */
-	hci_set_adv_instance_data(hdev, cp->instance, cp->adv_data_len,
-				  cp->data, cp->scan_rsp_len,
-				  cp->data + cp->adv_data_len);
+	/* No train is started while advertising is paused */
+	if (adv_periodic(hdev, cp->instance) && hdev->advertising_paused) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_DATA,
+				      MGMT_STATUS_BUSY);
+		goto clear_new_instance;
+	}
+
+	/* Set the data in the advertising instance. That of a periodic
+	 * instance is set when the command has its turn: Add Periodic
+	 * Advertising Parameters, which may be queued before it, would send it
+	 * with the parameters.
+	 */
+	if (!adv_periodic(hdev, cp->instance))
+		hci_set_adv_instance_data(hdev, cp->instance, cp->adv_data_len,
+					  cp->data, cp->scan_rsp_len,
+					  cp->data + cp->adv_data_len);
 
 	/* If using software rotation, determine next instance to use */
 	if (ext_adv_capable(hdev)) {
@@ -9768,7 +9915,13 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto clear_new_instance;
 	}
 
-	cmd->user_data = UINT_PTR(schedule_instance);
+	/* The data of a periodic instance, or of one behind Add Periodic
+	 * Advertising Parameters, is for a periodic instance, and not for one
+	 * set up again under the same number: see add_ext_adv_data_sync()
+	 */
+	cmd->user_data = UINT_PTR(schedule_instance |
+				  (adv_periodic(hdev, cp->instance) ?
+				   EXT_ADV_DATA_PERIODIC : 0));
 
 	err = hci_cmd_sync_queue(hdev, add_ext_adv_data_sync, cmd,
 				 add_ext_adv_data_complete);
@@ -9788,7 +9941,411 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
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
+ * instance is advertised: not while its advertising or its train runs, nor
+ * while advertising is paused, where resuming would enable the set again.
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
+	if (!adv->pending || adv->periodic_enabled || hdev->advertising_paused)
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
+	/* The controller may have been powered off since the command was
+	 * queued: nothing would get through. Rejected, as the command is when
+	 * it comes in then.
+	 */
+	if (!hdev_is_powered(hdev)) {
+		hci_dev_unlock(hdev);
+		return -EPERM;
+	}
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
+	/* A train needs an advertising set of its own: with a single set,
+	 * instance 1 would share the set with handle 0x00 with global and
+	 * directed advertising.
+	 */
+	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev) ||
+	    (cp->num_subevents && !pawr_adv_capable(hdev)) ||
+	    hdev->le_num_of_adv_sets < 2)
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
@@ -10057,6 +10614,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 	{ mgmt_hci_cmd_sync,       MGMT_HCI_CMD_SYNC_SIZE, HCI_MGMT_VAR_LEN },
 	{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

