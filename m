Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321655;
	b=CwEar3dRfk8UhXCVHYC5omJAeI64shDELgoxcD6unDklUTDRzJQra0pOph49hDVHFU7E
	 F5ELhHY+twpmCOUxsq/efkPMPyrSw3lOV4M276RJiMJCxVFwuDjul1Pj1q9GHyYtQ4fuL
	 cUjoYtyhtE62NegSC6OgiAx1XM8UfZaX9AG9udBFHwvOgI9jC3jllueY8HTZTIvVEbdsK
	 QIizaa1PZgngEdJOgqtcpE9pPuQO9Zj8B8fltcz1Nj1/wkPEO92sJGzt7+sw/1bH0wFb8
	 eH9raGvMMc9kURSjzWdg9v/RTswRfoO1Btl62CaSNYlMdD3gso9ddGb8Z2ETOUIhOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q6pw48XgaxbnTuWNotLJnLm5QkQ+8vm4/N1pb8H8HeM=;
	b=Lt2tEZdU3/6eDHOYl9FmOpaoaEPM4UMCU0jdLhnGkgJJcp0/jgC0lRwjjcFbQdBe4dt9
	 FIVuITEKNGIJzyqXdd22demE+6R1UCX69L8Ry695iEv9srj4Qcp+zu9hd52E5TfpfzBm/
	 UZlS0pnXSLHDBchNLB0iY8ltj2UE0hdL29914TsHIomLPzBqH4lipYk59ASJP2BI46RWU
	 MeTgZ4jlKBxoWoWvCFJmJfmmLWDzxy6Ms4zXywn6YfMJx8pZ/erduJKCNtFTV8QOCwC/5
	 1TKaZWRtZ3YFcgGxKEg6sQOcJMZWgt2t+PM3uwIIVhyXFN2QpJWDUhyuVNUtARpuJXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcqkqCdf;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDE4606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDE4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcqkqCdf
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5eac319a6c2so12315e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 10:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321653; x=1796926453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q6pw48XgaxbnTuWNotLJnLm5QkQ+8vm4/N1pb8H8HeM=;
        b=NcqkqCdf5lzwK3sU3S6DsGJxdI7aAA3YoNGK7y2DVTq0jaxU11DaTDeHdIUVQkPo4e
         YDZw4ATSu3XhScFUeKm9VyEAf/HmaJrbSMtNrrWXLtvnBx9RPtaA32ecGJZC+XjcRHml
         ZZw2GIFKCEYf7Jh1rQ0LqXtlOfrjo4zhXr8+8W55an625bKp6H5EtGUsVMLusJM8tJP5
         M0gbpyehyPDXVnshGoJsM9Gh3Wo/Q6/L6nxVuO8dSlSWKXHlSgDPoHSrtMtrEN8s05Xf
         qABJ5b8cm+Qpo+vnFH3BnnuVz+fcUTwj8nsGrrEUK8AQdn4GnA/iUtIOVI7gD5qLRcUT
         tUDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321653; x=1796926453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q6pw48XgaxbnTuWNotLJnLm5QkQ+8vm4/N1pb8H8HeM=;
        b=VsukZCg7tqL9K7M0UqsZNDwx+CikHIBmHq2PmO40sCzxxrQmt24FfvMwgiDvUZyA16
         bQ2EEpB1nWpVoU/ghYPV3rec9+fYwyXUV/KGddKmox4+n+AOyF0iMtyX/QX00DcGAgbo
         iK3OgHp2tqYcTIY8UoRmc0sSGzuNYnQK9/YDPUBut3XviQkXG/m1mp8AwW9HOWbI2JJI
         sqATuRa6p86wi8ji0a6JFUJi3vlJK+x84OAZRbmjdNFK7t7iS1Prj6KdMvmxWpSdnzW1
         vNJTVJKL+LXCyXdocQjvJLc11TxO8w3tBuwdnUyrpd3wi1nNOsinbxVw0p7RbInZAfJ/
         HcmQ==
X-Gm-Message-State: APuU4Z+Uk9+a2GGvH/pmVoPKYMvie0ZICNB366CspDIpIpbUcgR+LYC1
	zxLGtFh08wBwD8U6ymFR2cJ7ckfcApYRX/WPM5nbBmnln7sHpwmQ8zg0K3kXLCeH
X-Gm-Gg: AZFdTZd4OMBiAQHFqSNqLQMv14uAFsjA4xK5QuokBNGpd0pdfHcAJXJ5UQRA0kkttOI
	/rx5Q934b2XPd0Dkf2EnXouBEms8n8UYDNdLHIl2FyNSaXgX8tY9xQeqsD52agG88LvdrtrbVP1
	oFAPggB6/doc2qBWOmVlqjXJ15cMkf6+gGirNFvJRgV3lVciYfbjiA0NncOIACI1oi0wGEJsKMi
	6ucxUwSPJ9NP2jxZQs9vZdQMNgxnbIxlr/6N13rFPXjEHD83OpTEeh2dPN2yhz0nQgZ44MQftDN
	crfNjj6ATuXpmP2HomufqFUvkdGNz5P2TOUCGwM5+BRqo2qHrFIcNXJHC0tvYGLwCl9tGyERejm
	rV+Ac+VrvloYFcBSyatKSfz7DvWyyk4kTpuW+K/nVCc1Ym7SfY3kr/rFu87jrEAqfZdhLK0XtUI
	hPAXLwWzkMdxNXkEtALduxuheOvZXkDl6WnLn7jHWYmE+sR2i5wGVouD4HMsi+7ry6PSyGK3tGv
	uRgKZZaGtSd+t/MNWOi8ouybdwdladt/Vq7besJdAyTC4dIr9sSYzUpruYwPZdsB/hHn7W17Szs
	1nANLWBCeKqYVF6foz+AQPyanpe6tbK1OuuMXtAorqQcldIJkzlTmL79tTD5Ym8kBTDVMpkU14k
	z1lG1pj1oV4Yqvw5d5B+SXuLfHUvmZT00PZcqYzg099k6heHeVIGuitw=
X-Received: by 2002:a05:6122:1994:b0:5ee:13ad:6c8e with SMTP id 71dfb90a1353d-5ee8af3d2c9mr32601053e0c.17.1796321653161;
        Thu, 03 Dec 2026 10:14:13 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01a1c2133sm202284e0c.2.2026.12.03.10.14.12
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:14:12 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v17 2/2] Bluetooth: L2CAP: Keep credits from completing security upgrades
Date: Thu,  3 Dec 2026 13:14:01 -0500
Message-ID: <20261203181401.774560-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203181401.774560-1-luiz.dentz@gmail.com>
References: <20261203181401.774560-1-luiz.dentz@gmail.com>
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

From: Kyle Pepper <cochcoder@proton.me>

A credit indication can drain queued CoC data and clear socket suspension
while BT_SECURITY is waiting for stronger security. Keep the request
pending until the required encryption, level, key size and MIC are met.

Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
Signed-off-by: Kyle Pepper <cochcoder@proton.me>
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/l2cap_core.c | 23 ++++++++++++++++++++++-
 net/bluetooth/l2cap_sock.c | 19 +++++++++++++++++--
 2 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 211d6ad23774..30233278c56d 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -2751,6 +2751,10 @@ static void l2cap_le_flowctl_send(struct l2cap_chan *chan)
 
 	BT_DBG("chan %p", chan);
 
+	/* Hold the data while a security upgrade is pending */
+	if (chan->state != BT_CONNECTED)
+		return;
+
 	while (chan->tx_credits && !skb_queue_empty(&chan->tx_q)) {
 		l2cap_do_send(chan, skb_dequeue(&chan->tx_q));
 		chan->tx_credits--;
@@ -7549,7 +7553,14 @@ static void l2cap_data_channel(struct l2cap_conn *conn, u16 cid,
 	if (chan->chan_type == L2CAP_CHAN_FIXED)
 		l2cap_chan_ready(chan);
 
-	if (chan->state != BT_CONNECTED)
+	/* The peer may keep sending while a security upgrade requested on an
+	 * established credit based channel is pending.
+	 */
+	if (chan->state != BT_CONNECTED &&
+	    !(chan->state == BT_CONFIG &&
+	      test_bit(FLAG_PENDING_SECURITY, &chan->flags) &&
+	      (chan->mode == L2CAP_MODE_LE_FLOWCTL ||
+	       chan->mode == L2CAP_MODE_EXT_FLOWCTL)))
 		goto drop;
 
 	switch (chan->mode) {
@@ -8382,6 +8393,16 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
 			 */
 			if (!unmet)
 				chan->ops->resume(chan);
+
+			/* Send the data held while the upgrade was pending */
+			if (!unmet && chan->state == BT_CONNECTED &&
+			    (chan->mode == L2CAP_MODE_LE_FLOWCTL ||
+			     chan->mode == L2CAP_MODE_EXT_FLOWCTL)) {
+				l2cap_le_flowctl_send(chan);
+				if (!chan->tx_credits)
+					chan->ops->suspend(chan);
+			}
+
 			l2cap_check_encryption(chan, encrypt);
 			l2cap_chan_unlock(chan);
 			continue;
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 4e7787ec033c..739cda63b802 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1029,10 +1029,25 @@ static int l2cap_sock_setsockopt(struct socket *sock, int level, int optname,
 			    test_bit(BT_SK_DEFER_SETUP, &bt_sk(sk)->flags)) ||
 			   sk->sk_state == BT_CONNECTED) {
 			l2cap_sock_set_sec_level(chan, sec.level);
-			if (!l2cap_chan_check_security(chan, true))
+			if (!l2cap_chan_check_security(chan, true)) {
 				set_bit(BT_SK_SUSPEND, &bt_sk(sk)->flags);
-			else
+
+				/* Like ATT, an established credit based channel
+				 * is not ready until the upgrade completes, so
+				 * credits and data don't resume it early. The
+				 * socket stays connected so senders block on
+				 * BT_SK_SUSPEND instead of failing.
+				 */
+				if (chan->state == BT_CONNECTED &&
+				    (chan->mode == L2CAP_MODE_LE_FLOWCTL ||
+				     chan->mode == L2CAP_MODE_EXT_FLOWCTL)) {
+					set_bit(FLAG_PENDING_SECURITY,
+						&chan->flags);
+					chan->state = BT_CONFIG;
+				}
+			} else {
 				sk->sk_state_change(sk);
+			}
 		} else {
 			err = -EINVAL;
 		}
-- 
2.56.1

