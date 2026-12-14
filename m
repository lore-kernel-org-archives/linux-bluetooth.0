Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263297;
	b=LqnyY04VeAd8pu5ttk6Orsty6z5EWYKCz2Qj16NNyuKqbFcfuTJIzsZI9/EO97wGEavE
	 wEvgJsUFj2400ka/DPWsntX/mOBccg3e0Xi1WTqbDEojYrkVB09M9tLLCfoMm9fGGh9Ay
	 BHbiKL3WZDFJblxWGW+EkBVjS0G6Zu4MPr4V+u0oIvTHxJJYdym7DV2dD1b6bKNOkMLgx
	 qrDEC2UKUAPukNkk0qirEfJhgxPj9tfx0GRr7J/C8OHK5orijT5XH+AG9J6DDC/iq3ljI
	 O/MtwBWQfJwHbIK8KDlDTqPwlkBC5ailZPeH/WLpDKxCf3eJYzJ3EaPOjA24VvJMQNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vkLoK9ORa8FYankC563g65N2NzP7f0gCFdm4BOEnwU4=;
	b=JRqJCEL0FLM909frRCE/DdstxLgrevS7+wEDEDZLCLoQcAbT101cvLYmj7EFKQbP2irU
	 8h1pYZ52USkt8nAr6SzGNN1JgZbbGp+CrBvvSE82TymNs9k+Sngu+VD2YHqrWa0xCNXHX
	 fJWtkOPPaDJD9Y6BSG6x1t6xlXwnezVhJLkd6jwzMHbOLNQZvCX5ipfE7pjPLSy+4aYpO
	 ndOsxTcymiz7gIIGH58wGKIJIfQiK+thLRYAUn8MY4ddzN46MiCA5jjRF1hh5vW3t1qBC
	 qIrDLcapzFUuq+XeFIQkif+Glt4T6z0GBUL58ayX7CwAPSfXn14usgTe/lplyi7ehhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QS8UXigZ;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D1B606A680
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D1B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QS8UXigZ
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7db2037c561so1594044137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263296; x=1797868096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vkLoK9ORa8FYankC563g65N2NzP7f0gCFdm4BOEnwU4=;
        b=QS8UXigZCymz27z+2ezE5QlqfKMZiyWqiSOAk0DRv/Xkh2BlFS8a8IJjoXvv72/aDw
         duWSitKRNpcjbnm97WI+RAFzZ6xQuIlPxMu+yVOnqLaGiCirDQlIDt25F0AbRZAzPFVw
         dDBAgJxvyH+HNbmNnNvozXITb+cBI5t78NP8rVdPtTb/zuQyqJ+/DMNgjKA5XrvcHySS
         JES4iSnY5OqDjh1vChTx/K4QAm5oTGKeq4Jzw9bHyEZ3QyI7uTYbtva/ifuTmBkADHAA
         tR1dHRJagGEB1G8bQX8JTFyNMlFHArWCWuH1baHmVhSqGeMtdb1d56zefFpjgBK9Ra7A
         vCKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263296; x=1797868096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vkLoK9ORa8FYankC563g65N2NzP7f0gCFdm4BOEnwU4=;
        b=vcIcpKpir6nAkCXIRPzT6xHc7IX8cw43eW9w7tzIWn6drl4m4dUplN1NnQWr/5AdfU
         NVOpH5VuDlATDRoYDEXhQBTsTzju0eLF94nfqAjzIdkDmuIS3bnJI7GetmJcQmAOLAkF
         6YeHZyLmz6+WAeUOo6k2quXSPe+bq0MhYLz+s6+w4lrkC4M6yrkmWBh8/k1j+O5YPiQK
         s7Gq8vUdifDCMs8fY1evZUrep6RYINj2DRA9fbBgWU4j1Xq/Z4I/sscppBndn0WDXlBj
         IK6v8iCcDeoWQ/cfCtmbFt9PLKhWm7mzrlaA5SUWQsG46QvTGzNMCRPEwAZY1iKhRBiM
         yniw==
X-Gm-Message-State: AB4q+uHoWzcb3hkRKAwgh2XpfNi1dSSmBO3E+qu4/AudezVllPzPhj8+
	cP5e6eNOR0nB3lifDE2Eod7G9MMvVDeu3kvPpPx7ipHRXZYshVN5rHmJ5oY+a9TT
X-Gm-Gg: AZFdTZcdW3odBbvlU1nT6MG+u44LWnwz/xyTtYs2Z4FYvhXmsSan3AdFW56zi6K3zVL
	aRwHqtM9XgWUlBVpo5rds90gk+jwp+uzOzlRIpsrwTRN9rCZF2p8qsN2QTuoUEQ/BLNFWWU5YQG
	62Pgm2+jDf4lGLN5JgavSMor+QL1DQfnrOILWnifDpTj2io4BRt2fw7TCa0eQ2RDjO4cf0VQCso
	WnfAMXGz6Ww5EeROnOZOwqq8otm2g3OtGwvX9k144ugzNLhvO1jCvBeMxBrZsfW3m6Whq8e2vhm
	ZEAu0NRAk7/RwnIkUFlxFKpviwAXga23GLlVlw9xXNksZXozKm+22hbMV7mvQIE7bzO9pGWhmQ5
	MNg2o5yxabbB9m8By9SE05i5VbvBTtvxxHqxYaXkbvw48wRd/5So/GBsV4XgMzSK8kLzPBEiPdh
	EIt20WyLJJAYkWE2YO1OkSJSk6LOl8AoNrZktNXuSAfh4MonO+ztqXjaaIQhcbghWuvfbtIw9iZ
	ax6CuFLOoI3YypxXJ3BiMCw/SSyrO4uLv5AvAhlGAQIRyblAD2DF3DXmUZbZP5svj6d/t0Qrf4K
	3FbDLEAUg6aw3S4Nis5zs65TZUPcn/4xlo+vxZLIh9khFL01G6xpBbohXcd5IR4ehjFmBYHGoNs
	mgkFEEw5hXFO8SyO7MYHjAtSZIIZcQnp3gCErDFkj27l9dIPUbfOkh5M=
X-Received: by 2002:a05:6102:f85:b0:7d0:6cf3:d8f3 with SMTP id ada2fe7eead31-7db88ccbb99mr4183014137.18.1797263295756;
        Mon, 14 Dec 2026 07:48:15 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91b47281sm1404575137.11.2026.12.14.07.48.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:48:15 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v11 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Mon, 14 Dec 2026 10:48:04 -0500
Message-ID: <20261214154804.910407-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214154804.910407-1-luiz.dentz@gmail.com>
References: <20261214154804.910407-1-luiz.dentz@gmail.com>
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

Set the receive QoS from the BIGInfo report and keep it for the BIS once
synchronized, with the Transport Latency as latency. Values neither the
BIGInfo nor the BIG Sync Established event report are cleared: the RTN,
which only applies to a Broadcast Source, the HDT rates, an unknown PHY,
and, until synchronized, the latency. If no BIGInfo was received before
the BIG sync was requested, the BIS takes the one its PA sync socket
received since, if any, otherwise its receive QoS is unknown but for the
Max_PDU as maximum SDU. The PA sync socket reports its own QoS, which
the BIG sync is requested with, rather than the one of its connection,
so the BIGInfo report no longer writes the encryption into the latter
without the socket lock. Setting the QoS of the socket keeps the receive
QoS and framing of the BIGInfo.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 31 +++++++----
 net/bluetooth/iso.c              | 89 ++++++++++++++++++++++++++++++--
 3 files changed, 107 insertions(+), 14 deletions(-)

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
index 98070f5e8285..7148b4a18217 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -8056,7 +8056,7 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
 	for (i = 0; i < ev->num_bis; i++) {
 		u16 handle = le16_to_cpu(ev->bis[i]);
-		__le32 interval;
+		__le32 latency;
 
 		bis = hci_conn_hash_lookup_handle(hdev, handle);
 		if (!bis) {
@@ -8076,12 +8076,27 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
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
+		 * before the BIG sync was requested, otherwise they are
+		 * unknown and the maximum SDU is at least the maximum PDU.
+		 */
+		if (test_bit(HCI_CONN_BIG_INFO, conn->flags)) {
+			bis->iso_qos.bcast.in = conn->iso_qos.bcast.in;
+			bis->iso_qos.bcast.framing =
+					conn->iso_qos.bcast.framing;
+			set_bit(HCI_CONN_BIG_INFO, bis->flags);
+		} else {
+			memset(&bis->iso_qos.bcast.in, 0,
+			       sizeof(bis->iso_qos.bcast.in));
+		}
+		if (!bis->iso_qos.bcast.in.sdu)
+			bis->iso_qos.bcast.in.sdu = le16_to_cpu(ev->max_pdu);
+		/* Convert Transport Latency (us) to latency (ms) */
+		memset(&latency, 0, sizeof(latency));
+		memcpy(&latency, ev->latency, sizeof(ev->latency));
+		bis->iso_qos.bcast.in.latency =
+				DIV_ROUND_UP(le32_to_cpu(latency), 1000);
 
 		if (!ev->status) {
 			bis->state = BT_CONNECTED;
@@ -8173,8 +8188,6 @@ static void hci_le_big_info_adv_report_evt(struct hci_dev *hdev, void *data,
 	if (!pa_sync)
 		goto unlock;
 
-	pa_sync->iso_qos.bcast.encryption = ev->encryption;
-
 	/* Notify iso layer */
 	hci_connect_cfm(pa_sync, 0);
 
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index 1ce321c9afa7..57bfb6309775 100644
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
 
@@ -2606,14 +2632,26 @@ static void iso_conn_ready(struct iso_conn *conn)
 
 		if (test_bit(HCI_CONN_PA_SYNC, hcon->flags)) {
 			struct bt_iso_io_qos_ext in = hcon->iso_qos.bcast.in;
+			__u8 framing = hcon->iso_qos.bcast.framing;
 
 			iso_pi(sk)->qos = iso_pi(parent)->qos;
 
 			/* Keep the parameters of the BIS reported by the
-			 * controller once synchronized to the BIG.
+			 * controller once synchronized to the BIG, unless
+			 * they lack a BIGInfo the parent received since the
+			 * BIG sync was requested.
 			 */
-			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags))
-				iso_pi(sk)->qos.bcast.in = in;
+			if (test_bit(HCI_CONN_BIG_SYNC, hcon->flags)) {
+				if (test_bit(HCI_CONN_BIG_INFO, hcon->flags) ||
+				    !test_bit(BT_SK_BIG_INFO,
+					      &iso_pi(parent)->flags)) {
+					iso_pi(sk)->qos.bcast.in = in;
+					iso_pi(sk)->qos.bcast.framing = framing;
+				} else {
+					iso_pi(sk)->qos.bcast.in.latency =
+								in.latency;
+				}
+			}
 
 			hcon->iso_qos = iso_pi(sk)->qos;
 			iso_pi(sk)->bc_sid = iso_pi(parent)->bc_sid;
@@ -2621,6 +2659,11 @@ static void iso_conn_ready(struct iso_conn *conn)
 			memcpy(iso_pi(sk)->bc_bis, iso_pi(parent)->bc_bis,
 			       ISO_MAX_NUM_BIS);
 			set_bit(BT_SK_PA_SYNC, &iso_pi(sk)->flags);
+
+			/* A BIS reports the QoS of its connection instead */
+			if (!test_bit(HCI_CONN_BIG_SYNC, hcon->flags) &&
+			    test_bit(BT_SK_BIG_INFO, &iso_pi(parent)->flags))
+				set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 		}
 
 		bacpy(&iso_pi(sk)->dst, &hcon->dst);
@@ -2692,6 +2735,39 @@ static bool iso_match_sync_handle_pa_report(struct sock *sk, void *data)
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
+	default:
+		qos->bcast.in.phys = 0x00;
+		break;
+	}
+
+	/* The BIGInfo doesn't report the latency, RTN and HDT rates */
+	qos->bcast.in.latency = 0;
+	qos->bcast.in.rtn = 0;
+	qos->bcast.in.rates = 0x0000;
+}
+
 /* ----- ISO interface with lower layer (HCI) ----- */
 
 int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
@@ -2775,7 +2851,8 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			lock_sock(sk);
 
 			hcon = iso_pi(sk)->conn ? iso_pi(sk)->conn->hcon : NULL;
-			iso_pi(sk)->qos.bcast.encryption = ev2->encryption;
+			iso_big_info_qos(&iso_pi(sk)->qos, ev2);
+			set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 
 			if (ev2->num_bis < iso_pi(sk)->bc_num_bis)
 				iso_pi(sk)->bc_num_bis = ev2->num_bis;
@@ -2783,12 +2860,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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

