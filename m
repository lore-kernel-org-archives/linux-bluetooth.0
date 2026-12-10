Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927394;
	b=aJpYNgARxlE6tzhKYE4rfcP4x8wvdbWUhGIQKkOSn/+zWIpuxldOpD76lMHw6FiGe5va
	 BBsygRPnpum8um1WanoGYubLWd27OfxWp8C7Kmymgmz5eA4lBlyEAuxguRQ5OJtMhIjDo
	 kUUAY5WypzftSBhZX6E5SCG4I0f8DPVIHITnG2pBkUA2/6PobafnyQY7v+w8uQT8pZvnc
	 SePlVM4X02fayUgLyco9ZOE88+yM2Mjvvrx4zIRDaQLTtiQL/0Xt03RzqA+U353EjfNSY
	 BgPzdG0Kw0wMoSqBswGqe5TIuvtk4n/YahqTUTaydDVD2LvSvZOrYDfPRPoaP22ZaXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0l+AJjIjMN0Yt0uYMNeIZ6rBR6oCsgL5o4lSd5mHagk=;
	b=rsmZxfuMsLtGtfw5zkarWVFFTKKZ7GbCOnCTpn2rUOidxJxewLmnvbud/cHFEdMHzqXj
	 tqcNzyoWQ7S8b5NZzTllMiJZ5nSh/rISBwQcU/T+KX+THHWpyq/a/XOpBqQGnco2n54W8
	 3bS21eNUqZhMQ3Eq758mKhoTUtKU+XBoRHlFzOqw712rPZ4G7mTaDKfHMLUhucBPv4cPg
	 PS0F4dQJHFOARSBoUgPY31hMaFNIBCX/BExZqPD/BfZvd0fCMy8Movx+16bcIK/PoyRZP
	 nqgExZ6dBAtX/lLf3oyBqd2PDpcqt64KApSxKj9NllwBoOhxQMxK8+SSYNjo1tHfDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giRHquxS;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A9F606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A9F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giRHquxS
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99bf7b97f12so9259241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927392; x=1797532192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0l+AJjIjMN0Yt0uYMNeIZ6rBR6oCsgL5o4lSd5mHagk=;
        b=giRHquxS+L++7Qqx0lWbTRZBj4XyexGR4N9czwFGorHq9QyDtRDPTuINLGbfMsghB4
         02UluDxNcYGVsIjkhYJPJlci4BFaFc1XZ//hz9JqPDFsFuOmhBbEHRw41fwrBoAWAwMh
         yzgi68SC14L/Ezq+eq7xR+khKV8uyObeJDRrK/MB2LFsfP50KkgNqjKMZqrfHgTLgZSH
         SCD3wTwVZnn0gnf/IT4eLhl6iQNB+2zIIfDougVr19TBuxbqSS4CTbYYa67n+1yM1Tpb
         1rPlEiEYCJbIZNg52CK13bS2BAIQJE8VPvRdYM7Rqw2Nl4Os4QcMmF+oXZ8NMSvRZNG2
         USQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927392; x=1797532192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0l+AJjIjMN0Yt0uYMNeIZ6rBR6oCsgL5o4lSd5mHagk=;
        b=GhirAXMauNKQIp4I+Eh+8WYr7RH8wBrOkNTLlXSQQts8cT45GDBaUZmDlOm5kS8R9r
         G4VO9NvLvSTQ/r1zuXgjLHOKBoErljFdMcsTD29Jcvn2Wod1xmBzSoNrI/U0q93hw3T2
         lt6POixzlxj31rke6Aq+Ys8+2usMnDHT5X4qHbTf9LPfSMea5LygSsFYGvkp0R7zTCbr
         1KL102/2Xzvr87dpw7ABZIuX2LjAxbWPjjPkbNbyLoztJ5o52Rl9VmcwuN0JUUe2Q+S6
         da2tCopumWqTMZJhv5N1MfZ5GAeG40+IReybq1gnfGGCaWTN/A0LAKOHbCIEsolgCsEv
         fjig==
X-Gm-Message-State: AB4q+uEQ8MBVyVNlicIEhuyUKxjcYzYeCgoozYpAWBzwMKU3YzKcEfrx
	4ppXClF8vqKjh44HdxY2twUSwA3h0YfLGnZZ8f2KAMH29PdMsM5sG/U5ONi80S/G
X-Gm-Gg: AZFdTZfls0nYhG8cL8TrS1aBZOuojdmGHzzfnTuziI97Y6rvo4Dv6BEk11ueZ+NRfwT
	YhQq9Kh2G/OaZ6WGgIGWcw3lq9XnUHyy3DRunybstYKK2xM5dMvKdngQIdW3qjsuYFBooAL4PuH
	u55TFri+n86KDhTQBmVkbXjXFE0kh9PUnqTX/MgN3XXFYjPWEIIy0PRleu+ScLtnCh2GMxDwcpc
	vwUwtlC0Ivk8XEryNbMhuruLS5lgfC8FLEVtZYH83Q+9IInSHuplyVMN3SPLdedJcPlb2gdXK/+
	ma3ZN0VuFhvOu6PfHCjWEfHpE3B+LgXQZeBdWKoXeaFcGwVs7weRUSNKBKzpuqchXyi9XYkXJUj
	AENhCU/qjoGnYIXlC97diQqwK3pmUCVa44V46aoOGPBL2Q7ZK8hRsmPfX88sku4ksx6Jdji09xH
	ZoBdo3Oe88L2/ltZEOxSsBdFaeBSan/99jJe4AfK5YCCXR9PuJ0/TPEN/YsHCic8MnR+lwdQMUE
	EqmxWK40Eyn4h2cCGn2ZzJs1uvHjAI29hyC+JLvd2PBo+19sxkSBqDSM31JcKIdd3iat3TAUxhz
	k5zzZBvN5513S3uMEzBvb0Rw9LhndUpmBQctGLt/4TA8gImqiO6NmAIiTNrzFDmB4Ym2uRIt78F
	sgfJSp4q0kZk067YIKwqh0olOB1+cv9sQV3ZbL/6bSdbOVYJR1q7Efyw=
X-Received: by 2002:a05:6102:c86:b0:7d6:a47b:20b2 with SMTP id ada2fe7eead31-7db5baea6dbmr2051235137.37.1796927392006;
        Thu, 10 Dec 2026 10:29:52 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm2488425137.7.2026.12.10.10.29.51
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:29:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v5 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Thu, 10 Dec 2026 13:29:40 -0500
Message-ID: <20261210182940.3737252-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210182940.3737252-1-luiz.dentz@gmail.com>
References: <20261210182940.3737252-1-luiz.dentz@gmail.com>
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
then in use by it.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 23 +++++++++-----
 net/bluetooth/iso.c              | 51 ++++++++++++++++++++++++++++++--
 3 files changed, 65 insertions(+), 10 deletions(-)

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
index 1ce321c9afa7..29bc0d63345a 100644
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
@@ -2606,14 +2620,17 @@ static void iso_conn_ready(struct iso_conn *conn)
 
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
@@ -2621,6 +2638,9 @@ static void iso_conn_ready(struct iso_conn *conn)
 			memcpy(iso_pi(sk)->bc_bis, iso_pi(parent)->bc_bis,
 			       ISO_MAX_NUM_BIS);
 			set_bit(BT_SK_PA_SYNC, &iso_pi(sk)->flags);
+
+			if (test_bit(BT_SK_BIG_INFO, &iso_pi(parent)->flags))
+				set_bit(BT_SK_BIG_INFO, &iso_pi(sk)->flags);
 		}
 
 		bacpy(&iso_pi(sk)->dst, &hcon->dst);
@@ -2692,6 +2712,22 @@ static bool iso_match_sync_handle_pa_report(struct sock *sk, void *data)
 	return le16_to_cpu(ev->sync_handle) == iso_pi(sk)->sync_handle;
 }
 
+/* The receive QoS of a broadcast is the one the BIGInfo reports */
+static void iso_big_info_qos(struct bt_iso_qos_ext *qos,
+			     struct hci_evt_le_big_info_adv_report *ev)
+{
+	qos->bcast.encryption = ev->encryption;
+	qos->bcast.framing = ev->framing;
+	qos->bcast.in.interval = get_unaligned_le24(ev->sdu_interval);
+
+	if (ev->max_sdu)
+		qos->bcast.in.sdu = le16_to_cpu(ev->max_sdu);
+
+	/* LE 1M, LE 2M and LE Coded are values 0x01 to 0x03 */
+	if (ev->phy >= 0x01 && ev->phy <= 0x03)
+		qos->bcast.in.phys = BIT(ev->phy - 1);
+}
+
 /* ----- ISO interface with lower layer (HCI) ----- */
 
 int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
@@ -2775,7 +2811,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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
@@ -2783,12 +2826,14 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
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

