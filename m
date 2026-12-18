Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625184;
	b=SS04KaBuSE3fCn19Rmy9gIPSwl1gCOC2X1mBBkNYjHpWw4NHo2wJi1pG0q2MCkuXbX1i
	 osXH24l8w35FhuNCZDkVoN/8knQrxZGsLqRCmjsCgETZhHZ2QPe7tw5mFE0nmz+W+VbCI
	 pz5S2BRq1O5njWRUTubwGyVjC+f6k52Na44L5fZZlPcSiuoPKOJg9aF8j+hAqWOStn98q
	 K3pTqRzLbDfVZ3lGzsv7y/5xkpnl+71NJ8jnZN8Yvad/kf074MVtI/PjuKfPuyOBse+Hw
	 pPTrTqrMcvJAHQhgIDSFVDosh5dg/sf3+LMvAp549dESJM8+Gf81abt0GiCoiM3IHYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gkNym9lgjmATcelQgpKIwz8fhsr6ghKdadWBLS3n9Nc=;
	b=0FECytzn3p5QbX6BdAiqCWt1dGtfarw8rmotOnSzTNxQtOR4s5qaHGVad2P49lqnbfvr
	 z0ccsqCVYXF71w15XIy3oWRaPbjfqVkeN48ufY9ocpTHmT+3OimkFTJsGrA8X7eE+Cqt+
	 OWXO+7RZkuxNaU9KC56v4LK/FmHBKebaRgncIz7uPRce2h83S/vjBx266siQnFao5i2uG
	 0g4shcC3MOF2W9xtF2vNLevKe1N8UiXm7MT3ym87TwpINTgr8IQLDBRJ5Iypolpv8+Fy0
	 6kL1H6ZNEVwyva56A7X+S+W/MjCZUMVucxkU8SUYV4ppaHpn9KmFuyHQbYI6YggQsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKgiNCZC;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F014606A332
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 20:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F014606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKgiNCZC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so7368775e9.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 12:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625182; x=1798229982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkNym9lgjmATcelQgpKIwz8fhsr6ghKdadWBLS3n9Nc=;
        b=AKgiNCZCBvTlEcG6dtEfYKhgJpSJGYJDsRvZEYJXmFyX1MK4c4sOfG5uIeNG2il10i
         DqacAJq7xaf4H7xJk8bnBRtfQMJFLgdq8Z+FfdXdOHbDMygAUza2j5KNZZI0+FJigVqf
         cF7NXEgU29qUEePrW6thNjjoPPgk4lYm/Xa3nypAtQQ7Uyr04vzijzcflSlFWFEfM0Ii
         7Bk8HBaCUYcVmgVgRnmSCcXVgus2ueI2jlXm/bZtwMkKwxQaOgIy/jhO0VweBPdz5uAb
         8tY4Q0qb1zrP37iuKyguz2NUg34yetlfqWQMZr7fbqQxnHNz8j5/3DJ5eE3H1t1VHr1X
         1ssw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625182; x=1798229982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkNym9lgjmATcelQgpKIwz8fhsr6ghKdadWBLS3n9Nc=;
        b=bsRYvEWs+3RNew+HVy1068SWgEZOYWCJsOh35guA7eIgp/XJiXn3fAOXZ6I01PwulE
         MdxON6xGmum9tqqzQTybIUoZUAIg5qr10VCC7+QsRCxuI1OyupKsZ/cxITYJI7vmttmO
         gLjH7Hp/oslKcDthYuhJnPGkGL0dQXs6p/098xyz6cZNExX26iV2LPVfn5DX/6IfjN1Y
         DK+9iPjC+AF/wYpuvQhDWR3zIjN14T0Aq6kZ3n7gyAs+3am6bND9N3dvvRBu3z3HIYP/
         EUzGt/e9MAdhYUUKwUvU9mEE/JdT2mJd9h1/S8LLVEtj4DgBIn1riVQMdL7VAa/Jclm+
         w9Nw==
X-Forwarded-Encrypted: i=1; AL+hErFUD2i1MqjjPDc4DcKTQd/8NUObYtXqPjUEVmAA25ntkUrvgjpfwOCygdFpZVTV5JNensVsVscBB9A4sWBKwow=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcyasCH5oLOi0JVekfBrNQr9Mwf7YurLFKvf372KwWWcQhV1Hp
	S7jxTSBkfrcxpbkv5o1YltHN3GXPSWEcCj9BSqfr3PaeTkVA7OG7YTg4
X-Gm-Gg: AZFdTZdUqXFSgePibtXLKST4OrLIx+nre/NQZ3dABq6kTsZIF6EcaGo9dvT1EPkE6sX
	oJYTxVHmaJDVoUNuCaptwMNPSq/eBVybpaVZMFSCfYL4csKt1QtOLuKx/t9746+LMEVHtvle+Su
	CubpI3UpHqn4Oyg21GLxeVIQNPeeEn2XIiNvlUrpvuENwSvajvv4csKKy6Fb67pUecgVVMIFA95
	0EseON4qb7HEvYToq57OZodsAjlyg1Z1IXmPYD7aozxmxq+riqnTM4Acj/raMtf0EmETE2KfFv7
	p3PWAefd9vBG3UPx8avdqDCEL6QBDUMoJ+Z3puBEJ+uwpOqlALXkCBUqqRSURCxLdoImuQ0zRL6
	T57CapkEgJTO9MLBufvXozsDT0S5QJcS+Pk7vLzabBIYSfUOPPy0TVrd75ryFfHuurh6Bwnr9wV
	clTkDYkVc/JMlsE5wpA0Mq7JwBbVfS4aJBF92SBxnC5FCjpDMG7VKrbj7qXqY5hh9yEZL5AZ7L/
	ePXWWRmd56pCwc0WcQsmn5ZUQdI+1KEQ1Gas+b60cX2EC1b73nedTa0RWEtJKeI9UYCnhwHaRTh
	aOmyb3FLtYAXH0lb5UKEyK6EsJlpl5lDLDpvUsnSruDQtdER85mjSkPAypO7UhrW7lkfZgrrzsA
	WccOhHV1m+LfdlzaZ
X-Received: by 2002:a05:600c:46ca:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdade629femr26057535e9.14.1797625181955;
        Fri, 18 Dec 2026 12:19:41 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:41 -0800 (PST)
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
Subject: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
Date: Fri, 18 Dec 2026 20:19:22 +0000
Message-ID: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Kees suggested adding a typed pull alongside the peek, with Bluetooth
as the first user [1]. Both helpers derive the size and pointer type
from one expression, as proposed in KSPP #140 [2].

The NCI receive path can inspect a notification header with

	ntf = skb_peek_linear_obj(skb, *ntf);

and the Bluetooth HCI receive path can consume a data header with

	hdr = skb_pull_linear_obj(skb, *hdr);

Both return NULL and leave the skb unchanged if the complete object
is unavailable in the linear head. A successful pull returns the
original address and advances skb->data by sizeof(*hdr).

The existing skb_pull_data() takes a byte count and checks skb->len.
Patch 1 checks skb_headlen() there so that both the byte-count and
typed interfaces enforce the same bound. Is that the right place for
the check, and should that change go through net separately?

Changes since v1 [4]

- Add skb_pull_linear_obj() and use it for Bluetooth ACL, SCO and ISO
  headers, as suggested by Kees.
- Rename skb_peek_data() to skb_peek_linear_obj() to make the linear
  restriction explicit after feedback from Sashiko [3]. Document how
  callers can handle split headers.
- Check the linear length in skb_pull_data() and extend the KUnit case
  to cover the return value and skb state after a pull.
- Rebase on net-next db491aea7cb9.

All 32 net_core KUnit tests and all eight virtual NCI selftests passed
on x86-64 User-Mode Linux. A virtual HCI controller exercised each
receive handler with a one-byte-short and an exact-size header. Each
handler rejected the short packet and decoded the expected handle
from the complete header.

With GCC 16.2 on UML, the .text of hci_core.o matched the explicit
skb_pull_data(skb, sizeof(*hdr)) calls byte for byte. The same held
for ntf.o compared with explicit skb_pointer_if_linear() calls. The
comparison covers only the wrappers.

The four affected objects built with W=1 on x86-64 under both
allmodconfig and allyesconfig.

I asked OpenAI Codex to extend the KSPP #140 RFC following Kees's
review. It drafted the code, tests, documentation, changelogs and
cover letter and ran the checks above.

[1] https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
[2] https://github.com/KSPP/linux/issues/140
[3] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sagstetter%40gmail.com
[4] https://lore.kernel.org/netdev/20261217171114.1457818-1-christian.sagstetter@gmail.com/

Christian Sagstetter (5):
  net: skbuff: Check the linear length in skb_pull_data()
  net: skbuff: Add typed helpers to peek and pull linear objects
  net: test: Check typed skb access at the linear data boundary
  NFC: nci: Use skb_peek_linear_obj() for notification headers
  Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers

 include/linux/skbuff.h   | 30 +++++++++++++++++++++++++
 net/bluetooth/hci_core.c |  6 ++---
 net/core/net_test.c      | 47 ++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c        | 12 +++++-----
 net/nfc/nci/ntf.c        | 20 +++++++----------
 5 files changed, 94 insertions(+), 21 deletions(-)

base-commit: db491aea7cb921dce7a66e8442d50840eca041c9
-- 
2.53.0

