Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005789;
	b=102SleaJQ30E4jM/zi7Eoynzrj5ViS3jmUJ4TcclhM5MoeqUtLOvtHm4rtEeN6ocDQ15
	 mfjKY8eKhje0N0cmHArqNstxA6b51SKSjjcKTAmMTJ83U+fl4zxj5L2NPbBO2S+Ts07uK
	 1yqdY949d/mjExe09mK1rl/A5HadnfYKLJ+YxWgGCvgZrJfEiKfHOZnFrMCg+cTCg6x1t
	 urjmTu8bXRJT3yD6eV/C0YcH5QQjYabmHKAr6+u3D47DiWHJK5uBV8uqIFNoiGFd5MYCM
	 pDV8t8vktF0qvYdjjlbPOk582FI+nc2itow0WJmMvVc6QYRL/ymNN1LECKWlvZ7dN1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xIoX5Jf2UBVQwLkiA3A89A9WTGADdziVI15UwcTNoPw=;
	b=1PngsMlBNETD/37jL+rxC+bZErxdjxzCpWuBl+KaFGCS7VZWLAvKSX1bfFD6eiyPOj1v
	 7UIT6IH3VBe9dw9og7rYoYKT7wE8wzsD4lYxC2QAErAc4uDVnjVa5N4m0n78m8m1lqyXh
	 jkacCTWIyUhTt5MHVrBGCFes5RjcjgqWULiXEnI3FJRU+0FQWWEYOj8KW7eLNNwq/qdTR
	 IbbTlUmYw0n9aX4Wg/D/XmbTlOfKRLnvObFh+2bGdytdQ8iZg8VVPkK50EYp9+nPyZoZz
	 vMJTLV8H3oDT61uXXYcFPVTwvYEU6lJFgMkMrT3dO/gH4wC160DPEMywObfdi5eR//g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYlDJtYP;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E761606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E761606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYlDJtYP
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-745497ac8fcso494176137.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005788; x=1797610588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xIoX5Jf2UBVQwLkiA3A89A9WTGADdziVI15UwcTNoPw=;
        b=XYlDJtYP4HD0qk53eMNPxrnv9m7G4+KUEPWp0ChjxsuHDHaQFZ6EpDC62/SBjtryeL
         6IgWNl+6dre2yMsX5KM00SosB0+UVZgQlfznUP0IwhaadxHVIkNVfkXOHAc4LhNBkAWc
         eRWQxwNUSv/gmdBDOftQkaGAsdAd8D6IHA9crxhafHF6eIj49MoFTUNQ8uhaqxHG4hOC
         kZ+lm0Dpj9yUVCFB+Tn7QEKvahWXg2h/okvYm2de3awpPIh1GwrIFObSHlgmvDjTqoa0
         WXtPvZY0rt+wrgD62fhKLUoMV9yis6Ok9Zq3IU9o96ofAzeMgL58GdAi+hEy6sXAmxoZ
         0JWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005788; x=1797610588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xIoX5Jf2UBVQwLkiA3A89A9WTGADdziVI15UwcTNoPw=;
        b=OxCsEmhdjmgP9O1P6l5gVOxqkqSUErwrSiZQrxgahLGGlAxsh64sozu+kfTXb9fmcm
         ngIhaAtFnMoN2EMvcyZ83keawweuRy5oPRFsstbc3Rj+ZBPWsyuL9OZ4AThSloRO34NX
         KruHJ/jEaNHcLC/lmFMFoKyAytiKrwJBn/2jecLN3/QhxZ23UY0GMXWcmnAxRZ4MReZW
         0uWCmCx3/r3Omu7hvmeVtd9f5/PJDHAMhpFRxyw46iGy3yLJKeTduvYH96b/GGOikVKq
         VjolsjphboVSv0aXRQFR5FJvmwLjzVLEGfB8MjALXApxSxnRWCDF1wmtwPElQ3WZADkG
         PZCQ==
X-Gm-Message-State: AB4q+uGsyJpx9SqnKIjIbD0dGqhyGgXBWTngmht62FlDiYel131so2dW
	O2o5AnAaBady0WmL74NPyfPHIogUIIUhtfVwQvkcwhFU3wWP1/J0mzGcuWK9DPoZ
X-Gm-Gg: AZFdTZdkAdup3dFlvtnbvbnzRDszp4jCDjJGP+mpF6+3654vgD+TYTbn89b5Wg4mnR0
	/YDlXPoYKB4aMKLSzU/pYr3aAfwcLAJPr4xyrK+ej8ASK95vumcuJtAaoQK+f+Ar1d04KuxQ4WY
	TioMxJCvDEHbmO/RiHZ1W6GTHOTwpe8kXNf6pEKqHlDqdaol/QHvoVLrFmZ23/kpnHX8ezOMCi1
	vG6IiI68ZSo8TLX8e/qqhhNc3avKMxnYRGFBvnsd0CTLlWYa0BnSCNXFgB0KEXhpqrLhmH5hSLJ
	DTd+1Vr4ppQnFjtVOYLOJaqM4BOMEAW0qmXyvwPHrS5CbDTM0apiSu3+uYS0QLoxXjYnd0slx0+
	bBBpglJaCgJgOd2JlZZrWzq+Ol7DXbWBzd5eODAdVrzRmU5/v7JmkcDuGi+lMaX8TVLRSz7ZdFj
	koLlrUV/eY9zPOiFba67SmvobBJhEy8GiXVllSFB3zR5vtEywiRlDcrrrWpybJr0zZgxPDgDuuv
	Iizxe7GEW8JASnz/LiNJAZ96y8jMgVycL4YNSot6TBmgHwdk8D80Qko/2Ik28VPDYFNWuKGlQmx
	7ayFUhDDal3gsEw3aeMl12fAoIqtt8QKRuxespEj57+mm7C+6Y+qkA7+id81c9aXDaMFYXktCPk
	14/2XMVGplYYwDUdO7xX0Gacgv3jdHKyqndRUyj5U7rm0fIN/1h4YXlc=
X-Received: by 2002:a05:6102:2926:b0:7bd:732e:c615 with SMTP id ada2fe7eead31-7db73327ea7mr2561808137.26.1797005787582;
        Fri, 11 Dec 2026 08:16:27 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72a4f2f7sm1162267137.2.2026.12.11.08.16.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:16:26 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v7 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Fri, 11 Dec 2026 11:16:15 -0500
Message-ID: <20261211161615.4124096-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161615.4124096-1-luiz.dentz@gmail.com>
References: <20261211161615.4124096-1-luiz.dentz@gmail.com>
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
maximum SDU if no BIGInfo was received by the socket before the BIG
sync was requested, or if it reported a maximum SDU of 0. The QoS of
the PA sync is not updated once the BIG sync is requested, as it is
then in use by it, until all of its BIS are accepted. Setting the QoS
of the socket keeps the receive QoS and framing of the BIGInfo, and the
HDT rates, which the BIGInfo doesn't report, are cleared.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 23 +++++++---
 net/bluetooth/iso.c              | 73 ++++++++++++++++++++++++++++++--
 3 files changed, 87 insertions(+), 10 deletions(-)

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
index 98070f5e8285..1ae329dd6e7e 100644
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
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index 1ce321c9afa7..d510b37a8cac 100644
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
@@ -1723,6 +1724,19 @@ static int iso_sock_accept(struct socket *sock, struct socket *newsock,
 			set_bit(BT_SK_DEFER_SETUP, &bt_sk(sk)->flags);
 			clear_bit(BT_SK_BIG_SYNC, &iso_pi(sk)->flags);
 			sk->sk_state = BT_CONNECTED;
+
+			/* Catch up with a BIGInfo received during the BIG
+			 * sync, which did not update the PA sync QoS.
+			 */
+			if (test_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags) &&
+			    iso_pi(sk)->conn && iso_pi(sk)->conn->hcon) {
+				struct bt_iso_qos_ext *qos;
+
+				qos = &iso_pi(sk)->conn->hcon->iso_qos;
+				qos->bcast.encryption = iso_pi(sk)->qos.bcast.encryption;
+				qos->bcast.framing = iso_pi(sk)->qos.bcast.framing;
+				qos->bcast.in = iso_pi(sk)->qos.bcast.in;
+			}
 		}
 	}
 
@@ -1866,6 +1880,18 @@ static void iso_conn_defer_accept(struct hci_conn *conn)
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
@@ -1905,6 +1931,7 @@ static int iso_conn_big_sync(struct sock *sk)
 	}
 
 	if (!test_and_set_bit(BT_SK_BIG_SYNC, &iso_pi(sk)->flags)) {
+		iso_big_info_flag(sk, conn->hcon);
 		err = hci_conn_big_create_sync(hdev, conn->hcon,
 					       &iso_pi(sk)->qos,
 					       iso_pi(sk)->sync_handle,
@@ -2219,6 +2246,14 @@ static int iso_sock_setsockopt(struct socket *sock, int level, int optname,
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
 
@@ -2606,14 +2641,17 @@ static void iso_conn_ready(struct iso_conn *conn)
 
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
@@ -2621,6 +2659,9 @@ static void iso_conn_ready(struct iso_conn *conn)
 			memcpy(iso_pi(sk)->bc_bis, iso_pi(parent)->bc_bis,
 			       ISO_MAX_NUM_BIS);
 			set_bit(BT_SK_PA_SYNC, &iso_pi(sk)->flags);
+
+			if (test_bit(BT_SK_BIG_INFO, &iso_pi(parent)->flags))
+				set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 		}
 
 		bacpy(&iso_pi(sk)->dst, &hcon->dst);
@@ -2692,6 +2733,23 @@ static bool iso_match_sync_handle_pa_report(struct sock *sk, void *data)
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
+	/* LE 1M, LE 2M and LE Coded are values 0x01 to 0x03 */
+	if (ev->phy >= 0x01 && ev->phy <= 0x03)
+		qos->bcast.in.phys = BIT(ev->phy - 1);
+
+	/* The BIGInfo doesn't report the HDT rates */
+	qos->bcast.in.rates = 0x0000;
+}
+
 /* ----- ISO interface with lower layer (HCI) ----- */
 
 int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
@@ -2775,7 +2833,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			lock_sock(sk);
 
 			hcon = iso_pi(sk)->conn ? iso_pi(sk)->conn->hcon : NULL;
-			iso_pi(sk)->qos.bcast.encryption = ev2->encryption;
+			iso_big_info_qos(&iso_pi(sk)->qos, ev2);
+			set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
+
+			/* Once the BIG sync is requested the QoS of the PA
+			 * sync is in use by it, so it is no longer updated.
+			 */
+			if (hcon && !test_bit(BT_SK_BIG_SYNC, &iso_pi(sk)->flags))
+				iso_big_info_qos(&hcon->iso_qos, ev2);
 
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

