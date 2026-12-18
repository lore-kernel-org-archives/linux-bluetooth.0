Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625189;
	b=gytC5ju6ir6+/VTYqWE99RoORTySVQJxIo8cDwMpVcWhlEn/UMH38UVx7wPM0TElGKxu
	 W+/WgOW6VmpdPJv40F6PbL4tvTb1zPT8yAYcW/Cy9OZDKz4/sFKd7Wz7jkzZpTaMKL4kd
	 QW195YFajLY0MW6sFdQqivllKqMgx/7ZUjQ4aXkbFeB80uB1/l7/XpHk/JfJXaPfyJFd7
	 MaKpOseoCc8s7bX/L4oskHV4qa4CWwxiu1stns9sFknPSn4QtkLORGyk51RHOKvTZa87Y
	 fV6z5s2GavjRlDA3KOtCeAcouzAUx7LOA65Em+HkRId5LQr2XsJfdv+BXTOUF+oWubw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
	b=HaQSZu9rSvjwnS86eERTcimeHijapJ/E+k/4PTLcHGA+aDHcUMwehes3oll4+XIFQ7M6
	 hyX0muGg15kYVRRIgm9laxNh08ib7uvAZXT7WMXnAY4KEvhQIRoWwpuyHBH3URuUCPP+F
	 JIs6ug1sPc3qoeST8hZjIfd6rMqg3kJZyW3S+sJnZ7U94I5hUEmtf1GqBPsTJy5v/D7xz
	 hCDHis0bh3+RgopMht0TfWWo4KoIQEH7mhzZWr1x+VZ/M4+vw6Zh/zsgJvYhcUN8SStea
	 GyCQRqHO6n0ReuyNMhjxOkM1y7RbPgHQeiwEVy4UoWViepnyMJuFlx+4RUXPoK6bwgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrBOIP2y;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02B0606A331
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 20:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02B0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrBOIP2y
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so662262f8f.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 12:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625187; x=1798229987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
        b=YrBOIP2y5pxZ4Ag56N+Db3WP82wL4Vc1p0yh1UBPqRRsMTDyJO2v96tiudJ+jzIpEU
         el2IRpvtzeWM+zSp2kCcsG/WRYxqE8DWBmN8VuK8j5K3gdtYaPinqqxyDIaf0mjDtbOd
         lA524/Ev3aZ/U61qiNprpRv3fNjrTcUQGwUUoBsgF+L0J8drv2Sdk3xz2GFhsP+kO1Un
         P3wgDpvlbn8sZ+Sn4cVnLYFAbrKGZEntGplKnoijdPHxKnQK+/sQXirqKtS4no0lkVjm
         PctBg7ZdpQhfd/CzY6uof7Tokhfv6OPbORKkSjJ5FjSSSGe0ecbnolPrzVniCL+7ysHQ
         qbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625187; x=1798229987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
        b=zjkJIwm1Ab3im2N5xD2jjKa+2haNKub3rcZHljnDuqJENT3RBe43IGbR1C+uZSCwsW
         Lw72/wXDiQ4rjSdLx/rySQK8zhIC92U38F5QTsJ/ucAIN3LyJ8T9NPHgVAxUEdAQkN6o
         kjXry1jNVQ/71f74Dc4zuviBNnH2QzsXOnMOyrTHuIxUCwMxlkUXxS7PfyHPxU32FM8F
         fBlNMVBFJPgkVL81SoABRFfzCVRzQDgH8iBd7PmUK2mewZG0bl2O9/+b12mm5kFtiHOr
         XZ1ytG9hdXJADeGj4Moa9++ZLD7/ea7w4Z0GS2Kj8h0oEZR5KByiFmz86Mdu4iclT7v5
         G/GQ==
X-Forwarded-Encrypted: i=1; AL+hErGwngSqKJMosium3h6UEd1ExfaESuxzT9zc9brFoyXmRvwzHGtBUW3BItR7S33lPIkBlByP8ioyTDbfhOZePbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb1qRtvu7ke0PqWBziNMPMkaJT/Q7gaZhtVzLUSlR9480ZvO0a
	jmmKhn4wHHYcqSXKBgD+roXWYTdzfz4j3oJGIePeKTWHFGGqoZuVcUMc
X-Gm-Gg: AZFdTZd1Yeskxm2XdLOwD/ux26wUnBTa1sSe4KVkyjrViDA0IKY9hUvGy3QrnU1kucs
	gA+6HuypcJcyQvTX+m3bh2uZTgw/hCmq0bO5BJ0aECWykpHWg/1U7erQ62JCDjMxzu/00fFauG2
	NvdWAq+iiMcD84928TfvB0WFPIW/UwUt0qD0dA90xdzUY3/O6g9XXzkEmh9q8FmEYZFWKlsNLJO
	mfQQogT7m9UWpSvgJ1y2vLtWV9hF8eGuBCf5fi6fQLh923g79IUjwrT8sCZi3069BE0Mh9m0fRG
	93xGd/S/JQSCc/nTMbm0s1cIzmAi9c/o05OWiG18uQHLUZkCgM8vZoOwuaZvPcqMXEKpmIGbHlp
	DTC8IgEyj5bwO5PmH/9SmyETto463KgP9dtQ1jhttPab3+bTYdazcU8TcyQBOVCz4ZWCzjhemqZ
	RcahcYcb8ntViQKgdUFQe4WNtPxupQa1Xl5uVfzd3gG43MMtfzXzskURkNm91SssiWr1DdEB8cO
	gD/vHP3TR98MuHv6xEEjSFYUqETUgT7fvbtnwgNwcv3+a84vnNN/FwSfNBMhBWqhtZREiDT/rML
	i8Pd/OL2mIhZuGDsG4DVJj0WStMUqdnJ4j8Uu/39q7hQhZQyCvEfLZVIjDjI10LLu/RcAWsmnko
	KSq6InuhroPRADit2aB5/3DEYJ1g+Aoo9P/iRbA==
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr122518595e9.26.1797625186625;
        Fri, 18 Dec 2026 12:19:46 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:46 -0800 (PST)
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
Subject: [RFC net-next v2 1/5] net: skbuff: Check the linear length in skb_pull_data()
Date: Fri, 18 Dec 2026 20:19:23 +0000
Message-ID: <20261218201927.1956829-2-christian.sagstetter@gmail.com>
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

skb_pull_data() returns a pointer to the bytes it removes. The check
against skb->len counts bytes in fragments, but skb_pull() can only
advance the data pointer within the linear head.

Check skb_headlen() before pulling so a request that spans fragments
returns NULL and leaves the skb intact. With that check in place,
use __skb_pull() directly. The linear length is bounded by skb->len,
so there is no need to test the total length again.

This gives the typed pull in the next patch the same linear bound as
the typed peek. No failure in an existing driver has been observed.

OpenAI Codex drafted the length check, kernel-doc and changelog while
working on typed skb access for KSPP #140.

Fixes: 13244cccc2b6 ("skbuff: introduce skb_pull_data")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/skbuff.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 074058636..2a7576b05 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2790,19 +2790,19 @@ EXPORT_SYMBOL(skb_pull);
  *	@skb: buffer to use
  *	@len: amount of data to remove
  *
- *	This function removes data from the start of a buffer, returning
- *	the memory to the headroom. A pointer to the original data in the buffer
- *	is returned after checking if there is enough data to pull. Once the
- *	data has been pulled future pushes will overwrite the old data.
+ *	Return a pointer to the original data and move @len bytes into the
+ *	headroom. A subsequent push may overwrite the returned data.
+ *	If @len exceeds the linear data length, return %NULL without
+ *	modifying @skb.
  */
 void *skb_pull_data(struct sk_buff *skb, size_t len)
 {
 	void *data = skb->data;
 
-	if (skb->len < len)
+	if (skb_headlen(skb) < len)
 		return NULL;
 
-	skb_pull(skb, len);
+	__skb_pull(skb, len);
 
 	return data;
 }
-- 
2.53.0

