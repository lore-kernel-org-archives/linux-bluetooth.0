Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520663;
	b=Z8mxdYwC6YLdDGhwQU4hePlbG6+pbakmLdOoUzFbr+PUmvEKB3NoJ1hCGB3ckHA9ACMd
	 mrQRt3+wIt07ZbVoy67YvOWOQ7/u+jtX862MgCqipTAxFcT1Ulym+VChk0gPs2XMdyRU+
	 eZS95Rpf7je7lyDhbCjsrHTE89lxPf8e67Aa+Ysp9IP+nLFF4/D+2NX25SvhxQ0NnVcf6
	 vyyMAxxpOZ3dVckaA8bbx6iIO7Rc5v1Np+tUrK2XG8zPLEDS2CdrueCY9lFetmQjgZTns
	 NOP/n2ZtPxVyJPH2eSH4O6QjcE4IJ8Gi+I6GZFuHbx3Mt7kH+w0y4elUUdRQ2dXlL1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:In-Reply-To:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PuCF+gyj62EfOS2NGxDP4YDlqjLtaz7b9StIIOKIaEU=;
	b=MdUMWKcxMP/8L3VM5S+H3mLRhDIyQuP/Tnl+CRJabISLJf+P5YTHGNXOMFVAVvEFQetc
	 /1aM3/6jJm5L9ZGImcyT4+qCHk2AGEA0yLCPjMgndBCebF4lLYXf63ob+CSZEp6K/JdCU
	 6G1e4RSnQwGQYfuIqhjZ31s2pUV6LQ+g6x6nSlIz0ua5+D0sZ9cNk+Rp1xjRSkcKk0DhO
	 i8X4xRvQ/C/s95NAskAbvu3Aq+sX7vj3DMOii23dcpMZ47A412wlMXmrqNemSKheJFBoS
	 njnWKJwcwHpjBvjD5EgjM4coztsFTukhvo9bdeNoGyNTFqg3s5T+dtrsmPsydQqP6ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDCZoIVq;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E240606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 15:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E240606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDCZoIVq
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f53ed6a424so5824425ad.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 07:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520662; x=1798125462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PuCF+gyj62EfOS2NGxDP4YDlqjLtaz7b9StIIOKIaEU=;
        b=UDCZoIVqdBm0Qsrq327FCyZUMo8gxo592U05rVnlDnT4Qhsl7dLpn+fZFHa/7nVN/D
         LRb2DWn6YqC4m/5JAGhCLBLcT2VM7IeTLQlBURzPSxO+pQ8Pzhs3PsBC4i5eUehVCxlN
         n07ELqwrX4TfuqPy14PF8atdHKBPOJL2Gv8GBR2EYUR6FMOFqMQcO36+SDRq15XL59le
         Wp/bUy8VxXrYaeUy5uSbhaqsev3RtmnP6mK5yrJ/hT9Nd6mBvMuFJh+2wW983JtvDg1a
         FbBp79YmGOWnyXkcwa+oUVg5ao3P+9GIQdyZpaoiioB8VcdQSO0nJR0oLla+UHyZiJwj
         vmiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520662; x=1798125462;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PuCF+gyj62EfOS2NGxDP4YDlqjLtaz7b9StIIOKIaEU=;
        b=vLWudRYMFZvTiIuOIsiUlxoejXdutpknKi6okFLsvTt3iLvfh39HEsUeQwhv0visBM
         c/w1VRRkReLs6h971ScPyrq/HXfca8jg/isUaDUS/NEoFVBBLBy3n8c85D/EIh7kaQf1
         naJk+Bz+pzgvCO9ZWB4Tvfb2ZwrdPeSN4P0q4JOuMECS5lbeheJMMNKpWuoch085qBfO
         WfMbNuqwntf+H5O2tCKEY05je0vBCtyqIbfgzUQIiRnJu0YHpbFrDQYFP9qCi54kFa0Y
         5n28pKbgVuEesnANlJcmL/FfG8BFMPd++EIgloE/CoK4DAssi76SfWwXMryYx2yQU5dx
         v3vA==
X-Forwarded-Encrypted: i=1; AL+hErEn/SW5BQ5IZA2DKZHKvgwuH+q0vT67qqt9ij61nh78aOTcg6nWFOD7zLmEW9JLMnfZA1xN4JrqV7C7jbrp0NA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8BWxyZhi4xxEhe8hH13tbIHVuGB0EzMzMHGNBNm6Xm3tNxyA+
	l9ZDWn6nwu12x2TcZZMiQdiuU5CKik6Q/4ja8Ze7KW2MnMe1UkJiVB9P
X-Gm-Gg: AZFdTZfRLNaARbqcgeNx1yXUnPc7OcrZueEneVS/ULaz1v6LcdZA+mrCRnwpb2rrX9M
	jEa75gk3FAROMdfjcz9xVwUqtAW0Ko8hYeJ52ZxgWk1wGU+Me/gT0VezXYxtCGrA36AGngrlm9E
	bn8W4hZ/hOKxyX59ZUSvE4HmaXcgGCbDjCd47K2KlVqtANwBOXLxfzyMJW513B/2Y/enTanBFEG
	bB8QJ4nYTwsfzBs7RnRc9jiSkKs86hq3ZBjGfHFGFii7GHFC7v/+hsqgJs5NHNDY8YdIYubjl5e
	tgAcHD1V/o27WBQReNYhIOkpVJZ1BUSciiHBfDQJCNkpqX6dHmmvOc2hwf1Mrv7DKsahQDc8+O3
	BOrfHK4hckw9X5GaLIZ30bWFmjFwV3WrR/Qsba1eUIxzXkleCFWk2bdBZaEzuD3vDv5466KkhKn
	g0b4rsf+Z2wx8Yt2R8Bqz/h90TFqu9gq3cXXAXLY3eD2uXphFaItKcBgAHYpb5Ef3Ro2euL74po
	HoJcJYrmHRyVQzshY4345+1uzvEEystwVrOWt2aNmK/YC+qPbLXt3HRRG58AxOi8QMYQcJVCF/V
	lyV1pyCcIisxEjHShRkWozCYsuAl/hFx6jmUd6fJGUpS4gZtMCbt3ijOE1X3Y+xlFdAqe+943v+
	zPWnPlO0t6ZZx+85gT0cGRwikCjxkYy4=
X-Received: by 2002:a17:903:324d:b0:2f0:3e48:8cdd with SMTP id d9443c01a7336-2f548c9bb86mr20023315ad.46.1797520662175;
        Thu, 17 Dec 2026 07:17:42 -0800 (PST)
Received: from patch.eml (n058152022226.netvigator.com. [58.152.22.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm77365345ad.50.2026.12.17.07.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:17:41 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org,
    linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org
Cc: Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    Miquel Raynal <miquel.raynal@bootlin.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Mon, 14 Dec 2026 11:44:34 +0800
Message-ID: <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com>
In-Reply-To: <cover.1797519720.git.xuyuqiabc@gmail.com>
References: <cover.1797519720.git.xuyuqiabc@gmail.com>
Subject: [PATCH net 1/1] 6lowpan: validate the headers used by IPHC
 compression
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lowpan_header_compress() parses the IPv6 header and, after looking at
hdr->nexthdr, may take the NHC compression path.  Neither step checks
that the bytes exist inside the skb or lie in its linear area.

The NHC compress callback reads the transport header and
lowpan_nhc_do_compression() then pulls nhc->nexthdrlen bytes.  A frame
that carries only an IPv6 header, or that keeps its transport header in
a fragment, therefore has the callback read past the end of the linear
area, and the pull that follows is charged against bytes that do not
hold a transport header.  Measured with dynamic debug on a 40-byte IPv6
frame whose nexthdr is UDP and which carries no UDP header at all:
udp_compress() runs, logs "UDP header: can't compress", and encodes the
source port, destination port and checksum that it read past the end of
the frame.  The IPHC header for that frame is 41 bytes instead of the 35
bytes the inline nexthdr encoding needs.

The callback also trusts skb->transport_header:
lowpan_nhc_do_compression() only sets it when it equals the network
header.  AF_PACKET can already set it through PACKET_VNET_HDR with a
csum_start near the end of the frame, so checking only the network
offset lets udp_compress() read past the linear area.

Validate the IPv6 header with pskb_may_pull() before it is parsed, and
in lowpan_nhc_check_compression() require the transport header to be in
the linear area.  Both checks are relative to the network header, not to
skb->data: lowpan devices reserve hard_header_len bytes, so an AF_PACKET
SOCK_RAW frame reaches compression with a non-zero network offset.  Drop
that link header after validating the IPv6 header, so the pulls removing
the IPv6 and transport headers start at the network header instead of
removing the link header.  If the transport header is not linear, fall
back to the inline nexthdr encoding, which needs no transport bytes.
Check linearity with skb_headlen() instead of calling pskb_may_pull()
after hdr was taken: a pull there can move skb->head and leave hdr
dangling.  Set the transport header to the position directly after the
IPv6 header before calling the compress callback; that is the position
lowpan_nhc_check_compression() validated.

Both callers ignored the result, so a frame that failed compression was
still transmitted.  Propagate the error from the ieee802154 transmit path
and from the Bluetooth setup_header() path, and validate the IPv6 header
in the Bluetooth path before it dereferences it.  The ieee802154 caller
also subtracts the link header from the datagram size it reports before
compression, so the fragment header size and offsets describe the IPv6
datagram.  On the Bluetooth side this also means a frame that fails
compression is now dropped instead of being sent unmodified, which is
the intended behaviour but a change from before.

Fixes: 44331fe2aa0d ("IEEE802.15.4: 6LoWPAN basic support")
Fixes: 3bd5b958c2a2 ("6LoWPAN: UDP header compression")
Fixes: 8df8c56a5abc ("6lowpan: Moving generic compression code into 6lowpan_iphc.c")
Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices")
Fixes: 36b3dd250dde ("Bluetooth: 6lowpan: Ensure header compression does not corrupt IPv6 header")
Fixes: 187625e18498 ("ieee802154: 6lowpan: remove tx full-size calc workaround")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Assisted-by: LLM
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
Reviewed-by: Ren Wei <weir@nebusec.ai>
---
 net/6lowpan/iphc.c          | 12 ++++++++++++
 net/6lowpan/nhc.c           | 21 ++++++++++++++++-----
 net/bluetooth/6lowpan.c     |  8 +++++++-
 net/ieee802154/6lowpan/tx.c | 11 +++++++++--
 4 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/net/6lowpan/iphc.c b/net/6lowpan/iphc.c
index 37eaff3f7b694..861e33574c7f7 100644
--- a/net/6lowpan/iphc.c
+++ b/net/6lowpan/iphc.c
@@ -1135,11 +1135,23 @@ int lowpan_header_compress(struct sk_buff *skb, const struct net_device *dev,
 	struct ipv6hdr *hdr;
 	u8 head[LOWPAN_IPHC_MAX_HC_BUF_LEN] = {};
 	struct lowpan_iphc_ctx *dci, *sci, dci_entry, sci_entry;
+	int network_offset = skb_network_offset(skb);
 	int ret, ipv6_daddr_type, ipv6_saddr_type;
 
 	if (skb->protocol != htons(ETH_P_IPV6))
 		return -EINVAL;
 
+	/* The IPHC encoder reads the whole IPv6 header. */
+	if (network_offset < 0 ||
+	    !pskb_may_pull(skb, network_offset + sizeof(struct ipv6hdr)))
+		return -EINVAL;
+
+	/* AF_PACKET SOCK_RAW leaves a link header ahead of the network
+	 * header.  Drop it so the pulls below start at the IPv6 header.
+	 */
+	if (network_offset)
+		skb_pull(skb, network_offset);
+
 	hdr = ipv6_hdr(skb);
 	hc_ptr = head + 2;
 
diff --git a/net/6lowpan/nhc.c b/net/6lowpan/nhc.c
index a4dde85664f2f..ddf5e3b1f1010 100644
--- a/net/6lowpan/nhc.c
+++ b/net/6lowpan/nhc.c
@@ -47,7 +47,16 @@ int lowpan_nhc_check_compression(struct sk_buff *skb,
 	spin_lock_bh(&lowpan_nhc_lock);
 
 	nhc = lowpan_nexthdr_nhcs[hdr->nexthdr];
-	if (!(nhc && nhc->compress))
+	/*
+	 * The compress callback reads the transport header at
+	 * skb_network_offset(skb) + sizeof(struct ipv6hdr), and the
+	 * transport header plus IPv6 header are pulled afterwards, so those
+	 * bytes need to be in the linear area.  Fall back to the inline
+	 * nexthdr encoding otherwise.
+	 */
+	if (!(nhc && nhc->compress) ||
+	    skb_headlen(skb) < skb_network_offset(skb) +
+			       sizeof(struct ipv6hdr) + nhc->nexthdrlen)
 		ret = -ENOENT;
 
 	spin_unlock_bh(&lowpan_nhc_lock);
@@ -79,11 +88,13 @@ int lowpan_nhc_do_compression(struct sk_buff *skb, const struct ipv6hdr *hdr,
 		goto out;
 	}
 
-	/* In the case of RAW sockets the transport header is not set by
-	 * the ip6 stack so we must set it ourselves
+	/* The NHC header directly follows the IPv6 header.  Normalize the
+	 * transport header here so the callback reads the bytes checked by
+	 * lowpan_nhc_check_compression(), not an AF_PACKET PACKET_VNET_HDR
+	 * supplied value.
 	 */
-	if (skb->transport_header == skb->network_header)
-		skb_set_transport_header(skb, sizeof(struct ipv6hdr));
+	skb_set_transport_header(skb, skb_network_offset(skb) +
+				      sizeof(struct ipv6hdr));
 
 	ret = nhc->compress(skb, hc_ptr);
 	if (ret < 0)
diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 68ca2f49dadc9..d668fc3e1b0cc 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -389,6 +389,10 @@ static int setup_header(struct sk_buff *skb, struct net_device *netdev,
 	u8 *daddr;
 	int err, status = 0;
 
+	if (skb_network_offset(skb) < 0 ||
+	    !pskb_may_pull(skb, skb_network_offset(skb) + sizeof(*hdr)))
+		return -EINVAL;
+
 	hdr = ipv6_hdr(skb);
 
 	dev = lowpan_btle_dev(netdev);
@@ -420,7 +424,9 @@ static int setup_header(struct sk_buff *skb, struct net_device *netdev,
 		status = 1;
 	}
 
-	lowpan_header_compress(skb, netdev, daddr, dev->netdev->dev_addr);
+	err = lowpan_header_compress(skb, netdev, daddr, dev->netdev->dev_addr);
+	if (err)
+		return err;
 
 	err = dev_hard_header(skb, netdev, ETH_P_IPV6, NULL, NULL, 0);
 	if (err < 0)
diff --git a/net/ieee802154/6lowpan/tx.c b/net/ieee802154/6lowpan/tx.c
index d346e906e41e2..94f80e40c8852 100644
--- a/net/ieee802154/6lowpan/tx.c
+++ b/net/ieee802154/6lowpan/tx.c
@@ -226,12 +226,19 @@ static int lowpan_header(struct sk_buff *skb, struct net_device *ldev,
 {
 	struct wpan_dev *wpan_dev = lowpan_802154_dev(ldev)->wdev->ieee802154_ptr;
 	struct ieee802154_mac_cb *cb = mac_cb_init(skb);
+	int network_offset = skb_network_offset(skb);
 	struct lowpan_addr_info info;
+	int err;
+
+	if (network_offset < 0 || (unsigned int)network_offset > skb->len)
+		return -EINVAL;
 
 	memcpy(&info, lowpan_skb_priv(skb), sizeof(info));
 
-	*dgram_size = skb->len;
-	lowpan_header_compress(skb, ldev, &info.daddr, &info.saddr);
+	*dgram_size = skb->len - network_offset;
+	err = lowpan_header_compress(skb, ldev, &info.daddr, &info.saddr);
+	if (err)
+		return err;
 	/* dgram_offset = (saved bytes after compression) + lowpan header len */
 	*dgram_offset = (*dgram_size - skb->len) + skb_network_header_len(skb);
 
-- 
2.56.1

