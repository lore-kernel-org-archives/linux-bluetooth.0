Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029634;
	b=VNB2mOtbw7NtIlGWxWehCGJDQ2p7R85Wnygz4L/gJHbJxInKgQuakHSoVOcmjOQuaiwe
	 AyQKMvQkoealWRW2OET8ZYeBzbtXK3+it73JNBCKhTUpnI37UsBy/y7Dled1IcClEtxP4
	 5XRr0t89eyJ8av8XX8nZE6SvE/s49NRG0rvNxV7bv4GH29zI+f2pBrnEAsl77Y09H8L9B
	 4e9ogGMFk7q6j3bA73rI2AYY6lfEViuF6g4nGFeMfiT5VTbDu53GShp4iszSQx1X8i3Lr
	 QXo9sqYHKR8zbcgUCkWD+B/Haspeq+t2Oj8c7/+m4oh83f/TgKRjxiV49+NyfnZzdVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VW8rigcGaNX4cH0bgHu9Nc5pNOCKDHxxkyKU2lWv9M0=;
	b=r2dnQdbEtSj02ftn8hbWSsE2WiR/e7qePZXMKvLjBDg9CRRrawZMECB/xmFY6zd8MYGF
	 ONqa7EbLePvXhDXuMV6Nq0njDfMq1hEIJJSjmf34ZXRuYZXxU6KirPAG1IYn0/TpXMB2S
	 ZJHO8fVzG40/qMpO5B5OF/qeg07oDZ43a/T5i96q9drqRbNXlAzizwgh+jqxb8YxEbVSM
	 0kdx9fhkFaT60HJJVpgIagJOmDhEjAn7xjdMZixD2e8nIZ5K/gNHrmhJYcCYQUQGN2x4d
	 FDvZh8FlUAc/ZG7bHkNwAyO5nl7VOQDZT6PmMtEB6NelQFxfeA7ggSShLCtPDr3NA4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDlJpDDx;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4D9606A680
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4D9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDlJpDDx
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13c9092d2so85538f8f.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 04:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029632; x=1798634432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VW8rigcGaNX4cH0bgHu9Nc5pNOCKDHxxkyKU2lWv9M0=;
        b=aDlJpDDxAzNSVLjc7UYUMLPqVDE6ftlL3NwrKct7BnENayokF8SGVTTa+mgl6//wB7
         yclk86HxrRUIFq4/QFrUN3rZBV8Y60rLb9e8aJE7AEYjfeEaBVQ5f4bcInTTbG+IqPfd
         ZsvpYRlzrRDtHq97bstkJ/c8uFldCKUhXRUoaS96MvG43IFTITvZPYmRCYhV8LOyKe1O
         6nwdsPXVIU4DfvWe+yXe2DSAYGXNkB9L5cfNrW7J3X99FesFzYzF9XKxGn7YABZUFuQS
         vxf1v1e0wymjjffsV8Dd2UR2NEami37ZRKcr/qcaIkH4O6/Np7AqQdRer56ie6I99XTn
         CAAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029632; x=1798634432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VW8rigcGaNX4cH0bgHu9Nc5pNOCKDHxxkyKU2lWv9M0=;
        b=l/g59bUXp84ssLeWow1ut7SbEYrsyU8GLoL1a4xKvNCvO41jfwwtJClTabj2rp65pZ
         xm8lSyDE7RA/BC6yBDZuvp/eXP/FRZwspUPWX8kkxBg/nPaNv8UUQLUlYGksmLt6ehTb
         lqGmEqj8Qdukr2YvFtX0jH9I8hVaPgj0aF6CycEPkbLAqpt6kJs0mdTQKxep5TDv9caV
         5fbZnJwE86XpOYefWGgmv3ox1BD18oh+mbCJspr01vcwkh6xfLX8BkMFdeF2DK/Eiole
         xVtmfG3JdGWmSt/RhKDrJ+HBkuxyKdF2me0+fNbBElAivQfbRxZXatrpn/koCFMGQPlN
         RYww==
X-Gm-Message-State: AB4q+uEG9cD+J9Bt4piMXiybPlx4RpZ4bm5dy9kL91LCoeeKdklHvMgn
	nxLSWfsivHT6/02pskifLPix50NB3hunSscvGERuOFzBFCZP4wjKb3HiM86P3/7k
X-Gm-Gg: AZFdTZfS0Ob2RG6EANLu2UU6C6d+Ck5u7yKRmO4grCZ86DM45XVwpkaPY5/W/J++HPO
	1IDe+3gtOlR9td9C5IeeG/ONY4vctC1f7ifjJM1ks2H2VVVNK+fZNmTlYnQxTYcNJ34Rn1bs2+4
	ZTPdB0BB1tukh9Eu77igMGvEfp3Dzl19dudU6LTlqI8Bs3YV73v1NNxqBu8Qno3+c5xLXXUpUnM
	aa0hzMN01YZdOYzbE7gmVjy3TMeC+dnw7Ai8AWMaWhtxUuUg3jBka7maBfFBCA+xD9cxSxmnh1C
	3zoK1CwcqXU2aK6ryFdf7+RvYC1uf9nJetm1OboA4TA0NpsK/qYtNno+DHrrlmytvasBB5QyNrK
	TAvdM2Mi/Rb2s0kDeD1dcvV/iXvuGkcCBk1FqGjNSvJmTEYdMI6JcMG2swsRB/w4hK0D5FgAJdc
	DDhSWFbIHQ/DfL3+zBzYSeHrRXD1OCe40m9vy0FxXUek9P0RnuJvMqBvdx1iKz0H1wmdDm75Zmq
	ob+rrINlPv19OsCaIeycAIECusJb95PdiiZn8esejyQCJsA/msbqt/Vf7DWGCnSu4Bz6ET1VCVx
	/wu2CiWa8mWtaYp7AqGYQ5gx9N3VjkyegEbCO6zW25FDXzouDCQs4GUF6XWT8qfT2yMG4CGp+/4
	=
X-Received: by 2002:a05:6000:2506:b0:4f0:5c4f:31ba with SMTP id ffacd0b85a97d-4f05c4f3380mr10792405f8f.1.1798029631573;
        Wed, 23 Dec 2026 04:40:31 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:c900:ec0f:ed9a:49d5:69e7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm5732930f8f.0.2026.12.23.04.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:40:31 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v2 6/6] Bluetooth: PA: Add Periodic Advertising with Responses
Date: Wed, 23 Dec 2026 13:40:20 +0100
Message-ID: <20261223124020.355308-7-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223124020.355308-1-rolandschober1968@gmail.com>
References: <20261223124020.355308-1-rolandschober1968@gmail.com>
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

A train without subevents has no events: recvmsg() fails with
-EOPNOTSUPP there, as before this patch. sendmsg() reads the number of
subevents once, after the train has started.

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
the controller refuses it then and the subevent is sent without data.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |  10 ++
 include/net/bluetooth/hci_sync.h |   5 +
 include/net/bluetooth/pa.h       |  17 +++
 net/bluetooth/hci_event.c        |  59 +++++++++++
 net/bluetooth/hci_sync.c         |  66 ++++++++++++
 net/bluetooth/pa.c               | 173 +++++++++++++++++++++++++++----
 6 files changed, 312 insertions(+), 18 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 00f310265bcf..ae2146264f10 100644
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
index 60b8ea06bb50..bb616ee81a97 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -29,6 +29,7 @@
 #include <net/bluetooth/bluetooth.h>
 #include <net/bluetooth/hci_core.h>
 #include <net/bluetooth/mgmt.h>
+#include <net/bluetooth/pa.h>
 
 #include "hci_debugfs.h"
 #include "hci_codec.h"
@@ -8218,6 +8219,55 @@ static void hci_le_big_info_adv_report_evt(struct hci_dev *hdev, void *data,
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
@@ -8527,6 +8577,15 @@ static const struct hci_le_ev {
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
index ea7a2153254e..8d17fa1256a5 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2126,6 +2126,66 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 sid,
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
@@ -5054,6 +5114,12 @@ static int hci_le_set_event_mask_sync(struct hci_dev *hdev)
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
index 124348535d79..5cc024b905ff 100644
--- a/net/bluetooth/pa.c
+++ b/net/bluetooth/pa.c
@@ -277,6 +277,20 @@ static int pa_start_sync(struct hci_dev *hdev, void *data)
 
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
 	return hci_start_per_adv_sync(hdev, PA_INSTANCE, pi->sid, 0, NULL,
 				      MGMT_ADV_FLAG_SEC_1M,
 				      params.min_interval,
@@ -316,6 +330,39 @@ static void pa_start_complete(struct hci_dev *hdev, void *data, int err)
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
+	sk = pa_train_sk(hdev);
+	if (!sk || !pa_pi(sk)->has_set)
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
@@ -328,7 +375,8 @@ static int pa_start(struct sock *sk, struct hci_dev *hdev)
 		goto unlock;
 	}
 
-	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev)) {
+	if (!ext_adv_capable(hdev) || !per_adv_capable(hdev) ||
+	    (pi->params.num_subevents && !pawr_adv_capable(hdev))) {
 		err = -EOPNOTSUPP;
 		goto unlock;
 	}
@@ -506,12 +554,6 @@ static int pa_sock_setsockopt(struct socket *sock, int level, int optname,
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
 
@@ -589,7 +631,63 @@ static int pa_data_sync(struct hci_dev *hdev, void *data)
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
@@ -600,23 +698,35 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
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
@@ -635,12 +745,22 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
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
 
@@ -654,6 +774,23 @@ static int pa_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 	return len;
 }
 
+/* Only the controller of a train with subevents sends events to the socket */
+static int pa_sock_recvmsg(struct socket *sock, struct msghdr *msg,
+			   size_t len, int flags)
+{
+	struct sock *sk = sock->sk;
+	u8 num_subevents;
+
+	lock_sock(sk);
+	num_subevents = pa_pi(sk)->params.num_subevents;
+	release_sock(sk);
+
+	if (!num_subevents)
+		return -EOPNOTSUPP;
+
+	return bt_sock_recvmsg(sock, msg, len, flags);
+}
+
 static int pa_sock_release(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
@@ -738,7 +875,7 @@ static const struct proto_ops pa_sock_ops = {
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

