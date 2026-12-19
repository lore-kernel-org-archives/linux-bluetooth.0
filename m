Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704112;
	b=g2G/eMm9p7uOUU66ckv83KHqqU4cEbIzsWgCJfMg/BMb2iLdVhokMzzN7BhYx9eAcIGb
	 BXbJTUlbFF6ppfuOsKbkJBxI3tI/IR++GmH9gHQqjavVq8+b8LOBdDayhaVQIRt4bNO/w
	 jXoFjTHzNimyKh1wE+BPDVYIDmpMnqhOGc172p3YBLTFqlutCBJSMMtpYeEZ5j8S1m6hj
	 6lyUBcIeiw1h1a/+9lSP420/mqnMhg0GB+m03O5KdKRe5uv/zmKaFADCZVOL6vZOtDqJ7
	 pbw00wO72d7vWAGNH/KkFvFQw9CK8r2UypKXqhU+J7x970dmaXmBQZsgpJ3lYcHnFYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kd6581Wn0sNrFttz+qv2QO8wWtEoN2a1v+o1sm6CHz0=;
	b=oTzYzvHVey2Sz/u8ZjmCVty2+B1IJjuAEBrTeLQNjs5NsWbeNDrHxFeKxNkCl33Cbqe5
	 3zFtZNcePTY8G2tH6K3VDkUwq/fEwu/nT+XLl5WdhzmUtmZIBpoJgFmb+qE8VzB75S+1c
	 7pPfezMGuFqrkyugSQyYqdfSNemnsuDGBa2he5nHJb08iBWx3cF0/Ngw8itZsCcvuLbW1
	 qs6LZeKmiSt0rGCbIm5PNanr0k0fZDR52Cm0LokbFzdiDYO6jd06D9NTFpW/RC8I8Fm3+
	 3pdmW+wvJVc32y03EUNQOM/NaUrJUUV2CLN837w+TVJGNsl8ktvuNpzDLZ7Awrb2T9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUphLptU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B0E606A332
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 18:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B0E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUphLptU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso4414505eec.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 10:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704111; x=1798308911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kd6581Wn0sNrFttz+qv2QO8wWtEoN2a1v+o1sm6CHz0=;
        b=oUphLptUUdOX9gQf/TZRY7qAAxyfHRJolowYz5hgVMH59juW4XMmxOTfeodNQl0NMo
         Rqi43vjzLPsdw0KPsKI/9/S0Z21q9dUQGw2Z9OFd5BKEoDS322B//uR/QNb+hdUpPs7m
         rfBfjuId4/57RiB3sQMb0wnP9KEPe61GiyKiKtPS20qEjUtlXWHfSMwYD2rw1BQw+xjM
         OcB1S3OGeEkMhowI5DTlcepNwgkmj0wF5hD1sZJ0/CvKe/F/yJQBsAzAfyq2MkNAzfCf
         ihUM7iU28XeE4ov35D2NJg1PdBd8Rj4KySMwQT984SLz2EoKIhbWnElD4xcr+Ggrohz+
         MwsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704111; x=1798308911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kd6581Wn0sNrFttz+qv2QO8wWtEoN2a1v+o1sm6CHz0=;
        b=PI9rYB8JlBlJq23nofYD/RA7SbNZxChU1BkhrMLqoYNNvxKq8oAootncgCBCb1KBYH
         IDx27Qzg5DyC/oPIvQOssI2yuuUlrBa+pTMbkyVguf32GxAin/e4BoXVtdKX8zbBNT0m
         MAEGbopMNDABTBlFb2kRwo5GytnEH9BxsjihL/Jv7Kh0psA5vbtND3hpG29UBPvTo6VS
         3DGwnegjxBh6A31TnFkvR9jIh/JhZOn/vrWpgWosTc9ZrZlxJJdoq3l9VQCPCnPw8+k7
         5f32KXdP/yDk9uHM2+e/r0TEqmctFFZ8HIVWdAS+EiaNC6GyYvNlGQcumx5ypsaH69lX
         3YqA==
X-Forwarded-Encrypted: i=1; AL+hErEyHGBPoBncLWYhyWWWdhzyrWoLhebyoGBynYb4w0SoQJpT4rwGF2y2L9Gd9DdAOZU0qKgt7nurbgPFANhbIXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9lUYDT3GoXcQXrV+bcymBh1xzOADEW6oPTvbciO6vcqUU0BaL
	Qx7ddaV3Ar/AkE0arB6OHHDLntGY/HXijJnH+M3F6JM0DE1ac75KWGq5
X-Gm-Gg: AZFdTZcqK2raDym1keKWf02eFg8ckqq+t9IzgustQiIG7zhJ8tcgjeZbuAP4h9PWce+
	mEfJnCVpuDt2ATyeUJQNuT3RoLPAW/giG8LphTYk2qjO/32jZagqSETjxNB+rZO7mR9Xun2wEMT
	LyvYtGTkL2yTpH05/Ks/FYlV7mcxa8B1OmJ1HmJ9QRyniBUwHod5m70YR/JVMzwcyjazAMP4thW
	Q0cp2Zf4OzFHMYrdZ8ab7KihKPQqfefl7bxYNkR+GI2Da+YVcvsqYfJvNzPhrEKjY1Isy1xuMNE
	rWLXal40L/pW1j0g2SbD1woMNzoNAE4s4e/aBf0Vi7MkQJS3U1Y1ObqQ3QACec++Z8R3fyW1Ccv
	pPyosI9XDRsX5sATWVN2pNZ8Df8sabXAg3pJ8D1kDfUJGmGIo81MIPK7YVKigdG3Ec3Pe3T6ewq
	B4auXAG0nGABA8BIbhl/ns0RxUISZaHiZSc65qVrrQxXIhi0t70h7TzvXwGDGmc2l26nS7c2QFo
	tqOY28cDpK9vcbkqF2h+qV6kszWCjHw3FFOSsdcpKafyWicUzVJD2gJCN4wc2kYc3MZYZiAfmRV
	Ug8eT3pciydYia0gSb3zpdC2aUZt7K6PbXm0Jizu+CQo92mxECaZlYrLWUzdYRncbdL10bQ652R
	dPdkHdORPWU2KRWAtV53fm7tkzEzn/uRH
X-Received: by 2002:a05:7300:8bac:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38a9a3ad930mr3186665eec.20.1797704111394;
        Sat, 19 Dec 2026 10:15:11 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:11 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	osmocom-net-gprs@lists.osmocom.org
Subject: [RFC net-next v2 3/7] Bluetooth: btusb: use typed accesses for Qualcomm vendor headers
Date: Sat, 19 Dec 2026 10:14:19 -0800
Message-ID: <20261219181423.3038-4-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219181423.3038-1-deepspace185@gmail.com>
References: <20261219181423.3038-1-deepspace185@gmail.com>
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

Inspect the common vendor event header without moving the cursor.
Consume it only when the handler takes the event, so unrelated events
remain available to the caller.

Read the packet type as a single byte before changing the skb control
block. On failure free a received packet or return the send error to
the owner of the outgoing skb, before taking the transmit lock.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 drivers/bluetooth/btusb_qcom.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/btusb_qcom.c b/drivers/bluetooth/btusb_qcom.c
index cc4cfcde2..25a5f4125 100644
--- a/drivers/bluetooth/btusb_qcom.c
+++ b/drivers/bluetooth/btusb_qcom.c
@@ -2537,15 +2537,15 @@ static bool btqcom_handle_ev_vendor(struct hci_dev *hdev, struct sk_buff *skb)
 	const struct qhci_vse_comm *vse_comm;
 	u16 vse_id;
 
-	if (skb->len < QHCI_VSE_COMM_SIZE)
+	vse_comm = skb_peek_obj(skb, struct qhci_vse_comm);
+	if (!vse_comm)
 		return false;
 
-	vse_comm = (const void *)skb->data;
 	vse_id = vse_comm->ev_class << 8 | vse_comm->ev_type;
 
 	switch (vse_id) {
 	case (QBT_EV_CLASS_DATALOG << 8) | QBT_EV_TYPE_MEMDUMP:
-		skb_pull_data(skb, QHCI_VSE_COMM_SIZE);
+		skb_pull(skb, sizeof(*vse_comm));
 		btqcom_handle_memdump(hdev, skb_get(skb));
 		return true;
 	default:
@@ -2623,8 +2623,14 @@ out_free_skb:
 /* Implements hdev->recv_vendor_pkt(). */
 static void btqcom_recv_vendor_pkt(struct hci_dev *hdev, struct sk_buff *skb)
 {
-	hci_skb_pkt_type(skb) = *(const u8 *)skb_pull_data(skb, 1);
+	const u8 *type = skb_pull_obj(skb, u8);
+
+	if (!type) {
+		kfree_skb(skb);
+		return;
+	}
 
+	hci_skb_pkt_type(skb) = *type;
 	switch (hci_skb_pkt_type(skb)) {
 	case QPERI_EVENT_PKT:
 		qperi_handle_evt(hdev, skb);
@@ -4256,11 +4262,16 @@ int btusb_qcom_send_frame(struct hci_dev *hdev, struct sk_buff *skb)
 
 	pkt_type = hci_skb_pkt_type(skb);
 	is_vendor = pkt_type == HCI_VENDOR_PKT;
-	/* an empty vendor packet has no path to reach here */
-	if (is_vendor)
-		hci_skb_pkt_type(skb) = *(const u8 *)skb_pull_data(skb, 1);
+	if (is_vendor) {
+		const u8 *type = skb_pull_obj(skb, u8);
+
+		if (!type)
+			return -EINVAL;
+
+		pkt_type = *type;
+		hci_skb_pkt_type(skb) = pkt_type;
+	}
 
-	pkt_type = hci_skb_pkt_type(skb);
 	need_lock = pkt_type == HCI_COMMAND_PKT ||
 		    pkt_type == QPERI_COMMAND_PKT;
 
