Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151817;
	b=xo9EChXZYQqSpfz1bbSsr3n5U0UxuVGdPsKnjaqlKW2DtbgY9l8iGxvzJ2YM2czzA5jM
	 JJ68a/oKB0y7xj/zhsqVxYfnV3Bu9nZRz84Ogq/lrUYMawMCJRGQSbTxiUBt0+0okMyz3
	 ecbu4Z1rtmjlMLjSkGEKF5ql6MMN4zX3UaelHw43q2Ew7IUa4YwlfZKsBZdE2UipVR7Dd
	 UZ6y4Lfs6rWfugDUxGO8ULxE23m5EiCHhwcy1kJNwixHwOok4QyXIyh5GMWdVbFBWmKqw
	 E467d3fQl2AHp2gWN/BFB9EdX5y6jJHO3sQn2tAW9zoCSQPne4VFDSe0aHf9F+CtadA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=klJx3e0U3CvTinI3+BYkxo5xhTwrNjY6z/6+bO5ts2o=;
	b=jxc3Xmt42n7utlpKyJ5OO8JT1sDm6Uy57kgHXEvCIWm9xzUHNGjH0ZJIcRCSZBiFtdV0
	 3BFyeyMgal+poQWuyVvNxX5JYQX6yX65XwTm0Xwbo7ckar90uvxgNdNDrAXNOyfpj0HSB
	 j01SbHhqmU/O+VqjINTXfGsEQ39WAVMSh9o0q2f2smTEtn8CVyswL3RG3nI/fHuKz3dtL
	 Psc0dJTam6gynkP/mUJTuxgiJh+xYpmqPmr3QKrOoazQxyi0IRAaLsWJ2O2+Cbg/KxogC
	 I7hJLLbAjH0LLZBR0L0jEkcElK0Dg86mTzBSyzijJ8gYQQ3cLjOFPi7OjqVWCIDfQ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxMdxLmt;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0B6606A32A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0B6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxMdxLmt
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so1282735241.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151816; x=1796756616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=klJx3e0U3CvTinI3+BYkxo5xhTwrNjY6z/6+bO5ts2o=;
        b=JxMdxLmtjflz/jk8EZhqbUUq21IF7rJa+OjSszPnda+R23TlHy7hpoiZhtneGxZRm/
         G2FKvzQLCfw61sQ7Mjrzcq70vjxJ6Tx96O0ngf98TSopnKa5UYcq/MFDuYkb6hn07eSM
         REEsgaZW7dv6Dmt1+KIqE7Uh7HKC9zloDiru9iya5fjuntU8khIX+0bdTda99GLuboIE
         SN9JJ0IluW/nvB/BaOenN/dL/ZvahZy0C0BGFC3fGLv8kUoXUZUDVyD8QbNjQwVoNRWP
         PugaduO17YgO2LHkCsE4IoMUqwiKrvfkUnZ8RZiKipfy681rHuu5aMdtUuFaz5Zc2PXC
         pxEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151816; x=1796756616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=klJx3e0U3CvTinI3+BYkxo5xhTwrNjY6z/6+bO5ts2o=;
        b=X6zTYvn1gRRjwAXojqhWCU0pew4k4Bef083pWK59sbYdWLv+ib1yYNQd+qBDsT6xJD
         mu/XruC11jSwM/Ejjxvx0up6DASL3ByUVtmwqxtokfw52LtjJcF3qlBtANktaF0se84R
         yyEUxuNeul3g6LCezOwx9yK8vRHvKHthGC9uWueH55UOdhvzfJ1GSIoCkYTDpA32TMQ4
         hg2b4oM3utKsxjTUznq+kkSPVcp70jM73QKSCvtP+xB/hoRdqrRyK6+UnBv0ga7sNXip
         ABiPKaW24A0qrmsI/W6c1wgKFmYNWzF1iRsQCMP7Si9lKYsEGg+QWWTQQrNN2jnkcvzl
         IRjw==
X-Gm-Message-State: APuU4Z8Vgb9Cg6Xl3BvwzQ/yG2gnFIXTsNK7qO8wgHFj+CTPKfxOJLnh
	AHYlck52tvzeXIKVXWO5G0KRjiraSwOPgZusAXYi8bGp0+CjQEMaB50YftZdqy5JniQ=
X-Gm-Gg: AZFdTZegevccTjCZgvDq6qUDNBeY5OCB2/5jPJoE7YBCPpHtKiWDC4BrAWHTZm2Qco4
	6bPWPoEugKnMpquBJ7SXTUDJHrsU+/laNbrEKcAAJP4b+xhRiAVHGtwq2daJHuw2sdQKdh+2BmR
	pTpFC7Jj781KXF+VaVo+ZQXe5wI69xUN0N5aiJoBPVkyfGq7v0Bpa33msh65AX3o9OUadAH608d
	oG3cfUslVdMOOd9UCeXtHXaqCr9abQDqtr7sBcVoEEg0mHK44GfC8vEWOfzrj1xOaMBHpfGaDtH
	rQWKPwkKm4JPQ8TGt0qWHL7ZxqklZZNALaV+MY0gmue7EZ5VtruiBqa4M/Ca8S44f7yvOY3V3IR
	tINf5uECEHIiDaUmH03ViGWhBkZhjzmCLU0SQZ1nqjq8EmaX8RUp8m3yTOwX2uCBZ78XFFwUTiN
	7bhd+kBRWgBo7fJ5q/MtWNB25zGWroU4dCNAgj8QBNGXYcyV1Hrc+KGjOOTDv58RRHBulyLusza
	Nd3dGegPwd4iHeXwjTGKtGDHZUrsL71HCRd9Wb3Exw/cF7H+4HOG68OOD/WcFAg1nwsmutcq+Jj
	X5zDl1uDV0gyyNkOAz/HAtuMxBcltOjTxqVOTIXjV0WyutIPfwzbb9a29fYiGZotH4Y+YIFU18p
	R41UXkXjrGV6JELNmvLhGXFzpJy4YS5ApazZCnWG1YiOG6dB/rBa2pG8=
X-Received: by 2002:a05:6122:1b0a:b0:5ee:5b43:215c with SMTP id 71dfb90a1353d-5ee8af731a5mr25344888e0c.20.1796151815820;
        Tue, 01 Dec 2026 11:03:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6dfc0b22sm38919229241.6.2026.12.01.11.03.35
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:03:35 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v12 4/6] Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted
Date: Tue,  1 Dec 2026 14:03:23 -0500
Message-ID: <20261201190325.110874-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201190325.110874-1-luiz.dentz@gmail.com>
References: <20261201190325.110874-1-luiz.dentz@gmail.com>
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
index 9ead47ca846e..e46487bfabf8 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1393,7 +1393,7 @@ static void l2cap_sock_put_chan(struct sock *sk)
 /* Kill socket (only if zapped and orphan)
  * Must be called on unlocked socket, with l2cap channel lock.
  */
-static void l2cap_sock_kill(struct sock *sk)
+static void __l2cap_sock_kill(struct sock *sk, int subclass)
 {
 	if (!sock_flag(sk, SOCK_ZAPPED) || sk->sk_socket)
 		return;
@@ -1403,7 +1403,7 @@ static void l2cap_sock_kill(struct sock *sk)
 	/* Take lock to synchronize against access without owning sk->sk_socket,
 	 * eg. in l2cap_sock_cleanup_listen(). proto_ops etc. don't need lock.
 	 */
-	lock_sock(sk);
+	lock_sock_nested(sk, subclass);
 	l2cap_sock_put_chan(sk);
 	release_sock(sk);
 
@@ -1412,6 +1412,11 @@ static void l2cap_sock_kill(struct sock *sk)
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
@@ -1806,6 +1811,20 @@ static void l2cap_sock_teardown_cb(struct l2cap_chan *chan, int err)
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
2.56.1

