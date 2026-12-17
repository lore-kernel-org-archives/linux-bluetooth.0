Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519376;
	b=GcymgrxgGbktkj4t7IQeRKJNfV8QhA93+VlQP7kRpapB79bRKh2rpWqzH8yEheQ4wL9r
	 riQVgaaBmniFcsLF6qynAInHZK69hnsuiD1IVCTcIKH00ou0wSMno9gXG4G1VAzgRz9Qr
	 LosZSXvxgjo6mUmyKVrotn+CllHQGaioyn3Txh4o3s/ot87u/HU4zF050Nk15xdYLlGq2
	 nbEYOLJyUyOuL45qY07ynWrKGSbzNYCSkw7TwMTFWXWmangpEPt+Rmhrs3vuOUpr0B1PD
	 Pf8QkIY4AIIQ1Ueety+aR+rjZvKf7Fb6NzeDpV2l8cmfzfRGHFJu0PwlyT+bdKJ5Oag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519376;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=oMWw4LtI/RBW8P12p5XuG12rkkRChBCiD2fkVHcElSo=;
	b=RvdUKMLRXMAS6gE7XqYHUaF8PKW6v3pJIY5hu46jJHHMi0afOZqO5iWYHkbsKoBw4Or+
	 4nSoZA9ZT+nggtmDM1ArBIFfah3ugSI3gBvT4EulkRnmQgbKddaCi8JZ9jgl/WfGdLq+t
	 cTeYJ+WU1CBaTjZRrbw8yW47W+luSnLxv/Pjne2x7Waq0I33v6wfRrEbpzhB86rhNeE39
	 /1U3YK7wO1AnNb/zpqKgyIxcZiVFdqjkrmAW4pH4FNiCgfY+kJiiTfanS+O9SMfWlQgB0
	 XtDzHuRrPJZem+AnMWLoYvCinnkYGjS3qSg5kG69r043oNvIfwvPtjQJ74t9yMy1Txg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RzpMqp6h;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7CB606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RzpMqp6h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=oM
	Ww4LtI/RBW8P12p5XuG12rkkRChBCiD2fkVHcElSo=; b=RzpMqp6hkd8riMyht/
	7nM2JhScMp6nOddaKDzAUdvzY2wmI6vJab+CZwgSTreidkMUOAQgDflwfQOOwcLR
	8AczUXpbNHsQOE18WSSuXwXegqqdiMYn5lqH8aVT+lgQwDeG6QYHFoJXGY7o4pnN
	je/KQu9y2xYn7rgrS0EWox+ZM=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3fxAE+CNrChiYPg--.2463S2;
	Thu, 17 Dec 2026 22:56:05 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: [PATCH] Bluetooth: l2cap: drop empty ECRED continuations
Date: Thu, 17 Dec 2026 14:56:04 +0000
Message-Id: <20261217145604.3923439-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3fxAE+CNrChiYPg--.2463S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrW3WrWUJr17XFy7tFWDJwb_yoW8urW8pa
	95KFWfGFWUWrs3tan7tF4xJr15Jan7WF4fKF95K3W5tr95tr4Yka1Ika42qF15uw4DArWa
	vF1Yqrs8WryDCFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U78nrUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AXi8Gsj+AVJ1AAA3v

l2cap_ecred_data_rcv() appends continuation skbs to an incomplete SDU
without checking whether they contain data. Repeated empty continuation
PDUs therefore increase skb truesize without advancing the SDU length,
allowing a connected peer to consume kernel memory while receiving credits.

Drop empty continuation skbs before appending them. Also free an incomplete
SDU when its channel is deleted so the queued fragments do not outlive the
channel.

Fixes: 84084a3197a9 ("Bluetooth: Perform L2CAP SDU reassembly without copying data")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: QEMU VHCI/LE CoC baseline and candidate runs with a 20,000-frame
    credit-aware peer; valid segmented SDU controls; scripts/checkpatch.pl
    --no-tree --strict.
Reproduction material: https://gist.github.com/shaos26/e2363ccc36342a3e01e99c07f7bb00e0
Related upstream change: 76248359ac32 ("Bluetooth: L2CAP: clear the SDU
before the receive callback") fixes completed-SDU ownership. This patch handles
empty-continuation growth and incomplete-SDU cleanup on channel deletion.

net/bluetooth/l2cap_core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index da947b6..29f26ed 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -710,6 +710,12 @@ void l2cap_chan_del(struct l2cap_chan *chan, int err)
 
 	chan->ops->teardown(chan, err);
 
+	/* Free any SDU that was incomplete when the channel was closed. */
+	kfree_skb(chan->sdu);
+	chan->sdu = NULL;
+	chan->sdu_last_frag = NULL;
+	chan->sdu_len = 0;
+
 	if (!test_and_set_bit(FLAG_DEL, &chan->flags)) {
 		/* Delete from channel list */
 		list_del(&chan->list);
@@ -7292,6 +7298,12 @@ static int l2cap_ecred_data_rcv(struct l2cap_chan *chan, struct sk_buff *skb)
 		goto failed;
 	}
 
+	/* Empty continuation frames cannot advance an SDU. */
+	if (!skb->len) {
+		kfree_skb(skb);
+		return 0;
+	}
+
 	append_skb_frag(chan->sdu, skb, &chan->sdu_last_frag);
 	skb = NULL;

