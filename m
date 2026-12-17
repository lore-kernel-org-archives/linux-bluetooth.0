Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510594;
	b=vr1p81d07RIr1HqFnHE6td6uv6rfNUoCH0UHsY6R9BiUgfkAitZ57bm3LXdIoO/SFO2x
	 5kleeSIXUaWF3EJ7qSTyiY9EaibPUGX7qgwbmum7j88DCjfUs6Q+VzYqtBfh1wFiGOpxX
	 UI1Uy5ofgJ1UI8yOPcjwPxF4e7E9EWk0cGzffgfZ9ihKqCt8xOQePFYwNkXdUglLq7Zfr
	 m3CriCRcNe2GVohA5oSs2r6XmRR5So6JcZQRi8RIqhKvygn00/I2AM1mHkHjLQXzxETNf
	 /YYmHva6ZQZ2hUOrVBPf+gq6ulQS8pI3Z+bIBsN6+7DwRL82vValh17IGzQHxMRGZYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RZZ2w6eySTRNa4KeiVT9i7EDI5QoLZkIR0gkfCYcP7Q=;
	b=RQNkqaBBLKZ2PzMY/4iEVfOty0aFptAyP8cC+RzpUz3FqY77PhbEjwkA9nokrBUwSUH4
	 Owm/WLGh1ykAQZSdBNDUSNEQ3OYQhO+ZTT2LFj/+oHm7V4tbb8W5CkWWnckStkVC2je/O
	 904YhLvlQ/eY39Aj2OwG/sQ2WhBMLKyZ5RrRaKG414NY713X2Y5xJZHowwaVEEcUzr9z/
	 4vHovvn/gz+wy4ljMYwZQaxOoriBVIMjpI/ol9BQygBNr0c789uu9VpeP0DCTD6QPDYfW
	 uuKMOelhbP5VY9Olzvm+r3cnyRYvVs4EPVmvn2bu0PfZARJy6HUhETC4v+WN1ggIQXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/B+J5p6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F82606A31D;
	Thu, 17 Dec 2026 12:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/B+J5p6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AA411F01564;
	Thu, 17 Dec 2026 12:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510594;
	bh=RZZ2w6eySTRNa4KeiVT9i7EDI5QoLZkIR0gkfCYcP7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X/B+J5p6+GS6H9SEabcj4EHA2fkSVa7kqZtt7Ejx49wUPG/RwM3RQGocfEkLOKwXU
	 EeVvD/sVd/G30IIoQUK6FyXQ9u0sgdTItgCKH2j7vu1p0FDMCAXaJgD3ltWrmqW2BR
	 1rk81pPO9dcIdsom4sT7s0EU1VxdgulpvboSXe94KCcikRm8AM/l1Bf0j3cTd+xcoD
	 K++Ufew66ssYtZCzn+/dhXiM3HKpYvgew9cuLBp+M0X1Peu9YVaf4zLBAtSaiZztQE
	 5yzAR5q/ZfBjYgexm7Q20GxuibzAcFHW1L2c1mrxYecTlwmnCdqszgmv/FsvE1UbhF
	 A8Kt8LUTLAbNQ==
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
Subject: [PATCH v2 2/9] Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
Date: Thu, 17 Dec 2026 12:27:36 +0000
Message-ID: <20261217122930.2573814-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217122930.2573814-1-lee@kernel.org>
References: <20261217122930.2573814-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 net/bluetooth/l2cap_sock.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 14c8f4fc88f9..4fc3de0b1f2a 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1825,7 +1825,6 @@ static void l2cap_sock_teardown_cb(struct l2cap_chan *chan, int err)
 	parent = bt_sk(sk)->parent;
 
 	switch (chan->state) {
-	case BT_OPEN:
 	case BT_BOUND:
 	case BT_CLOSED:
 		break;
@@ -1835,6 +1834,10 @@ static void l2cap_sock_teardown_cb(struct l2cap_chan *chan, int err)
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
2.98.0.rc1.278.g4ba0cf19fe-goog

