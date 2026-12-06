Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796589733;
	b=MKaQNtsaSQpW6ckjFhxRTnxRui54sfU2utZPcUhYiYDgDBLQywm3+FVWuEk6jvAkFwfS
	 8IuaKR477xIZ7E5wVdfH2RYWh8tLX2q2qoNT63Iznwch8PmYWljKJuIPTcKhZFZPBpd3k
	 ECrxxtElUpBEH5Sh0zCKNINv/Dgbjsw5zEWBMVKdxx5qLVrBAVQm+h5J8c5hRNPZ8HiKb
	 JevBkcQFQ5L/RNseq/lUw2+hqGKewpa90WRi/pJYU1uml8Rlrqw1ygmy7VIRFTdohMTH6
	 uA+WEq1xwrMq+r+eiN4z8zfWt6Jr4rUJlGOcr5SU916gdEPb7ASKJSYJy1SravgGtRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589733;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r/oSL9zBb2gDJypX6UDzj4O0ZtewLS8trxJZSQFbWm4=;
	b=PJTQ+ZbDDzgXSnTotC7f7fhU/tzmNGNxSmIU4lbj0Szn1tlIg1hKjRTfVulAcjYvjvTU
	 +J7gMhuw8vDgSkLzWFsHS4iF/hq1cNXebKhnxb0+ZkK93qhL/Y2hs/QdHTBI3caEoTwOS
	 HfIe2c2/GFmx8/ldJOlDp+WNb7V0KmIZAmHaUtGy4LSxKgWi8ZZOe87o6mkkzOt87IzDc
	 fte9st68wZiC60wp32a0S9j7aZD4PhEzYTr1rZLXZwhrL1i89B+SIgxegYe5IYdSz0Sl1
	 NPC8vpTZV4ZV++qaQ9/xYwBc2BkQ9B2zoRRDCzXorDtAbDea35IHU87L1XKJlKpGIRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkEiJxK4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7156606A31F;
	Sun,  6 Dec 2026 20:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkEiJxK4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796589733;
	b=vvabUYmvxB4BRvykdn1Od+G3sg6NXs6XGm0O8RmExCSh03bdHabrWYICtQqTL6EACKkd
	 o2o5ZfV29YU8WONm7j5XWFCK7o1sIRl/jEcFpntpvtltzQs3imuWWOZaHz+PrvPnz0+Ix
	 Y2myiWR3qgohAtvuQ8CDHR4VJQF+wa/qsaAPgp5A/O9I2EoIvbgwZO3EgYQdxKHZjTqht
	 g83Vp9frBNTDRRCR/1BavrmIC2cyl14wd6MxNUc7PlAFRPnU4jdKe/ALpc15tMftYN0cP
	 JMg9TqfCRD92VYehYBaUD9mFALxcnbLVfU92UIM7P6+dZqtsqWFrsR1YPyN+WEM3bgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796589733;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r/oSL9zBb2gDJypX6UDzj4O0ZtewLS8trxJZSQFbWm4=;
	b=iMF7kM0bOtxSnVpzDINYvAp466bGWnpblQnighf4jucB7GPne1fY5WRXdeZRijXKdCJ+
	 1LbCYLj2rXaQfLZDgnlXcVZW+1L5M4H/2J+LxpaE29OdHy9C6OvSdCPJV+B4qP1WPBK0M
	 GC/EU4OEqNwYlSSwAySo02L8Xc6J4m+pNwsQxYNqg6pMEjEIHVQ/pPUJ76vegl0T/alNh
	 ZBcBL2krzOSOhkYDHzRjYg9DHbLfFV4Nu/tphJ8V/y6/ZH5T5BkW8QIFi7iU2xJQs/CWA
	 gCP2Ho/IPIePwLH8UvO4rEXgKK4GtNPIM2Wc9T2NJy3TqKhOZWaT/z/IsGNhAfjJA8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1492E1F0092B;
	Sun,  6 Dec 2026 20:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589733;
	bh=r/oSL9zBb2gDJypX6UDzj4O0ZtewLS8trxJZSQFbWm4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TkEiJxK4kKd8EubxjB09N82VmwRNYCu4jRoKqX/XMyZNAZGorys8rA5g6hJiGsUNd
	 bcDNSRiNhavOGBxHKtV9CPVC1gV8KL2IWp3cGH/B2Yg/fQ6U1/8peGhJ6You802haB
	 vnlNm9I2hBX24WmyIPRiiVcFix9HSVTX3ZL7+Rg55Ymd2djf+HYbUe3iqR1jpya879
	 nQ4y6SkRxjNjyNKMIZLy/o6cbuHbTiT+3ZnC81KxdJA8hMMNXcopFGo5j+cuJF8zuN
	 uwf7v4HauuNj4lqZisiuG9cTcRaJegO18Sl8/fOIR4xi5NdGH5FAhrWc8g4s/LhJDh
	 PbB4AxUQF+fLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85A5150930;
	Sun,  6 Dec 2026 20:42:12 +0000 (UTC)
From: Andrea Mastellone via B4 Relay <devnull+artu72.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 21:42:12 +0100
Subject: [PATCH] Bluetooth: L2CAP: Accept LE Flow Control Credit with
 identifier 0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-l2cap-le-credits-ident0-v1-1-d63fb9b98ee0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCMBAF0KsMf92BJNpachVxEZKvDpRYklKE0
 rsLvgO8A53N2BHlQONu3T4VUfwgyO9UX1QriILgwuSDm3QJOa26UHNjsa2rFdbN6XwdL3TjfPM
 5YRCsjU/7/uf74zx/GSCGJGkAAAA=
X-Change-ID: 20261206-l2cap-le-credits-ident0-8453e05871ca
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Andrea Mastellone <artu72@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796589732; l=2679;
 i=artu72@gmail.com; s=20261206; h=from:subject:message-id;
 bh=ekH8FAYttxN2Hr2DoWHgJ7o5FGAjj2YuMVFhMXcXbF4=;
 b=/0F5bdXnX1hZGgqt38XRgTB/VbLTWGHX8WdVfmvAYk8XqkvvorsxoO2nNj5IXJjClGOR/fVyE
 BRNQJYsicDFDcu81FnP86JxVddZa8JJT0xp2zJ7e8wrqRQhzLdhHZfn
X-Developer-Key: i=artu72@gmail.com; a=ed25519;
 pk=jWLAt9/65Fgvz8ecvhTzVp77J6wfTvGJvODuF5MRSTo=
X-Endpoint-Received: by B4 Relay for artu72@gmail.com/20261206 with
 auth_id=1772
X-Original-From: Andrea Mastellone <artu72@gmail.com>
Reply-To: artu72@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrea Mastellone <artu72@gmail.com>

Some devices let the identifier of their LE signalling commands wrap
from 0xff to 0x00. Cochlear Nucleus 7 and Nucleus 8 sound processors
do so while streaming over ASHA: they return credits with an LE Flow
Control Credit packet (2 credits every 40 ms), so one packet in 256,
about every 10 seconds, has identifier 0x00.

l2cap_le_sig_channel() drops any command with identifier 0x00 as
corrupted. For LE Flow Control Credit this silently loses the credits:
the host sends fewer packets than the device expects, and after a few
lost packets tx_credits stays at 0, the channel is suspended for good
and send() returns -EAGAIN while the device believes it has granted
credits. The audio stream stalls within minutes.

Identifier 0x00 is not valid, but LE Flow Control Credit has no
response, so the identifier is not needed to process it. The Android
Bluetooth stack does not check the identifier of LE signalling commands
at all, which is why these devices work with phones.

Accept identifier 0x00 for L2CAP_LE_CREDITS only; other commands are
still dropped.

Tested with an Intel AX210 streaming to both processors. On 7.3.6,
every credit packet that the kernel did not apply (17 of 4231 and 19
of 4842, traced with bpftrace) had identifier 0x00, and a channel
stalled after a lost packet. With this patch on 7.3.7, all 8178 and
8160 credit packets of a 5 minute stream were applied, including 31
and 30 with identifier 0x00, and no stall occurred.

Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
Signed-off-by: Andrea Mastellone <artu72@gmail.com>
---
 net/bluetooth/l2cap_core.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index edbfb775a..8782ae0dc 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -6214,7 +6214,13 @@ static inline void l2cap_le_sig_channel(struct l2cap_conn *conn,
 
 	BT_DBG("code 0x%2.2x len %d id 0x%2.2x", cmd->code, len, cmd->ident);
 
-	if (len != skb->len || !cmd->ident) {
+	/* Identifier 0x00 is invalid, but some devices let their identifier
+	 * counter wrap to it. LE Flow Control Credit has no response, so the
+	 * identifier is not needed to process it, and dropping the packet
+	 * loses the credits, which eventually stalls the channel.
+	 */
+	if (len != skb->len ||
+	    (!cmd->ident && cmd->code != L2CAP_LE_CREDITS)) {
 		BT_DBG("corrupted command");
 		goto drop;
 	}

---
base-commit: 2892a50b803affec7150e401867f729e9ae17169
change-id: 20261206-l2cap-le-credits-ident0-8453e05871ca

Best regards,
-- 
Andrea Mastellone <artu72@gmail.com>


