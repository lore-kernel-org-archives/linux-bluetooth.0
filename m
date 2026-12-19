Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704121;
	b=4lObfuPUwDRiRvt6+BoQ3tM8PexBUZfAZ/6xJFPvq3yfetC7RHdxjahUg1ODkhNaSPhx
	 2ZtP6ueHTfwh1zUgV/g3Fq0uFgW1wZYHjnNNQwPKysh3OsSzITYhLz+AIo01B61NRyHGK
	 1yp411VudXnl+O51JL6mZMZykzLKFVdffesmBZpQB2isIjS9363dXkRxJoeTCBD4fFOCA
	 BVEa8zTbv1Fuuo0JC+GYAMYaSwZAIMwCl38wGR4YQl8/w8O1mqXc5W8hD9ESssvq0bBCY
	 u5lGEGyIaUad6lidU313KZC0SG8+4N+mSBOEu4xzDMa0EGXODgJi3QjDTXGPkQz7FSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ji70p9UiA4LbSrh4yU+Jphqs8whC5vfLZOlvmrYW+bI=;
	b=35pcayCCyc2c3Zn8LEZGAdAuqnLAqRfR2k1nWksiDZ93ZyiEVjDUPgeWcBPhUcC00m0L
	 aRIghB2xJkilORiQs2yLPmwcr3IvBPYk3uM/q+yS5iB6fmDB4Jug848cvg1Wy1dzaUkc0
	 41JRK+k1s9qWEAsuhQrJvrtlTIvV6QeeXejFweS8c32L7rlQ89N3k4WvV+qK/aPhC7vT+
	 Wu7/953M/i+2D8cpvzlpWh8apwbFDF6fiYqk2R8KmUfZF+U91pKHzU7PMWWO/+ghEzcdF
	 zU4QD29R1LGekErNrpuezCwHesEWYlpqACPOMHJf4KYBhubXcAzv1QhOqydIY4FGJwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEl6M2+g;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B142B606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 18:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B142B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEl6M2+g
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so3809006eec.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 10:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704120; x=1798308920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ji70p9UiA4LbSrh4yU+Jphqs8whC5vfLZOlvmrYW+bI=;
        b=sEl6M2+gGPxb1MRhDMNF0EWbL8jhtexgrcMNxhbaA3Qcojo8aM5b/8B692wsB6ET5h
         JQZqxXlKKl4A7zEsQzKkC9yQnwcPhWtoSVUY0aI7Dvwl5OVzny8kFtGfV3pnMyEfgz6E
         wm0l3Hnsobk3RSSXokcL2oFoo4BCxIc7Xg1xtqqDIDRYDgQqdNLDdBOoUR5KM3E+eXQW
         yjn5pO/XpmxV9he/hqBJuTf3QWrKa25Mwj0KfhM9KCQH8NEJFxQB5aKBpOXQGQiCTo1r
         ihVKFLVJ+tgY/GgytbtaNzACWQWqQNxxKpXjQCIWB8006iBsXSqCth8xB6GVWSBWStgb
         4JIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704120; x=1798308920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ji70p9UiA4LbSrh4yU+Jphqs8whC5vfLZOlvmrYW+bI=;
        b=IOoHsY+qTuu25Q4skuqUf+Mt7LJhwLTsLozIQwKw6QpWRFlW2gEQqtAApyLFJbdiqb
         JLTNSnmT0IXgQ97a+pRwWi/mUxInuhzdcxqvGvPCDJt4wtjZSNNGu6pt5mpzm4HQzENL
         uGhlKwUZehKWu/c7kaI2thwMRf71opyEiqIHMdfssoT4GD1GXosFcfqLd8dD6547RbfO
         rh5kQ3ss6ySnCk4G0A3kpfzXux11OHfXg0840A38t/v4AhgAncktkxiOL92atsJbpGV3
         J8Pi4hbcvPdcKKGOO6WfgYmV3MTWw8UKspDcYW1PEq3e2usQaGftAnDvzTh/MqmG8GOH
         7Ncw==
X-Forwarded-Encrypted: i=1; AL+hErE57uNj30BYFMJq26/81jf49ZHN+66gpeopHOEWJ9YmnAgwtwddvD2KQ2N8eIFxl9GpFhkwNlg+nrci05STUbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMweto4My8TTWTp/1yHN32TrYzwjEzVIyKWHFhJ3DnVuwOW95W
	89rREs+mdXnnXY7/lpcu3sAbCduWkKz+WXjxdZp4yZwxDbPlsEBfMzIg
X-Gm-Gg: AZFdTZc+ZFwzpJ0vdB5jlqaZ8Ucw71U0j9ZuKr59okmcABiOTTmVQxP2hNc4K0UpqIX
	MmEqJZHgpEVJHtsV8OLeGHDghwzMzAjP49N8zp8AeG0cHHXTJkSkJj0xUSvgt2QzqdPhPPSOi3O
	/mj8PNfweTdIfL3AHz3fJ5hdRDTQ2nH4GXAwxhJ6bt59qGVdhspwLY//fMm2u5Cm8X4c8vMwNGA
	uzE6LIOR88WJYB2tRbat4uyoVVrzki6qt/gXQhpsL7QxhWA8T2C7LUZix7/cdfdc3PzovYhIWiU
	HmhPVVuMqzDzorSXUfBoJhIDVCHYlr+XHUuRw9VrAbTt4mI4foRp2hq66Rno4sny5HXOlfOfYlI
	e3GHyPA9l2aYEUvPJfZtxy82YtI0K1Q9o5vnEHp2Lm4p9sfBYazXt2n18PhmnfRzXfS1XFHjzCt
	kofsd7jLS2ZIhJrM5BUBoKedQdEGoKBBHe5AHDIwpKmdKe1p2nQPPliWLjcIzruSeOqwzoe4VeU
	GCP83x5SP6XLfwSZoDOhboxa9SeYFEX6jbdhkaaD3zrPe+ne0liGDWvmcMxf3cUstTI+NJm4DrV
	HH7NlqLwed+AYSdc//smjK9br9s07wu6j+iI4gcAIYRd6QlhsrOGSGX4vUg4Jhsoqm+IdMVbCF7
	8O7hfyO0T0rQKpWnSbOJ2PfWI+XbDbIRf
X-Received: by 2002:a05:7300:8b14:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38a9a3624admr3328285eec.14.1797704119645;
        Sat, 19 Dec 2026 10:15:19 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([117.231.192.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338004sm10125875eec.15.2026.12.19.10.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:15:19 -0800 (PST)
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
Subject: [RFC net-next v2 4/7] Bluetooth: inspect device dump control records without pulling
Date: Sat, 19 Dec 2026 10:14:20 -0800
Message-ID: <20261219181423.3038-5-deepspace185@gmail.com>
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

The handlers for the size and pattern records only need to read them.
Use typed views of the linear head and retain the exact length checks.
Keep the unaligned little-endian load for the size. The worker still
owns the skb and releases it after handling the record.

OpenAI Codex (GPT-6) drafted this patch and commit message as part
of a request to implement and test a cross-subsystem hardening change.

Signed-off-by: Jishnav Somisetty <deepspace185@gmail.com>
---
 net/bluetooth/coredump.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/coredump.c b/net/bluetooth/coredump.c
index 71fc8dab4..31d626b7e 100644
--- a/net/bluetooth/coredump.c
+++ b/net/bluetooth/coredump.c
@@ -195,6 +195,7 @@ hdr_free:
 
 static void hci_devcd_handle_pkt_init(struct hci_dev *hdev, struct sk_buff *skb)
 {
+	const __le32 *size;
 	u32 dump_size;
 
 	if (hdev->dump.state != HCI_DEVCOREDUMP_IDLE) {
@@ -202,12 +203,13 @@ static void hci_devcd_handle_pkt_init(struct hci_dev *hdev, struct sk_buff *skb)
 		return;
 	}
 
-	if (skb->len != sizeof(dump_size)) {
+	size = skb_peek_obj(skb, __le32);
+	if (!size || skb->len != sizeof(*size)) {
 		bt_dev_dbg(hdev, "Invalid dump init pkt");
 		return;
 	}
 
-	dump_size = get_unaligned_le32(skb_pull_data(skb, 4));
+	dump_size = get_unaligned_le32(size);
 	if (!dump_size) {
 		bt_dev_err(hdev, "Zero size dump init pkt");
 		return;
@@ -237,20 +239,19 @@ static void hci_devcd_handle_pkt_skb(struct hci_dev *hdev, struct sk_buff *skb)
 static void hci_devcd_handle_pkt_pattern(struct hci_dev *hdev,
 					 struct sk_buff *skb)
 {
-	struct hci_devcoredump_skb_pattern *pattern;
+	const struct hci_devcoredump_skb_pattern *pattern;
 
 	if (hdev->dump.state != HCI_DEVCOREDUMP_ACTIVE) {
 		DBG_UNEXPECTED_STATE();
 		return;
 	}
 
-	if (skb->len != sizeof(*pattern)) {
+	pattern = skb_peek_obj(skb, struct hci_devcoredump_skb_pattern);
+	if (!pattern || skb->len != sizeof(*pattern)) {
 		bt_dev_dbg(hdev, "Invalid pattern skb");
 		return;
 	}
 
-	pattern = skb_pull_data(skb, sizeof(*pattern));
-
 	if (!hci_devcd_memset(hdev, pattern->pattern, pattern->len))
 		bt_dev_dbg(hdev, "Failed to set pattern");
 }
