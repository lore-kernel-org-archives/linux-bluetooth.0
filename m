Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704146;
	b=rGJtReIRlYbGGtsKuyiEc+tNB39/rd4ZIL6XBVPnVY199d8/ci6S0Zt4sFYqaOC198AG
	 NzPqLNwfX9b7Wi6Hq3jsPvZSo8YdKl9bn6IzA+PiVRA2cUP+p/lPfsHY3T42Gvjb0/hVM
	 5uKTFmbqfGCWgPGwOuwWboAdpv1i2JfqBSvQvvBCwTAtcWDKd0y+yRJiDh1HQm8pvKUXN
	 IiibYwiPR253wPLtwsh83CNuFrBsSeMLh7OIlMdlBm4e05xL5kHwbd/m5Vjj5EgSPS9Lq
	 gnBSwGzbjO0dwVNehJWusqoblJaAfeSc/n5A56FBbpnV86KNITyzPgT+rg7LGdpReKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TSjP+6qvJiSpUoccRppSZUaJpK5vtRqKOvDwW+8ZsuM=;
	b=zdfUjnXoeM6peDstvb1fpU6WJdydyQfFYNxXmiOsQaA6Fwtsel3AhvidkhcuBcwc5zhe
	 ZwxVwWm+W7OOX5VMQ/EhuUWzzLK423Mc9or//lyK/hCGmw1jlcVT0Jcb7kqQmy3YdAIew
	 zuXz77PEiuCcDl0MFPPfMuD8AIt/0gp/o/ENq/kgyFvBqVQ713SxfXFZ0JYKVI2DxcT7A
	 ipowSXzyMRNm3SHkIbALGRkL/h1PQvtlUnMhnHsLWHoSAGcVMEJRi4chv2kC/rlYQVWaW
	 5n1/f0JmLeLZyLjuzJpHRxpDIBlLN8zQbjPcOyLCcb3LR9uZJt/BX7c9MPvKJhB4w+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7f+ChJo;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A586606A332
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 18:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A586606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X7f+ChJo
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa42d64daso520423eec.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 10:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704146; x=1798308946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSjP+6qvJiSpUoccRppSZUaJpK5vtRqKOvDwW+8ZsuM=;
        b=X7f+ChJo63Q3rhJ+lq08/3IPav7kPHjsD0E+1IHwSqW7IGKwEjyrin/1jmsjfESuAx
         ib5EaUzUNp3r+a+h+5DDD310ux2QGvXkRNA6X5uJ7EUIlKqfvLLFE721HQ7T/4VDGwuZ
         OdCmHS/IIUf2sYXPLhe2daZ21NJmD9TwnEwqqVePcRLTAhgUTw0gBnBzbCOqMR2Tx0w5
         VXKwWhNvlyC8YpmL5IEKAWqJ9uTQVAIxbdSgjFk0BXKGFK2ZErJisRGIMI/1Y+vfDsna
         unevbxaC0iVjTduGZOn29MpxFitB1rtal/EW7O8qClSIIBSdU8A/ccxY2ys/ibd4trJt
         YnNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704146; x=1798308946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TSjP+6qvJiSpUoccRppSZUaJpK5vtRqKOvDwW+8ZsuM=;
        b=gjPIzoEP7+yMY/IKXLWqV8L7CyFBXKJfqV+kYRxSSKpmu/8Zxy6WLuxDDRujTiRcLq
         9TaHKaJVlWsLb8iYztiGHNHc49igW1pA3zce/wiS6CzbZRdlbZlCZrqxd/l1gS9pW7PH
         PFBOxDir+nhXExcQ1SSvA5tFCvGFOM71GaaEfOku4n8Vtxv1jVRgWcwZxj3C7F6vnyhk
         gDRx9GwzGV2zJKilHBY0fG4sM5ZND4fQ1hAtIC2pJ6ySy/tPbpxG8XfK1Ef2E4g3zyxa
         NcJgOIphxU4ge4g1DTrWl4eNl9qWuPULNGXXqGOkjRd1fBGTGHZPebVSdn1Zs0FgGT49
         X+pA==
X-Forwarded-Encrypted: i=1; AL+hErF1cmuDVMRfln+O71LxU6rdxODQU6mSoWJ0KeEXfB51KAmOv6JW14vHeXvqSdppB7wu4fT4PORYyDAFaREpvp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGBdOavtG7uvMCJNBE4xy24DiVKij/LA//srOiOpUf73i9cT+i
	LcHcJfLNcv/yryBlGTZbEG1eYLXbxVi6nNHuCl3pDf3mmz2nC0xmy6UY
X-Gm-Gg: AZFdTZcjXJ4TuR/dGdXNl9+0grKF4pfuivQdOJdygtBQkBH+hrLjg8YrssjNmQznouB
	Aga4KEMjhRmDVVIqYQ9CCshp59EBM+QqBWMcbfGWN6B2hNvo5Qm22GxpR2sDWvZ61bU/OYKZYZw
	p0MbpGUL33QQGaoz2uFGkByg1g2bK1Ilf7TVycf1l4kcSJdH3Ux6Uw5FlZQ5U56/LgWe4gFAYB9
	D1+R/fd35IOjkctjW2HrQv+H4YQTAN9Dllife4gozzB102NoY5o6oZL/iDS/UWYJS+A0kcfAzFL
	pKTXLRyBoqKik0siPsQ24WZz0R9NIRTK4vDNFixyntKewccyeWMvTRXPvt/qCYT6jlnobhj2g/j
	cvKWNDNYXUEod+I5/J63HLTjp340eFzcG5ZoVxSaPvSJ5Cnm7TMsdICVZWJYUYUWyxWRyjXGTSg
	kKAA0/LYrjSVpDkrjg3OhMOj7OvHzv3OELw9IQnLfdpym44BMbK0RBwIIsRKU+K0rcbc1pa9ClY
	kBoFWCdI66IkFebRdPQlbdjUdUxAb1vx02PdCyy4qBcKG/aq0H1cTZZJ9TwqbwI8LSTB1Sxmksf
	Y3kuvUMdlXO/aDO0mEsFmvZMMfKALsi3Pf/PbHmBT5PSDP16kRVZGfC2NKKiRObAvajD0S5Ko5e
	WSal38lm5vBbkOYQYViC2r6+eku+PiTmL/cqmeDslYJNn9XziZoPE9B0=
X-Received: by 2002:a05:7300:6da0:b0:387:474a:c46c with SMTP id 5a478bee46e88-38a9d015121mr2616288eec.12.1797704145671;
        Sat, 19 Dec 2026 10:15:45 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:45 -0800 (PST)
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
Subject: [RFC net-next v2 7/7] net: require callers to use the result of skb_pull_data()
Date: Sat, 19 Dec 2026 10:14:23 -0800
Message-ID: <20261219181423.3038-8-deepspace185@gmail.com>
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

A failed skb_pull_data() leaves the cursor where it was. Mark its
result __must_check so a discarded result is diagnosed, including
when using skb_pull_obj().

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
index e36a0e32b..ed4e930b5 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2856,7 +2856,7 @@ static inline void *skb_pull_inline(struct sk_buff *skb, unsigned int len)
 	return unlikely(len > skb->len) ? NULL : __skb_pull(skb, len);
 }
 
-void *skb_pull_data(struct sk_buff *skb, size_t len);
+void * __must_check skb_pull_data(struct sk_buff *skb, size_t len);
 
 void *__pskb_pull_tail(struct sk_buff *skb, int delta);
 
