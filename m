Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000954;
	b=DcqiqwBRj7NdD07oy1ZElYxthUhdHhNL5TfpeNRv9ds6ftvNXo3AeW7X88S+LKuB9dJW
	 JmNBv9hUfwc08w98Lk+f1PPmV+36fPkA10kJpcjOJcJ4RiYmdow/m8UTG4vC1w2MzzKwh
	 /6CRHBOMexvQSVrDJkcRoBp3SXJNw7pdJ576xQnH6vt7+c4w5sX8m/WSNDByYLHKg3El1
	 DSFmdUWgX6QlAc1qokIxykw4D3ywA7on4b9s96PCqxGBQfI8MQzorgbIDHhBqglzOc/LZ
	 d7m6HMDYEgpOwU/WJyHavYIotz6XfYAwAfdRWDYFZnFVlyC8AP+cPRzFCLjYwc+2yXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WTH5+w2Np9dA9EWo8BFkdhtqDalGHl8ioUv+NnISYDo=;
	b=w7bsSjQCXA1Nc8nGNF/MmPZH9mgjHq3CccEHL1fmaQP953+a1yI6OmL+S7cSjDRHdHed
	 IXmBMEXyaERN2CRyISIEGfydNgvbBh5QTKq/+H+GxHtbQkwQDcCXD7uzvOOtybUlkCK4D
	 eQn/NfV12sr201JCXEpF6IqXBwto5EGpB7QWpkS7qgJnZ0d9r+X3tFEiKeRVfOGSFMWPu
	 +DBK/rOb8vgJ040Azu8I3An94RWNPGFvjPbiFTg9QN0Mpomk1ToAIutxi/9Uf7PTuxMxH
	 gwK+1ssWvqBnZcpxjjBUlE99LqCvzYBwalUXCPXesbLZL7Y939AQnxPmTdpVoD/mopg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAmc7l6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16C060A263F;
	Fri, 11 Dec 2026 14:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAmc7l6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F001F0156E;
	Fri, 11 Dec 2026 14:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000954;
	bh=WTH5+w2Np9dA9EWo8BFkdhtqDalGHl8ioUv+NnISYDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JAmc7l6T0AOAZ6BnJl0mhjXQrOwU7lLabF1PvzPN509CT4hj7kfRTTp9gKvDdfgBu
	 soLIhW1nnXjwbQMBLDuTamIZmnD3ViVtAYT6hN2Cnchv62yC+yLt289x4Q1E/Y/3j8
	 152dx6jzzJhDQDskiFkPQZ5fKViXL2m2NQ9GXZIAc9ajmcREYJyhBllDLvZIX+kNHf
	 cFN0a7VLTWwCG5QLKuc8TvXCqHwUybN3Yz8kwG/Z1WyX0c+Du7pOam2gndql3Ngtb0
	 s5GFNLchp0MAR+bavJ8N3uHnVBKncADPbIjt5UuodFe0IJ3CPqdR3z6sNNSbMjJwp+
	 L1x5pc8FNgjFQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	"Gustavo F. Padovan" <gustavo@padovan.org>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/9] Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
Date: Fri, 11 Dec 2026 14:54:02 +0000
Message-ID: <20261211145535.4008466-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211145535.4008466-1-lee@kernel.org>
References: <20261211145535.4008466-1-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

