Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138940;
	b=rQdI2VxNGhh4zt+4BKoajbSDuA7YH/r6+Yif8Csvsoz05Tjxrt4TvYbTaWXl7SPFqGRH
	 N1KR3tCTv6bBULRGMhfQZ6gpqZcORSEOFd+gsaD1Fjcl1/1A2N5Fro7ClmqXpS38Ryv3F
	 m8dtp4eb80yzUlz1X+ddnJFa3Hq8pwQ+B52dOivJtTK4U7Qj4SGVesMaUnKP1mrsNFuu+
	 4dXq1xpbLYVbuGCRsZLyDgSGHMBMRTgbc/qhjN56bemRcvHW3I5o8Y8L5UgeD/HWy9DMr
	 7rQt9H4+9q+t2s7fcSag1RwFIeugMUpvN/HytI2hxRaRpJm0FUwWQEo4ki336vX461w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L5tjv9VU2hacDlDBoFJ1PLzdJZEqvMszYVVd3xk24Zw=;
	b=BcQv9FMSDPtFacyHjXsX9z3iB28ux9igRIEhv2X/aeF3E6R83FllOmUJwTAi4hM4Uhu8
	 JBLe6ronrW4JV85w1lqGN7wrgfK2AH6peuDT/N8YOnRLJ5arQpyKpjSOW3C5hFMALXNt5
	 eXoCGBC5g58SimIXe4khs+qDS9ksKXMdz3lPvJpatr23GogrEn+C32ZdHJ7MOAp0y6AIA
	 B7x/jGlZcX2n2qjLXccEhWc5B2DNPnqXvfcVQJZWkBfm8Bf7juqAnIfGMnUxDJK3KKS2H
	 paAELnfp3GRgbJonkpWpvNAcTy6isVwe7FuUSqRhXawnN1aHCEgeQzFBZlLd38b8QHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRQDW3F7;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1709D606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1709D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRQDW3F7
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99075306daaso5889309241.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138939; x=1796743739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L5tjv9VU2hacDlDBoFJ1PLzdJZEqvMszYVVd3xk24Zw=;
        b=TRQDW3F795GJhESY6+mURfKtg5KmItVeZTII+eTZyNicyiwI6qqiyeC0nYZuTbUpRq
         494+QyOaVFDIS9OGGMj405IJanQ1flWqkIvMnlZvZyaTuJ08xfu5o3ToGawco+7rBaMU
         TBSFYgC4t3BQoK/XpNJnTemRql1DQljmCbKvypgbw34I5FOl34Mfwzd8npEFiX4wb9vp
         K2E0CbXfaSO2vIEfYuQrpklNRWhOQJtCZ1g1UUGV2dhkkCb7A8QMYcYP9mwAI9Tk0S7v
         /eY9NNEQ4memrGCQO9uQtFdkJs89BkWzUSEUSe5cXS+AyHrOD5f+on/XyhEVAmU53x1h
         G9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138939; x=1796743739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L5tjv9VU2hacDlDBoFJ1PLzdJZEqvMszYVVd3xk24Zw=;
        b=U0wCTXV0TyDlTeNs9+RtP2EdY7Z5RQnxkP106f7Q0DPTkjxEUbkIF1B3I/z70e7oIq
         qalKIkqNI+kY20sC8orMWGzl+j3wPSgEgcPJbr0fX9Wi4DMuwyKPF3naI/8pK6VKqY2J
         lxMQxB8fjjlBnArHn4pKt04ow8ics/VmW90Qto9hq8PvzeWfMtu35YnzovcPUyQMm28B
         /VHRxqceg2nOeCEe0OkUTlCKCkyVIMInGbpB41Gq7HpNPk8rmRKt9E13m4rNbXU9Hq1f
         c4ol8Bg+QIXY27MGoSd8V4y02kogbZxQq98MoBoq434EmPnHsvwUqlSprgD7JhWsrArS
         B5UA==
X-Gm-Message-State: APuU4Z/45kmiRJb4pXzbDdgXkKJV5WovJOtjifv1NzU7scsUO67khsuK
	BX/NuYEJPQLTx/4scsneMCiIcYRwjPxIZRKXLFiXq/R0IO1Jclp5pK/JWlpkGvV/KSg=
X-Gm-Gg: AZFdTZd34XxKTxxzLHsh700XEC2O0jhoNJgwDVucRsu0Utx1k7ttlZTSzGQkXLjW++5
	HZj2dUIx4W35Gz3gmVDcEdTMU/JoETV+WNNoDr2LyqsrZKkhQqVgjsu6JDce+UCitMfD4l7PURt
	/qR+VD2J+11+5MXbq8o74zSF3vNQGdzNApC7O0dnrAl7hZeo+uOzcZ4yglTRffEcEXucIuxx7Jy
	D62Zlj2N2S0r6J6YCQ4K3Zz9xAiLdJLdu3xEfJUZ1s2+wSkFI8GG3nVhgn/6tj2rMZFf7KQEVAx
	anZeuHCZZ+rP2m6DKmW1TSS/CpeSnSmg/a52r1oHdTfegkEjRHHwyA9OrgJKFX40WeYG1uJF62X
	PNPXh9lsDtD69AFN1n5L0frjOztgfQatU5qIse9kKO8wVASj8UcBsk1fTgq2Ly4HYRrngjV+PtR
	AaeHU8VV/Fw3eOHn94jRotngkaaoZpe+Y1iKc1QSFYu0jljlDY/lEhFlBQcBeanQ8rIssQqIdNu
	zYzMP7x7XSekDKacQlwU6Oz71pvS5kZDNspfOBPO8Luc8NP05PPomJ5y+tJLiCkyXMeqHABaI07
	ly78hidgyU+k4BaQ5nHwkuuUUbXN+yi4VL0opxPEzodSFMSi5COAOiPSBCXQBjm3T946mIhkiq4
	keJO64+HCI146ham95yonqzer41RzaEajOiLUy0SMP4w/PzbQW71mhvsTuUD6gViX1Rlp73DEkf
	YHFic=
X-Received: by 2002:a05:6122:d0e:b0:5ea:9843:fc3e with SMTP id 71dfb90a1353d-5ee8afa168fmr25741274e0c.19.1796138938788;
        Tue, 01 Dec 2026 07:28:58 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6df8a29csm37603297241.5.2026.12.01.07.28.58
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:28:58 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v11 4/6] Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted
Date: Tue,  1 Dec 2026 10:28:51 -0500
Message-ID: <20261201152853.1118148-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201152853.1118148-1-luiz.dentz@gmail.com>
References: <20261201152853.1118148-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

When a socket without an owner is closed while its channel is still
around, l2cap_sock_kill() doesn't kill it since it is not flagged
SOCK_ZAPPED yet, which only chan->ops->teardown() does. This happens
with deferred Enhanced Credit Based channels refused while other
channels of the same request are still waiting to be authorized, either
by userspace releasing the socket or, for the ones never accepted, by
the listener being closed.

The channels that are deleted by something else afterwards, like
l2cap_ecred_rsp_defer() does once it sends the response that includes
them, don't call chan->ops->close() either, so nobody kills the
orphaned socket anymore and it is leaked along with the references it
holds.

Fix this by calling l2cap_sock_kill() from l2cap_sock_teardown_cb()
once the socket is flagged SOCK_ZAPPED, which only kills it if it has
no owner. The ones closing the channel afterwards do nothing since the
socket is no longer linked to it. Like the rest of
l2cap_sock_teardown_cb(), the socket is locked with the nesting level
of the channel, since it may be called with a sibling channel locked,
e.g. by the response of an Enhanced Credit Based request.

Fixes: 9aa9d9473f15 ("Bluetooth: L2CAP: Fix responding with wrong PDU type")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/l2cap_sock.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index c1603495aab3..d581824ad10f 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1389,7 +1389,7 @@ static void l2cap_sock_put_chan(struct sock *sk)
 /* Kill socket (only if zapped and orphan)
  * Must be called on unlocked socket, with l2cap channel lock.
  */
-static void l2cap_sock_kill(struct sock *sk)
+static void __l2cap_sock_kill(struct sock *sk, int subclass)
 {
 	if (!sock_flag(sk, SOCK_ZAPPED) || sk->sk_socket)
 		return;
@@ -1399,7 +1399,7 @@ static void l2cap_sock_kill(struct sock *sk)
 	/* Take lock to synchronize against access without owning sk->sk_socket,
 	 * eg. in l2cap_sock_cleanup_listen(). proto_ops etc. don't need lock.
 	 */
-	lock_sock(sk);
+	lock_sock_nested(sk, subclass);
 	l2cap_sock_put_chan(sk);
 	release_sock(sk);
 
@@ -1408,6 +1408,11 @@ static void l2cap_sock_kill(struct sock *sk)
 	sock_put(sk);
 }
 
+static void l2cap_sock_kill(struct sock *sk)
+{
+	__l2cap_sock_kill(sk, 0);
+}
+
 static int __l2cap_wait_ack(struct sock *sk, struct l2cap_chan *chan)
 {
 	DECLARE_WAITQUEUE(wait, current);
@@ -1802,6 +1807,20 @@ static void l2cap_sock_teardown_cb(struct l2cap_chan *chan, int err)
 	/* Only zap after cleanup to avoid use after free race */
 	sock_set_flag(sk, SOCK_ZAPPED);
 
+	/* A socket without an owner, either because it was released while the
+	 * channel was still around or because it was never accepted, can't be
+	 * killed before it is zapped, and nobody else will once the channel is
+	 * deleted by something else, e.g. the response of a request that
+	 * included it, so do it now. l2cap_sock_kill() does nothing if the
+	 * socket still has an owner, and the ones that close the channel
+	 * afterwards do nothing either since the socket is no longer linked
+	 * to it.
+	 *
+	 * Like above, the socket is locked with the nesting level of the
+	 * channel since this may be called with a sibling channel locked,
+	 * e.g. by the response of an Enhanced Credit Based request.
+	 */
+	__l2cap_sock_kill(sk, atomic_read(&chan->nesting));
 }
 
 static void l2cap_sock_state_change_cb(struct l2cap_chan *chan, int state,
-- 
2.56.0

