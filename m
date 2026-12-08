Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711543;
	b=mp5zbFB/JTg9uWILBP8etqzSJECh4BnCoAByr3j6zEMCrxQANFzU4q9BhrtbGtZTtSZl
	 ZqP/lckH9OQoMP36NKFMDyiZRLFQ1XmIh+nDubHk1Bca50YWmJEBCqY010UXpcnfhmPUe
	 HOJt9AREtl+GAQfspN5Zddh1G7dt6aYJvJyolEvhTwgF6hR9n4lIPHqv/mDqjVHEtXhgt
	 Qm6dzFsTYtrZMvhQBnazzVLBkaoBuETcGWzL2Q+JGkbFiyxM+lYBuMb/h3uJ6s61BCOWa
	 fP8/9DcjKy/9Q3wb0EJGdVecawElE5KR/26NZZaLWXSdzFhq9LEzsd1HLxbvzH++71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kmh92suz5vEjPc8TbvTHc08sWmlPn6CnbmLT5habT/E=;
	b=lB5mkU0KZuuXIZTPQBJwh9rUj2oO1Oa71uUgphu5K1SBA6C/jfxTUxZHLGalpi6li42S
	 9OZwAxCgKCH6lU5t71K5zbpO48X7lkHCaYVQ9CLmOnPgQaw1cKhAHAb7u5IyXoKCRapzA
	 PRe3ALgdjOnE4OO4bSQjQGYFJKyIIX5ZeW/g/xxbgsQY/jLE3L24SSnL/yLZPCujVP58P
	 ACVgTHvguUzBaxXJaZV2N+QCn/QI5mdi3EbpJrckE/4Byxk9c9hiufOHElMKykYd5GohZ
	 Ab3jQFJkOzMuSZAO6m9zH/blc8sY42KikhbBzDrLiwcpYsHTxxoHkINDe+WOugH3/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05ikQ81L;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB02606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 06:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05ikQ81L
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce12248de51so1700844a12.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 22:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711542; x=1797316342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kmh92suz5vEjPc8TbvTHc08sWmlPn6CnbmLT5habT/E=;
        b=05ikQ81LJg/Hoapvw2ox9g+Z2ZM/1irPAZvDUhbmVxWzmHNA25rx86f54+KdXfD+0s
         5kRwPXh6AwlqD+HAGDufc4e4kJKJapunBg62IB+cW3jSpIA/TBbltvWDzA+XqiQ0hKid
         OaQ2R/NFiDmIqBkBXBOmgH4XVKpHElY1O7Ag8AGxOJEs0vJug3+CvbGJpeaNW+2gFLfd
         ZAW8nbw4kOveSOd0G+Vh85r+lOPeuFB5MoRP5LhML29G/dBecXxhNw0sgUDvH6tZnXcN
         hQoDQRklgzMWrmd9zdNlfmyfhbTbmAzu6RfNRvSsYTNQqjAf3zpXoLY/U4PBaJn3UucI
         9BmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711542; x=1797316342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kmh92suz5vEjPc8TbvTHc08sWmlPn6CnbmLT5habT/E=;
        b=E3bQluSECqyMCgA0xCxWxQkHR/x1C3B0XijkEGS7OOlXK40ijmqkDkGmQN7KHvtKTb
         CLe0NldtAOwR73u02RQXpR2Ut82SLzppZeBJT7pbBPUoqu5lgmz2wVchRrBFYiSD+R2H
         0OqYKHnOKIfPvqiM8gjngbKiENh+yOOXx06qgxACXCURyDJOkOrP8N/kMdraqu6RDBlv
         f78kettTKeGqLwmfHPOlCJm8FLRZ9Z0xV+OSgrfH15k6Th8Mu5CFB1F3WzGjUjrRmCzL
         ayUelFaA6J7S/ynKQ4tM51r7w3iuEkwFM9pY1/nsQPNFjFCtOV7cLDhaG64J1dYCdwYR
         6vlg==
X-Forwarded-Encrypted: i=1; AL+hErGfuw6ER9EspFehc/RRo/a9lPPEl9cM8cVkFrv+Q0+ZpeD3oOmKidxqwhdvvabuHYlVyr/wdBpN8Rm5ywO8joI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWIu8C3CBwpeb6x2huHKmuA/PK1nlassP4UbKPRqozNGnvMZ6j
	oemEy+nRr7lXT2doiENARvFWTTfpElw4VdamH8KMLNzhSqiPzy2yucr1
X-Gm-Gg: AZFdTZeLCk6QYWojirq+A3c2JcOcEgNme9DAuNBf7UkpVCMGv+A9y3+LYknYLvl2bdz
	SUjZnuqyYn2ngbdw5Ljkq6M9aBVPP8ElJ/y06cMm9P/zUVEfrDh1pjivPOCNPmQD4Zv2q8hH8YO
	yPAS74tRZCJT4epAZv7rmJi5v5wWpLviCtKDLV3Sf53mURQmZ/XedddXnGalUSef84sjks81jmP
	zIQsmqFDBbJ007u1EvtN6TGyVpp7pC0soQKwwFopaGdud3e+G4NdaCRm7yyZo/BHbNye8MszCKM
	Tsa+OsBHa8OvDx7O9WNlPVvJTV7CfcrEIWooalHB3XOWda1RjlIVPNc+fHrVvLJu0ahc6StuiDl
	DI2dNzILwvg6lmNcHxCVjtXBddPO0drtjXtTd8yjeybLirQF0EDaYk3XqOxGjlAbNLpCQpJfi2J
	q14pW0MY6Ejld1HJZ4GUYLZLHAx3tIzBWwOZamiRDhe5wSGeQxeRePBoBVfyqWVwT5zYCv70sdq
	g+1gYdaYU/H6px+HAqKIqc4bbtePSZd37tZFh5c+SmCVytNgLkYSEadLzChzwrNXXD4QW70s8iC
	q3PtTyaAicBJCM/UKy4gXam8G76GdFbLtXr8Sn7oIT07aDFqLP/2CaW8bwpXy7wmJU8tnfDAgb5
	AlWokjLOJU5CVmA==
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12592951a91.17.1796711542034;
        Mon, 07 Dec 2026 22:32:22 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca7dsm2585574a91.1.2026.12.07.22.32.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:32:21 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Mat Martineau <martineau@kernel.org>,
	Gustavo Padovan <gustavo@padovan.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 3/3] Bluetooth: L2CAP: keep ERTM state when resending a frame fails
Date: Tue,  8 Dec 2026 14:31:41 +0800
Message-ID: <20261208063141.40033-4-enderaoelyther@gmail.com>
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

l2cap_ertm_resend() counts the retry in the queued skb and clears
CONN_SEND_FBIT before it copies or clones the skb for retransmission.
If that allocation fails, the function clears the retransmission list
and returns, but the retry stays counted, so the frame has spent one of
its max_tx attempts without being sent; CONN_SEND_FBIT is already
cleared, so the final bit that answers the peer's poll is lost, and the
peer has to poll again when its monitor timer expires.

Count the retry in the local control copy, which the function already
uses, and update the skb's control block and CONN_SEND_FBIT only once
the copy or clone exists.

Fixes: e1fbd4c19a5c ("Bluetooth: Add implementation for retransmitting all unacked frames")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU/vhci with a test hook for allocation failure, with
patch 1 applied but not patch 2. The resend path preserved the final
bit and retry count.
No new W=1, sparse or Smatch diagnostics.

AI assistance was used.

 net/bluetooth/l2cap_core.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 9677c6f76ecc..319ee3d382b3 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -2252,11 +2252,11 @@ static void l2cap_ertm_resend(struct l2cap_chan *chan)
 			continue;
 		}
 
-		bt_cb(skb)->l2cap.retries++;
 		control = bt_cb(skb)->l2cap;
+		control.retries++;
 
 		if (chan->max_tx != 0 &&
-		    bt_cb(skb)->l2cap.retries > chan->max_tx) {
+		    control.retries > chan->max_tx) {
 			BT_DBG("Retry limit exceeded (%d)", chan->max_tx);
 			l2cap_send_disconn_req(chan, ECONNRESET);
 			l2cap_seq_list_clear(&chan->retrans_list);
@@ -2264,10 +2264,7 @@ static void l2cap_ertm_resend(struct l2cap_chan *chan)
 		}
 
 		control.reqseq = chan->buffer_seq;
-		if (test_and_clear_bit(CONN_SEND_FBIT, &chan->conn_state))
-			control.final = 1;
-		else
-			control.final = 0;
+		control.final = test_bit(CONN_SEND_FBIT, &chan->conn_state);
 
 		if (skb_cloned(skb)) {
 			/* Cloned sk_buffs are read-only, so we need a
@@ -2283,6 +2280,10 @@ static void l2cap_ertm_resend(struct l2cap_chan *chan)
 			break;
 		}
 
+		bt_cb(skb)->l2cap.retries = control.retries;
+		if (control.final)
+			clear_bit(CONN_SEND_FBIT, &chan->conn_state);
+
 		/* Update skb contents */
 		if (test_bit(FLAG_EXT_CTRL, &chan->flags)) {
 			put_unaligned_le32(__pack_extended_control(&control),
-- 
2.56.1

