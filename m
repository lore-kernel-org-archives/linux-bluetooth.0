Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912092;
	b=pxQcpcwwEqPRPveChKkiTBKfF6PnTyj5m8R5MUbsg9VXf7vzPcKf9CDXbnD1bu359+Q4
	 LunIcrnrt+y2BvuX/4IW66X2wF3S9IjAL7YEofRK57fkaBVipICaidMmbFtmDIDI0pIqG
	 hcXkMOHCIOuEsJAsQ8JQR0UuRNaosYcrOh34wk1iK9lrj7IgO7//OPkrx4U3T5d2OLO1g
	 hCKYpNXKS10GyXG7US74H3tN77GYFyLFqehor9GwfsvUBvmQ3nhUbeSNgerdrrhCk3lQC
	 hRYO1JEs71O/4QbEFmS6sObrbRnxLXu24QZ4ON7RI0onRtDwKqh/lXuxm2YKjjlneVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TmL0IwBIxlvA09HOpErrXcG0WAkcNX4KlBECNNbaJUw=;
	b=1Rn5pii7x1W94UOoVHf46NgsAPOhifElRLC2QRDDp+cvWPaDA+9ZrlTPSM+kdTmL47tf
	 lCAaQNaV7vOZtK5btH0E2c+pStHG1vjqb+8wXWhtr42WMdBmgAMLiVPuw/KnQnQeHlqbV
	 ZYKO57JOPkGDDGX00YKuYfskpDbYGJhz6qCY0xQFkmeRtfSbMHGu9X0eP02eVb47F/t5R
	 1t4FfApJK2XtZ7n8pO07a9v9nmKixClMBgUd1wDfXv3p8snnEJJLfX1SsF8FYVQUCDDIJ
	 XKL+CbZNt9vFDgXXcUWmYxBjDUSzKgpOpLjfhAAlh0JB+IiV+olBwShbhDmTEvly5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4m3ZoyO;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AE9606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 14:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AE9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4m3ZoyO
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so1385195e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912090; x=1797516890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmL0IwBIxlvA09HOpErrXcG0WAkcNX4KlBECNNbaJUw=;
        b=v4m3ZoyOv8lGOVzTNpRCZqglHd18/QLvJb6mG/ECLi6evE+Oc36UP92gg0/PFaWHpg
         MOxo0GHnzWaXipq/vM9r9IqTn7dd+fdKVTkGR7VcW7KFxQyjsJcZHRrnW33rXTDceNPz
         4wJGK4A3ESqQATNkyLYbTEEJ4w8g3w0sciz+MI6KQmsSQtJE5lp9+bAWEHU17L2onMKb
         fVHF9TDlyKpA1CcOF4YYdamsxpN9VostIPG8t0CX0U1yVT2JB4BarsGbG3ozwlBEcPPo
         QQYysHeJJEkqDU/bcHK7LYunEbD97MVK9tBGYYJ5CXDfANPwI6/bRJrMiCVUFFlxDTOl
         eR2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912090; x=1797516890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmL0IwBIxlvA09HOpErrXcG0WAkcNX4KlBECNNbaJUw=;
        b=VVJMq2Rx/tp7Ec0KWtjsUHFxzgRz5LS0yJ7IbdgHCl4sdS2KwqSUT549DnL0iar3KK
         XdY1eGZV4ipHCXQI0qB4ZIUUMFcXPcYYk7HFpsIpLPd5z8J5qVecw+lGagm2rjnspO3u
         vSd5FIwwDAfOEwq8V8iVdd4Ayn8aRB7fRFPtCcBFkzLmtx7hkXLEzJd3gxGyEhmjQ44x
         /uOh+OOdobznGIPsGGcNScMu6KXFmUpIYYrmn51eZa7srKXU9FlfZbfQwoeyUDYwOGdN
         59CoQCVYu7kI/67Se5xIP5cC9lUdd9xvA4qMVncw2emImD2/Uw2XG3/hIkziCBHKPnF6
         fGvA==
X-Gm-Message-State: APuU4Z8GvRfjwf63eqxv00y/2dY+qJ88sKJvGTZDWRstGUVxsCJfRWx1
	/Mazpdz26rO9QfMQwgTEj3o/HqwnRTEF5jJJD2ES9jErC6rNZWU4VA0cwXseP9SMKs8=
X-Gm-Gg: AZFdTZd8zOxTMDQLLIv2qNTkZNLXWm4ls7oi5kROqo4p5lZhYooJAF83x0l5hIpXznr
	ilqzwUiJG/SD81+abkK+jFPLVKZ1eBJ3vhIeOW8xAQIbSzdwhLOneoUwJIUS6C+vP86nq3xl/Ms
	jk7c7liYJ+p1QPywsXunIj1jAygnsuyQbwHzmOalrUeuqOcAhItd1NetWSTMUEcEhhQPFwpTVV7
	J/HQKyvFqx/fMQH6nRTpJnXCaQkhqU/gmTsYmAHkKvzFYv6p520f7n/VyW9l4gyiSKcWGy0DPTo
	s9xheAwXpLulYX1MGHHueOUx8sMAkwYqsPGOQ3zh1WJACuFVjV3EcdvfoYFT6Yiw3JlmX7x/hNl
	uHkkAKOKXALxB5WsaaYZnQbS/5drKAnJIhwlDNC5DPbvZ0VEuo9lGtRIbcbK0Gw18UFjVykpY4t
	HTVdcK21Gapa1l3C0orpS9ljwviBYjU3fXgGlwsUAQsqjtZFogSnNYcUT8TE1FTgV9Fc0F+fcOB
	jSK6/3kOfoKLHkNz2CcVUNzNe2WNJT+1CxqlsmWMFFxgx8VZoHb0o4bj5QSnCVX0XBohZc2+Nqv
	3CMPG0h1bInJY/coxwNRepK0JOvzIhQteIQ=
X-Received: by 2002:a05:600d:4443:10b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc0ee4b33dmr72961125e9.0.1796912089795;
        Thu, 10 Dec 2026 06:14:49 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm63033165e9.9.2026.12.10.06.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:49 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v16 5/5] Bluetooth: MGMT: Add PAwR subevent data and response reports
Date: Thu, 10 Dec 2026 15:14:27 +0100
Message-ID: <20261210141427.878046-6-rolandschober1968@gmail.com>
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
suspended and unmasked on resume, so the data requests of a train do not
wake the host, whether the train ran before or is started while the
controller is suspended. The train goes on: a controller should send the
subevents without data then (Core Vol 6 Part B 4.4.2.12.2), which lets
the devices synchronized to it stay so. If the command which masks or
unmasks the events fails, the state is kept as it was, and the next
suspend or resume tries again. Closing the controller does not end the
masking while the host is suspended, as the controller can be opened
again before the resume. A resume which does not reach the controller,
as it is not powered, ends it: the events are unmasked if the controller
is up, also when it is up without being powered, and set up unmasked
when it is opened otherwise.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci_core.h |   6 +
 include/net/bluetooth/hci_sync.h |   4 +
 include/net/bluetooth/mgmt.h     |  49 +++++++
 net/bluetooth/hci_core.c         |  16 ++-
 net/bluetooth/hci_event.c        |  98 ++++++++++++++
 net/bluetooth/hci_sync.c         | 101 +++++++++++++++
 net/bluetooth/mgmt.c             | 213 +++++++++++++++++++++++++++++++
 7 files changed, 483 insertions(+), 4 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 02f40a5eb0b5..62d62f08a82b 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -580,6 +580,7 @@ struct hci_dev {
 	bool			discovery_paused;
 	int			advertising_old_state;
 	bool			advertising_paused;
+	bool			pawr_events_paused;
 
 	struct notifier_block	suspend_notifier;
 	enum suspended_state	suspend_state_next;
@@ -2729,6 +2730,11 @@ void mgmt_adv_monitor_device_lost(struct hci_dev *hdev, u16 handle,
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
index b89b421cb86a..c53b64ac8a68 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -132,6 +132,9 @@ int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
 int hci_set_per_adv_instance_params_sync(struct hci_dev *hdev, u8 instance);
 int hci_enable_per_adv_instance_sync(struct hci_dev *hdev, u8 instance);
 int hci_set_per_adv_data_sync(struct hci_dev *hdev, u8 instance);
+int hci_set_per_adv_subevent_data_sync(struct hci_dev *hdev, u8 handle,
+				       u8 num_subevents, const void *subevents,
+				       u8 len);
 
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
@@ -176,6 +179,7 @@ int hci_stop_discovery_sync(struct hci_dev *hdev);
 
 int hci_suspend_sync(struct hci_dev *hdev);
 int hci_resume_sync(struct hci_dev *hdev);
+void hci_resume_skipped_sync(struct hci_dev *hdev);
 
 struct hci_conn;
 struct hci_conn_params;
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
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..9c7379b9e1dd 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3027,14 +3027,16 @@ int hci_resume_dev(struct hci_dev *hdev)
 
 	bt_dev_dbg(hdev, "");
 
-	/* Resume should only act on when powered. */
-	if (!hdev_is_powered(hdev) ||
-	    hci_dev_test_flag(hdev, HCI_UNREGISTER))
+	if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
 		return 0;
 
+	/* Resume should only act on when powered. */
+	if (!hdev_is_powered(hdev))
+		goto skipped;
+
 	/* If powering down don't attempt to resume */
 	if (mgmt_powering_down(hdev))
-		return 0;
+		goto skipped;
 
 	hci_req_sync_lock(hdev);
 	ret = hci_resume_sync(hdev);
@@ -3045,6 +3047,12 @@ int hci_resume_dev(struct hci_dev *hdev)
 
 	hci_sock_dev_event(hdev, HCI_DEV_RESUME);
 	return ret;
+
+skipped:
+	hci_req_sync_lock(hdev);
+	hci_resume_skipped_sync(hdev);
+	hci_req_sync_unlock(hdev);
+	return 0;
 }
 EXPORT_SYMBOL(hci_resume_dev);
 
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8285..7df8da73da69 100644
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
+	 * every transport makes sure of: drop responses which would not fit.
+	 */
+	if (len > HCI_MAX_EVENT_PLEN - sizeof(struct hci_ev_le_meta) -
+		  sizeof(*ev)) {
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
index ee4f01dbae41..0150ba4800d2 100644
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
@@ -5245,6 +5268,14 @@ static int hci_le_set_event_mask_sync(struct hci_dev *hdev)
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
@@ -6561,6 +6592,13 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 		hci_dev_clear_flag(hdev, HCI_LIMITED_DISCOVERABLE);
 	}
 
+	/* The events are set up again when the controller is opened: masked
+	 * while the host is suspended, as it can be opened again before the
+	 * resume, which ends the masking then (hci_resume_dev()).
+	 */
+	if (!hdev->suspended)
+		hdev->pawr_events_paused = false;
+
 	if (hci_dev_test_and_clear_flag(hdev, HCI_SERVICE_CACHE))
 		cancel_delayed_work(&hdev->service_cache);
 
@@ -7514,6 +7552,48 @@ static int hci_pause_scan_sync(struct hci_dev *hdev)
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
@@ -7544,6 +7624,9 @@ int hci_suspend_sync(struct hci_dev *hdev)
 	/* Pause other advertisements */
 	hci_pause_advertising_sync(hdev);
 
+	/* Keep a train with responses from waking the host */
+	hci_pause_pawr_events_sync(hdev);
+
 	/* Suspend monitor filters */
 	hci_suspend_monitor_sync(hdev);
 
@@ -7658,6 +7741,9 @@ int hci_resume_sync(struct hci_dev *hdev)
 	/* Restore event mask */
 	hci_set_event_mask_sync(hdev);
 
+	/* Let a train with responses ask for its data again */
+	hci_resume_pawr_events_sync(hdev);
+
 	/* Clear any event filters and restore scan state */
 	hci_clear_event_filter_sync(hdev);
 
@@ -7676,6 +7762,21 @@ int hci_resume_sync(struct hci_dev *hdev)
 	return 0;
 }
 
+/* The host resumes without hci_resume_sync(), as the controller is not
+ * powered, or is being powered off. The events of a train with responses are
+ * no longer masked: unmask them if the controller is up, also when it is up
+ * without being powered (HCI_AUTO_OFF), otherwise it sets them up when it is
+ * opened. If unmasking fails, the next open sets them up all the same: no
+ * resume may follow, and hdev->suspended stays set.
+ */
+void hci_resume_skipped_sync(struct hci_dev *hdev)
+{
+	if (test_bit(HCI_UP, &hdev->flags))
+		hci_resume_pawr_events_sync(hdev);
+
+	hdev->pawr_events_paused = false;
+}
+
 static bool conn_use_rpa(struct hci_conn *conn)
 {
 	struct hci_dev *hdev = conn->hdev;
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 8777a4c5e14e..f6ccff495bc2 100644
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
@@ -10548,6 +10551,173 @@ static int add_periodic_adv_data(struct sock *sk, struct hci_dev *hdev,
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
@@ -10813,6 +10983,8 @@ static const struct hci_mgmt_handler mgmt_handlers[] = {
 						HCI_MGMT_VAR_LEN },
 	{ add_periodic_adv_data,   MGMT_ADD_PERIODIC_ADV_DATA_SIZE,
 						HCI_MGMT_VAR_LEN },
+	{ set_pa_subevent_data,    MGMT_SET_PA_SUBEVENT_DATA_SIZE,
+						HCI_MGMT_VAR_LEN },
 };
 
 void mgmt_index_added(struct hci_dev *hdev)
@@ -11669,6 +11841,47 @@ void mgmt_adv_monitor_device_lost(struct hci_dev *hdev, u16 handle,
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

