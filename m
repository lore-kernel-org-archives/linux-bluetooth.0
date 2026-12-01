Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138407;
	b=rLRyMrzETCojT4vKCmkBFn0QQD7lySOnieeXvM/sTHSWNHTO+1EqF7OVqziEzkENc0Hh
	 D/koOe/QsYmazpXzhn0Vx6PucCxEP2YquqpCpKADdYBcwz22gWbrr5drN5zBXJehW5qLO
	 WvCmZZUUneWw4uoUwO0HNlyVQ6uXO+R5/3ACEN1VRZKJkqjEiZkdCAQZ3MOY3FqKUUHoA
	 p+jBra4UFs0eAW1Dp3KZFn80SO/jGhDnCun0U7R91rhJjHJkWT/hbCqoEpxZhD2+OxRNt
	 QFEitsJ90gJtoeTSRdA++zyWR1c4RFhO1ghYRM4yPx9sdTq/hpM/9LTe++9UqUvUjSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zDJ7/OvDb3+mf1picZBn6BkBL9SvBvWU/wziJDuY2Mg=;
	b=c1BRLthc7qiPuF8+Jl0A86d6Q+J9d+/oJ65RzH+PQpqy89uyhbZYlWzos3+mm1F6C/YX
	 pqEwwSOWvGg1P/Mg4D4kcCTNsehP3q6NSXleF5hGXu75DtTcRHyPqKgicVplpLXdXXR/7
	 AzhKHcU4rMqGNstYGXYW0RRIOCborkhRm7Y/rq3VjX/7GcVAmUdutFaWLIk+4sLlRurbw
	 nxQlmBMQiMencdkmqCqR8+RTFEH2rYsoO3ophx3dsbVm0u6YHJEmF+geaUt7Cw3TAz1Cw
	 xtROYgLqauTEPNeMDxvMla6yblI0sAwtfavcjJ/GbaFgwswOBCIlWPURDxHEYXUSONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5Fftted;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F75606A329
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F75606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5Fftted
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-77bf892b496so4184891137.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138406; x=1796743206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zDJ7/OvDb3+mf1picZBn6BkBL9SvBvWU/wziJDuY2Mg=;
        b=m5Ffttedu4BEY4TbXxa7+c+RCuuJJkeGSr/SIYNoYA26QafQnl/lLHB2z/6r1eoT+d
         eSm4yDj3dIWRhcVDLbSotMlgkJTvSF1qA4X3jfTR3ks54POfa/ohtwhKo17i5TTrC8pk
         uPXdQaQSQG4qBw8ofM0RNH7W+8dQxwjBJ9i59wMQ77s5iv07L9DxgLQ35MuHaGLsTP1F
         qw5wSYRlz7opH2MiistGFY2UP29kzZgSqD8FJAF1MzXQJkL2oDNdaCkrtL1cshzfOQcc
         VNgbny/FNN0pN7n0P0vblLi2QOkh7YY1b05jI0pxRA3tzQVOpxp2eAJk1cna19BqLLcM
         eFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138406; x=1796743206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zDJ7/OvDb3+mf1picZBn6BkBL9SvBvWU/wziJDuY2Mg=;
        b=nRnOU19+QsKm6aFCep0bTnJGF+lg/bhSxvoqVVfujOvT7ZIKCkFc541KFIJQYQwf9g
         vs3tL0lVaE6yKaUlxVF4/2cpdXVWHaW4Z40Qm1tG28g1fWDj9vI5T+08bKBPI358F41S
         g6v41UOM0fmzLzHDnoJqumljcdcs1gD+VoL+x8otqDS3V12QcuVSGvyBHXgRZD9suTZs
         GFu1Wg75g0u4vd13s3Ry9gaXjCYr2jcgioldWmZZYkz4y89y4oTo9M0/dK9jJ0u6UBTg
         oDUV7L9AKMIcZSZ6wvbx2C0/TyNjdP1FjDi2dJFbx8FMpDipmE8jYJ1O4M2RQWIc7b+J
         RANw==
X-Gm-Message-State: APuU4Z+agliuxSiFv2mEruwA+ik1DEzjH+xQ3K10TgH874mmJPLPVBjJ
	0isYgOFT0Dkn0jVRTwMc8ekdpV54Y/BFIvc3Ce9UxnQBzFqQ6aQbyrPKhn+oVeBGutU=
X-Gm-Gg: AZFdTZdUw7cPVRthQonrj47upvzTzTbKocsk0rr77JlQjNR/pag7FE5F03t8YfWn9TP
	/XuYnkPQhl7+t74QVuuWPwIzgVuKXFnYXDpgFCy85K7nMYFmSydGmMzER4uRNpfxko2rTfTOlH+
	lwDQ2xbK9vyHT+PTI2oHE+rwgB8iHD1joaxrC6FXUJAuFh5RdYvMJ/5CO+9qvNSz7TwFgWdElkl
	vYzbb6g/DBhBZwWnYGKWCvsoEfH6hC0/u2LAdVJ6fJfX1BSelPKyBRT126BK1lehzwfN5wVoErl
	C+jJZmNSLbUHyVYI5cTVduWiX1e7s1nqoKVzFdx9zMytUBAAkn1kFe1tmhuZS0MH5RpBElJUDnb
	nm4jVMmwp2piznLjNwMiE3QEfTqYtjGerriAHtGmuCDPli0Flfgl/NjXr2uLkIzZ77D4EDQSJcW
	hZ8OPhbGS8b32Mfp7nnoUouQ2CxZkO5cj86OALbze4eSuoueaX4yFY6ThtQKn3Pts3HXamX86bV
	cO6HlxlJRlAbPU5RNgQQpGV4u48UEKNYw9dCcmjdFo/vnp9rwbkrGlpB/YZM7BtEDc4AeyiNRCx
	UWFPpNUZ0JAhXywbpFMul5SlObyhzIPVVJQcGO8ZMesOIVP2e4FyUJQSkeAlNZkNqvyIgXpXwyL
	3y8yYm0p+XiIh43LPRUcZnK+r8FU8CGW7bxCNzH8ooDasUPJwq8F6zw+y2LexCq/WaHHGkOVn0E
	9N7weoeeYI2lwFbhG6qTBb520k
X-Received: by 2002:a05:6102:cd3:b0:7cc:56a:58da with SMTP id ada2fe7eead31-7d7395d630fmr20183477137.23.1796138405541;
        Tue, 01 Dec 2026 07:20:05 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7b12eb7sm38796000137.0.2026.12.01.07.20.04
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:05 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 6/6] Bluetooth: L2CAP: Don't offer deferred channels before security is met
Date: Tue,  1 Dec 2026 10:19:58 -0500
Message-ID: <20261201151958.1111284-7-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201151958.1111284-1-luiz.dentz@gmail.com>
References: <20261201151958.1111284-1-luiz.dentz@gmail.com>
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

A BR/EDR channel is moved to BT_CONNECT2 as soon as the connection
request is answered as pending, no matter if it is waiting for the
information exchange, for the link security or for userspace to
authorize it, and the socket state follows the channel state.

bt_accept_poll() assumes that a child in BT_CONNECT2 of a listener
using BT_DEFER_SETUP is waiting to be authorized, and
bt_accept_dequeue() returns any child of such a listener, so although
the listener is only notified once the security is met, a listener
that doesn't wait for it can accept() the child and then authorize it
with recvmsg() while authentication is still pending.
l2cap_sock_defer() then moves the channel to BT_CONFIG and responds
with L2CAP_CR_SUCCESS, and if authentication fails afterwards the
channel is left open since l2cap_security_cfm() doesn't close channels
in BT_CONFIG.

Fix this by only moving the socket to BT_CONNECT2 when the channel is
offered to the listener with l2cap_sock_defer_cb(), which is only
called once the security is met, and by only letting accept() return a
child of a listener using BT_DEFER_SETUP once it is in BT_CONNECT2, as
bt_accept_poll() does. The child stays in the accept queue so the
backlog limit and the cleanup done when the listener is closed are not
affected.

Fixes: f66dc81f44d9 ("Bluetooth: Add support for deferring L2CAP connection setup")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/af_bluetooth.c |  6 +++++-
 net/bluetooth/l2cap_sock.c   | 10 +++++++++-
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/af_bluetooth.c b/net/bluetooth/af_bluetooth.c
index 7758e9ea3848..103d61d13fbf 100644
--- a/net/bluetooth/af_bluetooth.c
+++ b/net/bluetooth/af_bluetooth.c
@@ -330,8 +330,12 @@ struct sock *bt_accept_dequeue(struct sock *parent, struct socket *newsock)
 			continue;
 		}
 
+		/* With deferred setup only a child in BT_CONNECT2 has been
+		 * offered to the listener, see bt_accept_poll().
+		 */
 		if (sk->sk_state == BT_CONNECTED || !newsock ||
-		    test_bit(BT_SK_DEFER_SETUP, &bt_sk(parent)->flags)) {
+		    (test_bit(BT_SK_DEFER_SETUP, &bt_sk(parent)->flags) &&
+		     sk->sk_state == BT_CONNECT2)) {
 			bt_accept_unlink(sk);
 			if (newsock)
 				sock_graft(sk, newsock);
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index ecaf2592fa0e..1ea2c3dbee21 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1848,7 +1848,13 @@ static void l2cap_sock_state_change_cb(struct l2cap_chan *chan, int state,
 
 	lock_sock(sk);
 
-	sk->sk_state = state;
+	/* BT_CONNECT2 also covers a channel still waiting for the information
+	 * exchange or link security. Only l2cap_sock_defer_cb() moves the
+	 * socket to BT_CONNECT2, once the channel can be offered to the
+	 * listener.
+	 */
+	if (state != BT_CONNECT2)
+		sk->sk_state = state;
 
 	if (err)
 		sk->sk_err = err;
@@ -1916,6 +1922,8 @@ static void l2cap_sock_defer_cb(struct l2cap_chan *chan)
 
 	lock_sock(sk);
 
+	sk->sk_state = BT_CONNECT2;
+
 	parent = bt_sk(sk)->parent;
 	if (parent)
 		parent->sk_data_ready(parent);
-- 
2.56.0

