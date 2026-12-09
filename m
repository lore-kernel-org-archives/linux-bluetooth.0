Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849899;
	b=O1qT06x6ZEN5nBjjUywfCKToeKeDTLZXbfX3VIRItNtJxGxZ4+Vx8u3W2oASwtc/yc5+
	 qYWQZe/P9ymIFZX4V9brAwB55xAZbT+iWK6evtsdUH7bJ9y55Zo58FZ2frZ0xH3vxXFwc
	 F0S58doepZ8C60EBnqFRpK1IhmzBbSn+bty5eeHApUiFkymXtC5bMs/BiLHv9/CVOfgly
	 l38aB3mCrzYC5Vn3wZ2ui/IQ6rnfMsh1iRx1MtNeXuJn4pO5jqjOKAzqJiywsnfpMEuMS
	 jTxlBPZCaUzvHtMi+3R9VKdlSrN/B/RWkdufhUZhXRB0GgO0q19JT9S5s0e/eol3K4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3/g0P30I9p6ea1/z/W8PJDUWUzE/vZCNTmA2dlBRgxU=;
	b=4tfBhg7+uH5qldmAmLFX8X+mHIpXIRgjKKKcmyCQb1D8ZIZ6K/qF4TSqDl1oFXMCHx+k
	 WVxpEauHBlf+FUwV0FPXXEMZPNKOa9Mnyo6oG7HRV8mOcJ29HsE6QWgyLTNdY69T1eI9E
	 OZeAdBrEcDjKu3eubc2Zh+KaCMXgzXCox/GiYy/zcNQ2SDgHwYXUk7efiB5Vkyn5kSVNh
	 B08D8qd8gosJGaxSGoPffP2nNIDrGthqnUi1enf9t+u73Cj4+nryqRa3gm9JE5j8lyXRI
	 REQpzs8BbnXsTe5eF+ElPi534co0P8HYbArDsDubl5Bj2Mxp4+JgD6pofcvF7tGUI+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxGM40ZU;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D787606A334
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D787606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxGM40ZU
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-77bf892b496so439403137.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849898; x=1797454698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3/g0P30I9p6ea1/z/W8PJDUWUzE/vZCNTmA2dlBRgxU=;
        b=HxGM40ZU/InDO0K5tqiARN0tfG0lH0OxAmX0MgFAZdtoNW9rpppYZLK4BCEq8pOCPE
         WHNkAmVVN5qokqLt1Ejz7ll9jQIHp79PT43jb5U6rMi3/KdrofuwRbkZEp0umnlivpCq
         VnkvlS7uANM2Uf/YZfAwF4EbX+d0Qnya1NWcFZU5PGlwB2ZuVmQ+7GkLbp2/rTtvUZ5P
         eXXyxxh+w0ek2SS4r1qZ6XcQefrv2a1YDDVdGBCfKPVqxaM+7cnQzH8eeRCq4dmfHZAZ
         AA0E/Ag4lt0pfYCH68Sfz30Lt8XLSLUeplWkAibroHbxJ3p0ZjMl2w+evvJic+HzvUbw
         v8Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849898; x=1797454698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3/g0P30I9p6ea1/z/W8PJDUWUzE/vZCNTmA2dlBRgxU=;
        b=LTkx3ZJhnmOOYmdNzf+YK8x5qs7zxmhK6ZfFJXdVGCGCIeje2SM8xKxaqsVSY09/wY
         yo5qI9KmDQvoddafiIFs1L8w0xEV9YypAVyWR46N7gZaeocv/iykk01coMNMKhuW1ma9
         Qhy6d05/GaMH3lBbYrmrJxXToYSncv0w4AcRFVb39aizuIvDQ8v2l8qpknB7MYwLS5Wf
         3ohXj1/2KLWoDgZ+9qcGhCa8uJO2Y1K4rqJzRPYDIMtYl2nDUknP1IPLq7NhNwNeH58+
         QmOhMSQ8rOhlamUP2n/J8zXB0yeDRuI/xgyRxEl7zf8pxnRYmDVRAGRPmEby63KkSM9p
         0iDw==
X-Gm-Message-State: AB4q+uEA1d4O70XOKfFtKbcdmvYtTAmuuVTYov+975NFbj32rKCO8nFF
	KQjaw3JSeI5968ED0G0hRxnPMaijRNE2Mv3uRHkLlhJ3Zmd9BYbwDcb5Fae9AQ==
X-Gm-Gg: AZFdTZfwf1rYrBgBYEKz8vNmqt7gS57LIaBWqCrqRLT5SDDlchaI+rnKsZGlkxzkW+p
	v3hAhw+TZdBMJUfHDj6dbOk1roW/dZe9MEL2R8xdVXe605iLa0TL+6XYP0JdD9VpXZI/4XjdtXt
	EVJtxN4z3Bn2JWyHp04FWO4/o/mj6HtKvrM6d6A+uK/vB53lWBs/wvt6yzR7yDNydGoxnv4HiTD
	gSnrz6k6G3Fypyh86BPrhJixUxHp0JBCeKIgw1s5wbx7YxdmhfcqBWjky2R2mPfAek4o2d+NT7O
	k1kxj2UV5aaSS5CfxyeNMZgIl+kO9dFeRhs4IlSDBCrX/Ctgvh4wOUYJEHKoh7Vj7/eJS2hVa/O
	mq5V2Slhr8SN0k1AhMVJwKly5SnvbFO00u8VgM8L/XVI2pmtxQQFuF/3Y0Ri+gfyyefahoHoC/r
	RH6qoHfWD6/HHqRRykNaTgsUOp5msUOb5zRqNFk1kx4vKEgmraQJ6j6Dwh1dBDSH1m/gP/qoCtp
	jJmxNds72dQ6d3gRTvgcoVQUJDdVARZ4Cx1lqhVMCWyifx7s3Pxd7xJsCZRQj4rkQhIxNoO22RK
	hH7z7o3A0Qcdb0Kcw/JiIOPQcF6F8bFT/D0DCtThlezg5F9wIinrOTXCJ1xHG5F2kk/CFQzo0ry
	60g6NDgi0TS8m9wCzQEE9z1EeymPPoLsefkr+VY8T4ZVoKPmZWteqLill
X-Received: by 2002:a05:6102:604c:b0:7c3:472d:be6b with SMTP id ada2fe7eead31-7db49037325mr1337380137.33.1796849897845;
        Wed, 09 Dec 2026 12:58:17 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a11031848bsm1117620241.12.2026.12.09.12.58.17
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:58:17 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
Date: Wed,  9 Dec 2026 15:58:05 -0500
Message-ID: <20261209205805.3324074-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205805.3324074-1-luiz.dentz@gmail.com>
References: <20261209205805.3324074-1-luiz.dentz@gmail.com>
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
synchronized, with the Transport Latency as latency.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_event.c | 18 +++++++++++-------
 net/bluetooth/iso.c       | 23 +++++++++++++++++++++--
 2 files changed, 32 insertions(+), 9 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8285..f9608d3dc951 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -8056,7 +8056,7 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
 	for (i = 0; i < ev->num_bis; i++) {
 		u16 handle = le16_to_cpu(ev->bis[i]);
-		__le32 interval;
+		__le32 latency;
 
 		bis = hci_conn_hash_lookup_handle(hdev, handle);
 		if (!bis) {
@@ -8076,12 +8076,16 @@ static void hci_le_big_sync_established_evt(struct hci_dev *hdev, void *data,
 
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
+		/* Convert Transport Latency (us) to latency (ms) */
+		memset(&latency, 0, sizeof(latency));
+		memcpy(&latency, ev->latency, sizeof(ev->latency));
+		bis->iso_qos.bcast.in.latency =
+				DIV_ROUND_UP(le32_to_cpu(latency), 1000);
 
 		if (!ev->status) {
 			bis->state = BT_CONNECTED;
diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index 1ce321c9afa7..143d55455a24 100644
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
@@ -2775,7 +2792,9 @@ int iso_connect_ind(struct hci_dev *hdev, bdaddr_t *bdaddr, __u8 *flags)
 			lock_sock(sk);
 
 			hcon = iso_pi(sk)->conn ? iso_pi(sk)->conn->hcon : NULL;
-			iso_pi(sk)->qos.bcast.encryption = ev2->encryption;
+			iso_big_info_qos(&iso_pi(sk)->qos, ev2);
+			if (hcon)
+				iso_big_info_qos(&hcon->iso_qos, ev2);
 
 			if (ev2->num_bis < iso_pi(sk)->bc_num_bis)
 				iso_pi(sk)->bc_num_bis = ev2->num_bis;
-- 
2.56.1

