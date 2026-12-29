Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577889;
	b=jVR5MK6dlfRWh2IZsECbVxcO9e+/EK3gICEcjGV8cfBsRC8Yy4x7ZEQ71VdfDCqv5Ry7
	 SAI0LJVM4a58B4qP0WJOIqyRmOJZxzSaDFFiWYhmBBjVtUbK6kvEswhzAPBimzBTLlSf6
	 3/b4ugN7uzaN8ajadyHZewJ4koSKvRGuUotRe+aD0tZmvrDbDoHAbCKGXB4zwx6dr/Xn1
	 aj74kvA3aNt/rV5ZDquLt2+zld39zwR68q9KSp5SldKRk7wTgPyu9QYJTfu5O1GqQqZlg
	 Qi2Zd/nG65B5HToM0TeNNXORKE4PMQByfikwCCoZQ4zlqj+lAcWpS9e7DkuzFXiWolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=taaGywd+iHiwsM6/YyS8Cv4y3e7IqwVVMRaScmEBpqQ=;
	b=o52vG2IP2CXcObjfhs9lwKnpTProziFtP2XCrjOBFsmsCRVB5a+goHYk5usUg1QLZ57+
	 jSkKjKlxGIjasmoNK75TNH3fbF83t2lunvFZ9+EbEwcOoXEGhF5DKmKwF62YE0ajSzmGN
	 JBzzmHe34pQ4L/1XIOSUq5tpGUEulpbpbFGSfy07J3/0pkNgNIlkGioY6MF5a8q0i7f8b
	 Mjz8ZFSV2RbgNQT2w6MXMTfWhuEe3bj4mhY8SojDcUcPlF19gF1rP7+eVlW+Afi6HwmZY
	 aVXUAJp6mm6oSkcQFgBWRKe0QOyV1gLBXDrh3iUvQp36BTXYCfMDP8b7nzwXq31KQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvJ+A1px;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41556606A68E
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 20:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41556606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvJ+A1px
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f0a64bf454so281848f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 12:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577888; x=1799182688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taaGywd+iHiwsM6/YyS8Cv4y3e7IqwVVMRaScmEBpqQ=;
        b=mvJ+A1pxWdb4GxAApYoA66n9Jhs1uUOq4i/nifwqoaxLpncoJMVYNvE+lNhuSWlj+z
         p9T0s9BHnqePweDZ6zqgcIBKj22ziyoHK2XanO0IA9jlUPwJKCXjWZSRsZHey+FcUBEt
         X09lYUjJytD/SRXVFJbDNoWe2OZo5TWgE5sun9iQo7r4uQv9xF+HQqhyZD5bBXWrx2KO
         LSXlO6Y7wLGf0QOHuZssbQcIA81L8JVB4ORQYY1C4YIrO7W5I4Uclr64cWJH4Y3EmD11
         GcV31ODkFGFocFZT+gtyYLVGu0+WrG1wFiKnKX0IymUBD/RlZC09xllnHCOrAXrS4WfH
         c/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577888; x=1799182688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=taaGywd+iHiwsM6/YyS8Cv4y3e7IqwVVMRaScmEBpqQ=;
        b=bLSUAXIwkQf0Ha/sASJyhEFk8b3aeKdWv8g43NehoAjwBnmc74BecGU3SPKdLKmrnq
         HrvoEaokYrzL+SU+rtfveDZUwB03L8N31Qgu2/Pe3tFWF45JQan8YZ2zajqCuhMAm9fk
         Mmr5sjpZbfWOWCKiEo5b38xzpagkwiFZoMTR0Rg27XcOJRSNJxlkGXhMT/QYr+VW1Oui
         83W+nSCZPQV1YQ7sKfibdxOOniGUc89bInJzGeu78JSqXbogAtJgbwqFt93m9iSr/pp5
         ArwMk/qVFYxKdoAjvlPmPqHA4x4R2t6Z7kRofDA4FsKRCmAjqLNrwpVLEzYuNArh76G2
         RAXg==
X-Gm-Message-State: AB4q+uGxU5Gon8QJ98z8cqITjdo9Lry8gzU6W5i4kT0cE538zQj/Ksto
	WvrmAMlioApVcoCMsFAc7H4sAm6N76z/g8UqZHpE8Er4nGzcSBA4n2l3rUbJQxey
X-Gm-Gg: AZFdTZfD5hgVPjkMrVCMXiO3gySq1NXnzaWG/YskF2uHxmmj+pGln5l+WVCrbpoqBH9
	nw9oTU+wcvVjJU7eG9WPjJ4hS0aW6Ola6/34SxTJ6fPENf+WOZOfsoWx/CzEA2VyBO6twZIqhaj
	N8oAlDr2hjPmYqDal3VOC9i3aiVYF5YUEy/aSp+ey6CHlvtlzxL+9tdVjU3IF8MMfyu3W/8nMQP
	ekQJL4F4kLTHQE+cP1HhRLW1SUibCbZ6/AQE7Xh0bpZs2qBImdE+0J2g3lK19H+BYvfUOCnK1TQ
	OeDvSu9mI4yB1ZR6XHD+Nh2U3C1QtIpvW7FAXPXLko3JXs3hufLG+SyFjyKBO38k5B4HcGxZR9q
	ytc3j/7Ikr05LYVAa+kLqi/QBJ66/bP4M5N5yosWLUSL1Y268m2jJUmO+ZKk3cr8otjiZ2guSgr
	CAXMmA5FAZ4e3kASSXSHzXvTMPam4Ih58kb31fhn6SB3bkb7V1Yi1UUYJDk8xYcfuFA/eT8KRlf
	8+aN9t9kGcpeo63yNxxfgM/0/bHdPd+Zy6vv9bgOYr9nJmVZ/QmQBB3XQ9anGcE9n3sKCgbmeF6
	u2hxI9UH5OHgI4iirmpMDjCyPHrKLM0DgtqI0o4NHDeINb2W0YzDEWH7Jb34bTDGVGSYVfqrHRM
	=
X-Received: by 2002:a05:600c:1795:b0:4bd:cbd3:1325 with SMTP id 5b1f17b1804b1-4bdcf895aedmr240653255e9.2.1798577887331;
        Tue, 29 Dec 2026 12:58:07 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm764391165e9.15.2026.12.29.12.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:58:06 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 5/6] Bluetooth: PA: Add Periodic Advertising with Responses
Date: Tue, 29 Dec 2026 21:57:52 +0100
Message-ID: <20261229205753.1380167-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229205753.1380167-1-rolandschober1968@gmail.com>
References: <20261229205753.1380167-1-rolandschober1968@gmail.com>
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

With a number of subevents in BT_PA_PARAMS, the train of a PA socket is
Periodic Advertising with Responses (PAwR): the controller has to
support the PAwR advertiser feature, and the train is started with
LE Set Periodic Advertising Parameters [v2]. The controller checks the
parameters of the subevents; only their number is checked before.

Such a train exchanges messages with its controller over the socket:

  recvmsg()   one event of the controller, as its parameters with a
              type in the place of the advertising handle:
              BT_PA_SUBEVENT_DATA_REQ   the controller asks for the data
                                        of a range of subevents
              BT_PA_RESPONSE_REPORT     the responses received in the
                                        response slots of a subevent
  sendmsg()   the data of subevents, as the parameters of LE Set
              Periodic Advertising Subevent Data without the handle

recvmsg() fails with -ENOTCONN until the train has started, since its
parameters may change until then, and an event which the controller sends
before that is dropped: it may ask for subevent data as soon as the train
runs, which is before the socket is connected. After the end of the train
recvmsg() returns the error of the socket first, unless it was read
already; a call during which the train ends may fail with -ENOTCONN, and
the next one returns the error. What the socket has received stays
readable after that, and then recvmsg() fails with -ENOTCONN again, also
if it does not wait. A train without subevents has no events: recvmsg()
fails with -EOPNOTSUPP there, and an event of the controller for it is
dropped. sendmsg() looks at the number of subevents only after the train
has started, when it does not change anymore.

The two LE events are enabled if the controller supports the PAwR
advertiser feature. No other user of the stack creates a train with
subevents, so they are only sent for the train of a PA socket. A
message which does not fit the receive buffer of the socket is dropped.

The data of subevents is checked before it is queued: 1 to 15
subevents which one command takes, each of them a subevent of the train
with its response slots, if it has any, within those of the train, and
nothing behind the last one. What was asked for is not tracked: the
controller refuses data for a subevent it has not requested.

The command is queued with hci_cmd_sync_queue(), as the periodic
advertising data of a train without subevents is, one message of a
socket at a time. The controller wants the data within its lead time, a
few tens of milliseconds before the subevent. Behind a command which
waits for an event, such as LE Create Connection, the data can be late:
the controller refuses it then and the subevent is sent without data, or
takes it for a newer request for the same subevent. The wait can be as
long as a connection attempt, 20 seconds. sendmsg() blocks or fails with
-EAGAIN until the queued message has been sent, so it cannot be replaced
by a newer one.

A refusal is what the controller does with late data, so the command is
sent with __hci_cmd_sync(), which prints no error for it.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  10 ++
 include/net/bluetooth/hci_sync.h |   5 +-
 include/net/bluetooth/pa.h       |  17 +++
 net/bluetooth/hci_event.c        |  59 +++++++++
 net/bluetooth/hci_sync.c         |  74 +++++++++--
 net/bluetooth/pa.c               | 202 +++++++++++++++++++++++++++----
 6 files changed, 337 insertions(+), 30 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 4f176b0ec522..a7e92e847783 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -981,6 +981,16 @@ static inline int iso_recv(struct hci_dev *hdev, u16 handle,
 }
 #endif
 
+#if IS_ENABLED(CONFIG_BT_LE)
+void pa_recv(struct hci_dev *hdev, u8 handle, u8 type, const void *data,
+	     u16 len);
+#else
+static inline void pa_recv(struct hci_dev *hdev, u8 handle, u8 type,
+			   const void *data, u16 len)
+{
+}
+#endif
+
 /* ----- Inquiry cache ----- */
 #define INQUIRY_CACHE_AGE_MAX   (HZ*30)   /* 30 seconds */
 #define INQUIRY_ENTRY_AGE_MAX   (HZ*60)   /* 60 seconds */
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index 59dd9089650b..5f6f259f58f3 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -120,7 +120,10 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
 int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance);
 int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
-			    u16 min_interval, u16 max_interval);
+			    struct hci_cp_le_set_per_adv_params_v2 *cp);
+int hci_set_per_adv_subevent_data_sync(struct hci_dev *hdev, u8 instance,
+				       u8 num_subevents, const void *subevents,
+				       u8 len);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
diff --git a/include/net/bluetooth/pa.h b/include/net/bluetooth/pa.h
index c9e7bc8bcb41..becaf87b3033 100644
--- a/include/net/bluetooth/pa.h
+++ b/include/net/bluetooth/pa.h
@@ -59,4 +59,21 @@ struct bt_pa_params {
  * seconds by default).
  */
 
+/* A train with subevents exchanges messages with its controller. Without
+ * subevents, recvmsg() fails with -EOPNOTSUPP.
+ *
+ * recvmsg() returns one event of the controller, as its parameters with a
+ * type in the place of the advertising handle:
+ */
+#define BT_PA_SUBEVENT_DATA_REQ	0x01	/* subevent_start, subevent_data_count */
+#define BT_PA_RESPONSE_REPORT	0x02	/* subevent, tx_status, num_responses,
+					 * and the responses
+					 */
+
+/* sendmsg() takes the answer to BT_PA_SUBEVENT_DATA_REQ, as the parameters of
+ * LE Set Periodic Advertising Subevent Data without the advertising handle:
+ * num_subevents, and for each of them subevent, response_slot_start,
+ * response_slot_count, data_len and the data.
+ */
+
 #endif /* __PA_H */
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 5191e9ffd983..96650ac3be9d 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -29,6 +29,7 @@
 #include <net/bluetooth/bluetooth.h>
 #include <net/bluetooth/hci_core.h>
 #include <net/bluetooth/mgmt.h>
+#include <net/bluetooth/pa.h>
 
 #include "hci_debugfs.h"
 #include "hci_codec.h"
@@ -8232,6 +8233,55 @@ static void hci_le_big_info_adv_report_evt(struct hci_dev *hdev, void *data,
 	hci_dev_unlock(hdev);
 }
 
+/* The two events of Periodic Advertising with Responses go to the PA socket
+ * which has the train, without their advertising handle.
+ */
+static void hci_le_per_adv_subevent_data_req_evt(struct hci_dev *hdev,
+						 void *data,
+						 struct sk_buff *skb)
+{
+	struct hci_evt_le_per_adv_subevent_data_req *ev = data;
+
+	bt_dev_dbg(hdev, "handle 0x%2.2x start %u count %u", ev->handle,
+		   ev->subevent_start, ev->subevent_data_count);
+
+	pa_recv(hdev, ev->handle, BT_PA_SUBEVENT_DATA_REQ, &ev->subevent_start,
+		sizeof(*ev) - sizeof(ev->handle));
+}
+
+static void hci_le_per_adv_response_report_evt(struct hci_dev *hdev,
+					       void *data, struct sk_buff *skb)
+{
+	struct hci_evt_le_per_adv_response_report *ev = data;
+	struct hci_le_per_adv_response *rsp;
+	unsigned int len = skb->len;
+	u8 i;
+
+	bt_dev_dbg(hdev, "handle 0x%2.2x subevent %u num %u", ev->handle,
+		   ev->subevent, ev->num_responses);
+
+	/* The responses go to user space as they are: check that they are
+	 * all there.
+	 */
+	for (i = 0; i < ev->num_responses; i++) {
+		rsp = hci_le_ev_skb_pull(hdev, skb,
+					 HCI_EVT_LE_PER_ADV_RESPONSE_REPORT,
+					 sizeof(*rsp));
+		if (!rsp)
+			return;
+
+		if (!hci_le_ev_skb_pull(hdev, skb,
+					HCI_EVT_LE_PER_ADV_RESPONSE_REPORT,
+					rsp->data_len))
+			return;
+	}
+
+	len -= skb->len;
+
+	pa_recv(hdev, ev->handle, BT_PA_RESPONSE_REPORT, &ev->subevent,
+		sizeof(*ev) - sizeof(ev->handle) + len);
+}
+
 static void hci_le_read_all_remote_features_evt(struct hci_dev *hdev,
 						void *data, struct sk_buff *skb)
 {
@@ -8541,6 +8591,15 @@ static const struct hci_le_ev {
 		     hci_le_big_info_adv_report_evt,
 		     sizeof(struct hci_evt_le_big_info_adv_report),
 		     HCI_MAX_LE_SUBEVT_PLEN),
+	/* [0x27 = HCI_EVT_LE_PER_ADV_SUBEVENT_DATA_REQ] */
+	HCI_LE_EV(HCI_EVT_LE_PER_ADV_SUBEVENT_DATA_REQ,
+		  hci_le_per_adv_subevent_data_req_evt,
+		  sizeof(struct hci_evt_le_per_adv_subevent_data_req)),
+	/* [0x28 = HCI_EVT_LE_PER_ADV_RESPONSE_REPORT] */
+	HCI_LE_EV_VL(HCI_EVT_LE_PER_ADV_RESPONSE_REPORT,
+		     hci_le_per_adv_response_report_evt,
+		     sizeof(struct hci_evt_le_per_adv_response_report),
+		     HCI_MAX_LE_SUBEVT_PLEN),
 	/* [0x2b = HCI_EVT_LE_ALL_REMOTE_FEATURES_COMPLETE] */
 	HCI_LE_EV_VL(HCI_EVT_LE_ALL_REMOTE_FEATURES_COMPLETE,
 		     hci_le_read_all_remote_features_evt,
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index e369caca04be..f1d67eff2ae0 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2186,7 +2186,8 @@ static void hci_adv_enable_failed(struct hci_dev *hdev, u8 instance, int err,
 	hci_dev_unlock(hdev);
 }
 
-/* Start the train of a PA socket on @instance, which has been added.
+/* Start the train of a PA socket on @instance, which has been added: with
+ * LE Set Periodic Advertising Parameters [v2] if it has subevents.
  *
  * Nothing else advertises by the settings, but an advertising set may be
  * enabled all the same: set 0x00 after Set Advertising was turned off during
@@ -2200,7 +2201,7 @@ static void hci_adv_enable_failed(struct hci_dev *hdev, u8 instance, int err,
  * yet, and a scanner which filters duplicates does not look at a later one.
  */
 int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
-			    u16 min_interval, u16 max_interval)
+			    struct hci_cp_le_set_per_adv_params_v2 *cp)
 {
 	int err;
 
@@ -2221,12 +2222,19 @@ int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
 	if (!pa_train_has_sock(hdev))
 		return -ECANCELED;
 
-	err = hci_set_per_adv_params_sync(hdev, instance, min_interval,
-					  max_interval);
-	if (err)
-		return err;
+	if (cp->num_subevents) {
+		cp->handle = hci_adv_instance_handle(hdev, instance);
 
-	err = hci_set_per_adv_data_sync(hdev, instance);
+		err = __hci_cmd_sync_status(hdev,
+					    HCI_OP_LE_SET_PER_ADV_PARAMS_V2,
+					    sizeof(*cp), cp, HCI_CMD_TIMEOUT);
+	} else {
+		err = hci_set_per_adv_params_sync(hdev, instance,
+						  le16_to_cpu(cp->min_interval),
+						  le16_to_cpu(cp->max_interval));
+		if (!err)
+			err = hci_set_per_adv_data_sync(hdev, instance);
+	}
 	if (err)
 		return err;
 
@@ -2243,6 +2251,52 @@ int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
 	return err;
 }
 
+/* The answer to LE Periodic Advertising Subevent Data Request: the data of
+ * num_subevents subevents of the train of an instance, as entries of struct
+ * hci_le_per_adv_subevent_data, len octets in all.
+ */
+int hci_set_per_adv_subevent_data_sync(struct hci_dev *hdev, u8 instance,
+				       u8 num_subevents, const void *subevents,
+				       u8 len)
+{
+	DEFINE_RAW_FLEX(struct hci_cp_le_set_per_adv_subevent_data, cp,
+			subevents, HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN);
+	struct adv_info *adv;
+	struct sk_buff *skb;
+
+	if (len > HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN)
+		return -EINVAL;
+
+	hci_dev_lock(hdev);
+
+	adv = hci_find_adv_instance(hdev, instance);
+	if (adv)
+		cp->handle = adv->handle;
+
+	hci_dev_unlock(hdev);
+
+	/* The train has ended since the data was queued */
+	if (!adv)
+		return 0;
+
+	cp->num_subevents = num_subevents;
+	memcpy(cp->subevents, subevents, len);
+
+	/* The controller refuses data which is late or which it has not
+	 * asked for. That is no failure of the controller, so the command is
+	 * sent without the error message of __hci_cmd_sync_status().
+	 */
+	skb = __hci_cmd_sync(hdev, HCI_OP_LE_SET_PER_ADV_SUBEVENT_DATA,
+			     struct_size(cp, subevents, len), cp,
+			     HCI_CMD_TIMEOUT);
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
+
+	kfree_skb(skb);
+
+	return 0;
+}
+
 static int hci_start_adv_sync(struct hci_dev *hdev, u8 instance)
 {
 	int err;
@@ -5129,6 +5183,12 @@ static int hci_le_set_event_mask_sync(struct hci_dev *hdev)
 	if (ll_ext_feature_capable(hdev))
 		events[5] |= BIT(2);
 
+	/* Sent for the train of a PA socket which has subevents */
+	if (pawr_adv_capable(hdev)) {
+		events[4] |= 0x40;	/* LE PA Subevent Data Request */
+		events[4] |= 0x80;	/* LE PA Response Report */
+	}
+
 	if (le_cs_capable(hdev)) {
 		/* Channel Sounding events */
 		events[5] |= 0x08;	/* LE CS Read Remote Supported Cap Complete event */
diff --git a/net/bluetooth/pa.c b/net/bluetooth/pa.c
index f680b3bd016a..62cb35ece5d1 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -456,6 +456,7 @@ static int pa_start_sync(struct hci_dev *hdev, void *data)
 {
 	struct sock *sk = data;
 	struct pa_pinfo *pi = pa_pi(sk);
+	struct hci_cp_le_set_per_adv_params_v2 cp = {};
 	struct bt_pa_params params;
 	struct adv_info *adv;
 	int err;
@@ -501,9 +502,15 @@ static int pa_start_sync(struct hci_dev *hdev, void *data)
 
 	hci_dev_unlock(hdev);
 
-	err = hci_start_pa_train_sync(hdev, PA_INSTANCE, params.min_interval,
-				      params.max_interval);
-	return pa_cmd_err(err);
+	cp.min_interval = cpu_to_le16(params.min_interval);
+	cp.max_interval = cpu_to_le16(params.max_interval);
+	cp.num_subevents = params.num_subevents;
+	cp.subevent_interval = params.subevent_interval;
+	cp.response_slot_delay = params.response_slot_delay;
+	cp.response_slot_spacing = params.response_slot_spacing;
+	cp.num_response_slots = params.num_response_slots;
+
+	return pa_cmd_err(hci_start_pa_train_sync(hdev, PA_INSTANCE, &cp));
 }
 
 static void pa_start_complete(struct hci_dev *hdev, void *data, int err)
@@ -539,6 +546,46 @@ static void pa_start_complete(struct hci_dev *hdev, void *data, int err)
 	sock_put(sk);
 }
 
+/* An event of the train on the advertising set handle, for its socket */
+void pa_recv(struct hci_dev *hdev, u8 handle, u8 type, const void *data,
+	     u16 len)
+{
+	struct adv_info *adv;
+	struct sk_buff *skb;
+	struct sock *sk;
+
+	hci_dev_lock(hdev);
+
+	/* Only a train with subevents has events: recvmsg() of another one
+	 * would never return the message. Neither has a train which is being
+	 * started: the controller may ask for subevent data before connect()
+	 * has succeeded, while recvmsg() still fails, and the start may fail
+	 * after that. The socket is connected with hdev->lock held.
+	 */
+	sk = pa_train_sk(hdev);
+	if (!sk || !pa_pi(sk)->has_set || !pa_pi(sk)->params.num_subevents ||
+	    sk->sk_state != BT_CONNECTED)
+		goto unlock;
+
+	adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+	if (!adv || adv->handle != handle)
+		goto unlock;
+
+	skb = bt_skb_alloc(sizeof(type) + len, GFP_KERNEL);
+	if (!skb)
+		goto unlock;
+
+	skb_put_u8(skb, type);
+	skb_put_data(skb, data, len);
+
+	/* Dropped if the socket does not read its messages */
+	if (sock_queue_rcv_skb(sk, skb))
+		kfree_skb(skb);
+
+unlock:
+	hci_dev_unlock(hdev);
+}
+
 static int pa_start(struct sock *sk, struct hci_dev *hdev)
 {
 	struct pa_pinfo *pi = pa_pi(sk);
@@ -551,7 +598,8 @@ static int pa_start(struct sock *sk, struct hci_dev *hdev)
 		goto unlock;
 	}
 
-	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev)) {
+	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev) ||
+	    (pi->params.num_subevents && !pawr_adv_capable(hdev))) {
 		err = -EOPNOTSUPP;
 		goto unlock;
 	}
@@ -806,12 +854,6 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
 			break;
 		}
 
-		/* Periodic Advertising with Responses is not supported */
-		if (params.num_subevents) {
-			err = -EOPNOTSUPP;
-			break;
-		}
-
 		pa_pi(sk)->params = params;
 		break;
 
@@ -894,7 +936,65 @@ static int pa_data_sync(struct hci_dev *hdev, void *data)
 	return hci_set_per_adv_data_sync(hdev, PA_INSTANCE);
 }
 
-/* A message is the periodic advertising data of the train from now on.
+static int pa_subevent_data_sync(struct hci_dev *hdev, void *data)
+{
+	struct sk_buff *skb = data;
+	bool runs;
+
+	hci_dev_lock(hdev);
+	runs = pa_train_runs(skb);
+	hci_dev_unlock(hdev);
+
+	if (!runs)
+		return 0;
+
+	return hci_set_per_adv_subevent_data_sync(hdev, PA_INSTANCE,
+						  skb->data[0], skb->data + 1,
+						  skb->len - 1);
+}
+
+/* The data of subevents, as LE Set Periodic Advertising Subevent Data takes
+ * it after its handle: their number, 1 to 15, and for each of them a struct
+ * hci_le_per_adv_subevent_data. The controller is the one to know which
+ * subevents it has asked for.
+ */
+static bool pa_subevent_data_valid(const struct bt_pa_params *params,
+				   const u8 *data, size_t len)
+{
+	const struct hci_le_per_adv_subevent_data *sub;
+	u8 num;
+
+	if (!len)
+		return false;
+
+	num = *data++;
+	len--;
+
+	if (!num || num > 0x0f)
+		return false;
+
+	while (num--) {
+		sub = (const void *)data;
+
+		if (len < sizeof(*sub) || len - sizeof(*sub) < sub->data_len)
+			return false;
+
+		/* Without response slots the first one says nothing */
+		if (sub->subevent >= params->num_subevents ||
+		    (sub->response_slot_count &&
+		     sub->response_slot_start + sub->response_slot_count >
+		     params->num_response_slots))
+			return false;
+
+		data += sizeof(*sub) + sub->data_len;
+		len -= sizeof(*sub) + sub->data_len;
+	}
+
+	return !len;
+}
+
+/* A message is the periodic advertising data of the train from now on, or
+ * the data of subevents if the train has subevents.
  *
  * One message of a socket at a time is queued for the controller: the next
  * one waits until the command of this one was sent. It fails with -EAGAIN
@@ -908,25 +1008,36 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 {
 	struct sock *sk = sock->sk;
 	struct pa_pinfo *pi = pa_pi(sk);
+	hci_cmd_sync_work_func_t func;
 	struct hci_dev *hdev;
 	struct sk_buff *skb;
+	u8 num_subevents = 0;
+	size_t max;
 	int err;
 
 	if (msg->msg_flags & MSG_OOB)
 		return -EOPNOTSUPP;
 
-	if (len > HCI_MAX_PER_AD_LENGTH)
-		return -EMSGSIZE;
-
 	lock_sock(sk);
 
-	/* The start of the train sets its data, so not before that. After the
-	 * end of the train its reason is given once.
+	/* The start of the train sets its data, so not before that. The
+	 * parameters are not changed anymore then. After the end of the train
+	 * its reason is given once.
 	 */
-	if (sk->sk_state != BT_CONNECTED)
+	if (sk->sk_state != BT_CONNECTED) {
 		err = sock_error(sk) ? : -ENOTCONN;
-	else
-		err = bt_sock_wait_ready(sk, msg->msg_flags);
+	} else {
+		num_subevents = pi->params.num_subevents;
+		if (num_subevents)
+			max = 1 + HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN;
+		else
+			max = HCI_MAX_PER_AD_LENGTH;
+
+		if (len > max)
+			err = -EMSGSIZE;
+		else
+			err = bt_sock_wait_ready(sk, msg->msg_flags);
+	}
 
 	/* The train may have ended during the wait, and its error may have
 	 * been read by another thread.
@@ -951,12 +1062,22 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 		return PTR_ERR(skb);
 	}
 
+	if (num_subevents) {
+		if (!pa_subevent_data_valid(&pi->params, skb->data, skb->len)) {
+			pa_send_destroy(hdev, skb, -EINVAL);
+			return -EINVAL;
+		}
+
+		func = pa_subevent_data_sync;
+	} else {
+		func = pa_data_sync;
+	}
+
 	hci_dev_lock(hdev);
 
 	/* The train may have ended meanwhile */
 	if (pi->train)
-		err = hci_cmd_sync_queue(hdev, pa_data_sync, skb,
-					 pa_send_destroy);
+		err = hci_cmd_sync_queue(hdev, func, skb, pa_send_destroy);
 	else
 		err = sock_error(sk) ? : -ENOTCONN;
 
@@ -970,6 +1091,43 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 	return len;
 }
 
+/* Only the controller of a train with subevents sends events to the socket.
+ * The parameters do not change anymore once the train has started, and what
+ * the socket has received stays readable after the end of the train.
+ */
+static int pa_sock_recvmsg(struct socket *sock, struct msghdr *msg,
+			   size_t len, int flags)
+{
+	struct sock *sk = sock->sk;
+	bool ended;
+	int err = 0;
+
+	lock_sock(sk);
+
+	ended = sk->sk_state == BT_CLOSED;
+
+	if (sk->sk_state != BT_CONNECTED && !ended)
+		err = -ENOTCONN;
+	else if (!pa_pi(sk)->params.num_subevents)
+		err = -EOPNOTSUPP;
+
+	release_sock(sk);
+
+	if (err)
+		return err;
+
+	err = bt_sock_recvmsg(sock, msg, len, flags);
+
+	/* No message comes anymore once the train has ended. A read which
+	 * does not wait fails then as one which waits does, and is not to be
+	 * tried again.
+	 */
+	if (err == -EAGAIN && ended)
+		err = -ENOTCONN;
+
+	return err;
+}
+
 static int pa_sock_release(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
@@ -1060,7 +1218,7 @@ static const struct proto_ops pa_sock_ops = {
 	.accept		= sock_no_accept,
 	.getname	= sock_no_getname,
 	.sendmsg	= pa_sock_sendmsg,
-	.recvmsg	= sock_no_recvmsg,
+	.recvmsg	= pa_sock_recvmsg,
 	.poll		= bt_sock_poll,
 	.ioctl		= bt_sock_ioctl,
 	.mmap		= sock_no_mmap,
-- 
2.47.3

