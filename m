Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731014;
	b=xYaOYdMKWe4sY0VE2DrAg/t1jVffaWZhZ3iSyOokijTN7KPV2Pk6MySEzrGdhH7TFqUQ
	 tnOPxBKWBcDz4RxOIqYZH3mrthrzcmuuhtQhsWEYCfKJ99qauUADbtZsxbus1NsBlUf3W
	 p+SK7slCeT8OuBwP4hLCkffysNXy2tOEu4cPjnQH+kw4z/AQ3YjL/aVbPfijnrgHsh00s
	 HrnM+lawJIEQ7RZYjgPEPxlH/24k8hgJQfD17T3qwdhBbMCQDj+XxCzhFtfhDg5jGEeXc
	 EyP9CGsY/OzmqOCKnyx6AWavyAZID18+3TrAP3bZBycrK7mzOLZExssS7NiXdzmB7oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HCDLe027Fi43CyLpnwofdijz3L9Y0iX15tr/u3W0gWo=;
	b=qyzdYYQmmWokvNxRe8ks6NL3lOcbdyDVuIi4WGCoMsDLWqxxojX6DeOETdcqQOwRVQuY
	 4EKsLwTsspJIFxy5/mh9pxyP1ph2aAwB4JG8HnrTmCSkQ0ePTV99gPLTD680DCqU2C/Jj
	 C9CmvjYIoBQfC4x1wlV4Jaq+tDLdMy8zbnQc5fVO99JjsdWd7JlNFi0OHmaExtJlyX66a
	 0479zCMNQpLmdwTe4WP/u/QuOceBcanortE0RDGTLRVor53MozR8W5Z/a8FXz6cT5JdKy
	 2wIbrpsaMDhHa1OgCUsiDFvSWi+EVcBe7vQZs/95XX6cmN+75DU0hBtXP/6nh8zLS1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6FrABdU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357CA606A32F;
	Tue,  8 Dec 2026 11:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6FrABdU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7CAC1F0092B;
	Tue,  8 Dec 2026 11:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731014;
	bh=HCDLe027Fi43CyLpnwofdijz3L9Y0iX15tr/u3W0gWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C6FrABdU3pjuM5GKCG0YTYa7H5ijJG4IaqGbqWJZNeDnPIk8xqgyrNTTlJup9dyiY
	 iXMtl54XiTgORIJLNs5GdfeWfRIUIjf1jizkdvYSLt6V0hVbcQ48BDEfwwVbtuRNTI
	 KaOreiY9peN0zqoECAgDAYzC48w7SQRK9ciucBBBnUArPNbMGtqX7Hq0ROtxomSjQB
	 l70hdHBLD2lQ5rpX97g1gZtcYjeiHMOSX9D3nGhstdJCC6MInYji/NQ6tiIQ5mCJyR
	 5JdUzgbmh0nQdd/7nq3RXX6HqqNIGswweo1F/FvlHrfmMZsyxFryCC2p/6jwoKES3+
	 bG/i6ru2tHOPw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Alexander Aring <alex.aring@gmail.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/8] Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
Date: Tue,  8 Dec 2026 11:55:52 +0000
Message-ID: <20261208115641.3436920-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208115641.3436920-1-lee@kernel.org>
References: <20261208115641.3436920-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 net/bluetooth/6lowpan.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 31c336da3a7b..862c0f7f3105 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -277,15 +277,18 @@ static int recv_pkt(struct sk_buff *skb, struct net_device *dev,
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
2.56.1.987.g2ec0ab4260-goog

