Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042396;
	b=h9JlHT8XoRIp+JL68PML8pgi46qjtSIbWjircN1PSLqGaakELRt1Xj0GM7WzESUYMwng
	 HAtTCXOASM/Ng3fF0ZQgQGr0mv0YeeaE/7KnYgbrbSYR14uLAyUX/MuMUQVCUaY+0xfr5
	 Yf5T2rARr4gGfwzAio0JORk5h+7h/a/21ZbiMVq64JbPUwsKTvyxu1PD6S6jH04tlTOYn
	 E2FzsdTIb9OFBz8owU4cM3UCyODLFpR4CtJfQ4Zd0bi9lyGruOsm8CjoT7hK4Pf2mIQWl
	 BYqGmwWpzBOBD/fGHVMUtM80GVGk35S1cw91jKxxJeYUHpX+qSbUdS7m75ZwBmuDRUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IK3QgKU/jSAaKuQZv7gBw7DQdIt5DeHHEU6bLnuc95s=;
	b=SIIFhz8Qr2CfseZkuWQgezxv0r/n6He5sunp9/uewU9XVWA86ccHxS2QmZb1kHP9V4Dt
	 iMuefsH5P8TdErE8MHf6R9pf9V2K46YwMbXMA5964wPRLJPcqamrMWG1thNJXMZ/7/pnR
	 8ydDjNuCaWRLn82UoPBXK0baX+to8Y4g3ciOVDD6bVF3NgL5D4xvwWSH/Ngns43tTWeNF
	 4yC7YbtQAcqdvxYM52q8vHl0VxIRXB8mJKO/7VG/mqazDSqpnK2Lz0a4JeU0lB4IWmOb3
	 Wveyjnh5ZXzoQn5mufqAkKAHwCE4IMO1NnamG0DYbOnTBLe5Pn3vcbaq2ncQ8lc1ZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+oG9U5v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C8F606A31A;
	Wed, 23 Dec 2026 16:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+oG9U5v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA5D1F000D9;
	Wed, 23 Dec 2026 16:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042396;
	bh=IK3QgKU/jSAaKuQZv7gBw7DQdIt5DeHHEU6bLnuc95s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f+oG9U5veMFlfWzK9B6l/88dLhHAy1hiwIIou6oMKFhorM5mmQwvoYKA0ENJ1YRt0
	 1SK7Btbz3zPj1o4I2CKnn/hu0bCf+QSNPjLmqI2WyK2wqUCX+S5uXLvK6gW5ozidG1
	 pspVGqmixIGXcdffQWWavdOmu6EtPx9NXD0TuphrUmB9mcTvN3GjbjxlOvttzpYUtW
	 SFKSqZuIlKGhLDGmgi0HjwPPs12lCIWRKqz/hp+0JVrf/+e+Bf3PHxg7QnXI/MMVW+
	 9ysksYIDrAFZ9Q1xTLDzeZusV1oVj+JgKk7PZiaZ1pnFT0WAHzJUkmSbEIy0jdmH8j
	 wNUxSw3sHMhRA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	"Gustavo F. Padovan" <gustavo@padovan.org>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>,
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/9] Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
Date: Wed, 23 Dec 2026 16:10:24 +0000
Message-ID: <20261223161304.2290575-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223161304.2290575-1-lee@kernel.org>
References: <20261223161304.2290575-1-lee@kernel.org>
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

A child socket queued on a listening socket's accept queue starts in
BT_OPEN.  When l2cap_sock_teardown_cb() runs on such a socket, the
BT_OPEN case breaks early without calling bt_accept_unlink() or
transitioning the socket to BT_CLOSED, yet still sets SOCK_ZAPPED,
leading to a use-after-free in bt_accept_dequeue().

Only break early in case BT_OPEN when parent is NULL; otherwise fall
through to the default teardown path to unlink from parent->accept_q
and close the socket.

Fixes: c0df7f6e06e1 ("Bluetooth: Move clean up code and set of SOCK_ZAPPED to l2cap_sock.c")
Closes: https://sashiko.dev/#/bug/linux-955b70e1-3576-4194-825e-af5a6bd7ac0b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Reorder ahead of the reworked patches per Luiz Augusto von Dentz
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 net/bluetooth/l2cap_sock.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index aaa48fe689fb..9b125a2c0a1f 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1828,7 +1828,6 @@ static void l2cap_sock_teardown_cb(struct l2cap_chan *chan, int err)
 	parent = bt_sk(sk)->parent;
 
 	switch (chan->state) {
-	case BT_OPEN:
 	case BT_BOUND:
 	case BT_CLOSED:
 		break;
@@ -1838,6 +1837,10 @@ static void l2cap_sock_teardown_cb(struct l2cap_chan *chan, int err)
 		chan->state = BT_CLOSED;
 
 		break;
+	case BT_OPEN:
+		if (!parent)
+			break;
+		fallthrough;
 	default:
 		sk->sk_state = BT_CLOSED;
 		chan->state = BT_CLOSED;
-- 
2.98.0.rc2.307.g244b56dba8-goog

