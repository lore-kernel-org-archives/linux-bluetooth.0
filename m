Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798418275;
	b=M7Ay/Evvkf7rIAuHgvjcspwevLNzoa5I/ZpxrTCitfbJvngvoZ8HtQnKfxQPQFzFRWK1
	 47NoxMAYjSFHUjEXmGPsKxeuhsWQs8bWPiy+4PykPLXhaJW4erRYUi2OIqMRfQZkoMJas
	 d5Qz5qHBsvn7ReBul4dcAmhCudhNtf/V9PeIUW7p5EJwi0n6Lwmhwfsuua/r1BFrshvll
	 TioBEt8tXxIC3luzzLToCGB+GKw/fhmRKKFzoKJJZccR1FqZazF5x8OWs81V5eIw/gKk+
	 99O0qRBtcofgrWntLni8fOvR4jovm9SMsWENvaSPkZaP0UaiCv/oqCmLfAT1Te4ZH0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798418275;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sy36/ZtNfMko0UbjN+pqS0HISRmspmBuKw+bX1BDKDo=;
	b=A1ycwK4yttPzJmUVsyleGjaxIggt0J/HuvF3lXfr8InFHkB46LIMOW1TwlbcHPngUjrY
	 KCa2zwfgvwjQTZshVGqUPw2bs6rlpQq6SZsASNZuQuTqVMObDxOcZ3XPgkyeBBAqI/bQo
	 emmkQjvuQTLl9h79vtoUWUnyzKBW+2G3QDzM0bYMM0uaIsmSAW1K00qT5m1CnHcz1idOA
	 Hxyn0+y1j2/TQnofaKECcOiqhaMX8fI+X+XPRiv4OL2axs9vrFrFu9s3kvNnQ1j0yoLFx
	 JKyguNvvVo3Ss8cLYh03dn0APTRZs8tG/kc5stp04ANxY9UZ6ILkoknbYaTb7++5kLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgu8IpaO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC467606A31F;
	Mon, 28 Dec 2026 00:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgu8IpaO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798418275;
	b=rOKDrmkAfovfEP8WE7ctu9xJSJ3EyI78wfDopOuoEdYn40eRLtbwl0JKypSNwtc5CtGK
	 LwbSY6EdaKR/TgpHBVPma/u63M9XYs59cg+LsFb/Xvze/NgUq6s3U7/nYwa2ChBESQOJJ
	 ZlPl6EtcL/xt405TcC8dKjSxBCEljQk13lNVQjOqUPM/fr+HxQbAVFmyyi5fp0eKDwyIr
	 s+DysTtoU9y09KqjHTn5gx7Xz7twU547+ql1afl0j8XOaTFVpdKYbcwxMj/TdYLUl8+Dj
	 wJMwkgurJ2BmLCYUQE14tmivL3PO4N88V5s/yXjijMcV7/nHzBu7WKx44Z8cIg+PMSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798418275;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sy36/ZtNfMko0UbjN+pqS0HISRmspmBuKw+bX1BDKDo=;
	b=DlPmt7lXfnsbbVzPnAZulwLWy/3+CvW5XCXeZTtpL/fX/Q+dBfu9WPOUQrKnD5Y7erR5
	 EZoOsvE5LWfNUtMXyBOs7hzU7oTAFoa9QAAg7Sz+mzNadSVjL9ddKSYzCBFy9qn6F/QPo
	 5kSHJ0dLVgLtfwWkGyV1VrISD4cWb2iNqdsk3j7dWwjoxDvClDy6cw7LFREpwI88EokLY
	 DTTkBuFvbg9hrF2HT1z579h/BjCxCUxzBJGJKfmTgYqK7Vh+yi/umV2TEFiGzi0NTPxN+
	 QWQaf8fM6/FGyz8QaoRN7wkV51VA+QQR9OtQ0z2ctuf57x8heQakvIASP+tECjkp8zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 308EC1F000DB;
	Mon, 28 Dec 2026 00:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798418275;
	bh=Sy36/ZtNfMko0UbjN+pqS0HISRmspmBuKw+bX1BDKDo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jgu8IpaO/SRhRCIU+yVFXoSgmB8G7+N9yUhj3xQmkzm/dISkElHD6thAza8KG86yf
	 s6K0xDioKcMlQYAoiv5noaSSv3K8lfwZvIU1fEvHmIyJJiAu19khgU2uvc1pUIL4G0
	 Q557xgk8XOv+ib5PhgaeRR89dVdQ3rI2htUkt54naslqSk8WuwpzjGLEgx/Uo4I36c
	 qJuYqlD+Aj20r9M+5FKZlFWZ91tmJ+mBrl1OBZK5/GYnnfBCte/DV0C3KBVVLW/ibt
	 2Ms97bc4BJf/xm7Y7FsX2idAU93IyR2sjz4AoltkBkohDQRTffslAuf/QC95+MnYUW
	 B3Rfx3ZVvnRuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B64CC58216;
	Mon, 28 Dec 2026 00:37:54 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 19:37:56 -0500
Subject: [PATCH bluetooth-next 1/3] Bluetooth: L2CAP: Fix use-after-free
 when data arrives during disconnect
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
Message-Id: <20261227-bluetooth-l2cap-reassembly-v1-1-d57f96131c07@gmail.com>
References: <20261227-bluetooth-l2cap-reassembly-v1-0-d57f96131c07@gmail.com>
In-Reply-To: <20261227-bluetooth-l2cap-reassembly-v1-0-d57f96131c07@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>, stable@vger.kernel.org, 
 Matt Cabrices <mattcabrices@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798418275; l=2251;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=a8pw2oUPFEJOF1Jqo/qv3xNg24q3MAhB7bpqgQYluZo=;
 b=zI44w0WJPqtXftePznP2zfFdNUMhZkhtse0GJGewcmMel9Tseyif89qARCY/kXCCJTDA0YJ59
 cHW5J4z8cKmBiOjwFOe7NzJNtTDCjSiq1F41JnTFtVVbD8wVF/srt/4
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com
Content-Transfer-Encoding: 7bit

From: Matt Cabrices <mattcabrices@gmail.com>

l2cap_recv_acldata() takes a reference to the l2cap_conn, drops
hci_dev_lock() and then waits for conn->lock. l2cap_conn_del() can run in
between, as hci_abort_conn_sync() calls it from the command work queue,
without waiting for the receive work. It frees conn->rx_skb and leaves the
pointer, so l2cap_recv_acldata() uses the freed packet if an incomplete
frame was pending:

  BUG: KASAN: slab-use-after-free in l2cap_recv_acldata+0xbb8/0xda8

  Allocated:
   l2cap_recv_frag
   l2cap_recv_acldata

  Freed:
   l2cap_conn_del
   l2cap_connect_cfm

Even without a pending frame, nobody would free a packet that is stored in
the connection after that.

conn->hchan is NULL once l2cap_conn_del() was called, and it is set before
anyone else can see the connection. Check it under conn->lock, like
l2cap_register_user() does, and drop the packet.

Reproduced in QEMU with a virtual controller that sends incomplete frames
and never confirms the disconnect. The window is small: KASAN only reported
it with a delay of 1 ms added before mutex_lock(). With this patch it stays
silent.

A test module can also force the order without any change to the kernel, by
holding conn->lock until both sides wait for it. Without this patch, the
freed packet is then used in 20 of 20 rounds on an MT6835 tablet, and with
it in none of 20. QEMU shows the same.

Found by Gemini 4 Neon (Google) in a review. Patch, test and changelog
written with Claude (Anthropic).

Fixes: b4f82f9ed43a ("Bluetooth: L2CAP: Fix slab-use-after-free Read in l2cap_send_cmd")
Cc: stable@vger.kernel.org
Cc: Haipeng Lin <jimmie.lin@gmail.com>
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
 net/bluetooth/l2cap_core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index c2e3327e6..5c806375f 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -8677,6 +8677,10 @@ int l2cap_recv_acldata(struct hci_dev *hdev, u16 handle,
 
 	mutex_lock(&conn->lock);
 
+	/* conn->hchan is NULL after l2cap_conn_del() was called */
+	if (!conn->hchan)
+		goto drop;
+
 	switch (flags) {
 	case ACL_START:
 	case ACL_START_NO_FLUSH:

-- 
2.98.0


