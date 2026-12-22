Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948456;
	b=FbX/ufEjaaFASmJd5sLlxR0cM2JTanbtvty0RLEOYZpDi7d7VpaK6lE4ZlhEyK+VCKJU
	 pS9bNoO1GU3Pyq277KNWQKbWTxUpK7TODK5NT5/VxYd8UsxWTpBic3gti0zNXB1dppJWh
	 VHj5etAkGnzUvJbROTZY59QssJe4oZsLGchvcaby/IsbFznFPxqsKJ5Uo6wtauExfpf1a
	 UBRRujhmYBrZnX4LTVenIjRdVjP/d5P58UURUUosJ/gNvwxuBfDthCjZm7MD905Gujq95
	 TB0Po9sdkH5OS3UaIdLjhB506xVKsXUBjAxV9B/kq8CdCBzz8fSKBKzGggMbn4D35Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V3IpF1JfONaFdwQokTGx8+6BhT/s1OH2onSwnq1KvMw=;
	b=hJ40YiS5x3IU/E0fN4qLD91Sgf64dUKHfMEOOLcX11fNBdDgWcZrlDHjUDemNuvPdLAi
	 d9NK+c4eCD+FJfap55ZQnzk4Hur9OimbosUn35n8Jx9EEoJyNS5MFoD5URmN1bYLGhsk6
	 0QcVmkx8ooN6ez/QI4w9JKT0a4o3bhRsnhaj+TDoRfpX0Ykf7ettqiIniKQ9g2L8lewAp
	 NMj2d4CT9Iq3EegAyJKN3m121XN1HHiQz79BwJ/xEF3axNGzsiag26/3mn56+i5aKZCey
	 jJhHcnwygSRkasLsy8mV9C81ORTYTf3LzNLj0DreKYbHOlLaIU0JJ5k44x72Mc3mixA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OUr/qv65";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F078C606A33C
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F078C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUr/qv65
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so451535e9.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948454; x=1798553254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3IpF1JfONaFdwQokTGx8+6BhT/s1OH2onSwnq1KvMw=;
        b=OUr/qv65U87k7VzCFRGUvZiVYGKgO89n2woUN39UcCzYNS9kBb/aih2Z6Wk1BNxCvR
         ZqR9YgNPB6xiF7EOzh1BgiC85csoE1NJSfK5xArATLgt71QIWmpceJHLxSbqgak2ePPT
         XPd17S8yrwLBl5w7bIPRjCuw7eANLt3G2DG1oWw5vIDbPUaiSg5VElRSy2hnvFBybsZ8
         l+fW9lkUKjeMIiOiS2ZOIAYpXKJkq6ioCDrlH8DCVmdA+/RlvWjtF2rRQ7OAhHgiWuJG
         j6zP8tvu4EUIKEuMwe8N88Pniz6O2/o5Og5jj8GUCI4Uqqfe2C/42oM7sP/js4adtTt0
         irjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948454; x=1798553254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V3IpF1JfONaFdwQokTGx8+6BhT/s1OH2onSwnq1KvMw=;
        b=DAT2vno1tr1qb/qOOpRz35JB33d+DviuvwcbQhJlW36H0Bcd0wGzeyEJnQr1wY9ySD
         VKbw7V6xMdqH7Hyi2fJIe+DXthcGt6b9WsnriCrsQ6iC3ToAEvXagFXY4e64BUbYMPU/
         vikRpymudmc2iV7tDi0GR4Qudcm/qD+56EPfLGfHQ5psBjssxV63w6XBHSm0mt2GkT3/
         qNY9+KQxwV/cJLH5GBPMiDZT1LeITfD1tD742SImg4oPKf578XgkJp35K4l2JutwR0Gw
         Et0Fug4mGKXX3tt0g9jvKZ9ZBYChkYg65uFe81U1pubZcYivhLnkDgQKMcK8zB5AY9r0
         OWMw==
X-Gm-Message-State: AB4q+uEjDtJ1e6zHDWoeMEeWD+Gb2RmgDitQHnls6o4vNsRELAwf5d4C
	1xTt7yI+QKCDtZKv5DTV/IuD5vOU0puaGlDD1wwMc7qb3vckRU2IJM20YtubC1w0
X-Gm-Gg: AZFdTZdDRsYyZWehvu8vM6SRmZKOzjMPcXWGNn/OMyBEQCwT54oWJI5uZcWZNCM2Emq
	h8zNEewa/ILhOCajKdnmnEtSotwe5r4O6EpOS0+M3wthqoipNuI2tSAIgCx2VvTcsVb8DIMv2Fn
	3RhU5Hxs1MjNIaro0PstEyABbuItcd+p+gLmLHLSh7B8khui/+cVMlnWpG3O8PbJf0uZfG0RoZC
	yCZgXyPUgGsZBQWk1Y7OLwFvr5iW/e/ERe74el7jmZsT36iRMFgfElgwnncGKWDNSsVxA5wb2UF
	Stx2ZpFD0piG0hAvTXGOW6rAxPgZTrxieFAON3LrogjiHTnmBBK8oEpelEyQjtHuj3v6xlH4ZLm
	6XQ1cfEonAPsxB5VtUSHO8IcGUwK8BDhsvyjAbMD9/7WuIjvxk4+xBu1/2Wc26vD/dTw4eSWhud
	Oale0ZUrb/+sS4vQTwGDh6GBxdjic0YirmZ01Vpnlbq/PgbF29nocLZ6/8vqr0esGoxOHAt02Ak
	pJxsL0j38M+Mbl5nlDQ/RpdxPpNUOfNjsF7TaOUkjheNn23jsCfjAlThKCLtNpM9HbO2ZTApV0o
	LtXMkYxMEXRpTMCD/GtSvsVAoOjRLTF/nXqiKTIOmLI+JR/yrtK9uqSDG+AAnlY/4dWxep9OC8M
	=
X-Received: by 2002:a05:600c:a5a4:b0:4bd:bc2e:8baf with SMTP id 5b1f17b1804b1-4bdcf8a4196mr23270035e9.2.1797948454063;
        Tue, 22 Dec 2026 06:07:34 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a5:7b00:6edb:a554:bdbe:1b26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm301629175e9.7.2026.12.22.06.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:07:33 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH 7/7] Bluetooth: PA: Add Periodic Advertising with Responses
Date: Tue, 22 Dec 2026 15:07:18 +0100
Message-ID: <20261222140718.653612-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222140718.653612-1-rolandschober1968@gmail.com>
References: <20261222140718.653612-1-rolandschober1968@gmail.com>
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
advertising data of a train without subevents is. The controller wants
the data within its lead time, a few tens of milliseconds before the
subevent. Behind a command which waits for an event, such as
LE Create Connection, the data can be late: the controller refuses it
then and the subevent is sent without data.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  10 ++
 include/net/bluetooth/hci_sync.h |   5 +
 include/net/bluetooth/pa.h       |  16 ++++
 net/bluetooth/hci_event.c        |  59 ++++++++++++
 net/bluetooth/hci_sync.c         |  66 ++++++++++++++
 net/bluetooth/pa.c               | 151 ++++++++++++++++++++++++++++---
 6 files changed, 296 insertions(+), 11 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index eba40e705b90..9d5f146ca95a 100644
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
index f55458e2f0c8..f8a37763b897 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -119,6 +119,11 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 
 int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
 int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance);
+int hci_start_pawr_sync(struct hci_dev *hdev, u8 instance,
+			struct hci_cp_le_set_per_adv_params_v2 *cp);
+int hci_set_per_adv_subevent_data_sync(struct hci_dev *hdev, u8 instance,
+				       u8 num_subevents, const void *subevents,
+				       u8 len);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
diff --git a/include/net/bluetooth/pa.h b/include/net/bluetooth/pa.h
index 23d88ec64dba..8d87833ea447 100644
--- a/include/net/bluetooth/pa.h
+++ b/include/net/bluetooth/pa.h
@@ -37,4 +37,20 @@ struct bt_pa_params {
 	__u8	num_response_slots;
 };
 
+/* A train with subevents exchanges messages with its controller.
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
index 31cbb4031b91..d5985d5cc2f8 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -29,6 +29,7 @@
 #include <net/bluetooth/bluetooth.h>
 #include <net/bluetooth/hci_core.h>
 #include <net/bluetooth/mgmt.h>
+#include <net/bluetooth/pa.h>
 
 #include "hci_debugfs.h"
 #include "hci_codec.h"
@@ -8213,6 +8214,55 @@ static void hci_le_big_info_adv_report_evt(struct hci_dev *hdev, void *data,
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
@@ -8522,6 +8572,15 @@ static const struct hci_le_ev {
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
index 361a33967383..239a94cefd47 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2124,6 +2124,66 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
 	return err;
 }
 
+/* Start Periodic Advertising with Responses on an instance of the caller:
+ * as hci_start_per_adv_sync() starts periodic advertising, with LE Set
+ * Periodic Advertising Parameters [v2], which gets its handle here, and
+ * without periodic advertising data: the subevents of the train get theirs
+ * with hci_set_per_adv_subevent_data_sync().
+ */
+int hci_start_pawr_sync(struct hci_dev *hdev, u8 instance,
+			struct hci_cp_le_set_per_adv_params_v2 *cp)
+{
+	int err;
+
+	err = hci_start_ext_adv_sync(hdev, instance);
+	if (err)
+		return err;
+
+	cp->handle = hci_adv_instance_handle(hdev, instance);
+
+	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_PARAMS_V2,
+				    sizeof(*cp), cp, HCI_CMD_TIMEOUT);
+	if (err)
+		return err;
+
+	return hci_enable_per_advertising_sync(hdev, instance);
+}
+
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
@@ -5043,6 +5103,12 @@ static int hci_le_set_event_mask_sync(struct hci_dev *hdev)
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
index 7253ad688c00..e387d9804699 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -108,6 +108,20 @@ static int pa_start_sync(struct hci_dev *hdev, void *data)
 
 	hci_dev_unlock(hdev);
 
+	if (params.num_subevents) {
+		struct hci_cp_le_set_per_adv_params_v2 cp = {
+			.min_interval = cpu_to_le16(params.min_interval),
+			.max_interval = cpu_to_le16(params.max_interval),
+			.num_subevents = params.num_subevents,
+			.subevent_interval = params.subevent_interval,
+			.response_slot_delay = params.response_slot_delay,
+			.response_slot_spacing = params.response_slot_spacing,
+			.num_response_slots = params.num_response_slots,
+		};
+
+		return hci_start_pawr_sync(hdev, PA_INSTANCE, &cp);
+	}
+
 	return hci_start_per_adv_sync(hdev, PA_INSTANCE, sid, 0, NULL,
 				      MGMT_ADV_FLAG_SEC_1M,
 				      params.min_interval,
@@ -197,6 +211,45 @@ static void pa_disconn_cfm(struct hci_conn *hcon, __u8 reason)
 	pa_conn_del(hcon, bt_to_errno(reason));
 }
 
+/* An event of the train on the advertising set handle, for its socket */
+void pa_recv(struct hci_dev *hdev, u8 handle, u8 type, const void *data,
+	     u16 len)
+{
+	struct hci_conn *hcon;
+	struct adv_info *adv;
+	struct sk_buff *skb;
+	struct sock *sk;
+
+	hci_dev_lock(hdev);
+
+	if (!hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		goto unlock;
+
+	adv = hci_find_adv_instance(hdev, PA_INSTANCE);
+	if (!adv || adv->handle != handle)
+		goto unlock;
+
+	hcon = hci_conn_hash_lookup_role(hdev, PA_LINK, HCI_ROLE_MASTER,
+					 BDADDR_ANY);
+	sk = hcon ? hcon->pa_data : NULL;
+	if (!sk)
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
 /* Set Low Energy off ends the train of a controller. It forgets the
  * advertising instances and leaves their sets to the controller, so the
  * set of the train is removed here, before that.
@@ -263,7 +316,8 @@ static int pa_start(struct sock *sk, struct hci_dev *hdev)
 	}
 
 	if (!hci_dev_test_flag(hdev, HCI_LE_ENABLED) ||
-	    !ext_adv_capable(hdev) || !per_adv_capable(hdev)) {
+	    !ext_adv_capable(hdev) || !per_adv_capable(hdev) ||
+	    (pi->params.num_subevents && !pawr_adv_capable(hdev))) {
 		err = -EOPNOTSUPP;
 		goto unlock;
 	}
@@ -453,9 +507,12 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
 			break;
 		}
 
-		/* Periodic Advertising with Responses is not supported */
-		if (params.num_subevents) {
-			err = -EOPNOTSUPP;
+		/* The controller checks the parameters of the subevents.
+		 * Their number is checked here, as data for a subevent is
+		 * checked against it.
+		 */
+		if (params.num_subevents > 0x80) {
+			err = -EINVAL;
 			break;
 		}
 
@@ -515,21 +572,70 @@ static int pa_data_sync(struct hci_dev *hdev, void *data)
 	return hci_set_per_adv_data_sync(hdev, PA_INSTANCE);
 }
 
-/* A message is the periodic advertising data of the train from now on */
+static int pa_subevent_data_sync(struct hci_dev *hdev, void *data)
+{
+	struct sk_buff *skb = data;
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
+ */
 static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 			   size_t len)
 {
+	struct bt_pa_params *params = &pa_pi(sock->sk)->params;
 	struct sock *sk = sock->sk;
+	hci_cmd_sync_work_func_t func;
 	struct hci_dev *hdev;
 	struct sk_buff *skb;
+	size_t max;
 	int err;
 
 	if (msg->msg_flags & MSG_OOB)
 		return -EOPNOTSUPP;
 
-	if (len > HCI_MAX_PER_AD_LENGTH)
-		return -EMSGSIZE;
-
 	/* The start of the train sets its data, so not before that */
 	lock_sock(sk);
 	hdev = sk->sk_state == BT_CONNECTED ? pa_pi(sk)->hdev : NULL;
@@ -538,6 +644,18 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 	if (!hdev)
 		return -ENOTCONN;
 
+	/* The parameters are not changed anymore once connect() was called */
+	if (params->num_subevents) {
+		func = pa_subevent_data_sync;
+		max = 1 + HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN;
+	} else {
+		func = pa_data_sync;
+		max = HCI_MAX_PER_AD_LENGTH;
+	}
+
+	if (len > max)
+		return -EMSGSIZE;
+
 	/* Counted against the send buffer of the socket until its command
 	 * was sent, which limits what a socket can queue.
 	 */
@@ -545,12 +663,17 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 	if (IS_ERR(skb))
 		return PTR_ERR(skb);
 
+	if (params->num_subevents &&
+	    !pa_subevent_data_valid(params, skb->data, skb->len)) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
+
 	hci_dev_lock(hdev);
 
 	/* The train may have ended meanwhile */
 	if (pa_pi(sk)->hcon)
-		err = hci_cmd_sync_queue(hdev, pa_data_sync, skb,
-					 pa_send_destroy);
+		err = hci_cmd_sync_queue(hdev, func, skb, pa_send_destroy);
 	else
 		err = -ENOTCONN;
 
@@ -608,6 +731,11 @@ static int pa_sock_release(struct socket *sock)
 	return 0;
 }
 
+static void pa_sock_destruct(struct sock *sk)
+{
+	skb_queue_purge(&sk->sk_receive_queue);
+}
+
 static struct proto pa_proto = {
 	.name		= "PA",
 	.owner		= THIS_MODULE,
@@ -630,6 +758,7 @@ static int pa_sock_create(struct net *net, struct socket *sock, int protocol,
 	if (!sk)
 		return -ENOMEM;
 
+	sk->sk_destruct = pa_sock_destruct;
 	sk->sk_sndtimeo = PA_CONN_TIMEOUT;
 
 	pa_pi(sk)->src_type = BDADDR_LE_PUBLIC;
@@ -650,7 +779,7 @@ static const struct proto_ops pa_sock_ops = {
 	.accept		= sock_no_accept,
 	.getname	= sock_no_getname,
 	.sendmsg	= pa_sock_sendmsg,
-	.recvmsg	= sock_no_recvmsg,
+	.recvmsg	= bt_sock_recvmsg,
 	.poll		= bt_sock_poll,
 	.ioctl		= bt_sock_ioctl,
 	.mmap		= sock_no_mmap,
-- 
2.47.3

