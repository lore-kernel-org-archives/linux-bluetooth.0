Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921028;
	b=b3enmcL+fYJErxsv/1x2JxgDZgbEe/E1wpCf/kO6+w+E7INAhP29KTw2DduTajObkcco
	 3/UgwiF7LCH1RVLoufTZUZm0mnoweVEjUhF9qVRBnRkL+Cu27y0OQZBSxTUilT7vNsM3K
	 mmKcPFm6RjbpCOIqp2e4DJHbFuRFceBrOkfKERBJr/hmM68ISlHNKys3zssEo9ba+LIvK
	 tHgGg9P4YnQiSHURmUuScWP+vvpMs8yW0sWFp0tznetpp5xPCSGn08ktBZ6mTt3WXp0Oz
	 enA7z158B01sjZvjfk2oVJ7uxxOnqeEN8TR1M/0/YWGcxu+my4L5CCOPNkfS2kCjlUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921028;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4ozu5Akfbo1Mzi9P1Tc7Hhp3tVkO/arhMyKHEQtSRwU=;
	b=XV08w/aLOzGJIBFe3v8rvzWiu5e7rTfGsuhnzVEwg5PKZmMLOrgNC9iliOA8e6PjrWR/
	 pH0V03mdxgT/2runZqUWd+MlQnzMPa9N5kQ5M/2+0KXsS7aEla6KX/40CznK9n8XzZ3BX
	 tpnVOVS2u+k8zmqHSv4Xnz68V0XOAvq9DXdqJYLH3R23lB/UuXniwZ96cAPqgv/dcA1SK
	 XvbDXgg1EEZkqRbC39c6DbgRb+h3nzoTJWfiLSPLCpFv8PweX6I0VFoWC8jT68yxfVa6A
	 D7SjleIuQhXIuSAkETjpWYeNiNYxvI/Ii1eIVf4GiGU+C2k5hK3FTqUd7DrxJoYMfgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bHddpePk;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79393606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79393606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bHddpePk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=4o
	zu5Akfbo1Mzi9P1Tc7Hhp3tVkO/arhMyKHEQtSRwU=; b=bHddpePkWITJqn5z+R
	yhuVkHCfOX4Hl6MJf4Sv0cKxSypsSutCswm9Dssq29SUHU/nF5rPCYvnNHhdXfnq
	qO6emlKNUbwTI1YLI73HwiO5YUk2akyKrgzinFeZO+AV/6Jq5gntljrq7Yi9pvKh
	ZUZRdQSuXNQi1mQv2MVLovdgY=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wAn7876GCprl3zUQA--.61611S2;
	Tue, 22 Dec 2026 14:30:18 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com
Subject: [PATCH] Bluetooth: rfcomm: enforce socket receive memory limit
Date: Tue, 22 Dec 2026 06:30:18 +0000
Message-Id: <20261222063018.1681677-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wAn7876GCprl3zUQA--.61611S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFW7uw1kKr43KF18tw15twb_yoW8WF4fpa
	yDt3WrWF4kArn5JrZ7tF4xJrWrZ34kuF1akFWkuw15ZF93Jw48Ja4xKFWUXF47CrWDC3y2
	vF4jga1kury7XrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UpE_iUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hqpt2sqGPoQVAAA3R

Bluetooth: rfcomm: enforce the socket receive memory limit

rfcomm_sk_data_ready() accounts and queues every received frame before it
throttles the DLC. A connected peer that keeps sending after flow control is
asserted can grow the socket receive queue beyond sk_rcvbuf.

Reserve the receive-memory charge before queueing the skb. Drop a frame that
would exceed the limit and throttle the DLC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: Full x86-64 bzImage build of the final patch; QEMU HCI-emulator
        flood and both normal read controls; final receive accounting stayed
        at SO_RCVBUF; git apply --check; strict checkpatch.pl.
Reproducer: The HCI test source and baseline/patched logs are available to
        maintainers on request.
Patch summary:
https://gist.github.com/shaos26/a6330751664156d6710e69e55733bb6d

 net/bluetooth/rfcomm/sock.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/rfcomm/sock.c b/net/bluetooth/rfcomm/sock.c
index 2f43c75350350..2dc41a79fd185 100644
--- a/net/bluetooth/rfcomm/sock.c
+++ b/net/bluetooth/rfcomm/sock.c
@@ -54,7 +54,13 @@ static void rfcomm_sk_data_ready(struct rfcomm_dlc *d, struct sk_buff *skb)
 		return;
 	}
 
-	atomic_add(skb->len, &sk->sk_rmem_alloc);
+	if (atomic_add_return(skb->len, &sk->sk_rmem_alloc) > READ_ONCE(sk->sk_rcvbuf)) {
+		atomic_sub(skb->len, &sk->sk_rmem_alloc);
+		rfcomm_dlc_throttle(d);
+		kfree_skb(skb);
+		return;
+	}
+
 	skb_queue_tail(&sk->sk_receive_queue, skb);
 	sk->sk_data_ready(sk);
 

