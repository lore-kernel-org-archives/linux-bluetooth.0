Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625191;
	b=497yfrJd3Qd9Q4DAHg3lNFcKGVda2samvifI+jQy8g6fcUukH3A8rDuKf9xmw0OC1gCU
	 bSzobzkdx9Oni7MB+YL3H1/w7RNrmsWDP6WRe/Vf/CMwWo6JQykw8XjmxsqXWdua+VyYo
	 DfqvH68cQYZtnWXOGtNilCax1c1YPYGz3WFVxH/B03GwGeDW1CCTuZuQ1/6xkY2Gsj644
	 yZxjn/3xKpLjQ9H3rtHbJG5F5YEHRV3m8lYe+S1J4s9KrYdGH7BlV2l8Kd+qeqGVCKYAu
	 3yMyVNdEyp2W/0dLlrqEUddLBoh0AGLixhLFF5+PmwSPWGdFFmOLSw6/humUcYpDD/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
	b=dMGWNoLFwS+4QFWmjdCSLvT7IPIW2RMWSltG4RZti8FQC2lpcHM9l7jHub3igHZnZJwk
	 s9BTd4teIzSO2NQnOQQReYhUw+lUE8voTj13EyUIPnEP6SSHS3Cw3TwYSB0JWXIyIPhxR
	 +Mx9S9eWDBPFWLhL581FwkWSAtK9PDWVL6Ih7YiJgeDqIOoTWXiErdYMLvhPhon/kKQj6
	 FfioGYEOVWMbo1FBwSCcqIZ+97fZTlSBUNY/KXqIbq9EF92DzZT4zRntlrnq1oS8T0dRd
	 KyLC/aakSOKkew2lg0m9TBbpfRLvEswqDBMZM2QLKoD8ItKc28+t2AunzhPgHaLr5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1fTG5OV;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CADB606A32F
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 20:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CADB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1fTG5OV
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1809041f8f.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 12:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625189; x=1798229989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
        b=l1fTG5OVZk6zr7axdH31O9W0RAen7fpsB3lD2ckHwvsO5dFYXtaDWpioJ08GhkOVfJ
         YGP+voAzh7J+9S+gvHsGoIyL1bfGNbsBLPye2q9BOjTEiB/ZXQnaCVTTc6myjB0Doqp2
         Rfyw2t/gVG2p+TYeqdWqMAWaMA9AQshvN3UAUu8lXHIOxZ6XBdSga5XuDsYKRD+RyXHM
         yXicml26CGA9P8UtdhujExpX9n53AskI1yDDZInMQCK7hIzNAAQ2cFDExyKIjhGhkYM8
         WgraRjWTaqQe+g2s7x9qx57MMMOdSf33wPc7dBK/XgCp5G5V6I8djKulx6jR2YbPm/ok
         57EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625189; x=1798229989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
        b=WRG/u1N1swTIuUezvK9E7kok1idH19T4Vf/keGoa2dsCbPSDIhuv+ITzGxDRneYxA+
         6n5AzxEAX65KjKZ2zx/AOxKB0irB99IvzQLfR5nLMxiw0hX2wPqPp0+h9uwwazyyhUA9
         D/IO0CMXhU32Bh38gRbdGtiW6gkGI8ufOeLMM6tCArVxw40fJ4wl/fAL80zlC8k2wGlm
         nslA+w9WEl65MBpdiTS2HD2Mvj2FsoAXD7ANpslGLpN4+Z5kbF1ixnfF9ajcFnBL9njY
         YRxcIwr0FnU2/x07g5ohM40R1oAWUtLjGm+sL0hdMTaTpJzD1TvAwnQ5j+zff4oJwVwi
         q9Kw==
X-Forwarded-Encrypted: i=1; AL+hErHNw+FDbL7o1fWbUSfQEdqmh6niicltrU8MGrz46dxbmtUAmeC8bK/LuKPFrs1prfpw6G99cagUk5a/B0gd3a4=@vger.kernel.org
X-Gm-Message-State: AB4q+uELJdxEAd/7NyniWM4l/xww2hm1NiWejwmntL51437dp2JscHYj
	do4pUAXvLp4rqE6WD9g5q9V/aOo7jdzdvkwL6wXxRq2TS7R9SL8+Fjk1
X-Gm-Gg: AZFdTZe634o1UwHj3RQVZya4RLkbE4Qz2VsSuDdT2f6fI0T8IWTLFcKokls0VeGoxVm
	zOGYOuzP6a7Vkn0UgKCa77WXMRZ0H3keJYGZUcEBw0BfGormyTsKcK/nYxx2aMj3qwPZeb0fevg
	A+kavXS/D8GteKZRR6I4/KCAOR9MaiTKB4t7AyDl2tWSPuHzpiE4Lrbbwy2L21gAnNKyWjnDzio
	d9OsPDX/33hdi4NRoQFl3fPo1jRPS/4wrhp/9bEtEWwsMgboAQjc2Gep9YVweemqwwjh7WgwxjW
	eCuZzyZeWUcmAni3SnZq7qP3y3fn52HzLahCzbDgxir4kmAeqXDZ3Z1j3xDhVmqoGe5NfBYvQ1v
	Pb7iUW9zXBnwXW3ToxxmTTx1qRcy0ur9Rd7g5Kq9vkfK4PQ1DBwoBLwxRC7nkgxRSIE1ev5CN0i
	N9WGZqyW9bNVjp5gYeVlTNz9QA4BEc1Rl8gJRmAJI6HGz+KCu37fuoQY/pnD4FSwjHoL/MPPyIr
	gt4Q3KaTAnoorRPykxToB8bV9TzsJsriEZv3c5AB6VHUIkLeKt3K/cU33IkWqW5/iWw+GoQNkB5
	DTK8hmKmnjxHd4vcG4YTuBEtBZXZUUFu4gaFBlhAl/7amgBe+3DZ0HiJ0JHasK6h8y+qdvN6yVn
	aVWjx/c6NQrNd4yKX
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr7774191f8f.9.1797625189427;
        Fri, 18 Dec 2026 12:19:49 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:49 -0800 (PST)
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
Subject: [RFC net-next v2 2/5] net: skbuff: Add typed helpers to peek and pull linear objects
Date: Fri, 18 Dec 2026 20:19:24 +0000
Message-ID: <20261218201927.1956829-3-christian.sagstetter@gmail.com>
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

Checking the size of one type and casting skb->data to another is
easy to do when the check and the cast are separate. Derive the
size and the returned pointer type from the same expression.

Use skb_pointer_if_linear() at offset zero to peek at an object.
Use skb_pull_data() to consume it and return its original address.
Both operations return NULL without moving skb->data if the object
does not fit in the linear head.

Make the linear restriction visible at the call site. Callers that
need to accept a split header can use skb_header_pointer() to read
it or pskb_may_pull() to bring it into the head.

OpenAI Codex drafted both helpers, kernel-doc and the changelog.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://github.com/KSPP/linux/issues/140
Link: https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 include/linux/skbuff.h | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..cd2099184 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4390,6 +4390,36 @@ skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
 	return NULL;
 }
 
+/**
+ * skb_peek_linear_obj - access a fixed-size object at the start of an skb
+ * @skb: socket buffer to inspect
+ * @obj: object type or expression, as in ``hdr = skb_peek_linear_obj(skb, *hdr)``
+ *
+ * This does not pull or copy data. Use skb_header_pointer() or
+ * pskb_may_pull() if the object can span fragments and must be accepted.
+ * As with skb->data, callers must ensure proper alignment and reload the
+ * pointer after operations that may move the data.
+ *
+ * Return: A pointer to @obj, or %NULL if it does not fit in the linear
+ * part of @skb.
+ */
+#define skb_peek_linear_obj(skb, obj) \
+	((typeof(obj) *)skb_pointer_if_linear((skb), 0, sizeof(obj)))
+
+/**
+ * skb_pull_linear_obj - pull a fixed-size object from the start of an skb
+ * @skb: socket buffer to pull from
+ * @obj: object type or expression, as in ``hdr = skb_pull_linear_obj(skb, *hdr)``
+ *
+ * Like skb_peek_linear_obj(), but advance the data pointer past the object
+ * on success. A subsequent push may overwrite the returned object.
+ *
+ * Return: A pointer to the original object, or %NULL without changing
+ * @skb if the object does not fit in the linear data.
+ */
+#define skb_pull_linear_obj(skb, obj) \
+	((typeof(obj) *)skb_pull_data((skb), sizeof(obj)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
-- 
2.53.0

