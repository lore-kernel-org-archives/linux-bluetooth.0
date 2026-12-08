Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711536;
	b=ZZo2jcyOTngz/aD2pTCq55lVgjY0JmjL6xp8h05pPV4Y/NIigPUrvp7iwxtTE6FHa/EK
	 guhR622mWDw33EzFF/KQq6ezCpXZoflMRix9zEsL+oWFWK7J3j0HBRVNJY4PAPHxbZ7yl
	 nlpixO6IlwdTzMmGG+I8NBurytxv3OWOfT0PmB6NatdOYazpHshmJjqtahSk6zzDTVyfI
	 eXFtT6n2spFJdzcDOo+lOAJ3fk9LKPTOzNwS656xb9GMikkEQP10t/70tqoL6ZGB/MKU7
	 Io5DKAUheIQnVwI9i+HGP1Q5/wtqjoA8Zs/dtH2xPKvmPzPQ/5PGEsB4SgnCtN5Jdtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NwNtpQIK86A1cneqwhoybRcuAeVV8KNFiRSvuwllSNE=;
	b=0HotVAcsog1SM58nkfIRvLAZ0rNm+GCcGqmnz3JYa3VmO/JLRNbPcDKJlo02TiMZjH45
	 0nDL8GrUU8RMIBg1j/pqKX9f5ykmy7M0JKqH6eIGMiTuWtANEKhCuoxN7sF3R/zTgscxk
	 99WaI7GHgPspynv/RrzlkF0DHoutKvxEaOxNBD2qioftGLC/BotpA3ZlIvJ4DV5fgKaTo
	 Xzq67bmJCXhjOm3o1kYMAqHhyYiDul9t45F5gDNVw1UQz2fQ+oMxss9jZrdAscSLJR7fa
	 lQczn5he3j48tNYbmyFB3EQgTU0+TtH4bx9PoTfRo8FWCTDB+3cLrDxScykokenhvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajb5zfHJ;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FB3606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 06:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajb5zfHJ
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso336759b3a.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 22:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711536; x=1797316336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwNtpQIK86A1cneqwhoybRcuAeVV8KNFiRSvuwllSNE=;
        b=ajb5zfHJLVTTwPwGg2Sw3pMhbCwRuqZO5TSzqDBHQeqaRleRgmTQ/ab4hAHICSsOwz
         wU2inu2NJx74J1w9/nYuDApLZ1dHBoZnQoGdkp/17sYXqWCTUbBXUb8mceNy/kVwVi3U
         PjfP3vPfHy0If8WdApDhMhFAn04mIKNWmsRBWSYV/AvfARx8mZcaZOK9y0HSD/KV1M5E
         4tWvEn5gERumeEyx/ie7FUOZMwuhHB/1Aaobz8I4H8uLg7iV/6TRZJbV8pyfy53o3xao
         4FqADLrjNv0IsjTYlr0jV9Q105eZcFNFVl6j1QmdVt2bN+jcGUz5v/BnsHxzC8S9WGE7
         bK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711536; x=1797316336;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwNtpQIK86A1cneqwhoybRcuAeVV8KNFiRSvuwllSNE=;
        b=Wdx6wYCw5IqtF4paYg3tpQBWSX+y5xaGTiSq3bAPtfVMGS3hQG1S6IGW/E+X0AiJiT
         Xo8ux0dVo6+FoREznTTpJx+hTV1RfH72VXYmJz0/gMk0XLYIdyOxYQ0hcJNC9GPPNCCP
         RvbIuZGSYJzZ1Gt7CsQ8NgI2ta50Rl7vVuVyvYhBp1jaT4m9cqUvcJx4JERDMkBjiW4I
         RjiyK8R19i8QEjWZp8lg6/VAcXD+sl7/KJoPK2IrTX4b7YR7ZuWgF+LwAhMnew0drJbs
         FV+OSPm4jxf1LGNSVzorajFerqt15uZiU1BTrbhqN5kUt6aZ9W/yoyC5hMWYm/HrHwg7
         8yow==
X-Forwarded-Encrypted: i=1; AL+hErFBYE2TnP9Ci19ApkkIBWYmha7BzJNJNeXZPCY/AjJOsN0DiKQr+fkkMuELyUm3BqSZbp6xrpVEPgiymmK4y0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRdEL9ikOinajAGayCF7tZM3+dTSnJ1ZxOjDEPH3RwfG6Bhm9M
	cqN4Po7HdtyO8/AIA7a9c4qsRPdt8Z2LhUJROj8vm071pkC1gYtDAZTe3rWQ1XZs
X-Gm-Gg: AZFdTZcAn4GEhXpFWJLZqXdx85ZSZLEptx1H2ApjZKvGrc7tsjF/uNCe6A/eGWJ7zdd
	81cGRDh/dZhX4ZtOaISLdUwZs+JS1LicTPYqn9ouggTUG4NcCx+62naxjn6THBNNxbcG0hV2UMK
	POo3MRA7tMITBi4SA4XlkhhD0z4fK7/nhN91i9oO8r4qTzOx0K+GWtInFMicPldw5xZs+B1yVjp
	dqOalfM9tGsQ7mJ5Rs8MnM7dDZMlSE52ovnN+EnypO9OmPMZhK1ZLYws0cjkTP91kR56/w64+x6
	a7elTPd32xpmPsXi3TzPgDXWKZX6GS8DOUnFJLjyJEa3Z30Bz8fXJFVPVPrhrCfN9+3sK/gYhtn
	NjdxT3+V99vtd7ksQFoELzO8W3NtZVbWm7wZQPCryb4cs/j7ipvH2N+qEZMa4VOLx2wdfDenSDP
	tTCX5UVA7GVPm+xbJHX4c5tXaGhytYEagXZVsOoVa6LZen+T6Nx0KnuEdX1pKuFIEFNvEKV1H2w
	fxqD1KVInf4qVj+ZePwPwBgJ1gS0b3To7uyDpRB7hf1MCNytKBhrMDcBuo6/UP4AGfQJZj3ndiW
	3btWtpz2pK72SXpM5Bsn7UiGVJ1fr7GM8EaqHpqp3ERYekHK5PiPR/V3x3Q3RsMLh8Di5vYUT8C
	PH1/f+cJBtLHVIA==
X-Received: by 2002:a17:90b:384c:b0:3b4:fcba:8c50 with SMTP id 98e67ed59e1d1-3b84bd5b361mr1124402a91.23.1796711535757;
        Mon, 07 Dec 2026 22:32:15 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca7dsm2585574a91.1.2026.12.07.22.32.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:32:15 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Mat Martineau <martineau@kernel.org>,
	Gustavo Padovan <gustavo@padovan.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 2/3] Bluetooth: L2CAP: keep ERTM state when cloning a frame fails
Date: Tue,  8 Dec 2026 14:31:40 +0800
Message-ID: <20261208063141.40033-3-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208063141.40033-1-enderaoelyther@gmail.com>
References: <20261208063141.40033-1-enderaoelyther@gmail.com>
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

l2cap_ertm_send() updates the queued skb and the channel before it
clones the skb for transmission. If skb_clone() fails, the loop stops
with tx_send_head still at that skb, but the FCS stays appended, so
the next attempt appends another one, corrupting the frame length and
eventually exhausting the reserved tailroom; CONN_SEND_FBIT is already
cleared, so l2cap_send_i_or_rr_or_rnr() does not send the final bit in
an RR either, while the frame's control block keeps final set for
whichever later attempt succeeds; last_acked_seq already equals
buffer_seq, so l2cap_send_ack() takes the acknowledgment as sent and
neither sends an RR nor arms the ack timer.

The peer then has to recover through its monitor or retransmission
timer.

Build the control field in a local copy, as l2cap_ertm_resend() already
does, and update the skb's control block, CONN_SEND_FBIT and
last_acked_seq only once the clone exists. When the clone fails, remove
the appended FCS, using the per-frame flag that decided the append.

Fixes: 18a48e76640c ("Bluetooth: Refactor l2cap_ertm_send")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU/vhci with a test hook for allocation failure. The send
path preserved frame length and ERTM state after a failed clone.
No new W=1, sparse or Smatch diagnostics.

AI assistance was used.

 net/bluetooth/l2cap_core.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 1a8926db5ef0..9677c6f76ecc 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -2162,7 +2162,7 @@ static void l2cap_streaming_send(struct l2cap_chan *chan,
 static int l2cap_ertm_send(struct l2cap_chan *chan)
 {
 	struct sk_buff *skb, *tx_skb;
-	struct l2cap_ctrl *control;
+	struct l2cap_ctrl control;
 	int sent = 0;
 
 	BT_DBG("chan %p", chan);
@@ -2179,19 +2179,15 @@ static int l2cap_ertm_send(struct l2cap_chan *chan)
 
 		skb = chan->tx_send_head;
 
-		bt_cb(skb)->l2cap.retries = 1;
-		control = &bt_cb(skb)->l2cap;
-
-		if (test_and_clear_bit(CONN_SEND_FBIT, &chan->conn_state))
-			control->final = 1;
-
-		control->reqseq = chan->buffer_seq;
-		chan->last_acked_seq = chan->buffer_seq;
-		control->txseq = chan->next_tx_seq;
+		control = bt_cb(skb)->l2cap;
+		control.retries = 1;
+		control.final = test_bit(CONN_SEND_FBIT, &chan->conn_state);
+		control.reqseq = chan->buffer_seq;
+		control.txseq = chan->next_tx_seq;
 
-		__pack_control(chan, control, skb);
+		__pack_control(chan, &control, skb);
 
-		if (control->fcs) {
+		if (control.fcs) {
 			u16 fcs = crc16(0, (u8 *) skb->data, skb->len);
 			put_unaligned_le16(fcs, skb_put(skb, L2CAP_FCS_SIZE));
 		}
@@ -2201,8 +2197,16 @@ static int l2cap_ertm_send(struct l2cap_chan *chan)
 		 */
 		tx_skb = skb_clone(skb, GFP_KERNEL);
 
-		if (!tx_skb)
+		if (!tx_skb) {
+			if (control.fcs)
+				skb_trim(skb, skb->len - L2CAP_FCS_SIZE);
 			break;
+		}
+
+		bt_cb(skb)->l2cap = control;
+		if (control.final)
+			clear_bit(CONN_SEND_FBIT, &chan->conn_state);
+		chan->last_acked_seq = chan->buffer_seq;
 
 		__set_retrans_timer(chan);
 
@@ -2217,7 +2221,7 @@ static int l2cap_ertm_send(struct l2cap_chan *chan)
 			chan->tx_send_head = skb_queue_next(&chan->tx_q, skb);
 
 		l2cap_do_send(chan, tx_skb);
-		BT_DBG("Sent txseq %u", control->txseq);
+		BT_DBG("Sent txseq %u", control.txseq);
 	}
 
 	BT_DBG("Sent %d, %u unacked, %u in ERTM queue", sent,
-- 
2.56.1

