Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260788;
	b=K4UKMMVZiLHtAa4gFWMSepzaww9mJsZ8joT5tXjaQTr2rPf4GC6ljSJndj5opD+y6miT
	 CFRqku2CWuiLLMlYg2tyuvsO16ukEhXhkVKUhXCLLMTCo08DDv4lTPoscBbPbpUUksP3h
	 m1xbPm3mmDWD+p/fv0kzxh/gtU+MzxJQqiTsXo0UeGzIho1Y0eTb9PQxCXdWsgU3Z9yje
	 4zG798vJYgTyYfhDWpYOc3zv03LFIqIY8IHBVQB7vzhhI2CEdp+U4Zj5fY/T2KqhSVRVC
	 L2x9K9ZLmcqX7WA9b0/OtYmWT2+JPgVNROThWqBJuEduIJBuOvBPmV+Ssdv0EWxAZjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XRmzsjoLy/NUoaRquIMJbbsnmaX8lNRRj8QXVBvAxcI=;
	b=oPW/rsBQcyGBCpbJ2+JyEWOylfb0O8siNv/IAG3sjEM8BmgJCUkccocMmxN8VvR04CiG
	 ZeaNlGbCX2Y8zDYC3trZ4A53HjkH1mSHmLnO4OwJ1dSIqHQbVGfSRq77dmnf9nIJWPRTS
	 5hJfVzFoXPWzinwBuylrn5XZ1XGMap57bDDOLVX8DsEDe3posddif9PokE3HUSOM3KgGx
	 1tpAMkrbB+U7rbaG85no4485FMd8zhg2ms7Ax9VjxezGsbuHf662YALVnGOQLOmj4eKGi
	 XN45HWhCp6+/MZUTBOZunBF4cMookXeSpEI1yGfaqq25tCQObbQwYp1Qe9h4o6dy8Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GoYQMP/C";
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DEF606A32C
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8DEF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoYQMP/C
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7db1bb9523aso94946137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260787; x=1797865587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XRmzsjoLy/NUoaRquIMJbbsnmaX8lNRRj8QXVBvAxcI=;
        b=GoYQMP/CSyBX41Aw32hK3i6tPmjUpfhSQ/qb6MGlUIvoG5sOlScKD6O6q9bUc4/XIf
         cPgzw27uKsN/+aK5EV0EED5SX/pBelcDga6NzkFyIF8B+0lEMxaiEFfduKMDL9SSGYsP
         hN+E+I+SIS5tWc1QobSRGAAynz5sIPfXpuivHaN9ZDOVG+PjP5AM5wNouGbkauoLH2WN
         NDR+Ql+6dKjy53kpGgudjKAjvHzFG8RVLbUyHRs28tTMYUxSj6nJ18Fu3W4aBsBJ7RKx
         TljaPNx1GdyoC99JYgsVXgsySnh7ovFvOrAYv+7+BtTk05lvZbSiQ5MBE+PhmAUy14zg
         oZSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260787; x=1797865587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XRmzsjoLy/NUoaRquIMJbbsnmaX8lNRRj8QXVBvAxcI=;
        b=GIehRp+IjtgJAgqRczsEKCowFvnasn6oHjnuBdK9EvZ8NiWiPvHMcKns0+D7XkcHxi
         NeT107BwbFrUfzs5J2uh8ammgz41uP5015QweHxl57oCr6tcQZNi7r9mYxQqGgyzNK0g
         8Ot0w8eXZlI7lOMARSPjmBTDreC1EhcnJvjAnrghcjDpjTJuNRHVUi2ZCBqkqNf1/bPZ
         KtN7vqlxk+Mc5Q6bjIO8QIvaTEVECyeRYXtX5q5BwPWN/BAt2ZE3gm3KZ7k0dgWkiefn
         PxHOjKEOdx48iRR1KJo6gXpDjBR5TwjcvkvCeufExALr01Iruzd8RUT2cuSgrrhryBES
         bDFw==
X-Gm-Message-State: AB4q+uH9S0dEQAEPEMy2+E6KDmZhKN52XG3k6FUwtpPxwjFZbxPyssJM
	5+umJbqfT5Y+3zF25WDScaet22bBmiHrTr1W8sX/n7jpF99zfrUovzV4VoeV8b9W
X-Gm-Gg: AZFdTZeXPVtFTvpnn5B3P81rHjX+APUdUtCy/WO2ehZZT3ZuwjJbYo7CuIxbco2v6oL
	PuZF/a4SzCu2NG2K8HiXBGBGRGs90A/trFNt2JtCRyI3VwgvMCILvQ4gRf5Y9b1PTXV42XcnxSR
	e5Nq2MxNMjWxfoVQtGsbCiFp5q4ldq300yCwdUf20WEGF/z6tBwPRmfttzgRPV/ESlD7euFmoAt
	LSl9hesszaSVzwlR+Mc3TL9hCvY1bYxipsAvME19//MSc5MWHfVrW2f7mNlCRLqXJaBpkDCJfPV
	xdEGhOMLUv9rBB+33CHsVIPD3T7laXLqLMI283Nh+2ORanYfhlNJy92QE2lcsmMZX60j44aFMT9
	hWuuO6xbym6K28aLUYfGAA44W245rOSGiZjrjzn4BU/DAVlCAQXWf+LxmcucgctopLNlMz+8vNu
	/kBqzA7I/dHMGJ84hJodnYqqaPJ/rllTYQEN0YZywwD+mhn15gN/1sfoCsjsdjkEKTbLuaQ17Q3
	eYAb0WiZCOHL5j/XjM/JPEEKQBJS8b4UBaYzkpHCfo2KWdFAqOT0EkSEWWQ5puA0HCtKMhbpQQ6
	7MvN/TVxPtBwM5TwlSy+D8JyJ1eNshPyTND7lWHUTRHxPVL4aaEl3Xxna1JFxJbIc7lE7DHeYEC
	eD+DJCJ/NZsQwRqg6cQKKYE3GpKW+RFzqi/IKZdSEJdxMgEL9K7mGZWQ=
X-Received: by 2002:a05:6102:418c:b0:7c4:613b:2e22 with SMTP id ada2fe7eead31-7dbb7eb15d6mr115929137.10.1797260786670;
        Mon, 14 Dec 2026 07:06:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91ad1c20sm1363929137.6.2026.12.14.07.06.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:06:26 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Mon, 14 Dec 2026 10:06:18 -0500
Message-ID: <20261214150618.881285-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214150618.881285-1-luiz.dentz@gmail.com>
References: <20261214150618.881285-1-luiz.dentz@gmail.com>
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
rates, which the BIGInfo doesn't report, the RTN, which only applies to
a Broadcast Source, and the latency, which is only known once
synchronized to the BIG, are cleared. A BIS reports the QoS of its
connection, as set when synchronized to the BIG.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 25 +++++++----
 net/bluetooth/iso.c              | 73 ++++++++++++++++++++++++++++++--
 3 files changed, 87 insertions(+), 12 deletions(-)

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
index 1ce321c9afa7..c48ee778d3b2 100644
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
@@ -2621,6 +2650,11 @@ static void iso_conn_ready(struct iso_conn *conn)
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
@@ -2692,6 +2726,36 @@ static bool iso_match_sync_handle_pa_report(struct sock *sk, void *data)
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
+	/* The BIGInfo doesn't report the latency, RTN and HDT rates */
+	qos->bcast.in.latency = 0;
+	qos->bcast.in.rtn = 0;
+	qos->bcast.in.rates = 0x0000;
+}
+
 /* ----- ISO interface with lower layer (HCI) ----- */
 
 int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
@@ -2775,7 +2839,8 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			lock_sock(sk);
 
 			hcon = iso_pi(sk)->conn ? iso_pi(sk)->conn->hcon : NULL;
-			iso_pi(sk)->qos.bcast.encryption = ev2->encryption;
+			iso_big_info_qos(&iso_pi(sk)->qos, ev2);
+			set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 
 			if (ev2->num_bis < iso_pi(sk)->bc_num_bis)
 				iso_pi(sk)->bc_num_bis = ev2->num_bis;
@@ -2783,12 +2848,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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

