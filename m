Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275274;
	b=OeS2SP5ONAa46yJ0GotFZqdlVoxMolkyw2dJVWLOBhR/k1JUCyfOaUPQSdoiqijZ8+N8
	 B8dffbMuRDeP5tMWTUqVe1qkAXKg+9tzdza0ANQZLFb1DYO3c+VAFTWwTvPnqXO8HHBCq
	 MN+fXTEouvbSlCPEMaJ604QEuzLQeVbzG3SUlrn3jZqw0h3vWmnEh/+gSF9lEyNPIcQku
	 PZ42HLLTwXwxQk3GlGmXwzyonQzZA0gpN76bfUnb/1IACHOW1wFPR1eHhDfBDWIYqE6D9
	 HAtsuCvqtiPpWxPl8RtKpUTDnWvf48yQgdv2Sj4WyPbiUlBojLXsZETxoqDYGx6qmzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zBjp0ogA3lC0s0Kpjaj9iw72oVBBaye3FxYUwZGZBws=;
	b=gR++QsSxYQ5qb809wfXrA5gwluJL/9Ox4HQmy+J8G2Byg6ADYy6gh9Go0n1tqL/jpYAi
	 ihhOfd+YWvZ+GzTlskmJYnRv1YBfPEEJGF+qqxsOVz+799eaC5V29Sy2COVZyDA/gu4xH
	 /7dFIwpo96Z5ceKRBGo+ANwns+/c/ABegzilXXW+8gh/GqhtoGw8BUYEDQ45/Db9860fX
	 6wkaILeFeip+9S/jUBic5JmKIRVSDVNDo3l2LTFeo0kLJyibH/lzxTSWyjoWu9EzWZhdZ
	 czPVoyDg2vojkMHLg7cC6n0khwz2i/92kui0lFp1lF/CYevh3kRMt/Siju+GeYIdv6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrRxxXPZ;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C9C606A324
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C9C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrRxxXPZ
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db1ef651e3so2198232137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275273; x=1797880073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zBjp0ogA3lC0s0Kpjaj9iw72oVBBaye3FxYUwZGZBws=;
        b=wrRxxXPZxMHGSTRHDJFIo5WDEu3gfORyMamCq7qDvMynAwx4eZtbp/hINWans+yKYO
         xatPeYG8p/IV7IKEAWvBsX4pTSoqdGK6z1hHPXwbwvbMPVLgIhHcQi9roqIEK0PT0wqf
         EzVzas3N20PWS8JCmcZjmVmNNClIOHPDAOtoRyWEyAANCqkV3x5yoScWkIiECyGSeaAM
         YqJylqIhWTQgcoA+rAMqElhnc1JJbsCW9cRzt/wNt8BFOk+n0JVNuetKES8hIz56c9FH
         jjbNVB82ixiKzCl3bQsDMKMVSh9lkmXJzrNYCGM4qDS/f4RAw/LiyQ+NHkIirOSYEsLe
         5WdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275273; x=1797880073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zBjp0ogA3lC0s0Kpjaj9iw72oVBBaye3FxYUwZGZBws=;
        b=cILgxjGrgGSIXyyWgZC8ocDEUp7c2dZAw//Kk0j9JqC+AqzkNqjmZAgHZnTnE0W/Od
         ZJZGlJkK3aBLG69/f7KlAJ3X5sjuT6pL9Lnb4TSXtrHObBIBIj8hfrNbAp03xA5g1fTJ
         xvGou0FdyXPc5aXI/CN54ub01K6DMA4Q2sFXEneuEJf3WblEEBCBQapLc6klZdIYx2Rs
         pbP/fWHWrpPkqBrEFfzkXIyvFNI1lZczN6fFV3fN9/qmAUA/FPesteGwRHxfvtocXNnh
         6vzXLKjbhIImuXdPiGcM0u1Np+tO/fp7GEpN4C0n+O1IL6AkBPR6uSvL7JzrtYze2C8Y
         P8LQ==
X-Gm-Message-State: AB4q+uEvgh2M6v1cHlIFlDs3qCcQ5Y2haSS0bkz7lXIoO0uBlPT53qMl
	ljJALwbqukJVVnx12lrE/tWTOqq5TbNOTpzO1Q72l3Ez1aSZyCD3GTonGsnEZ8WU
X-Gm-Gg: AZFdTZcW6h76eZxR6i1vBJ5FyuGA460MlhXyBp/MN+aJjNBE+1lJ24ALnT8l+moEL4G
	CtrwdrAHeBRieypM1/7yx6ZSmd4Mj0STasVygIh7y7knYKu0e4gAmibpVsmIyuyhQjG0h0gxARq
	jg5FaL2JM/che7O5b+xtVs4PlLQQhYHr0BKr6QVg6IZsyvovkPLfBiHSRzhy6DuEdjOpGfTD8rz
	1elp9jsSjCWcX6/w0MnOBXWMCBoKdq/u/C1TdxlNq3WIdKwuCPNr9dYbvp2Z8M7/HVsNW3bKcjW
	h3uc83PnomerS/ELin+gay+YHFHhd4rPpgpd3iKImO9D6vhFG6yBBu+q+poGBz2Es42ZNpyYIyr
	Ks3q0AreS9PYFZ+duq73HoyksROWOH1Fuwbdb+/2CwU6hpnNlKN32/Uo/qFu5jcWl3f6pIIPkev
	2nqPtCL1QP0/QIN1Jr7QFXCiV0k1lelOa+qyicFm1DMKWsbk7eSj/xQ0sMBUWGOXrywXQYnPc7L
	Kqt/FkQ6jrm0GKQcWbtl+PFu+fuSd5eiVVpNC4ZNp/6f77FrUMzFvt9osO9Vg03Vuuk0rbS+ojw
	TZ4Vv0zTkcVtQrzUfHFrhdBInCg/WaQTQdhNsD8AWTmxOf+lgd6ES30fGWGvAaPVKvijLEbhWYO
	+8q1Y6EJt5KxN6OftStFaKrluHoeQ/k2e9aivbs3NKF13aN0w72eVZg0=
X-Received: by 2002:a05:6102:943:b0:7d0:6cf3:d8f0 with SMTP id ada2fe7eead31-7db8e159191mr3934644137.18.1797275272274;
        Mon, 14 Dec 2026 11:07:52 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1477a5fbesm2260597241.1.2026.12.14.11.07.51
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:07:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v14 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Mon, 14 Dec 2026 14:07:40 -0500
Message-ID: <20261214190740.1155224-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214190740.1155224-1-luiz.dentz@gmail.com>
References: <20261214190740.1155224-1-luiz.dentz@gmail.com>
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
index eee49aa1f93c..871d600f6986 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -730,6 +730,7 @@ enum {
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

