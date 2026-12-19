Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704096;
	b=Jb6094LcnH8XSY6ngem+JCz9KAoYARI5AfuRYAaGT54vkoRFlyHPcWrgMq9jiYN9QvZv
	 E6oYJy2pLSbPQrtKtWbnULxIxmkcffnsd+QPzOzWUuiGU3tPBY7VEVtoNXoKqZ3RzGin8
	 Jk1pGBNjwsu3HrnwPf2J0Q5PaJ6dgyxZ+Y0Gd5wu84SO4p7tHEx300fsSTpaggnULwuwH
	 88HjwDePQcMnEtZTS/RAYAZdSj9STuvjcZiInrJrwj0f+18T1Szs0apnu77p0Yw92DfJl
	 +7bYPIuG+IbJCRBq/8ZBhwLSxzLnK8X1SFYWgwZ+7OvhpclbM9YtPuGKsU77QbM3wSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GAgzOTKs22s4q+w6SxtiJaYxdvFuPPatbosg3oI/1Ic=;
	b=FnvWBbA3pM4IhtUUMXiLDtuVlYt2ZaqPq4+aSEJRBvrsUMSpv0D03i0le4dUBkkgAx6S
	 3ysxKLZWOhAEpBr9wwG4DWjJqXKM6Sjak5pUEl+21t6d0GgNdXUjWoarEhNla6G+fA2HX
	 xztXGKlP0iRK7UcZfjlFvs07DqIiYlRlDPng1EEHjVfdZJohCg90YnsG5IFfHqDEET4ey
	 +qKxz+gNmCYCwyXsDzCulbx+VdjDUjZGS6Sdhr30p+Ru3Lspchp3eRh5s+U3M88aH9v+X
	 KfURtpvpwrMLP8gn3aZmv9yYLFh2Klpuwcxl734ucds3nekiAGEVm/LVdzf4gkx58UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrxqR9mZ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB6B606A332
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 18:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB6B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrxqR9mZ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a4e434818so1502412eec.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 10:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704095; x=1798308895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAgzOTKs22s4q+w6SxtiJaYxdvFuPPatbosg3oI/1Ic=;
        b=BrxqR9mZz3tP0bm+4o6P2O+uVb23bSq99Is/w0usMpaq7X9NxsllwNkW6DfQEkvJ+8
         SN609TIBC5XJbIYXVp6YbBEh4Gnt6ifJSNMQr5rjyL5d67zEPllJduhAuDewGzwGKcN3
         xmVv98HTPnjLZ9nLEFJ03pfpGuL0SIOWSGGlJ9/6XQFwtctA+gOEQQSvRalCP1TvGbOo
         LuP2cJPqmhSmhMF0wOLjarySrWnsSidrJI9v7Z9IE+Z5jny3pzJrGrzQ+D+GXxS2KE+I
         X/UCWDFOBNf+7ic2OIgQ+CAtT7wn4LT13RcTtK/0KMWUGT8zOKLg8WunUbAVZbi+AapA
         UqSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704095; x=1798308895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAgzOTKs22s4q+w6SxtiJaYxdvFuPPatbosg3oI/1Ic=;
        b=YinnqynBEgaWk3hkCRt1O0MyFJhGXw9usdfKmd4LWVHJ3Ck+YUbsJFpW3pcdwl01aM
         oW03I3R7E+JetPOcHe5f7IUN7Qgf2xkboWf1ZRrs8EkeAMNS9AlGWMujGPJ1jp6nYMjk
         LOI4qJhCyQdCSrG4wdhZGstFesHx2OHyZtn8ztaQAsJkz2sN2JS6wFd2XLCVt+y8KuAb
         8Jo2FbcpvxB3KFdWwHSCUZOApvNcyRqNwkJdpHBaBInmg16MRSUqbWoPgkkF4Uyo91p3
         jAiclXxhEJceR9+IsPULzcUQwo4v8oPxEK5dKic/pcVy9v25VLmqgC2iur4o8+Coaqzx
         8wIg==
X-Forwarded-Encrypted: i=1; AL+hErFrdF3n/6tIPjHxjxdpdWx4IGHa3nOC+PBd7LqIo4vGR5czoXSqQWmBSHviCkqMoxsp230gssUDfWfwxKo9PxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEytELbARRfW2sTUmmoGMWeEGpt8whTLtUamXv1czyQaXDyH5M1
	81MKKzVad3FeT6QeTWiPiRvFSfhWVUwWb2rqRpR5pnEpPl1W8lFn7gSI
X-Gm-Gg: AZFdTZcedlZQWMp0Tmsnl2cxom5vWPgBZl4pK8Rt3J6p8mzUQxOkHfeC50TQO7g1xWY
	U+9r8Y5i14LAn0wErRirrdaz47+ZV4jFy4pABSU6KtJjFHiTBh+ogAezYSSgEYIv6R5SqhXASg6
	MXsL3qVbZ6Q9EPHvco64ls74e/7Kcq4ZAAipeV7v2WEoqm0wA6jbGPye2PcQqcmAQrEg1iJ+Jn9
	ENHMwKt/pr9ZJ8q0b7kn/kLPpK5K81qCNC/cTNv6GzfID4aCtjmE/GfyJiVSrnixlW7Ex+BQ/0j
	5CrOf3V7pRwQVJaOQs1UmLpoyADWqFmGUtmfX/v/rRkVQlgYyf7alUBCFMHTKiVu1xr3OynFJd7
	d6ONc+k0d9laNDu5/wI9NwaVPuOF0lzowomRDrVlHtBZObMzQNBNZmBieCKr4qDiVBT4h9SQya3
	xc6bEoYWYOBh6L/rbpVCAfrwlmDxEtMQKyLMRlsieyvsqQ+etl4BToHJzMf/K7Gh+eaGC5zXMn1
	EjYpsfOYSsBRyJ5r3LbQCmrw5Msns48/ieJDLw1vPTZsupa15AbOx+aLsrZuyed2uDmpOpRwEGr
	OXKBJDYQ6ftXTQJWpXLqymhlPHzlBuwXXD8hzyEeT0e3e80Of5/85q4ndMhEMPde9tv/e8MSk8t
	hhUSl+8UnD9MY0trEMgxUlCGFKDDimEZhrzBjlTBZmeDyo/5GOlOlJQ==
X-Received: by 2002:a05:7301:1926:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38a9a30abf9mr3526393eec.14.1797704095275;
        Sat, 19 Dec 2026 10:14:55 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:14:54 -0800 (PST)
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
Subject: [RFC net-next v2 1/7] net: skbuff: bound typed reads and pulls to the linear head
Date: Sat, 19 Dec 2026 10:14:17 -0800
Message-ID: <20261219181423.3038-2-deepspace185@gmail.com>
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

The total length of an skb includes fragments. A direct pointer at
skb->data can only cover bytes in the linear head. Check that length
before calling __skb_pull(), so a failed request leaves the skb alone.
Check the full size_t rather than truncating it to the width used to
advance the data pointer.

Add skb_peek_obj() and skb_pull_obj() for fixed-size objects.
Both use the requested type for the size and the read-only result.
The former reuses skb_pointer_if_linear(), taking a size_t length to
avoid narrowing sizeof(). Neither operation implicitly copies data
or makes fragments linear.

Exercise both operations in net_core KUnit tests. Split an Ethernet
header at every byte boundary while keeping the same total length.
Check the data pointer, tail and fragment accounting. Also exercise
offsets, exact fits, zero length, oversized requests and result types.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Link: https://github.com/KSPP/linux/issues/140
Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 include/linux/skbuff.h | 35 ++++++++++++++-
 net/core/net_test.c    | 96 ++++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c      | 12 +++---
 3 files changed, 134 insertions(+), 9 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..e36a0e32b 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4380,16 +4380,47 @@ skb_header_pointer_careful(const struct sk_buff *skb, int offset,
 }
 
 static inline void * __must_check
-skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
+skb_pointer_if_linear(const struct sk_buff *skb, int offset, size_t len)
 {
 	unsigned int uoffset = (unsigned int)offset;
 
 	if (likely(uoffset <= skb_headlen(skb) &&
-		   (unsigned int)len <= skb_headlen(skb) - uoffset))
+		   len <= skb_headlen(skb) - uoffset))
 		return skb->data + offset;
 	return NULL;
 }
 
+/**
+ * skb_peek_obj - read a fixed-size object at the start of an skb
+ * @skb: buffer to inspect
+ * @type: type of the object, e.g. struct ethhdr
+ *
+ * Return: A read-only pointer to the object if it is entirely in the linear
+ * head, or %NULL. The skb is not modified. Use skb_header_pointer() if a
+ * copy from fragments is acceptable.
+ *
+ * The caller is responsible for alignment and for checking any variable
+ * length data following the object. Reload the pointer after operations
+ * that can move the data.
+ */
+#define skb_peek_obj(skb, type) \
+	((const type *)skb_pointer_if_linear((skb), 0, sizeof(type)))
+
+/**
+ * skb_pull_obj - consume a fixed-size object at the start of an skb
+ * @skb: buffer to consume from
+ * @type: type of the object, e.g. struct ethhdr
+ *
+ * As for skb_peek_obj(), the entire object must be in the linear head.
+ * The same alignment and variable length constraints apply.
+ *
+ * Return: A read-only pointer to the original object, now in the headroom,
+ * or %NULL without changing the skb. A subsequent push can overwrite the
+ * object.
+ */
+#define skb_pull_obj(skb, type) \
+	((const type *)skb_pull_data((skb), sizeof(type)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..5327678d6 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -4,6 +4,7 @@
 
 /* GSO */
 
+#include <linux/if_ether.h>
 #include <linux/skbuff.h>
 #include <net/gso.h>
 
@@ -663,6 +664,99 @@ static void ip_tunnel_flags_test_run(struct kunit *test)
 	KUNIT_ASSERT_TRUE(test, __ipt_flag_op(bitmap_equal, exp, out));
 }
 
+/* Typed skb access */
+
+static void skb_obj_test_linear(struct kunit *test)
+{
+	const struct ethhdr *peek, *pull;
+	struct sk_buff *skb;
+	u8 *data;
+
+	static_assert(__same_type(skb_peek_obj(skb, struct ethhdr),
+				  const struct ethhdr *));
+	static_assert(__same_type(skb_pull_obj(skb, struct ethhdr),
+				  const struct ethhdr *));
+
+	skb = alloc_skb(ETH_HLEN + 1, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	skb_reserve(skb, 1);
+	data = skb_put_zero(skb, ETH_HLEN - 1);
+
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_obj(skb, struct ethhdr), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_obj(skb, struct ethhdr), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, 0), data);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, SIZE_MAX), NULL);
+	if (sizeof(size_t) > sizeof(unsigned int)) {
+		size_t len = (size_t)UINT_MAX + 1;
+
+		KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 0, len), NULL);
+		KUNIT_EXPECT_PTR_EQ(test, skb_pull_data(skb, len), NULL);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
+	KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN - 1);
+
+	skb_put_u8(skb, 0);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 1, ETH_HLEN - 1),
+			    data + 1);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pointer_if_linear(skb, 1, ETH_HLEN), NULL);
+
+	peek = skb_peek_obj(skb, struct ethhdr);
+	KUNIT_EXPECT_PTR_EQ(test, peek, (const struct ethhdr *)data);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
+	KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN);
+	pull = skb_pull_obj(skb, struct ethhdr);
+	KUNIT_EXPECT_PTR_EQ(test, pull, peek);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data + ETH_HLEN);
+	KUNIT_EXPECT_EQ(test, skb->len, 0);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_obj(skb, u8), NULL);
+
+	kfree_skb(skb);
+}
+
+static void skb_obj_test_frags(struct kunit *test)
+{
+	unsigned int i;
+
+	/* The total length always covers an Ethernet header plus one byte.
+	 * Only the last split puts the complete header in the linear head.
+	 */
+	for (i = 0; i <= ETH_HLEN; i++) {
+		unsigned int pulled = i == ETH_HLEN ? ETH_HLEN : 0;
+		unsigned int frag_len = ETH_HLEN + 1 - i;
+		const struct ethhdr *expected;
+		struct sk_buff *skb;
+		struct page *page;
+		u8 *data, *tail;
+
+		skb = alloc_skb(ETH_HLEN, GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, skb);
+		page = alloc_page(GFP_KERNEL | __GFP_ZERO);
+		if (!page) {
+			kfree_skb(skb);
+			KUNIT_FAIL(test, "Failed to allocate fragment");
+			return;
+		}
+
+		data = skb_put_zero(skb, i);
+		tail = skb_tail_pointer(skb);
+		skb_add_rx_frag(skb, 0, page, 0, frag_len, PAGE_SIZE);
+		expected = pulled ? (const struct ethhdr *)data : NULL;
+
+		KUNIT_EXPECT_PTR_EQ(test, skb_peek_obj(skb, struct ethhdr),
+				    expected);
+		KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
+		KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN + 1);
+		KUNIT_EXPECT_PTR_EQ(test, skb_pull_obj(skb, struct ethhdr),
+				    expected);
+		KUNIT_EXPECT_PTR_EQ(test, skb->data, data + pulled);
+		KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN + 1 - pulled);
+		KUNIT_EXPECT_EQ(test, skb->data_len, frag_len);
+		KUNIT_EXPECT_PTR_EQ(test, skb_tail_pointer(skb), tail);
+		KUNIT_EXPECT_EQ(test, skb_shinfo(skb)->nr_frags, 1);
+		kfree_skb(skb);
+	}
+}
+
 /* Netmem & SKB fragment refcounting */
 
 #include <linux/skbuff_ref.h>
@@ -1933,6 +2027,8 @@ static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
 			 ip_tunnel_flags_test_gen_params),
+	KUNIT_CASE(skb_obj_test_linear),
+	KUNIT_CASE(skb_obj_test_frags),
 	KUNIT_CASE(netmem_ref_test_page),
 #ifdef CONFIG_PAGE_POOL
 	KUNIT_CASE(netmem_ref_test_pp_page),
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 074058636..dddbdfdef 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2790,20 +2790,18 @@ EXPORT_SYMBOL(skb_pull);
  *	@skb: buffer to use
  *	@len: amount of data to remove
  *
- *	This function removes data from the start of a buffer, returning
- *	the memory to the headroom. A pointer to the original data in the buffer
- *	is returned after checking if there is enough data to pull. Once the
- *	data has been pulled future pushes will overwrite the old data.
+ *	Return: A pointer to the original data, or %NULL without changing
+ *	the buffer if @len exceeds the linear head length. The data is
+ *	returned to the headroom and may be overwritten by future pushes.
  */
 void *skb_pull_data(struct sk_buff *skb, size_t len)
 {
 	void *data = skb->data;
 
-	if (skb->len < len)
+	if (unlikely(len > skb_headlen(skb)))
 		return NULL;
 
-	skb_pull(skb, len);
-
+	__skb_pull(skb, len);
 	return data;
 }
 EXPORT_SYMBOL(skb_pull_data);
