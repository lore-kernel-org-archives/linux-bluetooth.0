Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269336;
	b=kmgBgLiYanARhpmV7xVzjl35cKd3D95vjL4m9U75HM9yyDmws1+gH+6VF6pplxqBKJU9
	 QcxHqO+07i8jS2hrkR1kOCREiyvtiOx8FtsOyWbWBVw+HJ6kEn2mMlzscS/q6VPMDgX7+
	 bGd3Xs2qUpW7b3IHBSSQGiJNcAbZyYWtzoKE+wM2k/ywkwf9z6Oi20lGeIa5/K8Oeb2D3
	 dZpqmTZuNZS7KSAH3q0KLivuQ8g4+sL3CTSy1yUbToSG6KoxSTEso8LuHvnuMz2wEkq+l
	 fqZ0pjEsSltrS5Uq+7weJashhNa9/HJaxrIHaL9yl+PMmgWiBwRpIaCUPEFFc18aQnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kj92ldzi7ZwYRfAu/otTCn7ugEvGv3N4/mW+llCqS/Q=;
	b=WYEKnleW769yAeJWP5MaKRo6adjGkTGvT3h8OvIkXL7ggtXEZAE+RsDqIiD41GUd/aPs
	 zEQDmRW5sJSrZneM+V9QaRwh0Zj+vL3aFbNnmuW8ipw95TOSOzAaq1V1j0xVyapL7Y4Hj
	 YlVUjMPo75FPpbokwkanWZpTogL1GpJCIXdlbXMXNxF00jvl/7uLZ6r/s3i+dqOZ/TR8T
	 ZPZeyN12KZjEKjln3riCitYJjfagTF8HMWVsu3XYC0Ld4V2YmCtVMnBVNuvKA3DBTALXK
	 4ZetKvMTi6ZM0619gTzmZPZzE0fHFOAJv+KbNkrthfJ4NvddKycoP29zHxT6GuXBy9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGmVVi9R;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F699606A32C
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F699606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGmVVi9R
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7d88baba78dso871051137.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269335; x=1797874135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kj92ldzi7ZwYRfAu/otTCn7ugEvGv3N4/mW+llCqS/Q=;
        b=MGmVVi9RYIEKPWTlsLKsf+zoLFHEZk3tjSvo63JWnMhoLygRadK1umukixxUIGQZwL
         +Onh/FDtapCSNe9ncacxEFxnhPg2//vtPNYGcmx8fuKYXD3HJc/MZM7NkuMgCyBdUPhI
         ZndjADfDH7jlFpisr4Pe/eDxIlZJwPzVfRp1ZFUc2hgdRThjHbJsBrt/L0Y6xn/2UfBB
         U2tkbVQU+Ivopp1rhySsm+pm37rohhHzvl7iUvcSgLIGTRymzhG/QG5sijUiXAIdpM+T
         v5aRaRXkKabrwZyeFnaNKYX82BseD0BJvOHqkebcfnEseHZEgmlZq0NRf0Ivxt8aN9zK
         mtBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269335; x=1797874135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kj92ldzi7ZwYRfAu/otTCn7ugEvGv3N4/mW+llCqS/Q=;
        b=gjIR5PQrUgIuIQ0oig3vEMjlKY0zh+5ilJ4APfm9mFhXZ7qFGcWFjltm08Wos4yvQA
         XYyHcKqplqp4ngNrlkEhe10LyeXqhSj0RVLyanxzCNu6Sqob+mUYJc86lVhEld/jNyFm
         qY60CPPsZEStZS4NRlpWPE0I2osiBouEM9QEH8GZ/IEKq9PbqJOvT5cI/RWsVvGz27Dy
         7j2lXYHWn0guth8YfUdPCHQD9CWbl6NeVOaa+HK26qIRHv7g7hCk4RESfTuKMAiA1aHb
         bmt8GlCj8FZVCdeYRLVaEANcnhatKA0SC+toFogkX0mUzXHlTL0OCnxo8fM+uneqUGCJ
         axGw==
X-Gm-Message-State: AB4q+uGEZG4k/aGMjbPn/BaWu4JwQfMZAIubXYuNYIyk8+qBeqY/vOUH
	OPSA2uz7B/5pPJy9NcHBKRNhptaVlfMdB/C9iwYHgxs5b/y3wtzZuLppoFRvvaaA
X-Gm-Gg: AZFdTZd052x34olX9jwN9v9vWuQHYMTVNZFkbbo3axJWX4uMvZjEMbFD2F9kA5xLrMZ
	UrJhe2Qv+MB21syY8zPVMCNdjb69s0P+l5EBlYQxmyoJK3qSGjLQcmDt3TIu6GRO1psYrkAteG9
	92ooveeMN8JWFdck+a6/Scnz3NSMSvSJ9cLT0eJlZJA88ufuUCB261Uz5ag9lw0lXvZ5vOEU0/V
	bX6uxz7dy/8BGlI17UIpP3pjD08a0/LNsObwE7XziW6PDPqspltIBy8QsF+SQWJR34XRFdCuC+M
	fcRDxeOMxh62YsMFy4L7Dd6kIsP9WYUZDp+GNtvU7NCEP6ZzK43vF5iD6qEynevDblKNIk93bEV
	ybVCwW1YKju/EPILj14E4HbZNXnCUXO5oGYLI9Kq9pqGEYdXpfj32BHfIuiQSvTtwv6ZBc0nGnm
	paEiIw8oCvlBaDrL8yFhy9uOLf4IL6zzgrTh1/muqbh95VKuVxLn0zOcOMhi7js55usJ6LcBwAf
	T0GECJxNc8p73/NKPGew+u6Tm2JRSA4Y3xmV801qxoMJPU5SC+ma/YiF+38cpnC6e7D6EfPdMKP
	BtDRPHLH/FIDI0jsK8GfqYZEJdwSZCkwBne+cT7K3Q+W2DvLm3D21LDqBBUlcGivQvl4AMYwkT9
	QZVqt3STJNIHeZjNes2NlOm2II8ucbdmHnHDCm+pdLhiP+qv9F9aRscc=
X-Received: by 2002:a05:6102:5494:b0:7c3:472d:be6b with SMTP id ada2fe7eead31-7db89073b32mr3905624137.33.1797269334775;
        Mon, 14 Dec 2026 09:28:54 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993d8esm2273169241.5.2026.12.14.09.28.54
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:28:54 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v12 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Mon, 14 Dec 2026 12:28:42 -0500
Message-ID: <20261214172842.1053796-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214172842.1053796-1-luiz.dentz@gmail.com>
References: <20261214172842.1053796-1-luiz.dentz@gmail.com>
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
QoS and framing of the BIGInfo. The sockets the BIGInfo applies to are
looked up by the identity address of the controller, which PA sync
sockets have as source, rather than its public address.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |   1 +
 net/bluetooth/hci_event.c        |  31 ++++++---
 net/bluetooth/iso.c              | 110 +++++++++++++++++++++++++++----
 3 files changed, 121 insertions(+), 21 deletions(-)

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
index 1ce321c9afa7..cef3063f96c1 100644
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
@@ -2701,9 +2777,16 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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
@@ -2721,7 +2804,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 	 */
 	ev1 = hci_recv_event_data(hdev, HCI_EV_LE_PA_SYNC_ESTABLISHED);
 	if (ev1) {
-		sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr, BT_LISTEN,
+		sk = iso_get_sock(hdev, &src, bdaddr, BT_LISTEN,
 				  iso_match_sid, ev1);
 		if (sk && !ev1->status) {
 			lock_sock(sk);
@@ -2735,7 +2818,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 
 	ev1a = hci_recv_event_data(hdev, HCI_EV_LE_PAST_RECEIVED);
 	if (ev1a) {
-		sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr, BT_LISTEN,
+		sk = iso_get_sock(hdev, &src, bdaddr, BT_LISTEN,
 				  iso_match_sid_past, ev1a);
 		if (sk && !ev1a->status) {
 			lock_sock(sk);
@@ -2750,7 +2833,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 	ev2 = hci_recv_event_data(hdev, HCI_EVT_LE_BIG_INFO_ADV_REPORT);
 	if (ev2) {
 		/* Check if BIGInfo report has already been handled */
-		sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr, BT_CONNECTED,
+		sk = iso_get_sock(hdev, &src, bdaddr, BT_CONNECTED,
 				  iso_match_sync_handle, ev2);
 		if (sk) {
 			sock_put(sk);
@@ -2759,10 +2842,10 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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
@@ -2775,7 +2858,8 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			lock_sock(sk);
 
 			hcon = iso_pi(sk)->conn ? iso_pi(sk)->conn->hcon : NULL;
-			iso_pi(sk)->qos.bcast.encryption = ev2->encryption;
+			iso_big_info_qos(&iso_pi(sk)->qos, ev2);
+			set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 
 			if (ev2->num_bis < iso_pi(sk)->bc_num_bis)
 				iso_pi(sk)->bc_num_bis = ev2->num_bis;
@@ -2783,12 +2867,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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
 
@@ -2809,7 +2895,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 		u8 *base;
 		struct hci_conn *hcon;
 
-		sk = iso_get_sock(hdev, &hdev->bdaddr, bdaddr, BT_LISTEN,
+		sk = iso_get_sock(hdev, &src, bdaddr, BT_LISTEN,
 				  iso_match_sync_handle_pa_report, ev3);
 		if (!sk)
 			goto done;
@@ -2864,7 +2950,7 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 release3:
 		release_sock(sk);
 	} else {
-		sk = iso_get_sock(hdev, &hdev->bdaddr, BDADDR_ANY,
+		sk = iso_get_sock(hdev, &src, BDADDR_ANY,
 				  BT_LISTEN, iso_match_dst, BDADDR_ANY);
 	}
 
-- 
2.56.1

