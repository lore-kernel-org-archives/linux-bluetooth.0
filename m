Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848460;
	b=45SeOCstyVf8g+K03M6cFo8wdbllRrTDf6N8DKhr2ufWyzPVtu72jCD+YCZu7Q4k5/f0
	 hRFrkXNndUpq4xYjpvY500jAqbjpD/nUz0yj+qTjzq6d+EEi7CZU0ebECQ2vFd6crhqEo
	 W/Zx3CHABg7SL5Fupf1kubUAGTFvnUVLonD9OOCyPzQscUrlMUDsPImtvi2SWHK2vYriB
	 j7HuYdnEzZJCjcclbGKsYUa6UJKviRZ8nLt0LVMO24K4UOyJaRFYS6kdfLfzDRX1xyWiS
	 EkYz9v+yEmvIfsEK5lYOnavohMP66TW4p2DsdD+LAPg8lH0+opTwDuXFLtVRNaUHj4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dkv05SNKE1le5kJL0LHbafNEaF5uQ8iduGrs3yWCok4=;
	b=Hp6fWxHztITh2hKKKKz3ejVj1zGjFiC6TQ0SsSRI72WwAYS1alxbVs6Noa7OcCGB716+
	 xqy3QY5nlrnUTmJ3BbQTz4hLI7sS0DqMTkS6zGzdacc8/d5TLBG0viIVIEujRWMqJJcni
	 BNtvawYpCdqERAVpqrBDo8OVzbqpAQWLbDDAu3EBX4iPB9s19zHzB+CV194z4+mjzIHtd
	 CB2OdhhOk34eS4R7+CXYg+9QqEXpaRy0tRykDWvDelWMrFn61NMmwJUharT9lCrtEAeQC
	 t2jjwu4c0afJ3SE0GX8aFsS0rZb1YpnPHDEKL98ryjFT7fToBYCZFcgDFH3oSWp/tlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCusEdei;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB62606A32E
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB62606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCusEdei
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so889415e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848458; x=1797453258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkv05SNKE1le5kJL0LHbafNEaF5uQ8iduGrs3yWCok4=;
        b=eCusEdei66PClgIJyMHrcuxQUy6+J6Ft27val00uc9vBZebOgscbgeQnHAx5eGJY9t
         A2Gq36DqwsfVjIh130K/flQBpAfPIMB26Yr9j1R5NDMntK9gr+mncAipcj+jTyqldiif
         089Gn0xrIY0xF8YlSxR4QNutkieBzISEOVfzRl32+oEFOQ+Kb+DLznA6eWoqgBp8cKRx
         KiPMLygF4RbGnwVcgn4nlkTi13FVF6f6bE92iAzu5MKWsGXWARf9XfZX4PcAh7EZaBy6
         00q5zALU2ykUdz3Mi3JN7hx/W0q3icfNe1niU8Dwz69+aJkfWlMQklkoNs2PiaIK3MAV
         6xJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848458; x=1797453258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dkv05SNKE1le5kJL0LHbafNEaF5uQ8iduGrs3yWCok4=;
        b=rEZ3FMmaVKJrczNCSY8Cd7jFTsorQwTYbeXwFdisqjRb1Byf3goPvaMSEgM1/2fGt6
         UpkRWktVuhLh+6MkiLmz8AE/KR4A3VlRm3yj85yHMssepnIMWXh0DZWc+wgsAteXOa4z
         vL5YsOKhXCAFXDaQ3MT/5nwXkyOSi2Rz+sTvpTt0DOvfZNknrQYDmaB55M59/jtF8111
         m68uvbXazRkKR2Hi12fGC4pocAJRyYyxs8JHS8nKAGxQXqZiH2TOA99APXQ58CD3or0W
         cja/xC8n1nOyPZ/9Xqa3S2zjzrJGVyrYeQuDOiDf+JV8mwIkMzU3o9qCFEdQ0G/PtdPw
         94nQ==
X-Gm-Message-State: APuU4Z/aUn0G/OHB9Zc9GkYVecPRErPrwZgKyxxh6j4aST6mBJXWKZAs
	aYUbFtYmxomTPFgO+mVyV8xIWE2otJO/oRXvcl4cICnUJ+wS+xuOm260O5hFFk5tHgU=
X-Gm-Gg: AZFdTZfLFjYngmNNu1JUzK+OwWeH8gRKOnOPgzPYVyy48SjKPo2X3yKj5aiv8SEzRTR
	vSr97QPYMLIJHf+b82zqceHv0TapUIeG2bThDjLMR8YHoFnRlLYOL+XKrDBZQFJA07mlkgxT33k
	2x+I2q1NmsVyelssJt24orXM2en9bmBMWcN0+rL1Jt9V2ZAYxWWiODF/gV25q2o2HFZHHI+xvj8
	egUeNmTesKez0f/yoUeb6xqVLhPg2NcUB0+RoC/hIzUuUbR+jipn7jX5IUFSr2gYxwqXeB+8rwQ
	qj+JPtJONP8+mQ2ObbKVbyhcZkK1gLHpCbBNVi9ZUMMSZlyoxAuF3gqcBpet2MSkD37wotOlS4P
	yDD9/WjQP6lbyGHywS0au+FjUXuiU2HgSX1zUsKJhJUq96MCnV65eUB6uyix6Wl7WM0GKe5mIEw
	sGpZQ4DhvTPZZIIxYm8aYefEmKaohz+/Se9o0ZZCmw6pwV0i9jYJM0FRQ4GWkzJ0elgsqYC9rkD
	3OFC1bxn0rjKA+WrJGqVKtaRj7fl7T21tDMHeybsre7XyXpRVF0yl4/zUi2SSD6BzWyPrrDXnUd
	6trVkEYEDDNegKauDFGgiPkWgj6Sc9argIxddZDUQ00+VywIj+73iuI0860t2d5KK8rg7Y7eoQ=
	=
X-Received: by 2002:a05:600c:6a9a:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc0ef1e240mr49928505e9.2.1796848457521;
        Wed, 09 Dec 2026 12:34:17 -0800 (PST)
Received: from localhost.localdomain (mail.stadtwerke-dachau.de. [37.156.81.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aaf2cbasm3446715e9.4.2026.12.09.12.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:17 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v10 5/5] Bluetooth: MGMT: Add PAwR subevent data and response reports
Date: Wed,  9 Dec 2026 21:33:52 +0100
Message-ID: <20261209203352.199162-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209203352.199162-1-rolandschober1968@gmail.com>
References: <20261209203352.199162-1-rolandschober1968@gmail.com>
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

Complete the advertiser side of Periodic Advertising with Responses
(PAwR) over MGMT:

  PA Subevent Data Request event    the controller asks for the data
                                    of a range of subevents
  Set PA Subevent Data command      user space answers with that data
  PA Response Report event          the responses received in the
                                    response slots of a subevent

The LE events behind the two MGMT events are enabled if the controller
supports the PAwR advertiser feature. They are forwarded for the
instance which has subevents on the advertising set of the event,
whether its advertising is enabled or not: the train goes on while
advertising is paused. A response report which is longer than an HCI
event can be is dropped.

Set PA Subevent Data is checked before it is sent: 1 to 15 subevents
which one HCI command takes, each of them a subevent of the instance
and named once, with its response slots within those of the instance.
What was asked for is not tracked: the controller refuses data for a
subevent it has not requested.

The command is queued with hci_cmd_sync_queue(), as the other commands
are. Sent on its own with hci_send_cmd(), its Command Complete would
end the wait of a queued command which waits for an event, such as
LE Create Connection. The controller wants the data within its lead
time, a few tens of milliseconds before the subevent, so behind such
a command the data can be late: the controller then refuses it, the
command fails and the subevent is sent without data.

A suspended host cannot answer the two LE events, and periodic
advertising is not paused with the other advertising. On a controller
with the PAwR advertiser feature the two events are masked while it is
suspended and unmasked on resume, so the data requests of a train do
not wake the host, whether the train ran before or is started while
the controller is suspended. The train goes on: a controller should
send the subevents without data then (Core Vol 6 Part B 4.4.2.12.2),
which lets the devices synchronized to it stay so. If the command
which masks or unmasks the events fails, the state is kept as it was,
and the next suspend or resume tries again. Closing the controller
ends the masking as well: a controller which is closed while suspended
is not resumed, and would come up with the events masked.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |   6 +
 include/net/bluetooth/hci_sync.h |   3 +
 include/net/bluetooth/mgmt.h     |  49 +++++++
 net/bluetooth/hci_event.c        |  98 ++++++++++++++
 net/bluetooth/hci_sync.c         |  84 ++++++++++++
 net/bluetooth/mgmt.c             | 213 +++++++++++++++++++++++++++++++
 6 files changed, 453 insertions(+)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index cadebf3708dc..12312f5e3bad 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -580,6 +580,7 @@ struct hci_dev {
 	bool			discovery_paused;
 	int			advertising_old_state;
 	bool			advertising_paused;
+	bool			pawr_events_paused;
 
 	struct notifier_block	suspend_notifier;
 	enum suspended_state	suspend_state_next;
@@ -2728,6 +2729,11 @@ void mgmt_adv_monitor_device_lost(struct hci_dev *hdev, u16 handle,
 				  bdaddr_t *bdaddr, u8 addr_type);
 void mgmt_conn_subrate_notify(struct hci_dev *hdev, struct hci_conn *conn,
 			      u8 status);
+void mgmt_pa_subevent_data_request(struct hci_dev *hdev, u8 instance,
+				   u8 subevent_start, u8 subevent_data_count);
+void mgmt_pa_response_report(struct hci_dev *hdev, u8 instance, u8 subevent,
+			     u8 tx_status, u8 num_responses,
+			     const void *responses, u16 len);
 
 int hci_abort_conn(struct hci_conn *conn, u8 reason);
 void hci_le_conn_update(struct hci_conn *conn, u16 min, u16 max, u16 latency,
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index 28bb73d9b269..3d894f9ac314 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -122,6 +122,9 @@ int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
 int hci_set_per_adv_instance_params_sync(struct hci_dev *hdev, u8 instance);
 int hci_enable_per_adv_instance_sync(struct hci_dev *hdev, u8 instance);
 int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance);
+int hci_set_per_adv_subevent_data_sync(struct hci_dev *hdev, u8 handle,
+				       u8 num_subevents, const void *subevents,
+				       u8 len);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
diff --git a/include/net/bluetooth/mgmt.h b/include/net/bluetooth/mgmt.h
index 46916727f35b..913c77bb328d 100644
--- a/include/net/bluetooth/mgmt.h
+++ b/include/net/bluetooth/mgmt.h
@@ -955,6 +955,28 @@ struct mgmt_rp_add_periodic_adv_data {
 	__u8	instance;
 } __packed;
 
+struct mgmt_pa_subevent_data {
+	__u8	subevent;
+	__u8	response_slot_start;
+	__u8	response_slot_count;
+	__u8	data_len;
+	__u8	data[] __counted_by(data_len);
+} __packed;
+
+/* The answer to MGMT_EV_PA_SUBEVENT_DATA_REQUEST: num_subevents entries of
+ * struct mgmt_pa_subevent_data.
+ */
+#define MGMT_OP_SET_PA_SUBEVENT_DATA	0x005F
+struct mgmt_cp_set_pa_subevent_data {
+	__u8	instance;
+	__u8	num_subevents;
+	__u8	subevents[];
+} __packed;
+#define MGMT_SET_PA_SUBEVENT_DATA_SIZE	2
+struct mgmt_rp_set_pa_subevent_data {
+	__u8	instance;
+} __packed;
+
 #define MGMT_EV_CMD_COMPLETE		0x0001
 struct mgmt_ev_cmd_complete {
 	__le16	opcode;
@@ -1279,3 +1301,30 @@ struct mgmt_ev_security_level_changed {
 	__u8	tlv_length;
 	__u8	tlv_data[] __counted_by(tlv_length);
 } __packed;
+
+#define MGMT_EV_PA_SUBEVENT_DATA_REQUEST	0x0035
+struct mgmt_ev_pa_subevent_data_request {
+	__u8	instance;
+	__u8	subevent_start;
+	__u8	subevent_data_count;
+} __packed;
+
+struct mgmt_pa_response {
+	__s8	tx_power;
+	__s8	rssi;
+	__u8	cte_type;
+	__u8	response_slot;
+	__u8	data_status;
+	__u8	data_len;
+	__u8	data[] __counted_by(data_len);
+} __packed;
+
+/* num_responses entries of struct mgmt_pa_response */
+#define MGMT_EV_PA_RESPONSE_REPORT		0x0036
+struct mgmt_ev_pa_response_report {
+	__u8	instance;
+	__u8	subevent;
+	__u8	tx_status;
+	__u8	num_responses;
+	__u8	responses[];
+} __packed;
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8285..7ce2cd513c8a 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -8182,6 +8182,95 @@ static void hci_le_big_info_adv_report_evt(struct hci_dev *hdev, void *data,
 	hci_dev_unlock(hdev);
 }
 
+/* The instance with Periodic Advertising with Responses on the set identified
+ * by handle. It is not looked up by its advertising, as hci_le_ext_adv_owner()
+ * does: its train goes on while the advertising is paused.
+ */
+static struct adv_info *hci_le_pawr_adv_owner(struct hci_dev *hdev, u8 handle)
+{
+	struct adv_info *adv;
+
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (adv->handle == handle && adv->periodic &&
+		    adv->per_adv.num_subevents)
+			return adv;
+	}
+
+	return NULL;
+}
+
+static void hci_le_per_adv_subevent_data_req_evt(struct hci_dev *hdev,
+						 void *data,
+						 struct sk_buff *skb)
+{
+	struct hci_evt_le_per_adv_subevent_data_req *ev = data;
+	struct adv_info *adv;
+
+	bt_dev_dbg(hdev, "handle 0x%2.2x start %u count %u", ev->handle,
+		   ev->subevent_start, ev->subevent_data_count);
+
+	hci_dev_lock(hdev);
+
+	adv = hci_le_pawr_adv_owner(hdev, ev->handle);
+	if (adv)
+		mgmt_pa_subevent_data_request(hdev, adv->instance,
+					      ev->subevent_start,
+					      ev->subevent_data_count);
+
+	hci_dev_unlock(hdev);
+}
+
+static void hci_le_per_adv_response_report_evt(struct hci_dev *hdev,
+					       void *data, struct sk_buff *skb)
+{
+	struct hci_evt_le_per_adv_response_report *ev = data;
+	struct hci_le_per_adv_response *rsp;
+	struct adv_info *adv;
+	void *responses = skb->data;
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
+	/* An HCI event has no more than 255 octets of parameters, which not
+	 * every transport makes sure of: the length of the MGMT event would
+	 * not hold much more.
+	 */
+	if (len > HCI_MAX_EVENT_SIZE) {
+		bt_dev_err(hdev, "PA response report too long: %u", len);
+		return;
+	}
+
+	hci_dev_lock(hdev);
+
+	adv = hci_le_pawr_adv_owner(hdev, ev->handle);
+	if (adv)
+		mgmt_pa_response_report(hdev, adv->instance, ev->subevent,
+					ev->tx_status, ev->num_responses,
+					responses, len);
+
+	hci_dev_unlock(hdev);
+}
+
 static void hci_le_read_all_remote_features_evt(struct hci_dev *hdev,
 						void *data, struct sk_buff *skb)
 {
@@ -8491,6 +8580,15 @@ static const struct hci_le_ev {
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
index 02061e47e9f9..f7161f854486 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2063,6 +2063,29 @@ int hci_set_per_adv_instance_params_sync(struct hci_dev *hdev, u8 instance)
 				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
 }
 
+/* The answer to LE Periodic Advertising Subevent Data Request: the data of
+ * num_subevents subevents of the train on the advertising set handle, as
+ * entries of struct hci_le_per_adv_subevent_data, len octets in all.
+ */
+int hci_set_per_adv_subevent_data_sync(struct hci_dev *hdev, u8 handle,
+				       u8 num_subevents, const void *subevents,
+				       u8 len)
+{
+	DEFINE_RAW_FLEX(struct hci_cp_le_set_per_adv_subevent_data, cp,
+			subevents, HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN);
+
+	if (len > HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN)
+		return -EINVAL;
+
+	cp->handle = handle;
+	cp->num_subevents = num_subevents;
+	memcpy(cp->subevents, subevents, len);
+
+	return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_SUBEVENT_DATA,
+				     struct_size(cp, subevents, len), cp,
+				     HCI_CMD_TIMEOUT);
+}
+
 /* Enable the periodic advertising of an instance made periodic over MGMT,
  * once its advertising set is enabled. If that fails the set is disabled
  * again: the instance is not advertised without its train.
@@ -5213,6 +5236,14 @@ static int hci_le_set_event_mask_sync(struct hci_dev *hdev)
 	if (ll_ext_feature_capable(hdev))
 		events[5] |= BIT(2);
 
+	/* Not while suspended: a train with responses goes on, and the host
+	 * cannot answer its events.
+	 */
+	if (pawr_adv_capable(hdev) && !hdev->pawr_events_paused) {
+		events[4] |= 0x40;	/* LE PA Subevent Data Request */
+		events[4] |= 0x80;	/* LE PA Response Report */
+	}
+
 	if (le_cs_capable(hdev)) {
 		/* Channel Sounding events */
 		events[5] |= 0x08;	/* LE CS Read Remote Supported Cap Complete event */
@@ -6529,6 +6560,11 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 		hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
 	}
 
+	/* No resume follows a suspend if the controller is closed meanwhile,
+	 * and its events are set up again when it is opened.
+	 */
+	hdev->pawr_events_paused = false;
+
 	if (hci_dev_test_and_clear_flag(hdev, HCI_SERVICE_CACHE))
 		cancel_delayed_work(&hdev->service_cache);
 
@@ -7482,6 +7518,48 @@ static int hci_pause_scan_sync(struct hci_dev *hdev)
 	return 0;
 }
 
+/* Periodic advertising is not paused with the other advertising. A train with
+ * responses then asks for the data of its subevents all the time, which wakes
+ * a suspended host if the controller can do that: mask the events of
+ * Periodic Advertising with Responses until the host resumes. The controller
+ * should send the subevents without data meanwhile, so the devices which are
+ * synchronized to the train can stay so. The events are masked whether or
+ * not there is such a train, so that one which starts while the host is
+ * suspended does not ask either.
+ */
+static int hci_pause_pawr_events_sync(struct hci_dev *hdev)
+{
+	int err;
+
+	if (!pawr_adv_capable(hdev) || hdev->pawr_events_paused)
+		return 0;
+
+	hdev->pawr_events_paused = true;
+
+	err = hci_le_set_event_mask_sync(hdev);
+	if (err)
+		hdev->pawr_events_paused = false;
+
+	return err;
+}
+
+static int hci_resume_pawr_events_sync(struct hci_dev *hdev)
+{
+	int err;
+
+	if (!hdev->pawr_events_paused)
+		return 0;
+
+	hdev->pawr_events_paused = false;
+
+	/* Still masked then: the next resume tries again */
+	err = hci_le_set_event_mask_sync(hdev);
+	if (err)
+		hdev->pawr_events_paused = true;
+
+	return err;
+}
+
 /* This function performs the HCI suspend procedures in the follow order:
  *
  * Pause discovery (active scanning/inquiry)
@@ -7512,6 +7590,9 @@ int hci_suspend_sync(struct hci_dev *hdev)
 	/* Pause other advertisements */
 	hci_pause_advertising_sync(hdev);
 
+	/* Keep a train with responses from waking the host */
+	hci_pause_pawr_events_sync(hdev);
+
 	/* Suspend monitor filters */
 	hci_suspend_monitor_sync(hdev);
 
@@ -7626,6 +7707,9 @@ int hci_resume_sync(struct hci_dev *hdev)
 	/* Restore event mask */
 	hci_set_event_mask_sync(hdev);
 
+	/* Let a train with responses ask for its data again */
+	hci_resume_pawr_events_sync(hdev);
+
 	/* Clear any event filters and restore scan state */
 	hci_clear_event_filter_sync(hdev);
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 0a6d6c4bfd0d..f4ac42bc60ed 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -132,6 +132,7 @@ static const u16 mgmt_commands[] = {
 	MGMT_OP_HCI_CMD_SYNC,
 	MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
 	MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	MGMT_OP_SET_PA_SUBEVENT_DATA,
 };
 
 static const u16 mgmt_events[] = {
@@ -180,6 +181,8 @@ static const u16 mgmt_events[] = {
 	MGMT_EV_ADV_MONITOR_DEVICE_FOUND,
 	MGMT_EV_ADV_MONITOR_DEVICE_LOST,
 	MGMT_EV_SECURITY_LEVEL_CHANGED,
+	MGMT_EV_PA_SUBEVENT_DATA_REQUEST,
+	MGMT_EV_PA_RESPONSE_REPORT,
 };
 
 static const u16 mgmt_untrusted_commands[] = {
@@ -10379,6 +10382,173 @@ static int add_periodic_adv_data(struct sock *sk, struct hci_dev *hdev,
 	return err;
 }
 
+/* Check the answer to a subevent data request against the instance: len
+ * octets with num_subevents entries of struct mgmt_pa_subevent_data, which one
+ * LE Set Periodic Advertising Subevent Data command has to take. Each subevent
+ * is one of the instance and named once, and its response slots are within
+ * those of the instance.
+ */
+static int pa_subevent_data_check(struct adv_info *adv,
+				  struct mgmt_cp_set_pa_subevent_data *cp,
+				  u16 len)
+{
+	DECLARE_BITMAP(seen, 0x80) = { };
+	struct mgmt_pa_subevent_data *subevent;
+	u8 *ptr = cp->subevents;
+	u8 i;
+
+	if (!adv || !adv->periodic || !adv->per_adv.num_subevents)
+		return -EINVAL;
+
+	if (!cp->num_subevents || cp->num_subevents > 0x0f ||
+	    len > HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN)
+		return -EINVAL;
+
+	for (i = 0; i < cp->num_subevents; i++) {
+		subevent = (void *)ptr;
+
+		if (len < sizeof(*subevent) ||
+		    len - sizeof(*subevent) < subevent->data_len)
+			return -EINVAL;
+
+		if (subevent->subevent >= adv->per_adv.num_subevents ||
+		    subevent->response_slot_start +
+		    subevent->response_slot_count >
+		    adv->per_adv.num_response_slots ||
+		    __test_and_set_bit(subevent->subevent, seen))
+			return -EINVAL;
+
+		ptr += sizeof(*subevent) + subevent->data_len;
+		len -= sizeof(*subevent) + subevent->data_len;
+	}
+
+	return len ? -EINVAL : 0;
+}
+
+static void set_pa_subevent_data_complete(struct hci_dev *hdev, void *data,
+					  int err)
+{
+	struct mgmt_pending_cmd *cmd = data;
+	struct mgmt_cp_set_pa_subevent_data *cp = cmd->param;
+	struct mgmt_rp_set_pa_subevent_data rp;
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
+static int set_pa_subevent_data_sync(struct hci_dev *hdev, void *data)
+{
+	struct mgmt_pending_cmd *cmd = data;
+	struct mgmt_cp_set_pa_subevent_data *cp = cmd->param;
+	u16 len = cmd->param_len - sizeof(*cp);
+	struct adv_info *adv;
+	u8 handle = 0;
+	int err;
+
+	BUILD_BUG_ON(sizeof(struct mgmt_pa_subevent_data) !=
+		     sizeof(struct hci_le_per_adv_subevent_data));
+
+	hci_dev_lock(hdev);
+
+	/* The instance may have changed since the command was queued */
+	adv = hci_find_adv_instance(hdev, cp->instance);
+	err = pa_subevent_data_check(adv, cp, len);
+	if (!err)
+		handle = adv->handle;
+
+	hci_dev_unlock(hdev);
+
+	if (err)
+		return err;
+
+	/* struct mgmt_pa_subevent_data has the layout of the HCI one */
+	return hci_set_per_adv_subevent_data_sync(hdev, handle,
+						  cp->num_subevents,
+						  cp->subevents, len);
+}
+
+static int set_pa_subevent_data(struct sock *sk, struct hci_dev *hdev,
+				void *data, u16 data_len)
+{
+	struct mgmt_cp_set_pa_subevent_data *cp = data;
+	struct mgmt_pending_cmd *cmd;
+	u8 status;
+	int err;
+
+	bt_dev_dbg(hdev, "sock %p", sk);
+
+	status = mgmt_le_support(hdev);
+	if (status)
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_SET_PA_SUBEVENT_DATA, status);
+
+	if (!ext_adv_capable(hdev) || !pawr_adv_capable(hdev))
+		return mgmt_cmd_status(sk, hdev->id,
+				       MGMT_OP_SET_PA_SUBEVENT_DATA,
+				       MGMT_STATUS_NOT_SUPPORTED);
+
+	hci_dev_lock(hdev);
+
+	if (!hdev_is_powered(hdev)) {
+		err = mgmt_cmd_status(sk, hdev->id,
+				      MGMT_OP_SET_PA_SUBEVENT_DATA,
+				      MGMT_STATUS_REJECTED);
+		goto unlock;
+	}
+
+	if (adv_busy(hdev)) {
+		err = mgmt_cmd_status(sk, hdev->id,
+				      MGMT_OP_SET_PA_SUBEVENT_DATA,
+				      MGMT_STATUS_BUSY);
+		goto unlock;
+	}
+
+	/* One HCI command takes it all, or nothing is sent */
+	err = pa_subevent_data_check(hci_find_adv_instance(hdev, cp->instance),
+				     cp, data_len - sizeof(*cp));
+	if (err) {
+		err = mgmt_cmd_status(sk, hdev->id,
+				      MGMT_OP_SET_PA_SUBEVENT_DATA,
+				      mgmt_status(err));
+		goto unlock;
+	}
+
+	cmd = mgmt_pending_new(sk, MGMT_OP_SET_PA_SUBEVENT_DATA, hdev, data,
+			       data_len);
+	if (!cmd) {
+		err = -ENOMEM;
+		goto unlock;
+	}
+
+	/* The command has to go through the command queue: sent on its own,
+	 * its Command Complete would end the wait of a queued command which
+	 * waits for an event, see hci_req_cmd_complete(). The controller wants
+	 * the data within its lead time, though, a few tens of milliseconds
+	 * before the subevent: behind a command which waits that long, such as
+	 * creating a connection, the data is late and the controller refuses
+	 * it.
+	 */
+	err = hci_cmd_sync_queue(hdev, set_pa_subevent_data_sync, cmd,
+				 set_pa_subevent_data_complete);
+	if (err < 0)
+		mgmt_pending_free(cmd);
+
+unlock:
+	hci_dev_unlock(hdev);
+
+	return err;
+}
+
 static void remove_advertising_complete(struct hci_dev *hdev, void *data,
 					int err)
 {
@@ -10644,6 +10814,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ set_pa_subevent_data,    MGMT_SET_PA_SUBEVENT_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
@@ -11500,6 +11672,47 @@ void mgmt_adv_monitor_device_lost(struct hci_dev *hdev, u16 handle,
 		   NULL);
 }
 
+void mgmt_pa_subevent_data_request(struct hci_dev *hdev, u8 instance,
+				   u8 subevent_start, u8 subevent_data_count)
+{
+	struct mgmt_ev_pa_subevent_data_request ev;
+
+	ev.instance = instance;
+	ev.subevent_start = subevent_start;
+	ev.subevent_data_count = subevent_data_count;
+
+	mgmt_event(MGMT_EV_PA_SUBEVENT_DATA_REQUEST, hdev, &ev, sizeof(ev),
+		   NULL);
+}
+
+/* responses: num_responses entries of struct hci_le_per_adv_response, which
+ * has the layout of struct mgmt_pa_response, len octets in total.
+ */
+void mgmt_pa_response_report(struct hci_dev *hdev, u8 instance, u8 subevent,
+			     u8 tx_status, u8 num_responses,
+			     const void *responses, u16 len)
+{
+	struct mgmt_ev_pa_response_report *ev;
+	struct sk_buff *skb;
+
+	BUILD_BUG_ON(sizeof(struct mgmt_pa_response) !=
+		     sizeof(struct hci_le_per_adv_response));
+
+	skb = mgmt_alloc_skb(hdev, MGMT_EV_PA_RESPONSE_REPORT,
+			     sizeof(*ev) + len);
+	if (!skb)
+		return;
+
+	ev = skb_put(skb, sizeof(*ev));
+	ev->instance = instance;
+	ev->subevent = subevent;
+	ev->tx_status = tx_status;
+	ev->num_responses = num_responses;
+	skb_put_data(skb, responses, len);
+
+	mgmt_event_skb(skb, NULL);
+}
+
 static void mgmt_send_adv_monitor_device_found(struct hci_dev *hdev,
 					       struct sk_buff *skb,
 					       struct sock *skip_sk,
-- 
2.47.3

