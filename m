Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798418276;
	b=P6/I9nZuMEN3XnSp0IzYXj9idn54ZVd4XF/m5x/JiYIUllQsi3D2uCfOuymaSm+/Ldx+
	 qvSYwkQ7jZBA/J05paDSi+8MOqRrb+N5sSUjbdBuNkJCiGi2sX8wLVY5f7v4HwNNRR2Ok
	 M4c958xHb08Zp4PDifxpJHYq90hg3AU9DoHS4hKjIb3WQa7YTthZLya4cpiZd9lzKKVnk
	 k57FsnBq8vYKjHck9i+RGSNV6BMKneYnMniSQIjoFHY4bgBlChFfYdGWnk7KSKbZ37RjH
	 9y2SGE7Ms32MMvyAZ0n9IHvuak9qM8ajMeUb70hZrLS62ZA4ZgxPjogI+3zvcTe0xSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798418276;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p/ZYTCFjvgBkvJ1fWdokLCY53DQkzQM9QM/biULkRNk=;
	b=FIeuPx1o2ePe+LjrONjvKzjddasZIhPO+Ke+F565psnrptnLFVDDo9BHIuDaD6aKSjf/
	 prvs69PkMlEk6kQuh7scazYvkrWAqmDaHhwTek+Sg+wkAUtIveePJ/8CJbG1c5uigms4h
	 Vn35DCwGsVz68Yr8rkcRR2k1FN5ipXV30jswRxu1cPKXH04ZEf68Yr+5eA5XDQv1O3C+v
	 fDQi1KaRMm7oxrxjiwwCdfyFvyV7WHMZ53aLB5xFK3hesPMqo/wtt+JsQ9xR8KaadkSys
	 E8hCOgGlKi/Ssp3gqjsDo5QiuIZjHhOVWskvUPueFCtsfNHJj0I7PFCEKbQ5/aafiHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJEPGnPd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C42A606A33C;
	Mon, 28 Dec 2026 00:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJEPGnPd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798418276;
	b=eCSHxQv8G535yi+e5gvVC99Bo6P/pG64gz5npgRV3vmDSusZhkl3hgahhBJdsgzrsC87
	 QIcD/CUMg1i8KI1grKkc6Fx+lOjPN4UJt0iL2k/+8dBJbRhsTMwAULFCrTRtUquNhMGEa
	 z/NCflmBex/3eI+EfC7gzJZ2dRrveKZbyBiyG6SZeTiQCzS7hXpHSpY4IG9Vhz2VVqEZ8
	 JtcakotdJIjYPw0wAhWm3n2/kpB3wS4XVJfRwYT/JHbcIeXXgivS/N7PtXe2egRpXd2Gg
	 lb7h76uERQB9JrR5jQH+MioMzziRXkmN77MrMVN/mSfjncBQtC1tNDfOAAjvBWs0zkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798418276;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p/ZYTCFjvgBkvJ1fWdokLCY53DQkzQM9QM/biULkRNk=;
	b=d+Swpxg+EH55Fdjjy9vIVv1xZkRjCErWym2y63QwFMPDfMAgocD1JZLzHz8WgLlXnU8b
	 rCzBeTNJJTg+frHj93/3T54ESNv/eJerOPMdnpu95w50UYXqUZqwGBoI7M0uovgtH3Zl0
	 3lSzHyGUC42+mjw5mdbzVPM+hlp0ZodmHwXsz1aCLUIX4QmrMtQdlyHgwjHlvDl5oqLLE
	 kF24OVCTZZPoeeuXwXn7AxnziHOY6luynhlr2UkqGhW3QsV1m4+eP5M/yeuUDiRL9sWh6
	 eQsNT6yHJ2FbchbbCS8d4RvKculUdXgKO6bqY4zV9EcYnWY+YVw4a6RMgrFOgI++uvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 68B901F000DC;
	Mon, 28 Dec 2026 00:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798418276;
	bh=p/ZYTCFjvgBkvJ1fWdokLCY53DQkzQM9QM/biULkRNk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MJEPGnPdzLHoKs3F7l1Lnptvt3AflEdJbCGdNe71QrP/pkIfC++ct45Va1UFx3QcF
	 TXNyvj68TFx/pskkZvevC1a1edyRsDWGiQSR/s1c/OsmyYibOavtA2LmYtycGIq7FC
	 oFCSFRkBbtGJBFTrqDsulXWAxiTCQTf5zsBSEYSVtJbUnhPsmqvqEOgiPdqzdmswC4
	 Y/82pKrItmrUWfeumXhf7Jkg6EH8caQ3qUqGLK2VFDtQkkvDSfGVOHARdxVfhgwx7i
	 h0HgvQAb8vhVwKOO8q+JVgItBngZTOIN9QnnXZR3OLgha9Fs/EGLYDrueetsFTR1p7
	 ACFH9G5dv3wxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EEAAA58229;
	Mon, 28 Dec 2026 00:37:54 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 19:37:57 -0500
Subject: [PATCH bluetooth-next 2/3] Bluetooth: L2CAP: Fix reassembly of
 frames close to 64 KiB
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-bluetooth-l2cap-reassembly-v1-2-d57f96131c07@gmail.com>
References: <20261227-bluetooth-l2cap-reassembly-v1-0-d57f96131c07@gmail.com>
In-Reply-To: <20261227-bluetooth-l2cap-reassembly-v1-0-d57f96131c07@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>, Matt Cabrices <mattcabrices@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798418275; l=1952;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=b1LGVfOWP09sqVTLw0eiOrQsrAaGVlcBn18OBTSiGro=;
 b=ip3mH4lG9Dqk2kJDAZ8b9FDaTgOq7nlhrfmYYZRg6Ddrw+Std2RoCMiRASDaE5gqenQXtnDRI
 2jaf7tDJtcoDLd+frqI3j44WzFNNms7QUJzePbto7B09dWJanV+5l8v
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com
Content-Transfer-Encoding: 7bit

From: Matt Cabrices <mattcabrices@gmail.com>

l2cap_recv_frag() takes the size of the whole frame as u16, but that is the
length field plus the header of 4 bytes. If the length field is 65532 or
more, the size wraps to 0 to 3. The buffer for the frame is then allocated
with that size, conn->rx_len does not match it, and the frame is lost. The
next fragment may even be taken for the rest of the length field.

Take the size as unsigned int. conn->rx_len is a u32 already.

Tested in QEMU and on an MT6835 tablet, with a virtual controller and
frames of 65531 to 65535 bytes on the signaling channel, which have to be
answered with a command reject. Without this patch, the answer is missing
from 65532 bytes on.

Found by Gemini 4 Neon (Google) in a review. Patch, test and changelog
written with Claude (Anthropic).

Fixes: 4d7ea8ee90e4 ("Bluetooth: L2CAP: Fix handling fragmented length")
Cc: Haipeng Lin <jimmie.lin@gmail.com>
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
 net/bluetooth/l2cap_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 5c806375f..70c82717c 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -8556,7 +8556,7 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
 
 /* Append fragment into frame respecting the maximum len of rx_skb */
 static int l2cap_recv_frag(struct l2cap_conn *conn, struct sk_buff *skb,
-			   u16 len)
+			   unsigned int len)
 {
 	if (!conn->rx_skb) {
 		/* Allocate skb for the complete frame (with header) */
@@ -8571,7 +8571,7 @@ static int l2cap_recv_frag(struct l2cap_conn *conn, struct sk_buff *skb,
 	}
 
 	/* Copy as much as the rx_skb can hold */
-	len = min_t(u16, len, skb->len);
+	len = min(len, skb->len);
 	skb_copy_from_linear_data(skb, skb_put(conn->rx_skb, len), len);
 	skb_pull(skb, len);
 	conn->rx_len -= len;

-- 
2.98.0


