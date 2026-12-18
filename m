Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625195;
	b=ORDt+T4eb7Xb1tq3VQ0E+Yxo/Xz+sy8nKwpkW01FzcbQ+Y5tLS2RtcSLlgSj9rbnc/e8
	 UTbxXNpB5MQFF7KsAiVlP0C4rjWt1MR1gOp+LhUOu5Ssh4DlxabSpArp8s3OfjUMXzsE7
	 xCPgpA3DXNRZITJlgRUk0dfgM5BmhVwGi+Ej6NxPtU8JRRfs9149EcM1Ia6HHF0aVXFlu
	 lBoa/3esuDPMZYmD2On+N9Y8LkhLpKv9REaagvIiv2MaApOTVQa+4QDwe1jwD1aPqI0RD
	 1ik5lFx3JdhGlqA/BgtcnlLK1BX6JRckaHBpfsHR3jIac9jUcryZZsm4GpXUDL0sw2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
	b=vYpmAVYcm+LLil1AYZvUy7i0uBLZbxmZbB/F29YsY5Xvx/+yk5joTyGOcSHihf9DYece
	 xhtyteFPbEZpnEpXIx088GFqq+qL7TBoC0ou2Q2/NWa1fBdIFKNEbsB63X/BpHeAUHwL5
	 6fIvjYVvT7RgBSvtbAYUBV4L/628h2wjU84LGdHhQjl6Ga8QkBk8xeYmQjlAwcmZh/iVw
	 Trv+LJRue3t6isnu4ti8OcTHdkK7Sg9w1YH6RhltpbKt48TMvBP6NvOavCo6QpbTEppz0
	 ETsORnCgNBfaf8TgEO/TkwOdnpks3bmrBzgrmIRtdIayFqpNvAM9fo3jm2KC2ZManuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7I9uG8V;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE01606A333
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 20:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE01606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7I9uG8V
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1640857f8f.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 12:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625192; x=1798229992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
        b=e7I9uG8VKiEQxLqwOTEgtNI192mlEFmkgpFFRZRHh5ihbW/pVW4/uJda2WcF+1Jpku
         MAHer80ndabk6mG22EU5xpkPEEZzf+Nvh5Dn3b64XxG6gLmuLGJDoKnVH/Dvq4xriTQG
         OCR+FYdr/D8Ttw8yS9zvackSGvGggQNuh6wcwM/zutirrZUs2UaxjMfPrDXbv26zX0bN
         5TS49i3DGPCR/69fZPlltdbnyQAMK79STTcdhFrBlR8/3UBGDoYb8UMaM6BiGRYnp9Mt
         ChJhwYKa34vkmf/Qf1zr0JwCsT4oCkBCgCocBPenJycJ284T/ELpk0E52mhF1lKLOryj
         /pPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625192; x=1798229992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
        b=MfEebNGdTpmPhgfHP7pcT2cLf5WqzlYwXYskdP6+vgbXVsrp9qiVDhl217TzG8ftB4
         AV4RHpdAiCD9zHJShluhReTeO0YdIBTnl45EV/YMgGe+dFnlJ7XzVKyDYWvsQyZAZg41
         Px6VNw58LLVBOJH7OpslzeM+xD4nfGacNhkYXvxnVURsEM8I0X+4pg0aCzoG3y4m3/hm
         H8PZxuXtYUC9dzmNRedMyUZCqfEFpPtzMNSiIpYPQba9568jt7G1cUm87MXB13EX1/5k
         qor62A6Um4WrZ5ch7cMotUyOR0h8gYzSOX6KGbXqxQQ3pVomzzGVV7yA2uXe3MtGNnpQ
         BLCg==
X-Forwarded-Encrypted: i=1; AL+hErE+JI+0N4JYrbUsoR3f2KeQJbI9EFefqlQLlNwOP6wDkQKDh2dUQwqvZZ1YxoFr+9S0KHjYaoNOySIjsvng2ak=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUn0A5TdSGyLn7/PG6pafeXsxboQRTcYCn/gLw7Q01bOTbbLws
	6lvk7WOHnn3QQdZbI/xk8MvsATOM85Ebfw8WL+mWodMLIYYPVAql4XBK
X-Gm-Gg: AZFdTZfvSSjW9IdwYY43AOZqySsD0u/P5BshXVf8tC8BZYBQzJDgaoRE+vwtvCYVoVv
	WTyrxM2i7OoHsbf0GssBtWxZ73k0jFSRJ74KK3rfjkT67JmD9vqdhZ0tICd/UONqWyjr+JwNTSJ
	F1E82/QjedikvpEBx8VgFJyNnkaV+6XwvtLeCsS4qL3jRtm8Isa7huAMCQaK1uTOuJmsouvZSLS
	pZbeG9j/SN2YpRFo2notpw2wV+yyy2gy4gNt4twx9O6dy1nRjpOgHGhrcHEfzSr0wsX0R0G/7Ug
	vxRQ1QL1nC5lfXlvALClua11vTh+164P1sxviWmD/0dX5eVxA7M8HilvM68pteId6vLPl9tqg76
	PJRLJehUmzTejZ0sTlMouq8tDfuux2ErC3ZqwP3xChsAUG7cAWcfRIDEUFNaxk63vjyEnQotacv
	dW4sxZve4ObK9qe5gRj21HLYuB2Mh04KvFU82ttV0VoqybZATRLWcb9hT9qI5+cYRklQOF+eahY
	h/4aPl7z5Q1OfiM9i85ODb5j2utFM11/KVeOmfQzWv1Mj4covB/UWOb3JoHZ+m721i5vo6tYHIj
	8S4prbRfF94gnQK5nksKW08e0YvvBFhk6db1pz67kiMAIkgO6aUobHGRi0ZdWjo8pn46Dm0fXUQ
	jz8L8dNVUiW+CEF/rRPWwm6M+Ku66X0LIEnPl1w==
X-Received: by 2002:a05:6000:288d:b0:4e5:3ff8:841d with SMTP id ffacd0b85a97d-4ec1df53cc3mr12055808f8f.15.1797625192449;
        Fri, 18 Dec 2026 12:19:52 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:52 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 3/5] net: test: Check typed skb access at the linear data boundary
Date: Fri, 18 Dec 2026 20:19:25 +0000
Message-ID: <20261218201927.1956829-4-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

Use the same Ethernet header to check the return type and bounds of
both helpers. Start one byte short, complete the header and append
a one-byte fragment. Pull a byte from the front so the total length
still matches the header but the linear length falls short.

Check that neither operation advances the data pointer on failure.
Restore the byte and pull the full header. The returned pointer
must refer to the original header and only the fragment should
remain in the packet.

OpenAI Codex extended the KUnit case from v1 and drafted the
changelog.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/net_test.c | 47 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..15da3ebf8 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
+#include <kunit/skbuff.h>
 #include <kunit/test.h>
 
 /* GSO */
@@ -1928,7 +1929,53 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 	kfree_skb(skb);
 }
 
+static void skb_linear_obj_test(struct kunit *test)
+{
+	const struct ethhdr *eth;
+	struct sk_buff *skb;
+	struct page *page;
+	void *data;
+
+	static_assert(__same_type(skb_peek_linear_obj(skb, *eth), eth));
+	static_assert(__same_type(skb_pull_linear_obj(skb, *eth), eth));
+
+	skb = kunit_zalloc_skb(test, sizeof(*eth), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	data = skb_put(skb, sizeof(*eth) - 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_linear_obj(skb, *eth));
+	KUNIT_EXPECT_NULL(test, skb_pull_linear_obj(skb, *eth));
+	KUNIT_ASSERT_PTR_EQ(test, skb->data, data);
+	KUNIT_ASSERT_EQ(test, skb->len, sizeof(*eth) - 1);
+
+	skb_put(skb, 1);
+	eth = skb_peek_linear_obj(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_EQ(test, skb->len, sizeof(*eth));
+
+	page = alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	skb_add_rx_frag(skb, 0, page, 0, 1, PAGE_SIZE);
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_linear_obj(skb, *eth), data);
+
+	/* The packet still has enough bytes, but the last one is in a frag. */
+	skb_pull(skb, 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_linear_obj(skb, *eth));
+	KUNIT_EXPECT_NULL(test, skb_pull_linear_obj(skb, *eth));
+	KUNIT_ASSERT_PTR_EQ(test, skb->data, data + 1);
+	KUNIT_ASSERT_EQ(test, skb->len, sizeof(*eth));
+	KUNIT_ASSERT_EQ(test, skb_headlen(skb), sizeof(*eth) - 1);
+
+	/* Pull exactly the linear header, leaving the fragment in place. */
+	skb_push(skb, 1);
+	eth = skb_pull_linear_obj(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data + sizeof(*eth));
+	KUNIT_EXPECT_EQ(test, skb->len, 1);
+	KUNIT_EXPECT_EQ(test, skb_headlen(skb), 0);
+}
+
 static struct kunit_case net_test_cases[] = {
+	KUNIT_CASE(skb_linear_obj_test),
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
-- 
2.53.0

