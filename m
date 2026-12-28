Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798418276;
	b=hUzqQ3vj2IVv2TwLrZrtXx0dPlYwLI/EzC8RThm6u5KkNvZRVWEAGjtgqd6EMk/bE9OW
	 OVPtwKNDit28v0/876fQB//dX5ZL/kNVYRbAPXew/54iyzVkvG4zLz2kuJTms0Ukq6edw
	 CIOHh5PkREXOnvb9IJb+atU6uC5jnKCXfgYiL9uNUC8JgG8BWXsaEz9/qCNonVWo61JmG
	 F2vbdWCafKF+PLWTjxwcO8kV6lpYhTwfFQG5MAs0FwsjxIiGr+CnQ86X1ny74LAOoqh8m
	 LZE1+L83lzk3AzXEwyew4PxcCjxS3CJ6x9S/3IAXnoF30YkjBQSjoujdLTasdRSExpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798418276;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GRKNrg3P9mWZUtCJQzenyYnwca3jYVXtOfV/vxmzoTw=;
	b=P+QRj0bFYT+CaGB1SOrzhF4lZc36riylK3JUI323+Tds0/IaHRCvSrOGY7vPp0QHwM5r
	 a9A+FiXuiE6S+hRun6pdnHwv3i6enRs21rbr1ARDAl4xiQfqMxpTNuCZQueBICu+eUhP6
	 K7JNW6Ow6mUYIwKpnQliZIPYWW7cAmlRgdb/gppC3wS7+rf9fiRTFVRzzHTrDUsfZJf4R
	 0LorGjPb+NqgzGc0Cl6d1wGtgcXyeG1uZujh0X4/MBtmzpcPVSX4jFDAjqcsnjW0LuEaO
	 Ttcds84JfWeobHbJkIySzTcf3UW8P3UT1qEbNauRYjTZmO42zFjjrBuV/pX+oVRmxxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTgJot0P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B90E606A33B;
	Mon, 28 Dec 2026 00:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTgJot0P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798418276;
	b=dUVvUIIg92b1aAoN5wHhnrvP7f1YQTAO8RDKQzY5zQZKnpMuGQ6oloqz+6j7tUSs8WVz
	 NwZ3DMQKrJA4Dn9b08E+ovd88K5D+GdH7asTse+ickpVfrbAwdnkI1woGumK17wsK9pmY
	 qsBCo+MGk1ASaPZ5IbrsOsV/aHAyr97EnD+KHOCTQV+S5HQQG8aklApwW3nUmR7UGMrGJ
	 rvWKJbM7YhM0zM0yB0xKidKM4wKzj1je2lmyZvfELIejnZivv4ZSd2m1ejjsG6I4zsnTi
	 i7W8Yaoy28L1R4Exk7nc5Bb2xh4AXRLffksq96GJsOXjamyKOBbA0rarH2e9YNjTGwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798418276;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GRKNrg3P9mWZUtCJQzenyYnwca3jYVXtOfV/vxmzoTw=;
	b=Hdo3T1f6srhRJUxNLH54xWq7vhVr/5f0lFfK/LE31q8of80ablj6P8in/ARFvbm05rOB
	 jEsCSFcsmPjdjiG8q/d/fjhjR1ORlEulIT9LOdOnFALL3jYZPhbZgAbuwKSZaukD4jmcX
	 Sbb17j1R6/1Iw1ZGC6w7+YZqFd1A8ykZUpE2aym5Z/uaBjmKj1hkAZI9niRI0dSQ7OD0m
	 wnzArJNGSEJWpryLxxdOInUfvcWbmxj/QAsz6AnUv8mROyyKdQL5KqUDcvmf3lUBNtTQ3
	 BnPPu4+lNWpLGIQ7rddMNRfUzDTvN/5tyudjJoxLM2+9+KRQIb1tY5xunqtxIzrXaHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ABC331F000DA;
	Mon, 28 Dec 2026 00:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798418276;
	bh=GRKNrg3P9mWZUtCJQzenyYnwca3jYVXtOfV/vxmzoTw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZTgJot0PMnnRcaYG+fc5TM6opRgk7SvAGB+d8rSwI/AyJ36AaWj/ifa1JJMM23D54
	 9ayR6QaL68OkvvxOEHdTVmri5BqBaEHzestnQXiCLV9aTkpwg1S8VeYOR69IM8vCk9
	 GGxj/OLaLINm7PyhpU6xU+0BXcyVhhMzRo0dzZq20RnDgd2P/n049//RX3ZXZYpmcU
	 eNBHm3Mo7+ODqbSYlkeTnG9By+jmdx/yEtcRTEDNIWr9/3lajOCr2EWsp8P+bRK3Iy
	 jzIhVeLtHFvV43qjaVcoyuV3fTZCq4f99mSWmkUnvUUTFA2gi68N6/T+M9AXKTw2AL
	 Xkj2ouF1GglcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 39DE55822D;
	Mon, 28 Dec 2026 00:37:55 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 19:37:58 -0500
Subject: [PATCH bluetooth-next 3/3] Bluetooth: L2CAP: Fix length of frames
 whose length field is split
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
Message-Id: <20261227-bluetooth-l2cap-reassembly-v1-3-d57f96131c07@gmail.com>
References: <20261227-bluetooth-l2cap-reassembly-v1-0-d57f96131c07@gmail.com>
In-Reply-To: <20261227-bluetooth-l2cap-reassembly-v1-0-d57f96131c07@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>, Matt Cabrices <mattcabrices@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798418275; l=1661;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=Je2awZX/cL3svrJ3JSDT0yXhquTjf1vYEC8BeEuMbnY=;
 b=BB7Qb/Sm/4fFr0JocKS9Jb0dgRhShe/YiPDR55RSVscmNV6IieBO59hu0vdM6gbwvqFsrmf3c
 kzk17D0ERMED5syCsZfhTIVoOf4bBAS9Hjlo2IpchZp29ExkRO3h6ZX
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com
Content-Transfer-Encoding: 7bit

From: Matt Cabrices <mattcabrices@gmail.com>

If the first fragment of a frame has only one of the two bytes of the
length field, l2cap_recv_len() reads the rest from the next one. If the
frame does not fit into the buffer, it allocates a larger one and copies
the length field, but the size that it asks for leaves these two bytes
out. So conn->rx_len is two bytes too short, the last fragment is "too
long", and the frame is lost.

Ask for the whole frame, with the complete header.

Tested in QEMU and on an MT6835 tablet, with a virtual controller and
frames of 3000 and 65531 to 65535 bytes on the signaling channel, which
have to be answered with a command reject. Without
this patch the answer is missing if the length field is split, and only
then.

Found by Gemini 4 Neon (Google) in a review. Patch, test and changelog
written with Claude (Anthropic).

Fixes: 4d7ea8ee90e4 ("Bluetooth: L2CAP: Fix handling fragmented length")
Cc: Haipeng Lin <jimmie.lin@gmail.com>
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
 net/bluetooth/l2cap_core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 70c82717c..d1773393a 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -8607,8 +8607,7 @@ static int l2cap_recv_len(struct l2cap_conn *conn, struct sk_buff *skb)
 	conn->rx_skb = NULL;
 
 	/* Reallocates rx_skb using the exact expected length */
-	len = l2cap_recv_frag(conn, rx_skb,
-			      len + (L2CAP_HDR_SIZE - L2CAP_LEN_SIZE));
+	len = l2cap_recv_frag(conn, rx_skb, len + L2CAP_HDR_SIZE);
 	kfree_skb(rx_skb);
 
 	return len;

-- 
2.98.0


