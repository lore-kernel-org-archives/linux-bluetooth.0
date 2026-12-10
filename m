Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931087;
	b=g5MpKSFlINJA7jWUTfvX6YZ6JOC4oi+5ETFmxwV4aq2ArfX9er0X6aS6bGeZD0KL8gkM
	 FJlt8A6Vgl8oDB/uBCybJ/uWy3IH6tbmsNWoqc4p03FQ55CD8adorPNcxf/GaUmxf6/Bh
	 JKFZljSEICbchTVVS646M/CQkjugZBsx/aPARk9UxtgBnr09F3fIhd51mSqsN+UUBWzRX
	 LS5gy5gP2tz/Olw/NkBH8GR0wEOcg3EOE9FEkKi8xPVt9nQSTnoxyiY4yCvExqjrHlMw1
	 5Af85I8S71/LmMok2TTojFu26EfpbjpezbJF6JOrkQ8m90lsR6wxjUuQgQQT8NPFv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rQLkxxxqNkigI6+eQVfFrdCrbd0jPKCVFAiEChB+M7U=;
	b=V7kRxM33wHypjA14tx8WPDERK73lX0yIj8JLO+5xFy8i/xTKkgqzjU8UQl0QXwEUlJEM
	 A1MMyEAaxWTxn958i6b42kw9b7KoId1foEuoFlm/6PP/gFGRKu4SEgfm4s3R4XTNHiAfs
	 mSSCsOeTirfoo/As+acDb/rhsjEM9xo7+gNfH35FT326fJ/e5UlvABxwFXeFFGUiy9TtY
	 T4WZ8NTpXOgTy20XogI7YRSsgmHyiOXriRFBxnN0N4QAeaPhBS+IXy59QQnoXKnPpV+ou
	 HuCGI0ugPCuECf7ylmeTx27XsWB2rQGJBdsJafjcD6AWrytefQlRBFQYKxZXA58Nu1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nUran/iM";
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25DC606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25DC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUran/iM
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso34859241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931086; x=1797535886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rQLkxxxqNkigI6+eQVfFrdCrbd0jPKCVFAiEChB+M7U=;
        b=nUran/iME/bGGRBjZp86ft3+JzQcW3xli4u/2zoht9WjoSFer52yD4i6HyGyW4KVEe
         +AVoGGEEOQOiOIICSJB9WZQtnRxyrcspa8mmsK8pe4mOVpfb3nJAY17j68etGpAJkx8F
         1+aTNqh05VVdz+rgmUdYSZBqEmB8G4qMMqZRfoTl4eBl0UboJkUJAlDUMnimdvcq0TKa
         iI3FXV/s1FbyYd9TOiT6JsVDAeU4QkZOBAygAWurJ1eSBkDxe35FoX0aFUmYus1GXyuG
         wKQALk+G6sjAEtF5X+eABJ74IRLLLEKAhzFPH9tMLdkiFyRF4m1SqbjkduH5xDjS2WO9
         W0zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931086; x=1797535886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rQLkxxxqNkigI6+eQVfFrdCrbd0jPKCVFAiEChB+M7U=;
        b=IXlwTgAealS7fNKBx2OMd2OhMMmLkzDMbJFzmTY6G1io68ild3ThYx3VgMMjYYELJ3
         hlCkyErMRdyHd3wfmpT3IbyWSCD8zHA1BMtp+9+MLZE8VsUud0NlIOAOuv16dm0raOOE
         1WuRvpTDr/dMbadD1yNfK6xJ8zJALeFNT+exrMhh8Jt8lUyGQ7AS7AN1v6dG7ThD5M4M
         lrXT3QTMVueoM8ckq4u7O+2WkCv3HztpLW+8fNr88rjlc9rLyoTnUIcffZbgrOah2XpC
         PEMdbzwlEDeaabglICB4MMG8ADhFfJLtVR4hHFSLBoI8KvwjYfhQDPb9j80pOCDdLuG7
         PHUA==
X-Gm-Message-State: AB4q+uFkBNe9e4176cpNj/kKg/M90vdhhsy9bzZ+Hx3n0/6p244uAp6K
	hKNYepIN1Sjho4y1K8PDcrbpz1AyXpeVE8K/5TJ9F6RNHFAYz43Zp9m8Hu0V//fi
X-Gm-Gg: AZFdTZeAYt2ci03m3xXcnBXsDFsj5WzhWi5YXMSCNaRmYoFqryWh6CuIU0UcvANvigT
	qCRHuqvry22hDZbkb6j+cAWYm7h81D9b3EqdYFisdzTwm6X2f3oz0XmAFRxYp+yf38ykTBzhiUZ
	YlrwpSXLx8pxY2e3mFlX7IzpRLRV5z5NP5gJ9gHcJQXcHVbqqtnLjKyCLV8mZh95WjQcNxVWpxi
	a52+/3yX0CJZy4AAq/OuSbpOmwhAQibUXnTYBKYyh/LoL/0mGGFJIXXxLBgfZU/wd94qDBjsri7
	NbIp0AL46QTx2f7oLKJIBUjqJulCGF9v0ySuNczD+NBPNzhLuLJYIHWUbZBamI0/Vv1tkB36e7I
	Sy6HfD9o5FlAy0W2JQ6wEm/HOxTBC7cmv0S4bDbwj4XaYm8VqjMiJozJ/ggrqDBvmQG6w3hGttZ
	ouwyU/0wukcec+vJtW78G4SA5IX5Hp2KJTuqy6340FTgtEEN460f54s3u8MXtzNtZhoxPasAjOB
	pSsid+QSW5i7yGt5Cajgak0zQd+9g0O6tCGICoIziA/7kui3vzC0tjDJ5f3w777+DKnW+jYD1gh
	Ld+LVxk7kfhgnmywW+gcV6uGkoFP6edkC+ctnPOQbiG8J34fHrMPfNWtG4XvBq4BIrWVvBkqfSj
	ml2gxDugC4hbPGlCC8FrzTHWutLs5LIMwTU9W/kS3rK2dr+DwH1R9ioc=
X-Received: by 2002:a05:6122:3390:b0:5f0:342d:8b51 with SMTP id 71dfb90a1353d-5f0675ba2f0mr523270e0c.4.1796931085668;
        Thu, 10 Dec 2026 11:31:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a95a38sm125786e0c.11.2026.12.10.11.31.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:31:25 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v6 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Thu, 10 Dec 2026 14:31:16 -0500
Message-ID: <20261210193116.3763378-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210193116.3763378-1-luiz.dentz@gmail.com>
References: <20261210193116.3763378-1-luiz.dentz@gmail.com>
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
then in use by it, and setting the QoS of the socket keeps the receive
QoS and framing of the BIGInfo.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 23 +++++++++----
 net/bluetooth/iso.c              | 57 ++++++++++++++++++++++++++++++--
 3 files changed, 71 insertions(+), 10 deletions(-)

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
index 1ce321c9afa7..6d9757fa88e2 100644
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
@@ -1866,6 +1867,18 @@ static void iso_conn_defer_accept(struct hci_conn *conn)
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
@@ -1905,6 +1918,7 @@ static int iso_conn_big_sync(struct sock *sk)
 	}
 
 	if (!test_and_set_bit(BT_SK_BIG_SYNC, &iso_pi(sk)->flags)) {
+		iso_big_info_flag(sk, conn->hcon);
 		err = hci_conn_big_create_sync(hdev, conn->hcon,
 					       &iso_pi(sk)->qos,
 					       iso_pi(sk)->sync_handle,
@@ -2219,6 +2233,14 @@ static int iso_sock_setsockopt(struct socket *sock, int level, int optname,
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
 
@@ -2606,14 +2628,17 @@ static void iso_conn_ready(struct iso_conn *conn)
 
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
@@ -2621,6 +2646,9 @@ static void iso_conn_ready(struct iso_conn *conn)
 			memcpy(iso_pi(sk)->bc_bis, iso_pi(parent)->bc_bis,
 			       ISO_MAX_NUM_BIS);
 			set_bit(BT_SK_PA_SYNC, &iso_pi(sk)->flags);
+
+			if (test_bit(BT_SK_BIG_INFO, &iso_pi(parent)->flags))
+				set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 		}
 
 		bacpy(&iso_pi(sk)->dst, &hcon->dst);
@@ -2692,6 +2720,20 @@ static bool iso_match_sync_handle_pa_report(struct sock *sk, void *data)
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
+}
+
 /* ----- ISO interface with lower layer (HCI) ----- */
 
 int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
@@ -2775,7 +2817,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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
@@ -2783,12 +2832,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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

