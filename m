Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015867;
	b=aZ9x3gaiKHeP1Mc39wmNAGGR2A/Ut8foizL7JhoFZbvhqoTYVOsIbtVoQn2j9dRTDk4F
	 Zs3nIujOA5tbHRxEfdOAWaSVQF0hJdFQA3uP2DJqYQD/hS0rkOVdV9Q0JbWQXVRz/Ed23
	 ilupdQQxw6FbZrxjBZY/tOQ/bvQHlk8nK7si3be0VxirQV7C5U4CmfkrSDdsTNOB7w7dS
	 KWREvCNnvJprdHdvysVPQCyIa6FZJTKgr/A99TI13asWAIfFWjn3d3fVFcSCFey5uXU4j
	 cLtPrYrnu7fNbsFRRXyzllV4SM+mfRhK3mDQREuwSxH2fIeJ76EIN0iCKSnhkRV2xnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Y7fYP9Dm4F5khOO/2tVnihus++e9CXI9zHL273GWWw=;
	b=0lx9TpKPgaLQGt1ssOVCKqwKyfuXz2HAJdUYYFsDIENZawTIVcDpJoqY3AyUzHGAJx8P
	 nggMITlD4g3C0Yf61bIQ4k25A3dwYifekMu2Mqvi4xjX0e12FV3T4xJedIERkn+I02/H/
	 9B0QOnqHeDuE9l1UvR/Fk3fI4vAXINIie1LBrTdnocRtsOdvT7qemdbJV32b8NkjJrr+j
	 uR0GFXe41U3ZITqj9KkVDqyfm2K4V3m0Os4hKKZsKcvzJp4AetBAeuuqMXmUchZp1RnXW
	 Nd8JnfDLjZP0JfcW1HQjEChlOKxsJii8ivDu9WInseIFXDRv1wDXtbJWxgiA7cwnqQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEDrO+7n;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D57A606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 19:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D57A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEDrO+7n
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9906a5410f5so915604241.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 11:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015866; x=1797620666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6Y7fYP9Dm4F5khOO/2tVnihus++e9CXI9zHL273GWWw=;
        b=uEDrO+7nEEc7hk3GDCqYNeiWmETAeOxMUBX+5obxaavKNxzOGERm9UaVXsjmTJg2+8
         lTeX/BnUWpXJoy64f4I5rqXL3fgiJIVshh9NQyTggvQwSWilU9AMPR8hG7MrESb/AAG4
         1DqKyYlenFxr9KC7/kbTnaaVyPXCBJU5HbEnwTTS42jMsgSMwtH31z1/6dIPn6iT4lio
         RB7rGZnd7f+Z4ZlTigYisQrsAPJfPBvJbIMoX26KvdrBEyBKAiI53m5iOVrKqteR+n81
         e+OBhkzfj8Bq0O1zshY4YW/0B5fPBafMcanbM1IGFIir1GbTrypeAjVCV/CXYA+h4sih
         NbnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015866; x=1797620666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6Y7fYP9Dm4F5khOO/2tVnihus++e9CXI9zHL273GWWw=;
        b=VJrIZlM2SPDylvhAZUnKCbtzNQZjb4QzBNpyVOo3J/khUrXWyUfLkXgu6xxNZcZsya
         I/eMHtdhpzj69ejrEFGuEIMxHkm827Xo9wviG9TfnCL79hZKXJ79oj35LwdoHe/Ibdze
         txnT0fT1acfxHY66gg54Z6dUagT7nOTO7COSTTZsjoAtUc7xv8XihvK+J/eWsMXP0fE5
         L/cxornYYz+6IK9W00g9Db2jlnPkfbSghQiTA802KKBx4KYVVDuqWYAb1+FWD/5CsL5I
         TmbsYCv5DkfFTC3VzaPV1w9DicXSGMkqxEeo0lgVn4WoO7Kxh97Xb/3HOyd734agRHnu
         ULIQ==
X-Gm-Message-State: AB4q+uF1S74e/BRU8NBhlmFxHOT21f4tNzhGk+qHs0jrVePU1rU70163
	P3JvAAd0si4hGMgEUSn7mN9GclpM3x25qiH0uQ33kSihVdJKLmOnu/740+szX9dl
X-Gm-Gg: AZFdTZde6gBPi1BoZyN2ucaL+rAkwA1PqWFXQn+e6uGA9/r0GbxMEBNmVmtL8Loag72
	kYXJeatGZJ3f5b8AQaHcg0qgR+aJvGlP9HHYT7NKRGr7YwK7GTBzU9gqKh5t7ydHYsNNKyRnytH
	hADotLLqK8WgcaM1XxmNrda3G57G95sYxsWfkfUQV4tAvDTvFuCR1OFp5Gov424qFYXmxRF83i7
	M0HS+bpYrzeSXX1+lHAbTZgD155+uxpDzt52dfpfD+fLLcywLxUQxmGiIeU0Lh3+EjiLAYTEHeA
	F7KYsKfqihI2sltewSXOno1sgYuE5+qKdOYLxgrZX4MOP3VX7EUDqmFUo5ihEJqhFbSGqsMWxDA
	dkQWPfNHrDI+d8i+tKQoxvt9Lw/PaiFv/NWEZT19oIDe/p6zH7XZIYoaCZVw9MH2UpbWXKJ0Nsa
	o0qCb+Z4TLkGcxfw36KQhKHS1jffOdYtky0tVVpfDa3hagKgc6p5iIN3RgxC9W2CanwpmZjD8wP
	98vzXBeb7jMQW7MlHC71KyIBHsGhn8VellbHjxIP9pcRYYKJToj29MabY18ZtwZqV7E2CQF7bbB
	DOZUYyUGNVYjyIzEqd1vxyIehgMdX9s0+cqqxQffb0FhDZDvTcklUnDanW4hGV/fZ5NEF5242ic
	JBpwiUOc5xslQJazjZzRSyIW4qVEd3LxibljD4NdjK6ONjme0AaALVZPRob7p6cEvd9YDrF2H5m
	xi
X-Received: by 2002:a05:6102:548e:b0:7cb:bb7b:77e4 with SMTP id ada2fe7eead31-7db783e6791mr1598110137.3.1797015865991;
        Fri, 11 Dec 2026 11:04:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b798sm1405535137.3.2026.12.11.11.04.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:04:25 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v9 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Fri, 11 Dec 2026 14:04:13 -0500
Message-ID: <20261211190413.7250-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211190413.7250-1-luiz.dentz@gmail.com>
References: <20261211190413.7250-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

A broadcast sink only copies the encryption from the BIGInfo report into
the QoS of the PA sync socket, so the SDU interval, maximum SDU, PHY and
framing it reports are the defaults the listener was set up with rather
than the ones of the broadcast, e.g. a 40 octets SDU instead of 120 for
a 48_4_2 broadcast. Once synchronized to the BIG, the BIS then takes the
Transport Latency as SDU interval and the Max_PDU as maximum SDU.

Set the receive QoS from the BIGInfo report, keep it for the BIS once
synchronized, with the Transport Latency as latency, and the Max_PDU as
maximum SDU if no BIGInfo was received by the socket before the BIG sync
was requested, or if it reported a maximum SDU of 0. The PA sync socket
reports its own QoS, which the BIG sync is requested with, rather than
the one of its connection, so the BIGInfo report no longer writes the
encryption into the latter without the socket lock. Setting the QoS of
the socket keeps the receive QoS and framing of the BIGInfo, and the HDT
rates, which the BIGInfo doesn't report, are cleared.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 25 +++++++-----
 net/bluetooth/iso.c              | 69 ++++++++++++++++++++++++++++++--
 3 files changed, 83 insertions(+), 12 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index a5a759e8f257..41070da03748 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -729,6 +729,7 @@ enum {
 	HCI_CONN_CREATE_BIG_SYNC,
 	HCI_CONN_BIG_SYNC,
 	HCI_CONN_BIG_SYNC_FAILED,
+	HCI_CONN_BIG_INFO,
 	HCI_CONN_CREATE_PA_SYNC,
 	HCI_CONN_PA_SYNC,
 	HCI_CONN_PA_SYNC_FAILED,
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8285..e54959e6ce0a 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -8056,7 +8056,7 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
 	for (i = 0; i < ev->num_bis; i++) {
 		u16 handle = le16_to_cpu(ev->bis[i]);
-		__le32 interval;
+		__le32 latency;
 
 		bis = hci_conn_hash_lookup_handle(hdev, handle);
 		if (!bis) {
@@ -8076,12 +8076,21 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
 		bis->sync_handle = conn->sync_handle;
 		bis->iso_qos.bcast.big = ev->handle;
-		memset(&interval, 0, sizeof(interval));
-		memcpy(&interval, ev->latency, sizeof(ev->latency));
-		bis->iso_qos.bcast.in.interval = le32_to_cpu(interval);
-		/* Convert ISO Interval (1.25 ms slots) to latency (ms) */
-		bis->iso_qos.bcast.in.latency = le16_to_cpu(ev->interval) * 125 / 100;
-		bis->iso_qos.bcast.in.sdu = le16_to_cpu(ev->max_pdu);
+		/* The SDU interval, maximum SDU and PHY are the ones the
+		 * BIGInfo reported for the PA sync, if it was received
+		 * before the BIG sync was requested, otherwise the maximum
+		 * SDU is at least the maximum PDU.
+		 */
+		bis->iso_qos.bcast.in = conn->iso_qos.bcast.in;
+		bis->iso_qos.bcast.framing = conn->iso_qos.bcast.framing;
+		if (!test_bit(HCI_CONN_BIG_INFO, conn->flags) ||
+		    !bis->iso_qos.bcast.in.sdu)
+			bis->iso_qos.bcast.in.sdu = le16_to_cpu(ev->max_pdu);
+		/* Convert Transport Latency (us) to latency (ms) */
+		memset(&latency, 0, sizeof(latency));
+		memcpy(&latency, ev->latency, sizeof(ev->latency));
+		bis->iso_qos.bcast.in.latency =
+				DIV_ROUND_UP(le32_to_cpu(latency), 1000);
 
 		if (!ev->status) {
 			bis->state = BT_CONNECTED;
@@ -8173,8 +8182,6 @@ static void hci_le_big_info_adv_report_evt(struct hci_dev *hdev, void *data,
 	if (!pa_sync)
 		goto unlock;
 
-	pa_sync->iso_qos.bcast.encryption = ev->encryption;
-
 	/* Notify iso layer */
 	hci_connect_cfm(pa_sync, 0);
 
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index 1ce321c9afa7..d08f667b5e3b 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -60,6 +60,7 @@ static void iso_sock_kill(struct sock *sk);
 enum {
 	BT_SK_BIG_SYNC,
 	BT_SK_PA_SYNC,
+	BT_SK_BIG_INFO,
 	BT_SK_KILLED,
 	BT_SK_CONNECTING,
 };
@@ -647,6 +648,10 @@ static int iso_connect_cis(struct sock *sk)
 
 static struct bt_iso_qos_ext *iso_sock_get_qos(struct sock *sk)
 {
+	/* The QoS of a PA sync is the one its BIGInfo reported */
+	if (test_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags))
+		return &iso_pi(sk)->qos;
+
 	if (sk->sk_state == BT_CONNECTED || sk->sk_state == BT_CONNECT2)
 		return &iso_pi(sk)->conn->hcon->iso_qos;
 
@@ -1866,6 +1871,18 @@ static void iso_conn_defer_accept(struct hci_conn *conn)
 	hci_send_cmd(hdev, HCI_OP_LE_ACCEPT_CIS, sizeof(cp), &cp);
 }
 
+/* Tell whether the QoS the BIG sync is requested with carries the BIGInfo */
+static void iso_big_info_flag(struct sock *sk, struct hci_conn *hcon)
+{
+	if (!hcon)
+		return;
+
+	if (test_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags))
+		set_bit(HCI_CONN_BIG_INFO, hcon->flags);
+	else
+		clear_bit(HCI_CONN_BIG_INFO, hcon->flags);
+}
+
 static int iso_conn_big_sync(struct sock *sk)
 {
 	int err = 0;
@@ -1905,6 +1922,7 @@ static int iso_conn_big_sync(struct sock *sk)
 	}
 
 	if (!test_and_set_bit(BT_SK_BIG_SYNC, &iso_pi(sk)->flags)) {
+		iso_big_info_flag(sk, conn->hcon);
 		err = hci_conn_big_create_sync(hdev, conn->hcon,
 					       &iso_pi(sk)->qos,
 					       iso_pi(sk)->sync_handle,
@@ -2219,6 +2237,14 @@ static int iso_sock_setsockopt(struct socket *sock, int level, int optname,
 			break;
 		}
 
+		/* The receive QoS of a broadcast is the one its BIGInfo
+		 * reported, which userspace cannot change.
+		 */
+		if (test_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags)) {
+			qos.bcast.in = iso_pi(sk)->qos.bcast.in;
+			qos.bcast.framing = iso_pi(sk)->qos.bcast.framing;
+		}
+
 		iso_pi(sk)->qos = qos;
 		iso_pi(sk)->qos_user_set = true;
 
@@ -2606,14 +2632,17 @@ static void iso_conn_ready(struct iso_conn *conn)
 
 		if (test_bit(HCI_CONN_PA_SYNC, hcon->flags)) {
 			struct bt_iso_io_qos_ext in = hcon->iso_qos.bcast.in;
+			__u8 framing = hcon->iso_qos.bcast.framing;
 
 			iso_pi(sk)->qos = iso_pi(parent)->qos;
 
 			/* Keep the parameters of the BIS reported by the
 			 * controller once synchronized to the BIG.
 			 */
-			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags))
+			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags)) {
 				iso_pi(sk)->qos.bcast.in = in;
+				iso_pi(sk)->qos.bcast.framing = framing;
+			}
 
 			hcon->iso_qos = iso_pi(sk)->qos;
 			iso_pi(sk)->bc_sid = iso_pi(parent)->bc_sid;
@@ -2621,6 +2650,9 @@ static void iso_conn_ready(struct iso_conn *conn)
 			memcpy(iso_pi(sk)->bc_bis, iso_pi(parent)->bc_bis,
 			       ISO_MAX_NUM_BIS);
 			set_bit(BT_SK_PA_SYNC, &iso_pi(sk)->flags);
+
+			if (test_bit(BT_SK_BIG_INFO, &iso_pi(parent)->flags))
+				set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 		}
 
 		bacpy(&iso_pi(sk)->dst, &hcon->dst);
@@ -2692,6 +2724,34 @@ static bool iso_match_sync_handle_pa_report(struct sock *sk, void *data)
 	return le16_to_cpu(ev->sync_handle) == iso_pi(sk)->sync_handle;
 }
 
+/* The receive QoS of a broadcast is the one the BIGInfo reports */
+static void iso_big_info_qos(struct bt_iso_qos_ext *qos,
+			     struct hci_evt_le_big_info_adv_report *ev)
+{
+	qos->bcast.encryption = ev->encryption;
+	qos->bcast.framing = ev->framing;
+	qos->bcast.in.interval = get_unaligned_le24(ev->sdu_interval);
+	qos->bcast.in.sdu = le16_to_cpu(ev->max_sdu);
+
+	switch (ev->phy) {
+	case 0x01:
+		qos->bcast.in.phys = BT_ISO_PHY_1M;
+		break;
+	case 0x02:
+		qos->bcast.in.phys = BT_ISO_PHY_2M;
+		break;
+	case 0x03:
+		qos->bcast.in.phys = BT_ISO_PHY_CODED;
+		break;
+	case 0x05:
+		qos->bcast.in.phys = BT_ISO_PHY_HDT;
+		break;
+	}
+
+	/* The BIGInfo doesn't report the HDT rates */
+	qos->bcast.in.rates = 0x0000;
+}
+
 /* ----- ISO interface with lower layer (HCI) ----- */
 
 int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
@@ -2775,7 +2835,8 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			lock_sock(sk);
 
 			hcon = iso_pi(sk)->conn ? iso_pi(sk)->conn->hcon : NULL;
-			iso_pi(sk)->qos.bcast.encryption = ev2->encryption;
+			iso_big_info_qos(&iso_pi(sk)->qos, ev2);
+			set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 
 			if (ev2->num_bis < iso_pi(sk)->bc_num_bis)
 				iso_pi(sk)->bc_num_bis = ev2->num_bis;
@@ -2783,12 +2844,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			big_sync = !test_bit(BT_SK_DEFER_SETUP, &bt_sk(sk)->flags) &&
 				   !test_and_set_bit(BT_SK_BIG_SYNC, &iso_pi(sk)->flags);
 
-			if (big_sync)
+			if (big_sync) {
+				iso_big_info_flag(sk, hcon);
 				err = hci_conn_big_create_sync(hdev, hcon,
 							       &iso_pi(sk)->qos,
 							       iso_pi(sk)->sync_handle,
 							       iso_pi(sk)->bc_num_bis,
 							       iso_pi(sk)->bc_bis);
+			}
 
 			release_sock(sk);
 
-- 
2.56.1

