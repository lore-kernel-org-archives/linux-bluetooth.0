Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042472;
	b=UyQS7xuGKSoMPf13HrgFUAzchpRKL9aHUEwIlsoM200VHxQDXdEnrO/j7h+GnhT5ahpD
	 qL2lvtu8W7TD/kc0eZdZu1TiYWGw6M8xHR6kVuE5h6aimAhzAeo8pVWLOx03Io1H2tDFi
	 tl6UXG5Gonk4HHEyLCGrc6x3tZZoFOfwPH/YdSlrQU5fH/BZFvIx97UZIZeburyEoNyfI
	 mE/6Yst439iK/hKEYvvEIlct35vQRUYKrD63W5kErmJ8cKb8U4jCq38ymh752g9IE8+lJ
	 PGEjbgUDHBKmHsop/F0ewlEsToa6Fng/amJN4W7rdYJqUg1BuZjvxlpCR+FOXAmk/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x58B9BhdgTyYAkdoairCY8swHfZ803SiODhKEK2Fvjw=;
	b=NrJnxMl++Qd5E4lrv/SKJu+9CpGTcPrZEKc/Pp/DmiaFMXnHL7Y4b+68nncbxSm94Crd
	 bBnfA2ECghvThgpda3N1J0J9DCsKRitaobGPcVwwbE10d5NN1cqd4bFlmN8RreQLA3wc8
	 i3q3F2n5eUqYrizgBNaD6x2fqfFZt7Ft3Ub09pN+gY98lM1lo8UH0H5KN9PdnGC34Ekqe
	 uvHzv5hZnH5ainMTZZiTFfhHU7rvdR8h7+Y5//EuHXEPkamFNeMlVhMxgZHPDBsNevCur
	 kfyrAOW+EM8+CJz/hgUA7i8rH5BjcyL0fLU+zPy15SZvulim/GWfPrCbTZVuA1SDrVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzJw19i3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0613606A31F;
	Wed, 23 Dec 2026 16:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzJw19i3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C231F000D9;
	Wed, 23 Dec 2026 16:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042471;
	bh=x58B9BhdgTyYAkdoairCY8swHfZ803SiODhKEK2Fvjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TzJw19i37x9TUbIWcahcPhoMMBxqh3mpxfmL4SIYrvrE7VXuaMOYmqaRbJ4GU/Ksj
	 4Xd3bsLldHdFbP8z9nHy+vLW7NZdp/zNMgAlTCloE9uC2GUhQLZ7go8bWjTm4oOUji
	 x6YKN6ULAfCNCNVKq7tbZVD4Z6zjV+0CP95FfO+t5zWt0taUt3e66pml/gqEQylT/m
	 d69J6P3YuD4JeTdkXL8C9CoxKkltzWMymUh9uPwvtpgFjexAPer5QXIFFTeECa9k9u
	 H88FPXfuClEF3sK7LVR0jNDY8w40r2uYVauUYq3JAOjyC2uxgSuT8XKtCyxGm2TspZ
	 g1gUi1mqp7g3g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	"Gustavo F. Padovan" <gustavo@padovan.org>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 5/9] Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC connect()
Date: Wed, 23 Dec 2026 16:10:28 +0000
Message-ID: <20261223161304.2290575-6-lee@kernel.org>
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

When connect() is called directly on an unbound LE CoC socket,
l2cap_sock_bind() never runs, so chan->mode remains L2CAP_MODE_ERTM (or
L2CAP_MODE_BASIC) instead of L2CAP_MODE_LE_FLOWCTL.  When the LE CoC
connection is subsequently established, data paths check chan->mode and
treat the channel as an ERTM/BASIC channel with uninitialised ERTM
state, causing NULL pointer dereferences or memory corruption.

Set chan->mode to L2CAP_MODE_LE_FLOWCTL inside l2cap_chan_connect()
under l2cap_chan_lock() for connection-oriented LE PSM channels whose
mode is not already L2CAP_MODE_EXT_FLOWCTL, acquire l2cap_chan_lock()
around the listen check in l2cap_sock_listen(), and pair all L2CAP
chan->mode stores with WRITE_ONCE() and all lockless readers with
READ_ONCE().

Fixes: 3831971355d9 ("Bluetooth: Add LE L2CAP flow control mode")
Closes: https://sashiko.dev/#/bug/linux-7781529c-27fd-475f-be59-58652e6415eb
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Pair all L2CAP chan->mode stores with WRITE_ONCE() and lockless
   readers with READ_ONCE()
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 net/bluetooth/6lowpan.c     |  2 +-
 net/bluetooth/l2cap_core.c  | 92 ++++++++++++++++++++++---------------
 net/bluetooth/l2cap_sock.c  | 29 ++++++------
 net/bluetooth/rfcomm/core.c |  2 +-
 net/bluetooth/smp.c         |  2 +-
 5 files changed, 70 insertions(+), 57 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index ed6dd85e1b4a..281c8eb6e9b4 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -664,7 +664,7 @@ static struct l2cap_chan *chan_create(void)
 	l2cap_chan_set_defaults(chan, NULL);
 
 	chan->chan_type = L2CAP_CHAN_CONN_ORIENTED;
-	chan->mode = L2CAP_MODE_LE_FLOWCTL;
+	WRITE_ONCE(chan->mode, L2CAP_MODE_LE_FLOWCTL);
 	chan->imtu = 1280;
 
 	return chan;
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index a8b3b863e166..a95c32d40cdf 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -562,7 +562,7 @@ void l2cap_chan_set_defaults(struct l2cap_chan *chan, struct l2cap_chan *pchan)
 		chan->chan_type = pchan->chan_type;
 		chan->imtu = pchan->imtu;
 		chan->omtu = pchan->omtu;
-		chan->mode = pchan->mode;
+		WRITE_ONCE(chan->mode, pchan->mode);
 		chan->fcs = pchan->fcs;
 		chan->max_tx = pchan->max_tx;
 		chan->tx_win = pchan->tx_win;
@@ -878,7 +878,7 @@ static void l2cap_chan_connect_reject(struct l2cap_chan *chan)
  */
 bool l2cap_chan_ecred_rsp_pending(struct l2cap_chan *chan)
 {
-	return chan->mode == L2CAP_MODE_EXT_FLOWCTL &&
+	return READ_ONCE(chan->mode) == L2CAP_MODE_EXT_FLOWCTL &&
 	       test_bit(FLAG_DEFER_SETUP, &chan->flags) &&
 	       !test_bit(FLAG_ECRED_CONN_REQ_SENT, &chan->flags);
 }
@@ -1488,7 +1488,8 @@ static void l2cap_ecred_defer_connect(struct l2cap_chan *chan, void *data)
 
 	/* Only add deferred channels with the same PID/PSM */
 	if (conn->pid != pid || chan->psm != conn->chan->psm || chan->ident ||
-	    chan->mode != L2CAP_MODE_EXT_FLOWCTL || chan->state != BT_CONNECT)
+	    READ_ONCE(chan->mode) != L2CAP_MODE_EXT_FLOWCTL ||
+	    chan->state != BT_CONNECT)
 		return;
 
 	/* Leave out the channels the link doesn't meet the security level of,
@@ -3582,7 +3583,8 @@ static int l2cap_build_conf_req(struct l2cap_chan *chan, void *data, size_t data
 
 		fallthrough;
 	default:
-		chan->mode = l2cap_select_mode(rfc.mode, chan->conn->feat_mask);
+		WRITE_ONCE(chan->mode,
+			   l2cap_select_mode(rfc.mode, chan->conn->feat_mask));
 		break;
 	}
 
@@ -3770,8 +3772,9 @@ static int l2cap_parse_conf_req(struct l2cap_chan *chan, void *data, size_t data
 	case L2CAP_MODE_STREAMING:
 	case L2CAP_MODE_ERTM:
 		if (!test_bit(CONF_STATE2_DEVICE, &chan->conf_state)) {
-			chan->mode = l2cap_select_mode(rfc.mode,
-						       chan->conn->feat_mask);
+			WRITE_ONCE(chan->mode,
+				   l2cap_select_mode(rfc.mode,
+						     chan->conn->feat_mask));
 			break;
 		}
 
@@ -4035,7 +4038,7 @@ static int l2cap_parse_conf_rsp(struct l2cap_chan *chan, void *rsp, int len,
 	    (chan->mode == L2CAP_MODE_BASIC || chan->state == BT_CONNECTED))
 		return -ECONNREFUSED;
 
-	chan->mode = rfc.mode;
+	WRITE_ONCE(chan->mode, rfc.mode);
 
 	if (*result == L2CAP_CONF_SUCCESS || *result == L2CAP_CONF_PENDING) {
 		switch (rfc.mode) {
@@ -4144,7 +4147,7 @@ static void l2cap_ecred_list_pending(struct l2cap_chan *chan, void *data)
 	/* The idents are not unique among the channels of the connection, so
 	 * only count the ones l2cap_ecred_rsp_defer() responds to.
 	 */
-	if (chan->mode != L2CAP_MODE_EXT_FLOWCTL ||
+	if (READ_ONCE(chan->mode) != L2CAP_MODE_EXT_FLOWCTL ||
 	    test_bit(FLAG_ECRED_CONN_REQ_SENT, &chan->flags) ||
 	    !test_bit(FLAG_DEFER_SETUP, &chan->flags))
 		return;
@@ -4202,7 +4205,7 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 		container_of(&rsp->pdu.rsp, struct l2cap_ecred_conn_rsp, hdr);
 	bool locked;
 
-	if (chan->mode != L2CAP_MODE_EXT_FLOWCTL)
+	if (READ_ONCE(chan->mode) != L2CAP_MODE_EXT_FLOWCTL)
 		return;
 
 	/* Check if channel for outgoing connection or if it wasn't deferred
@@ -5549,7 +5552,7 @@ static int l2cap_le_connect_req(struct l2cap_conn *conn,
 
 	__set_chan_timer(chan, chan->ops->get_sndtimeo(chan));
 
-	chan->mode = L2CAP_MODE_LE_FLOWCTL;
+	WRITE_ONCE(chan->mode, L2CAP_MODE_LE_FLOWCTL);
 
 	if (test_bit(FLAG_DEFER_SETUP, &chan->flags)) {
 		chan->ident = cmd->ident;
@@ -5833,7 +5836,7 @@ static inline int l2cap_ecred_conn_req(struct l2cap_conn *conn,
 
 		__set_chan_timer(chan, chan->ops->get_sndtimeo(chan));
 
-		chan->mode = L2CAP_MODE_EXT_FLOWCTL;
+		WRITE_ONCE(chan->mode, L2CAP_MODE_EXT_FLOWCTL);
 
 		if (test_bit(FLAG_DEFER_SETUP, &chan->flags)) {
 			chan->ident = cmd->ident;
@@ -5893,7 +5896,7 @@ static inline int l2cap_ecred_conn_rsp(struct l2cap_conn *conn,
 		u16 dcid;
 
 		if (chan->state != BT_CONNECT ||
-		    chan->mode != L2CAP_MODE_EXT_FLOWCTL ||
+		    READ_ONCE(chan->mode) != L2CAP_MODE_EXT_FLOWCTL ||
 		    !test_bit(FLAG_ECRED_CONN_REQ_SENT, &chan->flags) ||
 		    chan->ident != cmd->ident)
 			continue;
@@ -5934,7 +5937,7 @@ static inline int l2cap_ecred_conn_rsp(struct l2cap_conn *conn,
 			 * valid for that mode and shouldn't disconnect a dcid
 			 * in other modes.
 			 */
-			if (orig->mode == L2CAP_MODE_EXT_FLOWCTL) {
+			if (READ_ONCE(orig->mode) == L2CAP_MODE_EXT_FLOWCTL) {
 				l2cap_chan_lock(orig);
 				/* Disconnect the original channel as it may be
 				 * considered connected since dcid has already
@@ -6594,7 +6597,7 @@ void l2cap_chan_busy(struct l2cap_chan *chan, int busy)
 {
 	u8 event;
 
-	if (chan->mode != L2CAP_MODE_ERTM)
+	if (READ_ONCE(chan->mode) != L2CAP_MODE_ERTM)
 		return;
 
 	event = busy ? L2CAP_EV_LOCAL_BUSY_DETECTED : L2CAP_EV_LOCAL_BUSY_CLEAR;
@@ -7891,7 +7894,8 @@ static void l2cap_chan_by_pid(struct l2cap_chan *chan, void *data)
 
 	/* Only count deferred channels with the same PID/PSM */
 	if (d->pid != pid || chan->psm != d->chan->psm || chan->ident ||
-	    chan->mode != L2CAP_MODE_EXT_FLOWCTL || chan->state != BT_CONNECT)
+	    READ_ONCE(chan->mode) != L2CAP_MODE_EXT_FLOWCTL ||
+	    chan->state != BT_CONNECT)
 		return;
 
 	d->count++;
@@ -7905,10 +7909,11 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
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
@@ -7932,35 +7937,40 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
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
@@ -8059,6 +8069,7 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 	}
 
 	if ((cid && __l2cap_get_chan_by_dcid(conn, cid)) || chan->conn ||
+	    (chan->state != BT_OPEN && chan->state != BT_BOUND) ||
 	    test_bit(FLAG_DEL, &chan->flags)) {
 		hci_conn_drop(hcon);
 		err = -EBUSY;
@@ -8069,6 +8080,11 @@ int l2cap_chan_connect(struct l2cap_chan *chan, __le16 psm, u16 cid,
 	bacpy(&chan->src, &hcon->src);
 	chan->src_type = bdaddr_src_type(hcon);
 
+	if (chan->chan_type == L2CAP_CHAN_CONN_ORIENTED && psm &&
+	    bdaddr_type_is_le(chan->src_type) &&
+	    chan->mode != L2CAP_MODE_EXT_FLOWCTL)
+		WRITE_ONCE(chan->mode, L2CAP_MODE_LE_FLOWCTL);
+
 	__l2cap_chan_add(conn, chan);
 
 	lockdep_assert_held(&chan->conn->lock);
@@ -8806,7 +8822,7 @@ static int l2cap_debugfs_show(struct seq_file *f, void *p)
 			   &c->src, c->src_type, &c->dst, c->dst_type,
 			   c->state, __le16_to_cpu(c->psm),
 			   c->scid, c->dcid, c->imtu, c->omtu,
-			   c->sec_level, c->mode);
+			   c->sec_level, READ_ONCE(c->mode));
 	}
 
 	read_unlock(&chan_list_lock);
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 9b125a2c0a1f..e4b7b8c51a64 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -177,7 +177,7 @@ static int l2cap_sock_bind(struct socket *sock, struct sockaddr_unsized *addr, i
 	 */
 	if (chan->psm && bdaddr_type_is_le(chan->src_type) &&
 	    chan->mode != L2CAP_MODE_EXT_FLOWCTL)
-		chan->mode = L2CAP_MODE_LE_FLOWCTL;
+		WRITE_ONCE(chan->mode, L2CAP_MODE_LE_FLOWCTL);
 
 	chan->state = BT_BOUND;
 	sk->sk_state = BT_BOUND;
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
 
@@ -853,7 +848,7 @@ static int l2cap_sock_setsockopt_old(struct socket *sock, int optname,
 		if (err < 0)
 			break;
 
-		chan->mode = opts.mode;
+		WRITE_ONCE(chan->mode, opts.mode);
 
 		BT_DBG("mode 0x%2.2x", chan->mode);
 
@@ -933,7 +928,7 @@ static int l2cap_set_mode(struct l2cap_chan *chan, u8 mode)
 		return -EINVAL;
 	}
 
-	chan->mode = mode;
+	WRITE_ONCE(chan->mode, mode);
 
 	return 0;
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
@@ -2132,10 +2129,10 @@ static void l2cap_sock_init(struct sock *sk, struct sock *parent)
 		chan->imtu = L2CAP_DEFAULT_MTU;
 		chan->omtu = 0;
 		if (!disable_ertm && sk->sk_type == SOCK_STREAM) {
-			chan->mode = L2CAP_MODE_ERTM;
+			WRITE_ONCE(chan->mode, L2CAP_MODE_ERTM);
 			set_bit(CONF_STATE2_DEVICE, &chan->conf_state);
 		} else {
-			chan->mode = L2CAP_MODE_BASIC;
+			WRITE_ONCE(chan->mode, L2CAP_MODE_BASIC);
 		}
 
 		l2cap_chan_set_defaults(chan, NULL);
diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index ed5d167f60cd..666eb731f70c 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -857,7 +857,7 @@ static struct socket *rfcomm_session_connect(bdaddr_t *src, bdaddr_t *dst,
 	l2cap_pi(sk)->chan->sec_level = sec_level;
 	l2cap_pi(sk)->chan->min_sec_level = sec_level;
 	if (l2cap_ertm)
-		l2cap_pi(sk)->chan->mode = L2CAP_MODE_ERTM;
+		WRITE_ONCE(l2cap_pi(sk)->chan->mode, L2CAP_MODE_ERTM);
 	release_sock(sk);
 
 	bacpy(&addr.l2_bdaddr, dst);
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index 3656b4270610..1f71cbba12d5 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -3424,7 +3424,7 @@ static struct l2cap_chan *smp_add_cid(struct hci_dev *hdev, u16 cid)
 	}
 
 	chan->state = BT_LISTEN;
-	chan->mode = L2CAP_MODE_BASIC;
+	WRITE_ONCE(chan->mode, L2CAP_MODE_BASIC);
 	chan->imtu = L2CAP_DEFAULT_MTU;
 	chan->ops = &smp_root_chan_ops;
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

