Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820976;
	b=Wi26te7qJwqe5bSF6eri8E82HAX5yT9lHQoDzKnh4j/Ftx/I5Dq0Wu5GIaPTYaeg53Jk
	 N3MIbB7GBngcaI0kKC7czh3NNIGdc0cSoLYnKeh/xaqAD4HhqVTGOsp8gN6AE0j2R3zGI
	 30sJpypGSFhmlHxX3Fh/Ln8qfhgO1jNXXa9mkYSOgnfjqhUYJSKQsfzbkc1IkDdweJVaF
	 SGXUZ6zIzNDxAMOAIvMSsEDrw6QBU/kQDQojFfAvzkecIuZqTydZgCC+SKabrjuxJMkt/
	 AGdTyugwBgrJnlk+y5UlLVLDYmzLyktUU109vFvxLxLw52ddlnvYNk1IF4DRUxkTmLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YD6/rRwaG31Lvm78eZTDUygdkWQG3rtOz7A6+HgPH5g=;
	b=KTVKmIm+9+xLZJ/FGEi88wLZsWtFC8cuWM9OT3Jj47UtdROTsVXvTp/9bh8Doss80v4T
	 btcNPvm7AJvGK2H3v8XIbvZ5zOECtbI6tZ96Xv1/FnDAz+iZtIotC5REcM3+SArDMjNAo
	 3/LVslMKlnn2vVM+MTpYpx7AnOF+Rrz7y7bZSp1edIn6KvvWcGyVtqNhbd3TVDjmfODw5
	 wbpAKhGJn0o+mSdwLlla6cLOgHESh5/n3SDs+7ZL8dcvqso0BQVdFk53/ZCLsROj77M+g
	 tTzde1Wa6t2/adq7nM6kyLvEEr+WFOy24RtRJ3tf6xEeBnoq2zUvCVTtwyAQ8hEjCaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upEOqK+s;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E362606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E362606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upEOqK+s
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a35df85cc8so63790f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820973; x=1797425773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YD6/rRwaG31Lvm78eZTDUygdkWQG3rtOz7A6+HgPH5g=;
        b=upEOqK+sOTPNYFp70Bj6nGmjYgPztgIWqlLpNVLyZXTI4Q+s2KPcvSXhWQ2SDhxByW
         lJnSdu0GEfUj9e7JTEQFElZYruQLrnzdV226eB/qb/VYZyeewawIU0O5qaxUE9EFfBV9
         9v6w0inF5Dd/nh5wXFRdnB/XLajFFd6rEpiRPKXtHEmL5DaiIoXdevdCcKjRzxHwCEfc
         SCqIn4OTreHyGzcI32yKFG/mgGSdgrfENhALrpKsPlKWLuUpIftPGcIG61ypyWam/unx
         owkM70OY/scwmQ8oyFbkjyRTVP1p/3B0ufOUtP1zji2XzvPXd4SvoY9ClclZ1jwsyONh
         4KOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820973; x=1797425773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YD6/rRwaG31Lvm78eZTDUygdkWQG3rtOz7A6+HgPH5g=;
        b=tcDRAozp+YgtYTFVjqenh9ZlBHrwss95oUsjztByZWW8C3nsuWzIb2n/wVDyjILrur
         aiNrGFRNyDI2PdTDn73sfbwsMhIlf4izfrmd08IE0nEul/yB8VELMr/sjZMZnCx42CCG
         m3lthfCXkBrPn6t10j6n1ntN74Zl9FqkCdXTQoQfEoTrcrI/UY/TR7coHpmRc+4KIiSe
         3cE896MxzRsV1VEqlpsD5HHebDaUi64nljlTSanKWR9yC2OQ7R3horHm4943tT3kKAwq
         maZdBVGSVf/66qQQB/Gjuw3BjlLT9AG6r08RQGQMbqi15XyKPbGSDC9h6wqXX3LJ81co
         o9kA==
X-Gm-Message-State: AB4q+uHO7GX4MAnONKU7KzamgWA/Yt7Ka0wpRa+hbcsk4A2CADPFB1sn
	ztDoQH4snSy9jLu2IX6LGH/WzCCkplFgYt/CW7aVnYPyjRH9UHbx0YEN5QTtGkFe
X-Gm-Gg: AZFdTZcYzICkEx8JIgx21y0UPA4TmY8tLchZrxTn5WbjmwpZ+o4g2A/idbIApDIpW3Q
	qG6Gdb94Qauq5MOkUgJBhEN/7m8bTRflmKSpUv30fwtTwgPqKx3hGeujq/0jLCVz3ImyqWm4CER
	exCiI9P9ute7UVbSG42O6iUi81uHFDoLuX+utYggPOMDPKV7/c1BoCO3YPDD+vKBqCqPrz0sHQO
	cYq/zQocD5YrnXMPNShp/OcF23PU2Up6e8c2pt/c9C3Lh67gdDO0FIEe03b45WFY9KF1W5dFTN2
	/9QPd+d5SwepEIWxAPSe8y0uP/jhmrLIyv/dj0MzT4TYkyurtbBftpZ4UNMrZKCWo0OCuxOhK9V
	s0NolW3Z6bX1wsv6UHkRQrlNOqvu/XssI0gCiXCZgJLTkvzXj2AkHHc+xBcd4twfLS3RCxZkQZi
	+k6B9xBq4vsKr+M1ilFObLqSHDLgQGb/sgzvyE9fIJgFzCKY7cERszDdYBWcwgvt7aaHKf3evBM
	rFb40+p/B+RKcu1HiqTcTC7BN/DAY5u7uKa3lPwXpRdH/Wg1bVWY3p2W/4fOTr9NlLrtEJU2aSO
	Ia9EzyNdwB2hlJBJF/5igiLouiBP1unqRVDKO7HAo5PwpyI992HK
X-Received: by 2002:a05:6000:2381:b0:4a5:d259:4c57 with SMTP id ffacd0b85a97d-4e0f4a37a25mr2686243f8f.2.1796820972756;
        Wed, 09 Dec 2026 04:56:12 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm6237805f8f.4.2026.12.09.04.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:12 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v7 4/6] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
Date: Wed,  9 Dec 2026 13:55:55 +0100
Message-ID: <20261209125557.602048-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125557.602048-1-rolandschober1968@gmail.com>
References: <20261209125557.602048-1-rolandschober1968@gmail.com>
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
on without it. If the train cannot be enabled, the advertising set is
disabled again, and the train is not enabled if Set Advertising took
the set for global advertising meanwhile. Until then nothing which
enables advertising by itself (Set Advertising off, power on, resuming
after a pause, hci_start_ext_adv_sync(), hci_enable_advertising_sync())
advertises the instance: it would be advertised without its train.
Nor is instance 0x00 advertised on the set of such an instance, which
it shares with instance 1 on a controller with a single advertising
set: Set Connectable would set that set up for instance 0x00, and Add
Extended Advertising Data failed afterwards. For the same reason, and
because the controller refuses most changes to the set of a train:

 - Add Advertising and Add Extended Advertising Parameters are refused
   with Busy for a periodic instance, also that of a BIG, for an
   instance with the mark, and for one whose BIG is queued and not
   created yet. They would make a new instance of it, which the BIG
   then ran on with their timeout. It has to be removed first. Both
   check again when their turn in the queue has come, as a BIG may
   have taken the instance meanwhile, and do not drop the instance
   then.
 - Add Extended Advertising Data refuses scan response data for such
   an instance, and Busy is its answer while global advertising uses
   the advertising set. Its handler does not drop a periodic instance
   when it refuses a command. If the command fails later, the instance
   is dropped as any other.
 - Set Advertising is refused with Busy while a periodic instance,
   also that of a BIG, uses the advertising set with handle 0x00, as
   instance 1 does if the controller has a single advertising set.
   The controller refuses legacy advertising on a set with periodic
   advertising, which Set Advertising answered with Success and the
   setting off. It checks this again when its turn in the queue has
   come.

A train which was set up with this command ends with its instance:
Remove Advertising, for the instance or for all of them, and Set Low
Energy off disable it before the advertising set is removed or the
instance forgotten. The train of a BIG is left to its BIG there, as
before. The controller loses its trains when it is closed, and nothing
sets them up again when it is opened, so the instances which were made
periodic with this command are removed then, with Advertising Removed.

Such an instance and a BIG stay apart. A BIG is refused with -EBUSY
on an instance which this command made periodic, or which has the
mark, and does not remove such an instance when it is cleaned up.
That is the instance it asks for, whatever its advertising SID, the
one it would find by that SID, and for instance 0x00 the one which
uses the advertising set with handle 0x00. A BIG which leaves
the choice of its advertising set to the kernel is not given such an
instance. So far a BIG turned any instance it was given into its own.
It still does so with other instances, and one which waited for Add
Extended Advertising Data no longer waits then: a failure of that
command would drop the instance while the train of the BIG runs on it.

Remove Advertising for all instances is refused with -EBUSY while the
periodic advertising of a BIG is enabled, before anything is disabled.
The controller refuses LE Clear Advertising Sets then, and the trains
which were set up with this command would have been disabled for a
removal which does not happen.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  24 ++
 include/net/bluetooth/hci_sync.h |   4 +
 include/net/bluetooth/mgmt.h     |  29 ++
 net/bluetooth/hci_conn.c         |  15 +
 net/bluetooth/hci_sync.c         | 268 +++++++++++++++++-
 net/bluetooth/mgmt.c             | 469 ++++++++++++++++++++++++++++++-
 6 files changed, 791 insertions(+), 18 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index ebe6c8e1e346..9ea2f6abb6a1 100644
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
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index eab827dfa829..e55dbdef6cc3 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -117,7 +117,11 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u8 data_len, u8 *data, u32 flags, u16 min_interval,
 			   u16 max_interval, u16 sync_interval);
 
+bool hci_per_adv_set_over_mgmt(struct hci_dev *hdev, u8 instance, u8 sid);
+int hci_disable_per_advertising_all_sync(struct hci_dev *hdev, bool mgmt);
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
index efeeb78585c4..6c6d7283777a 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -791,6 +791,12 @@ static int terminate_big_sync(struct hci_dev *hdev, void *data)
 		err = hci_le_terminate_big_sync(hdev, d->big,
 						HCI_ERROR_LOCAL_HOST_TERM);
 
+	/* Not the instance of a train which was set up over MGMT: the BIG
+	 * was refused on it.
+	 */
+	if (hci_per_adv_set_over_mgmt(hdev, d->bis, HCI_SID_INVALID))
+		return err;
+
 	hci_disable_per_advertising_sync(hdev, d->bis);
 	hci_remove_ext_adv_instance_sync(hdev, d->bis, NULL);
 
@@ -1730,6 +1736,15 @@ static int qos_set_bis(struct hci_dev *hdev, struct bt_iso_qos_ext *qos)
 		 */
 		for (bis = 0x01; bis < hdev->le_num_of_adv_sets;
 		     bis++) {
+			struct adv_info *adv;
+
+			/* A BIG is refused on an instance which was made
+			 * periodic over MGMT.
+			 */
+			adv = hci_find_adv_instance(hdev, bis);
+			if (adv && (hci_adv_per_adv_params_set(adv) ||
+				    adv->per_adv_cmd))
+				continue;
 
 			conn = hci_conn_hash_lookup_bis(hdev, BDADDR_ANY, bis);
 			if (!conn)
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index fe61527d31bd..4d02814aeaf7 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1803,10 +1803,49 @@ int hci_enable_ext_advertising_sync(struct hci_dev *hdev, u8 instance)
 				     data, HCI_CMD_TIMEOUT);
 }
 
+/* The instance whose advertising set a command for instance uses. Instance
+ * 0x00 is not in the list: on a controller with a single set its handle
+ * 0x00 is that of instance 1.
+ */
+static struct adv_info *hci_find_adv_set(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+
+	if (instance)
+		return hci_find_adv_instance(hdev, instance);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (!adv->handle)
+			return adv;
+	}
+
+	return NULL;
+}
+
+/* An instance made periodic over MGMT is not advertised before Add Extended
+ * Advertising Data, which also starts its train. Nor is instance 0x00 on its
+ * advertising set.
+ */
+static bool hci_adv_waits_for_data(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+	bool waiting;
+
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_set(hdev, instance);
+	waiting = adv && hci_adv_per_adv_params_set(adv) && adv->pending;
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
@@ -1968,6 +2007,81 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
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
@@ -2032,6 +2146,35 @@ static int hci_adv_bcast_annoucement(struct hci_dev *hdev, u8 instance)
 	return err;
 }
 
+static bool hci_adv_per_adv_over_mgmt(const struct adv_info *adv)
+{
+	return adv && (hci_adv_per_adv_params_set(adv) || adv->per_adv_cmd);
+}
+
+/* A BIG does not take an instance which was made periodic over MGMT, or
+ * which waits for the command that does it: its train would be stopped, and
+ * the instance would belong to both. This is the instance asked for, the one
+ * whose advertising set instance 0x00 would use, or the one with the SID
+ * asked for. Such an instance is not removed with a BIG either.
+ */
+bool hci_per_adv_set_over_mgmt(struct hci_dev *hdev, u8 instance, u8 sid)
+{
+	struct adv_info *adv;
+	bool mgmt;
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_set(hdev, instance);
+	mgmt = hci_adv_per_adv_over_mgmt(adv);
+
+	if (!mgmt && adv && sid != HCI_SID_INVALID && adv->sid != sid)
+		mgmt = hci_adv_per_adv_over_mgmt(hci_find_adv_sid(hdev, sid));
+
+	hci_dev_unlock(hdev);
+
+	return mgmt;
+}
+
 int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 			   u8 data_len, u8 *data, u32 flags, u16 min_interval,
 			   u16 max_interval, u16 sync_interval)
@@ -2041,6 +2184,9 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 	int err;
 	bool added = false;
 
+	if (hci_per_adv_set_over_mgmt(hdev, instance, sid))
+		return -EBUSY;
+
 	hci_disable_per_advertising_sync(hdev, instance);
 
 	if (instance) {
@@ -2061,8 +2207,13 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 				}
 			}
 
-			/* Turn it into periodic advertising */
+			/* Turn it into periodic advertising. It is the
+			 * instance of the BIG from here on, also if it waited
+			 * for Add Extended Advertising Data: a failure of
+			 * that command doesn't remove it.
+			 */
 			adv->periodic = true;
+			adv->pending = false;
 			adv->per_adv_data_len = data_len;
 			if (data)
 				memcpy(adv->per_adv_data, data, data_len);
@@ -2149,9 +2300,13 @@ int hci_enable_advertising_sync(struct hci_dev *hdev)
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
@@ -2253,8 +2408,8 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 {
 	struct adv_info *adv = NULL;
 	u8 handle = instance;
-	bool global = false;
-	int err;
+	bool global = false, train = false;
+	int err, pa_err = 0;
 
 	if (!ext_adv_capable(hdev))
 		return 0;
@@ -2278,6 +2433,7 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 			global = !handle &&
 				 (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
 				  hci_dev_test_flag(hdev, HCI_LE_ADV_0));
+			train = hci_adv_per_adv_params_set(adv);
 		}
 
 		hci_dev_unlock(hdev);
@@ -2287,12 +2443,27 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 			return -EINVAL;
 	}
 
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled. A train set up over MGMT ends with
+	 * its instance; that of a BIG is disabled where the BIG is
+	 * terminated. If disabling it fails, the result of the removal
+	 * decides: the controller may not have the set any more.
+	 */
+	if (train)
+		pa_err = hci_disable_per_advertising_sync(hdev, instance);
+
 	if (!global) {
 		err = __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_REMOVE_ADV_SET,
 					       sizeof(handle), &handle, 0,
 					       HCI_CMD_TIMEOUT, sk);
 		if (err)
 			return err;
+	} else if (pa_err) {
+		/* No removal is sent, so nothing has shown whether periodic
+		 * advertising is still enabled: return the error of disabling
+		 * it, and the instance keeps its periodic_enabled mark.
+		 */
+		return pa_err;
 	}
 
 	/* hci_cc_le_remove_adv_set() removes the instance numbered as the
@@ -2349,6 +2520,14 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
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
@@ -2412,12 +2591,15 @@ static size_t adv_instance_list_copy(struct hci_dev *hdev, u8 *ids)
 }
 
 /* The controller refuses LE Clear Advertising Sets while one of the sets has
- * periodic advertising enabled. An error does not end this: the controller
- * may not have the set any more, and the result of LE Clear Advertising Sets,
- * which follows, decides. No command gets through once the controller is
- * gone: each would only wait for its timeout.
+ * periodic advertising enabled: disable it for all instances, or with mgmt
+ * for those made periodic over MGMT only. The periodic advertising of a BIG
+ * carries its BIGInfo and ends with the BIG, or with the power off. An error
+ * does not end this: the controller may not have the set any more, and the
+ * result of LE Clear Advertising Sets, which follows, decides. No command
+ * gets through once the controller is gone: each would only wait for its
+ * timeout.
  */
-static int hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+int hci_disable_per_advertising_all_sync(struct hci_dev *hdev, bool mgmt)
 {
 	u8 ids[U8_MAX];
 	size_t i, n;
@@ -2429,6 +2611,10 @@ static int hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
 
 	/* Does nothing for an instance without periodic advertising */
 	for (i = 0; i < n; i++) {
+		if (mgmt &&
+		    !hci_per_adv_set_over_mgmt(hdev, ids[i], HCI_SID_INVALID))
+			continue;
+
 		if (hci_disable_per_advertising_sync(hdev, ids[i]) == -ENODEV)
 			return -ENODEV;
 	}
@@ -2488,6 +2674,11 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 	if (err)
 		return err;
 
+	/* The trains set up over MGMT end with their instances */
+	err = hci_disable_per_advertising_all_sync(hdev, true);
+	if (err)
+		return err;
+
 	return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CLEAR_ADV_SETS,
 					0, NULL, 0, HCI_CMD_TIMEOUT, sk);
 }
@@ -2557,12 +2748,41 @@ static int hci_remove_adv_sync(struct hci_dev *hdev, u8 instance,
  *   setting.
  * - force == false: Only instances that have a timeout will be removed.
  */
+/* The periodic advertising of a BIG stays enabled until the BIG is
+ * terminated, see hci_disable_per_advertising_all_sync().
+ */
+static bool hci_big_per_adv_enabled(struct hci_dev *hdev)
+{
+	struct adv_info *adv;
+	bool enabled = false;
+
+	hci_dev_lock(hdev);
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (adv->periodic_enabled &&
+		    !hci_adv_per_adv_params_set(adv)) {
+			enabled = true;
+			break;
+		}
+	}
+
+	hci_dev_unlock(hdev);
+
+	return enabled;
+}
+
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force)
 {
 	u8 next_instance = 0;
 	int err;
 
+	/* The controller would refuse LE Clear Advertising Sets: leave the
+	 * other instances and their periodic advertising as they are.
+	 */
+	if (!instance && hci_big_per_adv_enabled(hdev))
+		return -EBUSY;
+
 	/* Cancel any timeout concerning the removed instance(s). */
 	if (!instance || hdev->cur_adv_instance == instance)
 		cancel_adv_timeout(hdev);
@@ -3101,6 +3321,9 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 
 		/* Call for each tracked instance to be re-enabled */
 		for (i = 0; i < n; i++) {
+			if (hci_adv_waits_for_data(hdev, ids[i]))
+				continue;
+
 			err = hci_enable_ext_advertising_sync(hdev,
 							      ids[i]);
 			if (!err)
@@ -6299,6 +6522,29 @@ static int hci_dev_shutdown(struct hci_dev *hdev)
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
@@ -6371,6 +6617,8 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 		hci_dev_unlock(hdev);
 	}
 
+	hci_remove_per_adv_instances(hdev);
+
 	/* A delayed work whose timer was armed before close would queue
 	 * itself while the workqueue is draining. Disable the connection
 	 * works so that hci_conn_drop() and the timers can no longer queue
@@ -6867,7 +7115,7 @@ static int hci_power_off_sync(struct hci_dev *hdev)
 	 */
 	err = hci_terminate_bigs_sync(hdev);
 	if (!err)
-		err = hci_disable_per_advertising_all_sync(hdev);
+		err = hci_disable_per_advertising_all_sync(hdev, false);
 	if (err)
 		goto out;
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 107d0b1c3dd2..baec685c973d 100644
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
+		hci_disable_per_advertising_all_sync(hdev, true);
+
 		hci_clear_adv_instance_sync(hdev, NULL, 0x00, true);
 
 		if (hci_dev_test_flag(hdev, HCI_LE_ADV))
@@ -6831,10 +6837,31 @@ static void set_advertising_complete(struct hci_dev *hdev, void *data, int err)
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
@@ -6850,6 +6877,16 @@ static int set_adv_sync(struct hci_dev *hdev, void *data)
 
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
@@ -6910,6 +6947,12 @@ static int set_advertising(struct sock *sk, struct hci_dev *hdev, void *data,
 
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
@@ -9227,6 +9270,67 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
 	return !ext_adv_capable(hdev) || !adv->handle;
 }
 
+/* Adding an instance again makes a new instance of it, with the same
+ * advertising set. A periodic instance, also that of a BIG, would lose its
+ * train, which nothing would stop any more, and the controller refuses most
+ * changes to its set: it has to be removed first. The same holds while Add
+ * Periodic Advertising Parameters waits for its turn, which makes the
+ * instance periodic as it was when the command was accepted.
+ */
+static bool adv_periodic(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv = hci_find_adv_instance(hdev, instance);
+
+	return adv && (adv->periodic || adv->per_adv_cmd);
+}
+
+/* A BIG has the instance, or the commands which create it there are queued:
+ * they make the instance periodic when their turn has come, with the
+ * parameters it has then. A BIG on instance 0x00 uses the advertising set of
+ * instance 1 if the controller has a single one.
+ */
+static bool adv_has_big(struct hci_dev *hdev, u8 instance)
+{
+	struct hci_conn *conn;
+	bool shared = hdev->le_num_of_adv_sets == 1 && instance == 1;
+	bool found = false;
+	u8 bis;
+
+	rcu_read_lock();
+
+	list_for_each_entry_rcu(conn, &hdev->conn_hash.list, list) {
+		if (conn->type != BIS_LINK || conn->role != HCI_ROLE_MASTER ||
+		    !test_bit(HCI_CONN_PER_ADV, conn->flags))
+			continue;
+
+		bis = conn->iso_qos.bcast.bis;
+		if (bis == instance || (shared && !bis)) {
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
+/* When the turn of a queued command has come, a BIG may have taken the
+ * instance meanwhile.
+ */
+static bool adv_periodic_sync(struct hci_dev *hdev, u8 instance)
+{
+	struct adv_info *adv;
+	bool periodic;
+
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, instance);
+	periodic = adv && adv->periodic;
+	hci_dev_unlock(hdev);
+
+	return periodic;
+}
+
 static void add_adv_complete(struct hci_dev *hdev, struct sock *sk, u8 instance,
 			     int err)
 {
@@ -9275,7 +9379,11 @@ static void add_advertising_complete(struct hci_dev *hdev, void *data, int err)
 		mgmt_cmd_complete(cmd->sk, cmd->hdev->id, cmd->opcode,
 				  mgmt_status(err), &rp, sizeof(rp));
 
-	add_adv_complete(hdev, cmd->sk, cp->instance, err);
+	/* The command was refused if the instance is periodic by now: it is
+	 * not the instance of this command then, and stays as it is.
+	 */
+	if (!err || !adv_periodic_sync(hdev, cp->instance))
+		add_adv_complete(hdev, cmd->sk, cp->instance, err);
 
 	mgmt_pending_free(cmd);
 }
@@ -9285,6 +9393,9 @@ static int add_advertising_sync(struct hci_dev *hdev, void *data)
 	struct mgmt_pending_cmd *cmd = data;
 	u8 instance = PTR_UINT(cmd->user_data);
 
+	if (adv_periodic_sync(hdev, instance))
+		return -EBUSY;
+
 	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
@@ -9333,7 +9444,8 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance) ||
+	    adv_has_big(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9458,7 +9570,13 @@ static void add_ext_adv_params_complete(struct hci_dev *hdev, void *data,
 	rp.max_adv_data_len = tlv_data_max_len(hdev, flags, true);
 	rp.max_scan_rsp_len = tlv_data_max_len(hdev, flags, false);
 
-	if (err) {
+	if (err && adv->periodic) {
+		/* The command was refused for an instance which a BIG has
+		 * taken meanwhile, and which stays as it is.
+		 */
+		mgmt_cmd_status(cmd->sk, cmd->hdev->id, cmd->opcode,
+				mgmt_status(err));
+	} else if (err) {
 		/* If this advertisement was previously advertising and we
 		 * failed to update it, we signal that it has been removed and
 		 * delete its structure
@@ -9486,6 +9604,9 @@ static int add_ext_adv_params_sync(struct hci_dev *hdev, void *data)
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_params *cp = cmd->param;
 
+	if (adv_periodic_sync(hdev, cp->instance))
+		return -EBUSY;
+
 	return hci_setup_ext_adv_instance_sync(hdev, cp->instance);
 }
 
@@ -9538,7 +9659,8 @@ static int add_ext_adv_params(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (adv_busy(hdev)) {
+	if (adv_busy(hdev) || adv_periodic(hdev, cp->instance) ||
+	    adv_has_big(hdev, cp->instance)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_PARAMS,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
@@ -9648,9 +9770,22 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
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
@@ -9659,7 +9794,14 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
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
@@ -9708,16 +9850,27 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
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
@@ -9788,7 +9941,305 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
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
+	    (adv->periodic && !hci_adv_per_adv_params_set(adv)) ||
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
@@ -10057,6 +10508,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 	{ mgmt_hci_cmd_sync,       MGMT_HCI_CMD_SYNC_SIZE, HCI_MGMT_VAR_LEN },
 	{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ add_periodic_adv_params, MGMT_ADD_PERIODIC_ADV_PARAMS_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
-- 
2.47.3

