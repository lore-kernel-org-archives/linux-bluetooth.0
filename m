Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272096;
	b=Yu6ipon13i3Sco/v6hQiQ+Ok0a49IhQoGfQHZU7gglrBeucKHLQNlUhHfG6LZanqVCit
	 yUfI9vKEPu3VP4LuHL9ff9tRrlhsTypcL9qULnzS+tJy5UZ0F/dTBipzqZNr5RP+6QfPj
	 rhOB4Ts21dGV4g2SiM170kpYAaPeo0YwozLvCxfk7nSJ433T0liJLpbVeFol70cszpnd/
	 VMC0R8vxVPtn0Tp5h9fnxGxIc4i3fhrzFsOfR/kC8qv9nodg1lv8oy5V0dy6uCkpCe+bN
	 QqjDnXs1hktqALKxdaTk4L5S+X1zJZWV5zu8SwJdyvr3zeTEds5cKhIVefEejqVk0VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gafp3Hyog8Aez4OBuxgbwyp1nhR24eB5S15kZLNOPIw=;
	b=rzhweSk3owtB5iWe7OQsyAN+/cPMiljNUwEPTGjjIRXrocDYPEgJWogTHnkpht4qe4vc
	 vDv1mKqwTvoz/pDxEq+fTahyKtuKwsQbWk0otMtLJJMZJT5Fph2/ocPToWmD6EETbwEtB
	 W/LlRVt/cjS5gZodYE1SINjLWoyap5+HxtzoCbq2EWbBHj3Ol6K2p8hZ97ZwxmsjvWlSf
	 5a/BLkpjjLMQZ262G0xyLnj1VK6ozg0+wVABU93KfN+f96f0N7IgmQd0QeYUW9ID/SHsP
	 sI2aljZL63b7gd6SKlZ9OB0LTryAPOLvJE5ifaBNmkxgy6FVAM4FSqL7yymfjfcoYiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cB1Ts4ch;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78155606A321
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78155606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cB1Ts4ch
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f02e836727so2352446e0c.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 10:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272095; x=1797876895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gafp3Hyog8Aez4OBuxgbwyp1nhR24eB5S15kZLNOPIw=;
        b=cB1Ts4chy45T2MOhJ11oN4T2XDWNUviV05y37XKy/qJsx0NVPCw2xBzjqtYxRt74ih
         FX0Feq70upxSKTKx1xrJb2S9ibdUNY8WJA7WzhhcBDYtoFu9M6KTEc6Dr2ZWYRG2B2lw
         Q6CyVmAUWXfVPo0hicSYGhJ590o03qRGPKNZFu5WURWu0Vhs5au1y1tXGNsnZb0eQID8
         bihzmHVBt6LazzWPza5GTIVk7uOfO7VVIHOF9Zj3bDKkhj/THDYI0ELxfd71zbuHbGDP
         QnUR3wDhJpWJpj6TDEXMe8Df3wubSSLO0e57BJWt5+POc41861IyX2MNk6wINk6V+NQU
         y9WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272095; x=1797876895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Gafp3Hyog8Aez4OBuxgbwyp1nhR24eB5S15kZLNOPIw=;
        b=izDcYmjBhBxahEKghotShcaWb32Sh/jWA2ZF20qKUNwBzjlTwGIdfr6ra6mbDQzlb+
         VcVF11xQ6VhKuOXYcb1Yz6wWd6c662lF/6fOYzSi39fCOMmL7MZp7e0ELjtIpYMzYKno
         B9rvBkBwloFG+VaROnd/7mVDoz7oaz1jZaR7lAzwWC00XFb7LMi0+NNSECMqMCTjF7/B
         Onjb9h6AJLZJoxjkpefcnwJN15ij9WGsYJs/bGuAs6bh4t7ZMwskscHS6ebmx7EZ5lRV
         BXJJG94+W3mN7aHWaSEx4hejgAGGtEaogVgbDF6SUl0V0xJ4Nybr9YzxRHu9gkcpVnWC
         LGEA==
X-Gm-Message-State: AB4q+uElRuL6s0PR3vVzl9JO+3kYwwXa0lgftWj0jPUdvrYbVrkCCp1v
	k76kJRO77zqdbkNMO5YqbW2zdnRsoTEMyKWH2o6MNk4vQLDHOJtC05juPVsXnLQO
X-Gm-Gg: AZFdTZe4+aZIXM8oDoJiuCH9He98Q8H4ciqdY3gmbpaRAP7BsTmIzCr98zvyRyouPdd
	KZhAfeHyef1dMNBwOEw+otKgOXKMHU+UEPW/NP9wOlX5IUCFNVauBQyxQS6TqFye9jN1lXPXbAu
	H9gfmun+RnvrqJ+rWmFBVFYcVanhp7ct1za6FZxyt9wx+htt/OPXk0xSFevXfQ/tCDPeyiauqMu
	xVzkWZFp8uS0bQHptLF905LprFkjeBRyY//5Up4z6+Pb1fm8Ehsnd7nf45/j/bcR6zSrYd7Qm9B
	kM/BgQ5xL3I/4Heuv/GkBwuk5+yYp5ygB3fNEEj/OZLMUBctxRLDmHRIKCHY0gr9UuqmgTPF8dX
	AyieMRa700n/6chuNtJuh89kPfHC0u4imUzDtVeiP8585o8U84x3okTHSp+ALukGjxd62f5LF3r
	01KAA46gxf2iGhy+p0Zm4xNe3Try4zsGcz5decCE5GYlAeMz2hEUoV8siHcymYR6vdodZN0qUYt
	KesDCbrXwHTOB2GlRUPQKbH7hXNGKj7ebbDLtlG9D136qAZiHz4Fv4A3a/cpbVCOWLpKFLQIUc7
	paR57PbBMESfkMfVRn496kppp3GDbYdm8tNN/I31H4sh8GjAsHnKLuFEDZ/WHd1SEEZUHv2ivbh
	n7wLg+9IvjNwrfINA4jBeg7Y76hJiMvZ8zQsBzf2Z0X+aTK648QPaoWKHzKVFpa+PbIVCRgeLHo
	UI
X-Received: by 2002:a05:6122:2094:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f17eacc407mr4804486e0c.18.1797272095321;
        Mon, 14 Dec 2026 10:14:55 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df5502esm2062276e0c.11.2026.12.14.10.14.54
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:14:54 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v13 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Mon, 14 Dec 2026 13:14:42 -0500
Message-ID: <20261214181442.1117052-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214181442.1117052-1-luiz.dentz@gmail.com>
References: <20261214181442.1117052-1-luiz.dentz@gmail.com>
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
Max_PDU as maximum SDU, which is also the maximum SDU if the BIGInfo
reported 0. A PA sync socket reports its own QoS, which the BIG sync is
requested with and setting its QoS updates, rather than the one of its
connection, so the BIGInfo report no longer writes the encryption into
the latter without the socket lock. Setting the QoS of the socket keeps
the receive QoS and framing of the BIGInfo. The sockets the BIGInfo
applies to are looked up by the identity address of the controller,
which PA sync sockets have as source, rather than its public address.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |   1 +
 net/bluetooth/hci_event.c        |  33 ++++++---
 net/bluetooth/iso.c              | 119 +++++++++++++++++++++++++++----
 3 files changed, 131 insertions(+), 22 deletions(-)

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
index 98070f5e8285..420015820e46 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -8056,7 +8056,7 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
 	for (i = 0; i < ev->num_bis; i++) {
 		u16 handle = le16_to_cpu(ev->bis[i]);
-		__le32 interval;
+		__le32 latency;
 
 		bis = hci_conn_hash_lookup_handle(hdev, handle);
 		if (!bis) {
@@ -8076,12 +8076,29 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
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
+			bis->iso_qos.bcast.framing = 0x00;
+			clear_bit(HCI_CONN_BIG_INFO, bis->flags);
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
@@ -8173,8 +8190,6 @@ static void hci_le_big_info_adv_report_evt(struct hci_dev *hdev, void *data,
 	if (!pa_sync)
 		goto unlock;
 
-	pa_sync->iso_qos.bcast.encryption = ev->encryption;
-
 	/* Notify iso layer */
 	hci_connect_cfm(pa_sync, 0);
 
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index 1ce321c9afa7..b77f62c395e9 100644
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
@@ -647,8 +648,15 @@ static int iso_connect_cis(struct sock *sk)
 
 static struct bt_iso_qos_ext *iso_sock_get_qos(struct sock *sk)
 {
-	if (sk->sk_state == BT_CONNECTED || sk->sk_state == BT_CONNECT2)
+	if (sk->sk_state == BT_CONNECTED || sk->sk_state == BT_CONNECT2) {
+		/* The QoS of a PA sync is the one of its socket, which
+		 * the BIGInfo updates and the BIG sync is requested with.
+		 */
+		if (iso_pi(sk)->conn->hcon->type == PA_LINK)
+			return &iso_pi(sk)->qos;
+
 		return &iso_pi(sk)->conn->hcon->iso_qos;
+	}
 
 	return &iso_pi(sk)->qos;
 }
@@ -1866,6 +1874,18 @@ static void iso_conn_defer_accept(struct hci_conn *conn)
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
@@ -1905,6 +1925,7 @@ static int iso_conn_big_sync(struct sock *sk)
 	}
 
 	if (!test_and_set_bit(BT_SK_BIG_SYNC, &iso_pi(sk)->flags)) {
+		iso_big_info_flag(sk, conn->hcon);
 		err = hci_conn_big_create_sync(hdev, conn->hcon,
 					       &iso_pi(sk)->qos,
 					       iso_pi(sk)->sync_handle,
@@ -2219,6 +2240,14 @@ static int iso_sock_setsockopt(struct socket *sock, int level, int optname,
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
 
@@ -2606,14 +2635,30 @@ static void iso_conn_ready(struct iso_conn *conn)
 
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
+					/* At least the maximum PDU */
+					if (!iso_pi(sk)->qos.bcast.in.sdu)
+						iso_pi(sk)->qos.bcast.in.sdu =
+								in.sdu;
+				}
+			}
 
 			hcon->iso_qos = iso_pi(sk)->qos;
 			iso_pi(sk)->bc_sid = iso_pi(parent)->bc_sid;
@@ -2621,6 +2666,11 @@ static void iso_conn_ready(struct iso_conn *conn)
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
@@ -2692,6 +2742,39 @@ static bool iso_match_sync_handle_pa_report(struct sock *sk, void *data)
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
@@ -2701,9 +2784,16 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 	struct hci_evt_le_big_info_adv_report *ev2;
 	struct hci_ev_le_per_adv_report *ev3;
 	struct sock *sk;
+	bdaddr_t src;
+	u8 src_type;
 
 	bt_dev_dbg(hdev, "bdaddr %pMR", bdaddr);
 
+	/* PA sync sockets have the identity address of the controller as
+	 * source, as the connection they come from.
+	 */
+	hci_copy_identity_address(hdev, &src, &src_type);
+
 	/* Broadcast receiver requires handling of some events before it can
 	 * proceed to establishing a BIG sync:
 	 *
@@ -2721,7 +2811,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 	 */
 	ev1 = hci_recv_event_data(hdev, HCI_EV_LE_PA_SYNC_ESTABLISHED);
 	if (ev1) {
-		sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr, BT_LISTEN,
+		sk = iso_get_sock(hdev, &src, bdaddr, BT_LISTEN,
 				  iso_match_sid, ev1);
 		if (sk && !ev1->status) {
 			lock_sock(sk);
@@ -2735,7 +2825,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 
 	ev1a = hci_recv_event_data(hdev, HCI_EV_LE_PAST_RECEIVED);
 	if (ev1a) {
-		sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr, BT_LISTEN,
+		sk = iso_get_sock(hdev, &src, bdaddr, BT_LISTEN,
 				  iso_match_sid_past, ev1a);
 		if (sk && !ev1a->status) {
 			lock_sock(sk);
@@ -2750,7 +2840,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 	ev2 = hci_recv_event_data(hdev, HCI_EVT_LE_BIG_INFO_ADV_REPORT);
 	if (ev2) {
 		/* Check if BIGInfo report has already been handled */
-		sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr, BT_CONNECTED,
+		sk = iso_get_sock(hdev, &src, bdaddr, BT_CONNECTED,
 				  iso_match_sync_handle, ev2);
 		if (sk) {
 			sock_put(sk);
@@ -2759,10 +2849,10 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 		}
 
 		/* Try to get PA sync socket, if it exists */
-		sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr, BT_CONNECT2,
+		sk = iso_get_sock(hdev, &src, bdaddr, BT_CONNECT2,
 				  iso_match_sync_handle, ev2);
 		if (!sk)
-			sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr,
+			sk = iso_get_sock(hdev, &src, bdaddr,
 					  BT_LISTEN,
 					  iso_match_sync_handle,
 					  ev2);
@@ -2775,7 +2865,8 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			lock_sock(sk);
 
 			hcon = iso_pi(sk)->conn ? iso_pi(sk)->conn->hcon : NULL;
-			iso_pi(sk)->qos.bcast.encryption = ev2->encryption;
+			iso_big_info_qos(&iso_pi(sk)->qos, ev2);
+			set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 
 			if (ev2->num_bis < iso_pi(sk)->bc_num_bis)
 				iso_pi(sk)->bc_num_bis = ev2->num_bis;
@@ -2783,12 +2874,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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
 
@@ -2809,7 +2902,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 		u8 *base;
 		struct hci_conn *hcon;
 
-		sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr, BT_LISTEN,
+		sk = iso_get_sock(hdev, &src, bdaddr, BT_LISTEN,
 				  iso_match_sync_handle_pa_report, ev3);
 		if (!sk)
 			goto done;
@@ -2864,7 +2957,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 release3:
 		release_sock(sk);
 	} else {
-		sk = iso_get_sock(hdev, &hdev->bdaddr, BDADDR_ANY,
+		sk = iso_get_sock(hdev, &src, BDADDR_ANY,
 				  BT_LISTEN, iso_match_dst, BDADDR_ANY);
 	}
 
-- 
2.56.1

