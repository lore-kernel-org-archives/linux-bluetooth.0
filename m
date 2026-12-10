Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921417;
	b=fgJ8L+bq/sjKH9t5MALOUl9fjWobgvkWMF1Kt91H0CS7S8hjLceqnEGTS4PF0n4sNWpW
	 To85NVLFWD2rqDlgXszz1k/52JDsvgSM+XmrsUF2YE2p2bCIitaqNCGrf3ltNJd2yHPPX
	 NsdEwj6DcqwAjj3Dqtfaopi+6Auu7fVr6NBKyedmoRAB1U+bliE/hPAr2gtYS1l+jh/o5
	 rsGoGZU+JXZOY+yrre/Ib36sjtvyikcUj9q2Sx7oAQ9JFWNJCHs3m4pTYugWDsxJK8d5j
	 CYxxzPRRAawkY4GFAJU97QQMG6yLeuv3GRXsvJePNAtqtz0z6dSVi+DohMkvKibMvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3y9qMXqG5HAjAIGkNMIqV+g/NRzFVXznicLCnUO1+g=;
	b=GUFsMNvOg2hnBT0/98Jn1JZsm8r90XAtt6XjWAmiDZQCnygZWag1b9OWtmN2Xxkd253G
	 rBU5+2WSreidktZjDbqoGZqkW3BAzXb2BHU6JAyXBEVqpNfZOhDqA1gWVs28ton5s5gs3
	 5VsysMHne08rjzv3MW6sf/PvKd05cxMqbs3v+pqTcEg6B9i6LT5mtvVpt7QjTaxOwvv3v
	 94hTPpDIKsqDPNRRO7inMT8FhumR7IbrD62Cpmej1SPz7r22RBmA/JQebvAPFU+6OPqD5
	 59X9YCUXlpvXhkAedYp5GeLHkrnjca27GwWHir6uUPO0nBwtgTmGhDJLjvwVz0c9bCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzbtEYtv;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85523606A687
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85523606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzbtEYtv
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f02e836727so1369727e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921416; x=1797526216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F3y9qMXqG5HAjAIGkNMIqV+g/NRzFVXznicLCnUO1+g=;
        b=nzbtEYtvKfOeTvqOa+ArIJ2/3m4A8wNfm2iegvFAINsC+l5KjiEEpbr1f4DYCl2dia
         v8hmyAa2gWtncKWxmHc4mDcWLDJRiwtnWNyDCj5+jP1NkQ7O5hBjoo1EBPEMyVZCB2a5
         QgyyHODFLuXGZx2LKEv0IbnmKWY18jm8AcEv6yYj4YpPQG5OltMflkORt8wtYMSb3vt7
         wcRKmxE5wwTUozKEavEGMUxaKZ7u0NIJagsoQvvMlpI4+aah8XbiupUId0LBoiEHj1wj
         VLli70xKyZZGI2uY6BQWh42VB2UFGE8naF5OhUZYnDnSS6nkR0y1Mm6++6I+ZgqAcG6o
         w25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921416; x=1797526216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=F3y9qMXqG5HAjAIGkNMIqV+g/NRzFVXznicLCnUO1+g=;
        b=kKyzrvVet8X3WGIZ7a8lm0NXL3Gw+Hm6ahk0kH2diVY0T/I0tnLO3f9d8hujallxnL
         AIJtrtcOAMGWq+hhuFOvKihRrns5/JRSVb9UMaQtchMiUXuJP4y+jo/YQ6ZWS0BkiOgR
         PNveeKauEQqF0FeAOeJNXYCA6DLv/6ec57ACwSbbyiZdSaP6r9vDDP0f9I/LOBRDf0Oq
         +Cm+wH8zsz4kaW+5jTN73k8EckmKX20cYQNu1Xsj6Ntik5Ykrkk2aaxLWuAB1b7KmWSN
         VmZa2NIpm9usZReBw6YAe98phaT5h4aiL8Px4MsJ8wp6O9v0qLCUnaDgnk5B+nOwRWhy
         9WUg==
X-Gm-Message-State: AB4q+uHQwnvGIvZUt7FQKbiwKvTrPK7kqBM0I8/YLMCaEugaJl/b00i9
	MSOZy/snWtHh8hFiwVC91J7IbAkBdyI1YcI4xQAbbNzZKaGbOS3t3jhmTXURnjnR
X-Gm-Gg: AZFdTZdetQdahMdKzKikKPXCuX3bpQXwbqk0arOalSKe+iVTDlhGqC1IBhBHmSscNqc
	Lh59ZRkLFtxELw0HS1y/DkYXIN08/MEs6Qpn2Ue5NDc2i2SNztyUdGBuGQsPptqcyggamVVhsjz
	AjhDn20KEBmfLW0BeBfdcG7jVUMgKn3zPjatxz436OCslaK1J3zaHGX73WKpQ+NIRszXsxnhM3a
	9h9MMZo6m4sXPMbSrdYl26yLZptbgZcotqT+p5PdXyTuPSKPWakrg/o9cJTtbb9ctl5Emtwg7pk
	N/JSNWq9U+tBDsYYv0bptYyucV3Q4lUJt/7DjJaj1mLCnzbYZBOOM+pKjdXMJgqRAnm1EfrjBJy
	ZkT9A4mnFWwLF3K+bHY5pQbbByTWuk/t4DY1x7Tf7ao23urQOi0dqNtWIpR3cwiRbE3k0eMr5uk
	Txh3osLn8aqWqingGDbEzgSb80mGKEcHQZ0vzuIidiosWYoNttBTEDqHuleV/bBsZqfV8fEdyyi
	lzh/HpoakiQzc8WOMd/C9QRAm+dAqyMMa36pVZAOPJnGcYQxaspPgkftD8O//8nO04X+3np3HDQ
	AG6uh2k42GD1JMgRREDJNLxp1we7c9KSCR+Ga/jWw6Dilx8qcaXEqfRrJj/0hLCvMsN9NCqqZAI
	754Bn2X7N/03tdhAYIL53P4AhwS3qqVGYpFDN/kKgSinBGhfA3wTrFD4=
X-Received: by 2002:a05:6122:2986:b0:5f0:2897:6e96 with SMTP id 71dfb90a1353d-5f053347036mr4240197e0c.19.1796921416410;
        Thu, 10 Dec 2026 08:50:16 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05306e933sm2179761e0c.11.2026.12.10.08.50.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:15 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v3 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Thu, 10 Dec 2026 11:50:06 -0500
Message-ID: <20261210165006.3579332-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165006.3579332-1-luiz.dentz@gmail.com>
References: <20261210165006.3579332-1-luiz.dentz@gmail.com>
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
maximum SDU if there was no BIGInfo. The QoS of the PA sync is not
updated once the BIG sync is requested, as it is then in use by it.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_event.c | 23 ++++++++++++++++-------
 net/bluetooth/iso.c       | 27 +++++++++++++++++++++++++--
 2 files changed, 41 insertions(+), 9 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8285..f00cfd71dfa0 100644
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
+		 * BIGInfo reported for the PA sync.
+		 */
+		bis->iso_qos.bcast.in = conn->iso_qos.bcast.in;
+		bis->iso_qos.bcast.framing = conn->iso_qos.bcast.framing;
+		/* Without a BIGInfo, e.g. if its QoS was set over by userspace,
+		 * the maximum SDU is at least the maximum PDU.
+		 */
+		if (!bis->iso_qos.bcast.in.sdu)
+			bis->iso_qos.bcast.in.sdu = le16_to_cpu(ev->max_pdu);
+		/* Convert Transport Latency (us) to latency (ms) */
+		memset(&latency, 0, sizeof(latency));
+		memcpy(&latency, ev->latency, sizeof(ev->latency));
+		bis->iso_qos.bcast.in.latency =
+				DIV_ROUND_UP(le32_to_cpu(latency), 1000);
 
 		if (!ev->status) {
 			bis->state = BT_CONNECTED;
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index 1ce321c9afa7..fcb88f2e10f5 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2606,14 +2606,17 @@ static void iso_conn_ready(struct iso_conn *conn)
 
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
@@ -2692,6 +2695,20 @@ static bool iso_match_sync_handle_pa_report(struct sock *sk, void *data)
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
@@ -2775,7 +2792,13 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			lock_sock(sk);
 
 			hcon = iso_pi(sk)->conn ? iso_pi(sk)->conn->hcon : NULL;
-			iso_pi(sk)->qos.bcast.encryption = ev2->encryption;
+			iso_big_info_qos(&iso_pi(sk)->qos, ev2);
+
+			/* Once the BIG sync is requested the QoS of the PA
+			 * sync is in use by it, so it is no longer updated.
+			 */
+			if (hcon && !test_bit(BT_SK_BIG_SYNC, &iso_pi(sk)->flags))
+				iso_big_info_qos(&hcon->iso_qos, ev2);
 
 			if (ev2->num_bis < iso_pi(sk)->bc_num_bis)
 				iso_pi(sk)->bc_num_bis = ev2->num_bis;
-- 
2.56.1

