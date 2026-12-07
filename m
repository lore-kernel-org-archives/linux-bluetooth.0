Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658567;
	b=ukmX/HdDyG27DUsGtmYm0YZY110NwSWRZkZrPUlzLwL98m0w4M6nh7CDV+rDabP+oJcF
	 DgnSAfFlUHPFKBLy4/FwfIKOD2akfDJGgLbwf88/rJFXa3/u0TdQTtGG30Yd9BWj4wRsZ
	 LXPziwSzxAAD0HZ2Y+xoT9blYPpcZ9/ZDL563aJqCyi+67vdWjbqh/mzmD52h6EEG9K7A
	 y3Mj/KrxuBAGzSAvh9zlAGE7LTsvdKU5smhTRxF0V74sl4ujgv93ZGCm0W6bfzRo0ToR7
	 qG938Mh2Tn8OMDb3bbUv60CkfNt6GJjzV0wapLeTtkd8bUb31BpYzcq6bp1ETmmN+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eoA3T8jhOo/snkDcNCuBdndKRp2vVxbRO6mdfwF2Yug=;
	b=APENPXGBk3ZQHiIRGaOJjlwJ+Exxi9JscYHoyO9FPPXR6QqGpP7fhEVn6yQflP3p69XR
	 XfiDEfTCmGwOps1JE4xDscyvUgzDu9Tpv/WUCiix6Yc4DeMGzXjCw34l5ZlnU6URE9LLE
	 OJ5s+403QtcTSSryfF4SwwP6bNT6mSbOyahX6rpHRVSxmt5+zicDsPPGRl0H93ugVbclJ
	 pIepG2CzPnB6NTjgh4u9tsk83nCsUfkqrQA0uckH1A+Bh20ZLEgF5yghDLN6jHuHHnGQ2
	 pOINUn7u/hZXUk3bP+tFp0OirJiNzsLU4Y48yJ/HH5vXOkcCEkkEpwRhu9SGekNR7bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb7ArRMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903EF606A326;
	Mon,  7 Dec 2026 15:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb7ArRMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02AE01F00A13;
	Mon,  7 Dec 2026 15:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658567;
	bh=eoA3T8jhOo/snkDcNCuBdndKRp2vVxbRO6mdfwF2Yug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gb7ArRMIc+LzucCBrlw6GJDSXW5DrYRMxN3wYjCP99ZUTm0mr/+5au1Vqz8bBXWiL
	 zHNYm2l5ys+DM25ZWG6qt3CaVUXgtlTHrLJJ4OPFLl52mHrE29ayLscgQG7kAv6hQ0
	 iyv/YoDttO6246dfWygQ2CdeteAmuUIylVdUWmiDe02ndrYImH7Ycto/gSVtMJS5qp
	 GeZfByLo2cxIEitMTZbvEUaobaVv8R3VvILD+NXQUmkueLXuLex5HKdkBw6peMYTP0
	 m7jQOuSXpWexV4zRfzA3L4NazPWONG32ZK6WX0v1RCqe3H0RMjjDP8iunGB/OSYVdQ
	 BCKMPiyJEMsqA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Alexander Aring <alex.aring@gmail.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
Date: Mon,  7 Dec 2026 15:48:22 +0000
Message-ID: <20261207154915.2417-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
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

recv_pkt() only checks skb->len before dereferencing
*skb_network_header(skb) and calling skb_pull(skb, 1).  If the incoming
skb is non-linear with skb_headlen(skb) == 0, reading the dispatch byte
accesses uninitialised or out-of-bounds headroom and skb_pull() triggers
BUG_ON().

Call skb_share_check() first, then pskb_may_pull(skb, 1) to pull the
dispatch byte into linear storage before resetting the network header.

Fixes: cefdb801c807 ("bluetooth: 6lowpan: use lowpan dispatch helpers")
Closes: https://sashiko.dev/#/bug/linux-51d0a43c-af7d-44dc-9d5d-32f331e05f06
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/bluetooth/6lowpan.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 68ca2f49dadc..978ce7068c2d 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -270,15 +270,18 @@ static int recv_pkt(struct sk_buff *skb, struct net_device *dev,
 	if (!netif_running(dev))
 		goto drop;
 
-	if (dev->type != ARPHRD_6LOWPAN || !skb->len)
+	if (dev->type != ARPHRD_6LOWPAN)
 		goto drop;
 
-	skb_reset_network_header(skb);
-
 	skb = skb_share_check(skb, GFP_ATOMIC);
 	if (!skb)
 		goto drop;
 
+	if (!pskb_may_pull(skb, 1))
+		goto drop;
+
+	skb_reset_network_header(skb);
+
 	/* check that it's our buffer */
 	if (lowpan_is_ipv6(*skb_network_header(skb))) {
 		/* Pull off the 1-byte of 6lowpan header. */
-- 
2.56.1.915.g69d5ec7298-goog

