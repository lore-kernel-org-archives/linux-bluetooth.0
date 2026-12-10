Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924091;
	b=FvH6h4J8HKIMlmaMk/ioAztyJdBj4bKP5QhkS9qqKQh5y5XhoS/ssDrw7psTUYtrStbR
	 6tDP8lrh6YpJE30tzBgxO5wuzHR701RPRjDscUM35ITvi0+5XJv3MLGQF05AAYkz6KQtR
	 A01kDJ4kNvvodKBgvS9L5j/N8ayFc99S0bLxlo1PnmZNkyMNle0y3F4UlBl/c14wyGlZQ
	 UEan9iBTfi308HyPZyhxqmifNBsgqmjeWLAJ0VaLCzMmCNFiehZxOer3jjQcvSactxWq6
	 hIbVPy17jIFdFBIlWND51zQDoYSWxGFMFb9hSOJMiMPdk1kbx5qezNZvwlVnC2QiUAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bhkO4JdUp6qchrCcKq2gwE+fSVBXfFSrWF1E4v8Y6ZU=;
	b=wLX+xtFL7hBwlQKg81fB8Z7UHjik5QqIoxfwux2Hil9ONU8pTetATbIWveDabYN3Kj0c
	 Cy9MBzW7+K6mY4cSzLIU1G/9paelVDa7u1aiPr3qEjrE3RVDhx6hrS3CUsPmqoYWdfWwb
	 jeeEIEgu3N/Hy5I0BnOucmOqRvzTYni1aKmjBG5bSSUteBEJODeMdI9TT86wIUvHTGw55
	 OpIcUyJE41uhJ2PdHpHXB5myjabfZnpCuKyjx2qNRgJSOdIwBfN2rZFr1vin1oZWm7bcT
	 YDDnrZL6tPXgB2h7nsha47IV0R4HN5sT6aHIoXWEpHhUBIFQYJ80yvimLWq5eDZrR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WL20fOon;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C6C606A336
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C6C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WL20fOon
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-74ab99038afso96273137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796924090; x=1797528890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bhkO4JdUp6qchrCcKq2gwE+fSVBXfFSrWF1E4v8Y6ZU=;
        b=WL20fOons5PGAGLKcGWdXLAXsns+dIVuMsYfKl1hlq2x4pA7uqjp2o2K9Si9osIHuy
         RczBDhOUlG6CuD4TEHSErydsxfWrOLJINSQHZy7xGN0I3dvR2UucDFyur2QYX5mva3Oa
         sg1rK3CpxR+xt3w7VzbpPc7EcEVcgeGYfZCkviERZQY6yi+2z2/96hpHPl3spiTCTmHi
         9lz6ZVY1zcRhKNaqX75amtmnbq1+KlXxcoSluDr6tkqvel5R1LMWbeZPveYHkoivy6nq
         bEZwyqfJvyFJGt2ESI0Cf1DoR2oqwhh1beZfzHiT2eyrmTgV38v1QT4Sd7XVaF8IHytl
         F1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924090; x=1797528890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bhkO4JdUp6qchrCcKq2gwE+fSVBXfFSrWF1E4v8Y6ZU=;
        b=c/a0SCw3U3cqL1aMEZ0nIQMund3WYW2yB49p+vW/7TZFoA9lTYdXnhOCI+CUF6cGWl
         Z+zO9zLHbePQA7f3jsL0k0YUhODr4Js6J1GM2EoFsEmiUFSQ7aSaoM5RIvaJIxt+GVc6
         GGCEOSrb0/9Iw3Z0TqQdi6e+Iv33jMuEOrgyT8nptzYmiuLtfdDYBXnl9k7zEabmf1nF
         jTCHJEZ3NbxUEMBxAmqmBpUR513PYR5R6cU3wb7CrXV/+21Vjr9MwqJzoOspy6mFtOth
         TSdg8AKzH4oL8VpPDNxdUOcDB3kY2l2nuiGbBGLOwYxCHg4KQPTy+pIwMYgkcPBhr9Fj
         b3Ow==
X-Gm-Message-State: AB4q+uFwhTWDW+oyCl9a22ZzRo3ftiaX/Tnk1EVyoE988KZ+YD4YdH+b
	00NygUy8u8P5IURPXbGOMn6reZ9D4WPk+qf8WCgyxN5cTzmMGXgY19wS0JfkqVqw
X-Gm-Gg: AZFdTZcHWsKNngHazr/0zeBU+J/nQDlvXdp3weJ9icaKQwHOzQgfJbe2wBne8tzY90S
	3CJWY5pFYwELUrflqG9YKY42P5AH5n2Gt7L88lRarLBKaymDJEoax8iQ59Z0D3G6UgBCnT4ynw+
	WPrF4rQY028phIRdu7mcvI/OFmNE+wZ65dXdbt2CTFKZa9GXlMUqVMCL7k8FRjx/N8H3WwEJMZr
	M3LRoBJl/NVjE2P6oZSA7oVYgkVp73LKaiGbOqka2vHTgY1yO5O+9mro4Bp0nqiEfdVgKl2iqLw
	34h0ofBt9iQlXUTVw6Onzg+XCNntmcC3vnQqGtMTsgVOEcHXpr6m/VJ6abenHKGNIFWunaBxZyz
	zUpeqqVEgGvttWR6fyobOZsN9Gpz+lcg/yVnG9FIDPFQrLKWYfXTweyspHR5a+zRZJWB+b3xhzP
	ueUv7bIv+5/WD3OXu0P92KN7rhzF3WagXFqFeOaDbo8BZu/sOKFPz6hBQiL2vna/L/PKGjdu8Z1
	ePykUNovQURJswux321h6L8CFjoo9aRY40HSlgkms0FCELzM47DhsPzHdH76nA2xsEOxGepYteM
	QL3oMddL0zu+BJdkzZHW8wBB8WUmqVqUSk2IjkmuMqEma+axkymho6u9TnvTNb7y45Whvym4242
	SmnQXYInJXjCbXqlKQwW7ee6EqXMK7gcwix+qsk1r7dH6HitnmaJsrVE=
X-Received: by 2002:a05:6102:3c91:b0:7cc:2674:b78c with SMTP id ada2fe7eead31-7db48ed264bmr4391971137.7.1796924089525;
        Thu, 10 Dec 2026 09:34:49 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4856abd7sm2381529137.10.2026.12.10.09.34.49
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:34:49 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Thu, 10 Dec 2026 12:34:37 -0500
Message-ID: <20261210173437.3632179-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210173437.3632179-1-luiz.dentz@gmail.com>
References: <20261210173437.3632179-1-luiz.dentz@gmail.com>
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
maximum SDU if no BIGInfo was received before the BIG sync was
requested. The QoS of the PA sync is not updated once the BIG sync is
requested, as it is then in use by it.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 22 +++++++++++++++-------
 net/bluetooth/iso.c              | 29 +++++++++++++++++++++++++++--
 3 files changed, 43 insertions(+), 9 deletions(-)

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
index 98070f5e8285..4c71f9c2e2e6 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -8056,7 +8056,7 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
 	for (i = 0; i < ev->num_bis; i++) {
 		u16 handle = le16_to_cpu(ev->bis[i]);
-		__le32 interval;
+		__le32 latency;
 
 		bis = hci_conn_hash_lookup_handle(hdev, handle);
 		if (!bis) {
@@ -8076,12 +8076,20 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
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
+		if (!test_bit(HCI_CONN_BIG_INFO, conn->flags))
+			bis->iso_qos.bcast.in.sdu = le16_to_cpu(ev->max_pdu);
+		/* Convert Transport Latency (us) to latency (ms) */
+		memset(&latency, 0, sizeof(latency));
+		memcpy(&latency, ev->latency, sizeof(ev->latency));
+		bis->iso_qos.bcast.in.latency =
+				DIV_ROUND_UP(le32_to_cpu(latency), 1000);
 
 		if (!ev->status) {
 			bis->state = BT_CONNECTED;
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index 1ce321c9afa7..52d4d9626a15 100644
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
@@ -2775,7 +2792,15 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			lock_sock(sk);
 
 			hcon = iso_pi(sk)->conn ? iso_pi(sk)->conn->hcon : NULL;
-			iso_pi(sk)->qos.bcast.encryption = ev2->encryption;
+			iso_big_info_qos(&iso_pi(sk)->qos, ev2);
+
+			/* Once the BIG sync is requested the QoS of the PA
+			 * sync is in use by it, so it is no longer updated.
+			 */
+			if (hcon && !test_bit(BT_SK_BIG_SYNC, &iso_pi(sk)->flags)) {
+				iso_big_info_qos(&hcon->iso_qos, ev2);
+				set_bit(HCI_CONN_BIG_INFO, hcon->flags);
+			}
 
 			if (ev2->num_bis < iso_pi(sk)->bc_num_bis)
 				iso_pi(sk)->bc_num_bis = ev2->num_bis;
-- 
2.56.1

