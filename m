Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617322;
	b=LsNVR8DNB9qGPK3W8hIEpgn+igcMXe34ScD+T/Rzw6wROocwBopXBYrpqhjTvvXM/5Mn
	 o5dMICYgisOmnAtPbh32GHp6TpXLuCT7FCfJpXnbpa2h2TbzsTPMoO6sCj7cC2XNGcpqp
	 sPtqQfcUGTw5xHFTzntue9fpOVP0chA0ZwgqgL5MSEK+5zoLuhKBzsRWo42aY/JCfmB5i
	 KPD4/nv5AAyRuDmjSxgJmapr1r6c0vKuxrpEEbWiHt0/g3YyPnNVVyZH9sytIPQTX0SRc
	 1byLt0W0n+kAURojpP9jAryvitg7wHFL2QGAORoo7k0xVLA0j+V/sb2MyaFUgka/fZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eUZeKYNDkInpkJG1kjf71mlgqiSfShbpuWEZiR1yd60=;
	b=0a95w0tctPLKfDKsP5xEpdiwgm8A0jb6fBqOaYQhRv+J5O1nSCREP1ZkBrmo2Zhn+zDb
	 WRfeesrmyION5Yiyc1M/G9/wOrUsFAjHQBa2eTfpXLGWGDzcw+l6AQGNOlSsy75yI7dil
	 7B3L5CqWFB8VbxBaks6c/KkYZt7nCUHst87FqdWpIsRY2JsLZCPf2n1C0eoK5i1697OPw
	 OsZNsN3kP2wmGN+tVbh+4rgy1j6CiJDA3TioeHEY+1+YK0SOsIIrJ5/fHxmj1iTny2HI1
	 fKGkWwpUpXA6ihpAZhkLCkjzLE05OwEu1Wi0cKpqGUulj8tj8CyVKcSbvZ49+Hwee4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ic8dJt+n;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3239B606A334
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3239B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ic8dJt+n
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1aefd1bf74aso710960c88.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617321; x=1798222121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUZeKYNDkInpkJG1kjf71mlgqiSfShbpuWEZiR1yd60=;
        b=Ic8dJt+n4cQoIfzzOOfBPm97Wbh8O7lXf0Pn1VgTXwdomJi3TKMKXEs/Y1wGAN1eH1
         iVp/3y4XFMFqRdZgBDC1CGix2oPIg9iGgPPvLbMcnf3+xWng1wKSW4LNZNtVBoKRtH4m
         b2kvJ1nmkFNB/FAmlzWgFyGzJri3qSrPXi1TOen1JUQrWkhxIN9UtnOIOfM7wWgOSU8f
         SM1j5hjJa19BcvCeq30OxP8PNGQPNohu5/QmOena6FsZX3fPD3eJuWvqODWoQfevBkMc
         qftywyajIt8F8bv975Ayht+bhucuH27lS0wJqG2H+suj7CFa1wsqzVEmCKSRDpZlgYiI
         /Zmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617321; x=1798222121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eUZeKYNDkInpkJG1kjf71mlgqiSfShbpuWEZiR1yd60=;
        b=bMhndCG9VHWNKzRiWsVJWdxZLQ86W+ZYxYGGeiQCjpY/nJ3ZHge4gRFcPbbf+p0nYj
         jWz1DyLMw9U2L/gFKVknpDT8iGlpzf9fPMGhgmmI26Sgw0x3y7S5fsQgThJfXJb0B0Cx
         pzVojZV9daEoX/AfcJlHPPuPMCaCNYM7CtaLgi9mDdaWxEGt0FiPTDHu4t+XJE/C6ZbZ
         Tt/ZvowWFi5CqNcO49Qc3E483E1eTchNMnHTK5cblWzhOjBM36LhDlkAxboAF72vQFy6
         cXu9vasDIA+r3rEwz4/XUKc7zD59uroXWzbqtdut79uWRlDz6WWsXBKgpJpvyib/cJpQ
         RHag==
X-Forwarded-Encrypted: i=1; AL+hErHeUwK+56NJqY3j4Ncxy9BzZ6Q7JsrxsOPjD8yZMfjV19SKqp6wJ1jVKHQDyly0XlKI8ef0s9sS0jH7Pp3IoRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyr81XKNSQ5LNng2P7+pnMaXknH3FMHknn7byL+qgMEgCEGVnX
	wyoKHJ++PC51/1AaAy+1Srlk6YsLSXBBP0nfh1uw8Iaa4/3QNBQmD/+I
X-Gm-Gg: AZFdTZfpCj4TcwlvYXw1O8hv8Jb/CJMV3lJfdzfbAVPmVAcfB7wK5U4md2ON/AV5qNv
	yXnIXONoA6sJ+xM+3fUOkiGFZ4F6KQnr0jm172/8x8fdxiXYkV6kB+QdkndmwSCJUu4Z31B6bsx
	U7TzPUnvUz8VbpfJtmKQ0L/9vLflMemx4saOexA8MiMHX48ydaxdJGTt2Z2a/ZGI2EawQAYAbYr
	io9BSn7RKgmxO9vcCHUN9l98pP7Tt+X3bdFjCeGj4v25PUAR4l5ATLy8S9nTkEab8M10p1F+JoR
	i+Q3jZMsiE2/SjYZ786RFck+NNF7/PLE/VPiNvGZbTBI5ZtP4ewOxC4qGMBWfILRlqFPLOfmtjk
	6Qfwgdt/ER9lMKJ8xA8SeRCOJftTwTiLVWW6NEi50spQfyTkfMGr+yKkcdDndCtJON4y+QBcEso
	Vbk//t8eexpVmqB4CyYqgLdgMAxt3JTXqjQ15y/2fbQP/Q+Fd26IV+6JLVK65JKowjk9/4g6cRA
	9dWdVkDMC8A8eA/smISOth133dZo86QQnVrKHLTJWU2j3H1/8+sn+xi8BFoPAG3g5switrR5ufy
	srVIxnRfvUFqHCSV32yI8fmu4KoDCqqLyfPDPEpoNO7KvZM+rKNp2o/ZinKN9rnhUb7RJG9+IYV
	icyjspsL2YHEIMYxexAUnPbpy1Y0oyedoCU2ap897tGeNUs1vwg==
X-Received: by 2002:a05:7023:c9db:20b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1c0731d28bbmr579308c88.11.1797617321120;
        Fri, 18 Dec 2026 10:08:41 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:40 -0800 (PST)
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
Subject: [RFC net-next 7/7] net: require callers to use the result of skb_pull_data()
Date: Fri, 18 Dec 2026 10:06:09 -0800
Message-ID: <20261218180609.52-8-deepspace185@gmail.com>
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

A failed skb_pull_data() leaves the cursor where it was. Mark its
result __must_check so a discarded result is diagnosed, including
when using skb_pull_data_as().

The GTPv0 echo path only advances the cursor. Its caller has already
made the UDP and GTP headers linear with pskb_may_pull(). Use
skb_pull() there, as no pointer to the old data is needed.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 drivers/net/gtp.c      | 2 +-
 include/linux/skbuff.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
index f84a4f37e..1e1dcc611 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -480,7 +480,7 @@ static int gtp0_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
 	seq = gtp0->seq;
 
 	/* pull GTP and UDP headers */
-	skb_pull_data(skb, sizeof(struct gtp0_header) + sizeof(struct udphdr));
+	skb_pull(skb, sizeof(struct gtp0_header) + sizeof(struct udphdr));
 
 	gtp_pkt = skb_push(skb, sizeof(struct gtp0_packet));
 	memset(gtp_pkt, 0, sizeof(struct gtp0_packet));
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 76acaad53..7869b0a38 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2856,7 +2856,7 @@ static inline void *skb_pull_inline(struct sk_buff *skb, unsigned int len)
 	return unlikely(len > skb->len) ? NULL : __skb_pull(skb, len);
 }
 
-void *skb_pull_data(struct sk_buff *skb, size_t len);
+void * __must_check skb_pull_data(struct sk_buff *skb, size_t len);
 
 void *__pskb_pull_tail(struct sk_buff *skb, int delta);
 
-- 
2.43.0

