Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367202;
	b=AJ7Vv3knZmZLTCkK5Y+yqmIRRZGf+tZ9ENgwdxnZSukPNTvSYBwp6FvOkcltFgmDSaz4
	 d86Qq68z2ctCcAa0KHT90HeOCRfdn+EwBYt/KSSUK+sVQNPF9UmEkRbnOT0aKeaa/x4Vq
	 E+b/os9x/4KeBNJlRZOlVP9E4DR/nJtPpeyu4ghar/jO6ElYmWYf2djNpOJAOUf+FwTl2
	 BPu8YAIbVKJuhiuC4Vi8rAKDSjcBJyHKUkeFSCOfFwbi9NxrLlCWcf4CNlMqbJBjmysK4
	 j1QSjqo+A7sDnfHSTd3R4kbmntkZj18bHF8ngkNzEQ7LEl+a/OAPIzu8VuOXtO5cLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+0P1/CP+X+t92WKHJzEZmZai/cFZzRDPdHQcpHhcD8g=;
	b=EtBUdnkVS6+RaKMU1k7xBUFVJFb/ETkv/HupHFBkt90ruyAGkscKfa45htANfhIUJgy9
	 OhrmBDj1EuKF6AJ4XGGTTry5SU36VYgUlKIMaNLGuWLAAUw10QFxBzr9Cjn5LoAsn2JRF
	 ZgpWj3OjbiWcFWblnHzuliC7gzSUYzIcAQNr++TqZWx7VliBvfWKqSJlumhm+yvzyPTMN
	 sQTRvYfBRI4AxPl/NNOhEqeB6nzxRwXvv6YF9wJ+72L2P4XdjAHWntUybtXvf0PzfYOeR
	 juZk+OX+QcaokJlw8rFoczqSu26Ckg99cQHbxBlPm+zyvV2e3I7ZzbmSVGwW51Rg7dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y94LiAl6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B958C606A326
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B958C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y94LiAl6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef4e8f1678so554514f8f.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 02:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367200; x=1798972000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0P1/CP+X+t92WKHJzEZmZai/cFZzRDPdHQcpHhcD8g=;
        b=y94LiAl6rc06CRi9Olq3QZAX6mTihexQjSv9WdZZlrmE1MQqas77gffg7XEi6jVVJQ
         FHg7W2qp0vYm8LyPtZ8qX2ZUiGu3ZiZEHhWZvu/EPK8D/l1UqCRAHx/cwp4j2hjGfDfL
         Jcf+Z9FohE/0DxAwb2/qgnB/KMk7lg+goUKtYiiJ1l1YaIcp5+KF6XNkUtr0V5LpUiZq
         pYTJHZPWTaEJWqbV3/iMsk+4YhQvv4AT0a9XAp1yNx4eEccwH0J49n04XgWgBSR7xl9h
         brryOuXMd2iIjKk/8iFLSzq6l7+M9quMZWpzbPvu7vtir65TJUw/RD45Pv2R+9AjFEGb
         mAAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367200; x=1798972000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+0P1/CP+X+t92WKHJzEZmZai/cFZzRDPdHQcpHhcD8g=;
        b=uchq3E2msWwEq6S75nBh079YONT2hwxEHeXvWC2++Un98Ap7d7N5Jt3H/JHzG2ordq
         EXQLn87pUM25hZjLHR5jXxdTcwLgRu+ICthfo1dxAyuY9eSHcCfMQjWW8Ijhxq/lemsj
         Ot7qeYtUOxHTqCY3smrLOdNoajP+mkfX1tHK/N+75MUU/fmg39ltS0FTJbX/q/hz4/nx
         L74LJ54wnezjQEceZe9j7DsdKpBinTJU2Jilj4fbriT1seyLEomNTIFLr5mVmbPrcrnt
         +Jxkyu2VRGp96esookJnGmnwf6b3pErpYoi96/qif5I1W4Nh/ZyWCCc6UFE9+xqyKncF
         4FFw==
X-Gm-Message-State: AB4q+uGBXxyp+3bXOInzPa+PY0bU/SwDL4YEjOkGg0C2bzwGRKLeQQck
	/18XkSEjZg+gsHuurrKnkzz7y6tfgp8itUPabKYTLzG8a22YIwAUxRNx9Y/ccN8U
X-Gm-Gg: AZFdTZd+LFap++XDz5evLkrPWtiyDilqzd+hNcmxtTqvPLemjD13n6pE5V6Lvrlv/BR
	qu5sSo7qO3hCnQzGkTwEQDXm2JYgQabVyaSUQb8Am5MC9jcqwqTPlYirOXiGjFScoNL7XgxUt8Z
	+HMw1Ir48vN7MsJnZ41WeIkJn7QoSTC2+JSXSjJS2OnXkyd53/NaCBupA1CMoIqXQQehxqViQxK
	5EWOSO7BCUNNr/7r5+zHm7ov2qdjMJEXCtbqciJeDLxRi5Ua2M2Cvo+sMWq31j5yXPUIPNh+PUh
	c7j5EfU24muCBFYMo8ZrpopBCo5kiObVYRpgHVpOECJcNZ4rf+qZuxCAOq21RRdbnapkM7AW2qB
	aaK0Hk0+4FoluqyW5lOkK7S1QKVctq+6z/BMlXwO/BA6EcQpM1nG7YAS15SVXZSOOGMwgPM9Rz7
	bb+XMVr3BtQf0tkFuUxeDaLRQ32LEveO+jDn/t8BWDaJnZpZE6NwLcTLjTF+ARHaa6dMB3a+8bY
	2UxNLjaM/etFkk2FLc0UEB4nIZs30NVDtbWlZ4yfn0np/mE8Oyqs0wDQBKxohe3QISZ1WIVnArM
	icPihrgr/36vN5F+3k062uAbmK6bTx5v8/55uDcQUls7AST+mfZ+ukLJwC8y2bhsscFikSdZzKM
	=
X-Received: by 2002:a5d:59c2:0:b0:4ef:d9c8:f7ae with SMTP id ffacd0b85a97d-4effb6216bfmr26323956f8f.0.1798367199911;
        Sun, 27 Dec 2026 02:26:39 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b387:6e00:9abb:9b4e:2a14:9e95])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm35638844f8f.33.2026.12.27.02.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:26:39 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 6/6] Bluetooth: PA: Add Periodic Advertising with Responses
Date: Sun, 27 Dec 2026 11:26:23 +0100
Message-ID: <20261227102623.3485585-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227102623.3485585-1-rolandschober1968@gmail.com>
References: <20261227102623.3485585-1-rolandschober1968@gmail.com>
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
parameters may change until then. A train without subevents has no
events: recvmsg() fails with -EOPNOTSUPP there, and an event of the
controller for it is dropped. sendmsg() reads the number of subevents
once, after the train has started.

The two LE events are enabled if the controller supports the PAwR
advertiser feature. No other user of the stack creates a train with
subevents, so they are only sent for the train of a PA socket. A
message which does not fit the receive buffer of the socket is dropped.

The data of subevents is checked before it is queued: 1 to 15
subevents which one command takes, each of them a subevent of the train
with its response slots within those of the train, and nothing behind
the last one. What was asked for is not tracked: the controller refuses
data for a subevent it has not requested.

The command is queued with hci_cmd_sync_queue(), as the periodic
advertising data of a train without subevents is, one message of a
socket at a time. The controller wants the data within its lead time, a
few tens of milliseconds before the subevent. Behind a command which
waits for an event, such as LE Create Connection, the data can be late:
the controller refuses it then and the subevent is sent without data, or
takes it for a newer request for the same subevent.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  10 ++
 include/net/bluetooth/hci_sync.h |   5 +-
 include/net/bluetooth/pa.h       |  17 +++
 net/bluetooth/hci_event.c        |  59 ++++++++++
 net/bluetooth/hci_sync.c         |  63 +++++++++--
 net/bluetooth/pa.c               | 183 +++++++++++++++++++++++++++----
 6 files changed, 308 insertions(+), 29 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 068a890ba0ab..97ebe3ee6268 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -982,6 +982,16 @@ static inline int iso_recv(struct hci_dev *hdev, u16 handle,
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
index 29c29c2fef29..0517f88427b0 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -121,7 +121,10 @@ int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
 int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance);
 bool hci_cmd_result_unknown(int err);
 int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
-			    u16 min_interval, u16 max_interval);
+			    struct hci_cp_le_set_per_adv_params_v2 *cp);
+int hci_set_per_adv_subevent_data_sync(struct hci_dev *hdev, u8 instance,
+				       u8 num_subevents, const void *subevents,
+				       u8 len);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
diff --git a/include/net/bluetooth/pa.h b/include/net/bluetooth/pa.h
index 86b693d26404..b7d0ac2739b6 100644
--- a/include/net/bluetooth/pa.h
+++ b/include/net/bluetooth/pa.h
@@ -39,4 +39,21 @@ struct bt_pa_params {
 	__u8	reserved;
 };
 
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
index ba4aa87851df..4c7b0b806c2b 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -29,6 +29,7 @@
 #include <net/bluetooth/bluetooth.h>
 #include <net/bluetooth/hci_core.h>
 #include <net/bluetooth/mgmt.h>
+#include <net/bluetooth/pa.h>
 
 #include "hci_debugfs.h"
 #include "hci_codec.h"
@@ -8223,6 +8224,55 @@ static void hci_le_big_info_adv_report_evt(struct hci_dev *hdev, void *data,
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
@@ -8532,6 +8582,15 @@ static const struct hci_le_ev {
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
index 81933b638141..c03e98027767 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2190,14 +2190,15 @@ static void hci_adv_enable_failed(struct hci_dev *hdev, u8 instance, int err,
 	hci_dev_unlock(hdev);
 }
 
-/* Start the train of a PA socket on @instance, which has been added.
+/* Start the train of a PA socket on @instance, which has been added: with
+ * LE Set Periodic Advertising Parameters [v2] if it has subevents.
  *
  * Periodic advertising is enabled first and starts with the advertising set.
  * Enabled after it, the first advertising packet may not point to the train
  * yet, and a scanner which filters duplicates does not look at a later one.
  */
 int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
-			    u16 min_interval, u16 max_interval)
+			    struct hci_cp_le_set_per_adv_params_v2 *cp)
 {
 	int err;
 
@@ -2205,12 +2206,19 @@ int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
 	if (err)
 		return err;
 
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
 
@@ -2227,6 +2235,41 @@ int hci_start_pa_train_sync(struct hci_dev *hdev, u8 instance,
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
+	return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_SUBEVENT_DATA,
+				     struct_size(cp, subevents, len), cp,
+				     HCI_CMD_TIMEOUT);
+}
+
 static int hci_start_adv_sync(struct hci_dev *hdev, u8 instance)
 {
 	int err;
@@ -5158,6 +5201,12 @@ static int hci_le_set_event_mask_sync(struct hci_dev *hdev)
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
index 3132949a7f46..53f7e1fc8515 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -355,6 +355,7 @@ static int pa_start_sync(struct hci_dev *hdev, void *data)
 {
 	struct sock *sk = data;
 	struct pa_pinfo *pi = pa_pi(sk);
+	struct hci_cp_le_set_per_adv_params_v2 cp = {};
 	struct bt_pa_params params;
 	struct adv_info *adv;
 	int err;
@@ -413,9 +414,15 @@ static int pa_start_sync(struct hci_dev *hdev, void *data)
 
 	hci_dev_clear_flag(hdev, HCI_LE_ADV_0);
 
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
@@ -451,6 +458,42 @@ static void pa_start_complete(struct hci_dev *hdev, void *data, int err)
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
+	 * would never return the message.
+	 */
+	sk = pa_train_sk(hdev);
+	if (!sk || !pa_pi(sk)->has_set || !pa_pi(sk)->params.num_subevents)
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
@@ -463,7 +506,8 @@ static int pa_start(struct sock *sk, struct hci_dev *hdev)
 		goto unlock;
 	}
 
-	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev)) {
+	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev) ||
+	    (pi->params.num_subevents && !pawr_adv_capable(hdev))) {
 		err = -EOPNOTSUPP;
 		goto unlock;
 	}
@@ -682,12 +726,6 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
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
 
@@ -770,7 +808,63 @@ static int pa_data_sync(struct hci_dev *hdev, void *data)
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
+		if (sub->subevent >= params->num_subevents ||
+		    sub->response_slot_start + sub->response_slot_count >
+		    params->num_response_slots)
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
  * one waits until the command of this one was sent, or fails with -EAGAIN
@@ -784,23 +878,35 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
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
 
-	/* The start of the train sets its data, so not before that */
-	if (sk->sk_state != BT_CONNECTED)
+	/* The start of the train sets its data, so not before that. The
+	 * parameters are not changed anymore then.
+	 */
+	if (sk->sk_state != BT_CONNECTED) {
 		err = -ENOTCONN;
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
 
 	if (!err)
 		set_bit(BT_SK_SUSPEND, &bt_sk(sk)->flags);
@@ -819,12 +925,22 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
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
 		err = -ENOTCONN;
 
@@ -838,6 +954,31 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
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
+	int err = 0;
+
+	lock_sock(sk);
+
+	if (sk->sk_state != BT_CONNECTED && sk->sk_state != BT_CLOSED)
+		err = -ENOTCONN;
+	else if (!pa_pi(sk)->params.num_subevents)
+		err = -EOPNOTSUPP;
+
+	release_sock(sk);
+
+	if (err)
+		return err;
+
+	return bt_sock_recvmsg(sock, msg, len, flags);
+}
+
 static int pa_sock_release(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
@@ -922,7 +1063,7 @@ static const struct proto_ops pa_sock_ops = {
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

