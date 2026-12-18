Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617285;
	b=n0Gu2mamqJSR39oMj8F4vdkoqaTai7Ygk5GJ2H640I+fymQhzGsIOILqHRS6g/v82G5Z
	 /zKxAkFcSy0zZnve7aVOdTalO1nl+s3pGTfwb42kionxPa2obCngKfErHPeHx1t1SOzl9
	 zUu6J/aSImgWQA6S+Hwur+VMxgnfmrEktNtSbTSFXFP06eigDhh2E6uQNDv6Z4YisJwKt
	 U96XMBJR6SjI3tJsDIoVfS1WVYgqCgIK9bBclvtbIVc7O3M94L/ZEFxt+J8KHdHOz8fL7
	 1N58pSWlfywrMWnlvnv5vB3njeoV3ttGQ14Wk0gY/WOiMYMK0jXh/QIsc3lBAg1I/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2yNEUh+BkzrnF6w+W1jUTju4/UIQOhlRWNwkBkZV13I=;
	b=h6fyzp8mkBS8w1ThzbZ4UtriQK4fafy5ZQuGtBOzjtnBqKAl+XuCAT6BvrgRBwLZ8zjB
	 3tU3dUD5jxJdz1TqWQY4VdI2LurHLy51UuBE8TMp2Lf8RvN7nWOsBNREtLlRJycIgaOFR
	 TCJL81r7MMetKUQBWEZ9esvqfknf4E5bz4XldCSn/6eDRzu4ux9CQxUgmEN4X29lQy6lJ
	 S10tGbQgggxGMCLumLYTj7x9JiMPpRvNjWF4GgiJUnkbYQjnVGXEiLWprzrTascpiCqSA
	 4BvuhI36gZuG3tMZ2rWoeC44NDjtiRF9Ek8KT9uWeDjVx9a+OXJ3WUehWRlpJwtCykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MG0SyOsF;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4D7606A337
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4D7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MG0SyOsF
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1268225c88.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617283; x=1798222083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2yNEUh+BkzrnF6w+W1jUTju4/UIQOhlRWNwkBkZV13I=;
        b=MG0SyOsFgug0E8xc8DeF0BGVOhfnSNpoUit3XHW1pHjWOUHCfcKzS24KyJtdG/RCJ4
         BH87z90UJuE8tvzdtT4IkIBFFdiRoOuP6riOwm9IG0nKddSOTqejmPzepunpJTXOMVk3
         bju31Cwvm06iUrZrq7Hq+F2jL8pjX6EhHvfu23EeTegVsqQV5ceVLxB4LuYzmbauBm+u
         vDrdaoKwetPTNL+1uUtLDHcS/LaVaeRxw4lZ6X03gqN+/ECGzPalFfwSF8wouw1nG1Ls
         A+rS/+ujnj1mGVVbV/T9V9+JVgKazG7XO5XTKgFHia4f4l6wmXYABD0HjLUzhOUk6vby
         np6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617283; x=1798222083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2yNEUh+BkzrnF6w+W1jUTju4/UIQOhlRWNwkBkZV13I=;
        b=eXt7YD8az6RuYjcCmJeH1iVDtZVhoVd3PHZhq82BMlFOVefStyWwAFVmAjqErl3zWi
         rLiZ6C3x7AitbsIl/hORmfg/CBppGv9ugwiqltsjGq902Qem7DzlqAJ89/syeodsboSx
         2VtNsuhLG7E7PmDEArmYf3Upe2u7AYeRkiADPvN01B1ypYvQTFf33VUjMQb+YRxncde5
         NMT/vOc45iZz7vxGfVJ4kIOc/eP4fPDEZTQs9aagEQP7CSQ0dIuQQXkkfElzuFaPyx3u
         p9Ckov529Pp4V+rjPfIDxuj5YWC1NGM8/FSm2EM2Gc6OUvhBZW75vuOplf0x99aQWfxb
         Y9Hg==
X-Forwarded-Encrypted: i=1; AL+hErFeYS68ShJi7jTMpcOc7tWETWy+rVJq1HM0LCkd+GJChEslhxl7OzDKU1udG+FshsqhUZAuqZ/Pwba7fopYPxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1KJXPrdsEI5q01R04/dpxBcX8xl8eXEclXd5wdp5+ukcZd+av
	aq7bX0Aq8IKbFFzoNLy8Yk+tuOGYfJS7aMLwG902updUlUpOICfLTg+a
X-Gm-Gg: AZFdTZfD/yctOhSczvrQpppscCS2RtLeiI6J3xvdbgWw66Ljj8KfgorE3GNGwPtgwKR
	3hsq9CnE6yTMQLHsh88+yn06dFULSvcnubHGmOMNzvXAwOAhH403EeC3XiZbHWKRpPwhVpB4G2w
	B6Ij8y5xdeVMjvmHT/mtI5qsgJxQ8zH998/cwCq40q8QWnmrptCZoHgueFOnG1Atva2zOiYnUOf
	1fyt0UCa2jcndg6kv98EasJkuoxqkaOmZSDPay4VXnRH2enJz4SVVPOSkhz20bWzqza95AzDoXp
	yPCU/A1+ksZv5rVwWlL1dBvxsPVoeZZ5fXncZa0n2DZw3nXkl0J2YVzS/fXNfwM2QQFm9zJ/+E0
	Ek6rw6oMsfs+n1jEHYsNRbPEU6OvVrTZqU/yiO2rADm7+OFFY7Hv62dpJNS4Rn1Bw1rkWvTVagv
	G0rDDWfSlgHe0ryHWInLaejs2FWs9OihyT8KB481CKD4/FSEwGAa5qxAecvUcbSCmaN44MSbMyy
	jnX9rk7jQ4Xbau9rJAcg0Xbl0IPkmtqOgiOQG76uL9BF9rHt6pZC9qZpqAgorBzOBj+iCytCRc+
	IUd7d92dMLRYFXu+nXcaKDHT0+dqZC9MCs/jsdACBg4uBqdlNC7l0JSLw/0By3Y7JmA/i90P1l2
	UEQhndxE32BoUUBn+lu1hpcn4nGG9
X-Received: by 2002:a05:7022:b054:10b0:1bc:fe0f:9699 with SMTP id a92af1059eb24-1be98e66087mr2750099c88.23.1797617283078;
        Fri, 18 Dec 2026 10:08:03 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:02 -0800 (PST)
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
Subject: [RFC net-next 1/7] net: skbuff: bound typed reads and pulls to the linear head
Date: Fri, 18 Dec 2026 10:06:03 -0800
Message-ID: <20261218180609.52-2-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180609.52-1-deepspace185@gmail.com>
References: <20261218180609.52-1-deepspace185@gmail.com>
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

Add skb_peek_data_as() and skb_pull_data_as() for fixed-size objects.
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
 include/linux/skbuff.h | 35 +++++++++++++++-
 net/core/net_test.c    | 94 ++++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c      | 12 +++---
 3 files changed, 132 insertions(+), 9 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..76acaad53 100644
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
+ * skb_peek_data_as - read a fixed-size object at the start of an skb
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
+#define skb_peek_data_as(skb, type) \
+	((const type *)skb_pointer_if_linear((skb), 0, sizeof(type)))
+
+/**
+ * skb_pull_data_as - consume a fixed-size object at the start of an skb
+ * @skb: buffer to consume from
+ * @type: type of the object, e.g. struct ethhdr
+ *
+ * As for skb_peek_data_as(), the entire object must be in the linear head.
+ * The same alignment and variable length constraints apply.
+ *
+ * Return: A read-only pointer to the original object, now in the headroom,
+ * or %NULL without changing the skb. A subsequent push can overwrite the
+ * object.
+ */
+#define skb_pull_data_as(skb, type) \
+	((const type *)skb_pull_data((skb), sizeof(type)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..0108168b7 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -4,6 +4,7 @@
 
 /* GSO */
 
+#include <linux/if_ether.h>
 #include <linux/skbuff.h>
 #include <net/gso.h>
 
@@ -1928,7 +1929,100 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 	kfree_skb(skb);
 }
 
+static void skb_data_as_test_linear(struct kunit *test)
+{
+	const struct ethhdr *peek, *pull;
+	struct sk_buff *skb;
+	u8 *data;
+
+	static_assert(__same_type(skb_peek_data_as(skb, struct ethhdr),
+				  const struct ethhdr *));
+	static_assert(__same_type(skb_pull_data_as(skb, struct ethhdr),
+				  const struct ethhdr *));
+
+	skb = alloc_skb(ETH_HLEN + 1, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	skb_reserve(skb, 1);
+	data = skb_put_zero(skb, ETH_HLEN - 1);
+
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_data_as(skb, struct ethhdr), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_data_as(skb, struct ethhdr), NULL);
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
+	peek = skb_peek_data_as(skb, struct ethhdr);
+	KUNIT_EXPECT_PTR_EQ(test, peek, (const struct ethhdr *)data);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
+	KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN);
+	pull = skb_pull_data_as(skb, struct ethhdr);
+	KUNIT_EXPECT_PTR_EQ(test, pull, peek);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data + ETH_HLEN);
+	KUNIT_EXPECT_EQ(test, skb->len, 0);
+	KUNIT_EXPECT_PTR_EQ(test, skb_pull_data_as(skb, u8), NULL);
+
+	kfree_skb(skb);
+}
+
+static void skb_data_as_test_frags(struct kunit *test)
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
+		KUNIT_EXPECT_PTR_EQ(test, skb_peek_data_as(skb, struct ethhdr),
+				    expected);
+		KUNIT_EXPECT_PTR_EQ(test, skb->data, data);
+		KUNIT_EXPECT_EQ(test, skb->len, ETH_HLEN + 1);
+		KUNIT_EXPECT_PTR_EQ(test, skb_pull_data_as(skb, struct ethhdr),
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
 static struct kunit_case net_test_cases[] = {
+	KUNIT_CASE(skb_data_as_test_linear),
+	KUNIT_CASE(skb_data_as_test_frags),
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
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
-- 
2.43.0

