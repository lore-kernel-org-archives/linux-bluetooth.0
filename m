Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510587;
	b=2vm6WPSy6CciujJsVetJWRWgbIosMSlilS9y5xWv6L5LVVL8Pq4rbQ4BaEDTSa17kowa
	 djSAVL+YuWN20KIYFGN5D+xlZmcjB7iwr1wo1O6DXPkADbkMH6pGkpGq/IjwmBf9gdydD
	 FsNjSYH8K3mcm0lSuli1yWAZbhAEquKk1r+lsr+smi33tfJ/btnsm0qoV1PLcGaeJf3zQ
	 1MiU0bVSu9YovH2cG2bI9Mw0dLrAcm+ywl/kKCeoCatpAyP7KT8/DTNEsjpDFGGpPaS21
	 FTcGaEqrxhp3hRe90Z1e4SoGBdclnT8IPnE0C10rSH5TiDfWhx6woLgCNoZ3ngX/hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Qn3prWvNRUoyRkKyUCJ+CFncZ7CNf30VB0tFuHI6Sag=;
	b=QQ7c9kAGT4MabfTP0Q2rIYRhFQott/NW8Sy5O1XnmpIcouq+cRtaG2QciUVXXxZZAB9A
	 5DoHdVI+AbJp0fKONIaog+pQ3eIzRNy3LJPtNaL6TNIeK/K467quMf3zn8b9pWiTDeOSK
	 wu3ImpzJ1prQAtrTuHDzN6Dzcaj9qGJ/2abwlQrYnIg+v3v2GCfPSrZkrtVkKGT1OaEv1
	 Z571FF4Hl6zplKv+YmsAkxH0YhAqGXhz+nTf9ZHxKQqzgeE/xG3UVwL2idICqrL7MfNTR
	 5J3qyyhbksG/zub2edimfxT252gAL2qp69pbFi98ilw5L6d6G5askYE4lS7pCeDAKmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6Tjke7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BF4606A332;
	Thu, 17 Dec 2026 12:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6Tjke7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2581F00936;
	Thu, 17 Dec 2026 12:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510587;
	bh=Qn3prWvNRUoyRkKyUCJ+CFncZ7CNf30VB0tFuHI6Sag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l6Tjke7XJd8VLGUoxFkmOHmM8vS2rLP0Gc/NCNz2Kye27gykSmlZ7qjU1el9eHKJk
	 x/VMr2ikeP1US4Fj/O/Umq7RhL1l27/5kfVDBT+obJMdEOyOnqRpoTz0iEq05vr2T/
	 +99YCTlJxo+q9ZeFV8pCKLb0jGotAflI5fOWqeGz8HsUmbXDiSPU9HFVauw8ij0RYo
	 qE03KR29AnqkcYgoDi1bKRyNyZiwaiSFCoHHZ+HtU5Zsp0g3VeE8HTNpOPm0r5wG7W
	 vbgeFyev0bqbzFw/tnB3PcUFTkylYUW9kR4GFtZ7sElJ5Mdd7QJXT2cWhNAEOfcN5b
	 4VdtkTdd0ceeA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	"Gustavo F. Padovan" <gustavo@padovan.org>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/9] Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC connect()
Date: Thu, 17 Dec 2026 12:27:35 +0000
Message-ID: <20261217122930.2573814-2-lee@kernel.org>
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

When connect() is called on an unbound L2CAP socket with a valid LE PSM
and LE destination address, chan->psm is still zero and chan->src_type
is BDADDR_BREDR.  As a result, l2cap_sock_connect() leaves chan->mode at
its BR/EDR default (such as L2CAP_MODE_ERTM) instead of switching to
L2CAP_MODE_LE_FLOWCTL.  Because l2cap_ertm_init() is only invoked from
BR/EDR configuration signalling (which is skipped for LE links), BR/EDR
ERTM transmit, receive, and teardown paths can subsequently run on the
LE CoC channel with uninitialised ERTM queues and state.

Furthermore, l2cap_sock_connect() previously updated chan->mode without
holding l2cap_chan_lock(chan), and l2cap_chan_connect() checked
chan->mode before accounting for the LE flow control override (causing
spurious -EOPNOTSUPP errors when disable_ertm is toggled after socket
creation).

Snapshot chan->mode under l2cap_chan_lock(chan) in l2cap_chan_connect(),
compute the effective LE CoC mode before validating mode support, reject
concurrent state transitions out of BT_OPEN/BT_BOUND, and write
L2CAP_MODE_LE_FLOWCTL with WRITE_ONCE() under l2cap_chan_lock(chan)
once chan->src_type is updated.  Drop the unlocked write from
l2cap_sock_connect(), take l2cap_chan_lock(chan) in l2cap_sock_listen(),
and pair lockless readers in l2cap_sock_recvmsg(),
l2cap_sock_shutdown(), and l2cap_chan_connect() with READ_ONCE().

Fixes: 3831971355d9 ("Bluetooth: Add LE L2CAP flow control mode")
Closes: https://sashiko.dev/#/bug/linux-c188a90b-b729-4813-b128-c03848295c1c
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 net/bluetooth/l2cap_core.c | 56 +++++++++++++++++++++++---------------
 net/bluetooth/l2cap_sock.c | 19 ++++++-------
 2 files changed, 42 insertions(+), 33 deletions(-)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index afa44ceee784..e60795d3c272 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -7892,10 +7892,11 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 	struct hci_dev *hdev;
 	bool pending;
 	int state;
+	u8 mode;
 	int err;
 
 	BT_DBG("%pMR -> %pMR (type %u) psm 0x%4.4x mode 0x%2.2x", &chan->src,
-	       dst, dst_type, __le16_to_cpu(psm), chan->mode);
+	       dst, dst_type, __le16_to_cpu(psm), READ_ONCE(chan->mode));
 
 	hdev = hci_get_route(dst, &chan->src, chan->src_type);
 	if (!hdev)
@@ -7919,35 +7920,40 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 		goto done;
 	}
 
-	switch (chan->mode) {
-	case L2CAP_MODE_BASIC:
-		break;
-	case L2CAP_MODE_LE_FLOWCTL:
-		break;
-	case L2CAP_MODE_EXT_FLOWCTL:
-		if (!enable_ecred) {
-			err = -EOPNOTSUPP;
-			goto done;
-		}
-		break;
-	case L2CAP_MODE_ERTM:
-	case L2CAP_MODE_STREAMING:
-		if (!disable_ertm)
-			break;
-		fallthrough;
-	default:
-		err = -EOPNOTSUPP;
-		goto done;
-	}
-
 	/* Serialize with BT_SECURITY moving an established channel to and
 	 * from BT_CONFIG while a security upgrade is pending.
 	 */
 	l2cap_chan_lock(chan);
 	state = chan->state;
+	mode = chan->mode;
 	pending = l2cap_chan_security_pending(chan);
 	l2cap_chan_unlock(chan);
 
+	if (chan->chan_type == L2CAP_CHAN_CONN_ORIENTED && psm &&
+	    bdaddr_type_is_le(dst_type) && mode != L2CAP_MODE_EXT_FLOWCTL)
+		mode = L2CAP_MODE_LE_FLOWCTL;
+
+	switch (mode) {
+	case L2CAP_MODE_BASIC:
+		break;
+	case L2CAP_MODE_LE_FLOWCTL:
+		break;
+	case L2CAP_MODE_EXT_FLOWCTL:
+		if (!enable_ecred) {
+			err = -EOPNOTSUPP;
+			goto done;
+		}
+		break;
+	case L2CAP_MODE_ERTM:
+	case L2CAP_MODE_STREAMING:
+		if (!disable_ertm)
+			break;
+		fallthrough;
+	default:
+		err = -EOPNOTSUPP;
+		goto done;
+	}
+
 	switch (state) {
 	case BT_CONNECT:
 	case BT_CONNECT2:
@@ -8046,6 +8052,7 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 	}
 
 	if ((cid && __l2cap_get_chan_by_dcid(conn, cid)) || chan->conn ||
+	    (chan->state != BT_OPEN && chan->state != BT_BOUND) ||
 	    test_bit(FLAG_DEL, &chan->flags)) {
 		hci_conn_drop(hcon);
 		err = -EBUSY;
@@ -8056,6 +8063,11 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 	bacpy(&chan->src, &hcon->src);
 	chan->src_type = bdaddr_src_type(hcon);
 
+	if (chan->chan_type == L2CAP_CHAN_CONN_ORIENTED && psm &&
+	    bdaddr_type_is_le(chan->src_type) &&
+	    chan->mode != L2CAP_MODE_EXT_FLOWCTL)
+		WRITE_ONCE(chan->mode, L2CAP_MODE_LE_FLOWCTL);
+
 	__l2cap_chan_add(conn, chan);
 
 	lockdep_assert_held(&chan->conn->lock);
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index aaa48fe689fb..14c8f4fc88f9 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -256,13 +256,6 @@ static int l2cap_sock_connect(struct socket *sock, struct sockaddr_unsized *addr
 			return -EINVAL;
 	}
 
-	/* Use L2CAP_MODE_LE_FLOWCTL (CoC) in case of LE address and
-	 * L2CAP_MODE_EXT_FLOWCTL (ECRED) has not been set.
-	 */
-	if (chan->psm && bdaddr_type_is_le(chan->src_type) &&
-	    chan->mode != L2CAP_MODE_EXT_FLOWCTL)
-		chan->mode = L2CAP_MODE_LE_FLOWCTL;
-
 	err = l2cap_chan_connect(chan, la.l2_psm, __le16_to_cpu(la.l2_cid),
 				 &la.l2_bdaddr, la.l2_bdaddr_type,
 				 READ_ONCE(sk->sk_sndtimeo));
@@ -287,6 +280,7 @@ static int l2cap_sock_listen(struct socket *sock, int backlog)
 
 	BT_DBG("sk %p backlog %d", sk, backlog);
 
+	l2cap_chan_lock(chan);
 	lock_sock(sk);
 
 	if (sk->sk_state != BT_BOUND) {
@@ -333,6 +327,7 @@ static int l2cap_sock_listen(struct socket *sock, int backlog)
 
 done:
 	release_sock(sk);
+	l2cap_chan_unlock(chan);
 	return err;
 }
 
@@ -1373,6 +1368,7 @@ static int l2cap_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 	struct sock *sk = sock->sk;
 	struct l2cap_pinfo *pi = l2cap_pi(sk);
 	bool have_conn;
+	u8 mode;
 	int err;
 
 	if (unlikely(flags & MSG_ERRQUEUE))
@@ -1388,9 +1384,10 @@ static int l2cap_sock_recvmsg(struct socket *sock, struct msghdr *msg,
 	else
 		err = bt_sock_recvmsg(sock, msg, len, flags);
 
-	if (pi->chan->mode != L2CAP_MODE_ERTM &&
-	    pi->chan->mode != L2CAP_MODE_LE_FLOWCTL &&
-	    pi->chan->mode != L2CAP_MODE_EXT_FLOWCTL)
+	mode = READ_ONCE(pi->chan->mode);
+	if (mode != L2CAP_MODE_ERTM &&
+	    mode != L2CAP_MODE_LE_FLOWCTL &&
+	    mode != L2CAP_MODE_EXT_FLOWCTL)
 		return err;
 
 	/* Returning credits must be serialized with the RX path */
@@ -1551,7 +1548,7 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 
 	BT_DBG("chan %p state %s", chan, state_to_string(chan->state));
 
-	if (chan->mode == L2CAP_MODE_ERTM &&
+	if (READ_ONCE(chan->mode) == L2CAP_MODE_ERTM &&
 	    chan->unacked_frames > 0 &&
 	    chan->state == BT_CONNECTED) {
 		err = __l2cap_wait_ack(sk, chan);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

