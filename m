Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617307;
	b=w/wzDaF/6eI4XeD4cF314/tOYx2mM6bGpiJRMmWeOvUTfWoSaP1lgAQ6FnhNRdnaLdI9
	 FUg56a1tamRlx8buY7yoe3q8n5OyZDOEjBwJ4PmR8/S3MZhWmZf6XHjqnPIhXk6Xw9SfE
	 TUGU/ITobkHT3Hm584BaX+SYlwMe3zMJzGdT6SmLFAjEia2xZcPO0A/kBE/CObpTb++F4
	 4UZ5Jukb4vOk+1sI5FnkMB16RR8kDtOh1aZwLviaqvkg+09CqlrI+1kLO/jARFOvZsDav
	 Ze+x0EJ4MZ5U3NzIitZE8iaBKzs5AQKw9XjS+21gPzrt7MinO1y7I0nNrzK3MfZrpRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8FxnX8GCEHhEv6jkiTWBRJkWURKVANZAZXwLc5MHt1Q=;
	b=jMkRij0SPYcRtadVsvzg30g/XC2Ql12+XsPkXx/AEk4oOD65Dnps9YuvMjkR2BcaCOuJ
	 LeImQroxEX6I4MOn2sA9tZEI80mZuEFqdoNgpd+QQkIwYe/LB2ECo2AEppe+FU88kJdvx
	 fpELDkHvHlKC6tM9qWcyK8OuiZrhtfEFyaS5cyrMFTVpe0sb1GiTXdpf32YyogShmxmvr
	 AXkAsjEZMShtzJ9akgChPtwYh1zE+GjHrOpL7hZSz6ISKLtdW1w7T6E67PmkuvI3FYFWt
	 AqTCcyQJRc+W+DDQhXs5NiuDYpAaHttxY11KCg+BNxZRNr+0hDWECpvKkHpoE1VLndg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzuqLKgG;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B9D606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B9D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzuqLKgG
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1268516c88.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617306; x=1798222106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8FxnX8GCEHhEv6jkiTWBRJkWURKVANZAZXwLc5MHt1Q=;
        b=jzuqLKgGgUIA5IsXw9FrdIJTvsOwmuO0gcDU03ozRmk08qplSx5zL8jeBkGrQvZ/6v
         oPGuuk4HbtRXhip1QMNVXG8XK1ABA6JAbnM59Qho7U6Gd+BbYYQhXt9PMAAk2eDubTBP
         qyWPIBQdvQiCnVEr4CdXn78zBf49qwnPoM5zpE7aUPS04Bl//ZtMMCDCebmydlFs7dHl
         AkSVKEnYtdk9znEabppb7tei4elbGH5AEI1bZHZMbLml6RJQNH/Wqx+JLnQI6vo6t+Xv
         59lbAZt028YKgpjMMnYV79T3FFPGT1W3mb9X3E69aaTy1BWpD9YiU4JEX+DPn3f9Z4qG
         JBRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617306; x=1798222106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8FxnX8GCEHhEv6jkiTWBRJkWURKVANZAZXwLc5MHt1Q=;
        b=J6qRnbhLuesRjTrJ4PYAYXn76C3A6qBaNTjHQFx3Kw7yoKFJX7jtosO4Ipkm2q3yIT
         SgHNAFKGmYtRRvzrCiSQ11EctIrpEaevy2JGLd/dpwqPE0oEoHsDDzW7jK9xCGlqrmsd
         AtqfSCdaFKhkE6UFBa3hYtomVspsPXYuxLYm2PWts3Db4X8vB9wuc3bqomTn0HfKSGm3
         qPiPuqja718n6xYDZ/NLRaNbPKdg3HGF8f6fQYgLK0dchlWULsTF0QJsPuVjXT2Fwt0K
         Q3rTPX5L/HS0J36mF6wVtVVK2dcIvWamaS0xGrg/DvskBlzc0FhwYrUHHPoko4XR/mRw
         RQFA==
X-Forwarded-Encrypted: i=1; AL+hErH1edpIGmlV8cR6J9YQ6IxwACbTjyO9wlb+5CA7XeGKlgscaXOd4Lgn2o+GJ/iQTO+lIAh1hcGRTS9pQGverhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLr5rWJbapSfGREYocsM/A99upJ3wWK4SJld1KhOafyFu6wrIb
	hfsTSScjB0wsWE/AxZMSrJ52hmeGtryiJGOryJoW/I8/9wzAM5OGibsy
X-Gm-Gg: AZFdTZfbxjcL8pPSSxrvY3FuiJx7axiYXwnFahYtvk+IIGDgwz9aZMCwQ5F0q6r13QC
	7e743N9asE5dHcstk1Eb9YpVbWY7yFL9v+BdmE1myOfVPyl1Ui5GAiYB6eS0jqPyCFVhv3frAO2
	PieupKpURtqiQJJ81QQiiDDDGGVaFLQr0sPmFRaaoK/GKWja+NKArU30TcwVL0hq1Bo6wgmftwK
	JgJ//CNv0KXvCE3RaXOxzArl6Mru4UEfXS6QlP6iiBWHUr3cs6bMkFweCXFgcxcRZh8zEjwB50x
	b/AT1M47onXU7dUaccUurVk6LF5xyrN2RMGSKlAv1YUjjEH+X1sjnHDtyKf83fvZbjXbaQ7o0Bm
	MRKSFwu6I/lq+1h2NCTD5dTgkJlyeQ3aNcMmHoFiCbTIudDXtAvZW7AFjafn+oTvv3+lOiR2roa
	3EGaHaE/AWZM9fu4D5o5uHtW+TbI/EpAzWll13HUov+b3UBT33ib7fcNFMf1KRvhzxcuU8JZr4e
	uMTqN4NzqjjNQ+MWOBgefhzu3BarLTErcd1Mb0oP4InVU2AmLOijtuVqboGhc6recel1dlPxPu8
	tEqrk8Am1MbiP8aAvtKIRbz87UZvwKVp6rgmS+27wy5lLmD+Bpd5x3LCGpnJ72xh0FIX18V5G9X
	YM2kgfFOdlCGOfG87PQCuJvpRWQyGGg==
X-Received: by 2002:a05:7023:d212:20b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1be982dae67mr2622750c88.18.1797617305885;
        Fri, 18 Dec 2026 10:08:25 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:08:25 -0800 (PST)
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
Subject: [RFC net-next 4/7] Bluetooth: inspect device dump control records without pulling
Date: Fri, 18 Dec 2026 10:06:06 -0800
Message-ID: <20261218180609.52-5-deepspace185@gmail.com>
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
index 71fc8dab4..11ad76d30 100644
--- a/net/bluetooth/coredump.c
+++ b/net/bluetooth/coredump.c
@@ -195,6 +195,7 @@ static int hci_devcd_prepare(struct hci_dev *hdev, u32 dump_size)
 
 static void hci_devcd_handle_pkt_init(struct hci_dev *hdev, struct sk_buff *skb)
 {
+	const __le32 *size;
 	u32 dump_size;
 
 	if (hdev->dump.state != HCI_DEVCOREDUMP_IDLE) {
@@ -202,12 +203,13 @@ static void hci_devcd_handle_pkt_init(struct hci_dev *hdev, struct sk_buff *skb)
 		return;
 	}
 
-	if (skb->len != sizeof(dump_size)) {
+	size = skb_peek_data_as(skb, __le32);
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
+	pattern = skb_peek_data_as(skb, struct hci_devcoredump_skb_pattern);
+	if (!pattern || skb->len != sizeof(*pattern)) {
 		bt_dev_dbg(hdev, "Invalid pattern skb");
 		return;
 	}
 
-	pattern = skb_pull_data(skb, sizeof(*pattern));
-
 	if (!hci_devcd_memset(hdev, pattern->pattern, pattern->len))
 		bt_dev_dbg(hdev, "Failed to set pattern");
 }
-- 
2.43.0

