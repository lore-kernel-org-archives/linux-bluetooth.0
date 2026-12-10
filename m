Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888959;
	b=0BuUulOBuIgnLdHoFoj5vd2ukWY0gyNPMHvXU7FNQWZnKoTmuJF26Lv5Dv+NVf5Pp1sC
	 7wQKNJy+hTI8uJIBu7WyHEWvVAHc6Q9TQXglKEBwRbSaV8uYeOI1Cq41AOG5C1/Ck9S+g
	 SL88nINY2VFvoZsR9l/LjcNrCz0rvRwrKIZ6kBrnt3ZhQi7X+uJ0uFhyV1FwkI3TpzhEw
	 WeiYWR2EYPZ7NeOflupq9CEU/nxQzH8h+GHUB8FjB9qvXBWy0BEyGze/PrDj9ZyOTB4gG
	 QsyyjA99NUmwpGATU/RfhynpNiDLYKvEoskiaVqWerG05j6Zl3XMoTx5wO4NkIa/r1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888959;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0+CLR93XCJmM/Y1effeLEhjQnTvp9ChzLqaRM2H8rco=;
	b=gWcsjDKWcKyysEfnsfjD5nZjwTo3O2l99XgCncuYq95sJDFfMAeGLT/7SVIlzWSvQJTy
	 krlixQaq+lrbd166oWnqZPY3oITf3rgzJGRps8WQNKBCJVbAvF5nn5cJCkMsKQ0YCd4EU
	 GITmsnqFpMPDS4nBf8nW076gN8g3bababxcItBQtDAtAEkTYYC66xs7A9tFE4YbbcuXbV
	 r1gXBgHsc2TDVAJMpDGZhpqVnjkA+afDz4/sAQvSLr5/GIi3njWZV5r14x6Qes9oLhhdy
	 S9TVV9MQwY1DZEzPsYDWEPsLCsAA1UkfL/ATOi9XwPoXyDMtcSzRRnaRvAFC8z550sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+QH2su6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F97D606A323;
	Thu, 10 Dec 2026 07:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+QH2su6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796888959;
	b=jGpx7QxffuEJDDBOTGMP6uDEtMXdEJ91m3YlWxsfSnufBvlYd7V9EWyxAaLglHduzagK
	 zYvIrDOvPDZ+IPS/wctbNMYeIjn9NSkoYIRy6HFwq+5d5YJ1GtHkwPUapY1tMcozKmMZ5
	 FkQvuWElHUyeXKsEgduDOAdMEXueJHb2iwCei8MXmHfC/ezeGiuIrZoUNaRQ5dckkIFZ7
	 OKtitCtTtWt/9Fvu9kNRoOGnS/kQ2N8/liDsoW62XscdxeGsOdmQPQItaJnbBratdrqkX
	 1VpP7IJvlDI3hrVHteaSBE9T+iGLX8tJjAoJ8IgyWTfec68B34EkRMv+j2gx/XCJdjA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796888959;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0+CLR93XCJmM/Y1effeLEhjQnTvp9ChzLqaRM2H8rco=;
	b=bWJscJQ/RirtMPFVbgxkf4mjl6SPolbm9DdjmOTzkKa49smNfDJFxpFpP5/OxA0Z7ySc
	 +OJtH6r3LNmC08Bc+bOYxUFwIade3pv1gPuayixuhDEqpICgZibVy+anakGgG7DYw5hqr
	 Ms+hvWODuQcGjhb1MooQgGGQ6puFVtFvVY2adp4P90S4Njjs03PrM3GvL4TwhTqqCY1WK
	 q+X7ECa3XK5LZO7xMZrdLvksZPCyoR8ZPl8izE3Hhj4YMzJL1GC1xO9mh1zhsWdyTQw2K
	 BFdUV8ZGTt7n4cfX0KobbgsX1BPO7JqYCSULochLmVIOoAkFf1MWrbiZtmi7cVvNX5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8216A1F0092B;
	Thu, 10 Dec 2026 07:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888959;
	bh=0+CLR93XCJmM/Y1effeLEhjQnTvp9ChzLqaRM2H8rco=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=I+QH2su6Q5rmAkp+izxThkQp61v+ZAQAcUzo7MPY5UKZQkS+2JMB6vHcnKDSxd+Vj
	 gO763tSe97FbvOyoOxtOcK87CfQpVIwjkXyiCZ7ZLBumm/CcjuXihr3YIHXFdXLDwb
	 V424uwClURQKT7eiwE++lJLKmgMsZYYRN7EqQdl2G8TIiEHAZWtJliCB79NBpeqSOg
	 RXeWB4YQytXH1XuRwlVHveBokBzs97RojcRNxULiLM+lm9+icXJIyuvhbxdvVML+OD
	 5axAu51YAP2Tk0EnHX86qFIQ3J7eUBlKBNlyoUaKlveDPVSsPqA9fdKyXr0Y/CRfhj
	 9562KLjsjgJsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D6D851E73;
	Thu, 10 Dec 2026 07:49:18 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: ISO: set BT_LISTEN under lock in
 iso_listen_{bis,cis}
Date: Thu, 10 Dec 2026 15:49:16 +0800
Message-ID: <20261210074916.512-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796888956; l=5879;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=ut45CXb0uUTVbgGcRvttMhY0AVD0DwWGwda7iI1qv3A=;
 b=m3+fyJKOGYFmVpY/2bvYFQOeim5eFdjNyEcC5FWG11+AjuiuudwH8pHMTGU4VrE+Uy1r/0SoI
 zhFI6lcHrBCCqufDIsj4HeaAhusa9YzkVDoKAMKMcVjmTKfHu1FSpzM
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

iso_sock_listen() drops sk_lock before calling iso_listen_bis() and only
sets sk->sk_state = BT_LISTEN after iso_listen_bis() has already
released both sk_lock and hdev->lock. This leaves three races:

1. Duplicate BIS listen bypasses -EADDRINUSE: iso_listen_bis() checks
   __iso_get_sock_listen_by_sid() before either socket enters BT_LISTEN.
   Two concurrent listen() calls on separate sockets bound to the same
   (src, dst, bc_sid) both pass the check and create duplicate PA_LINK
   connections and duplicate BT_LISTEN sockets. The same check-then-set
   gap exists in iso_listen_cis(), which drops iso_sk_list.lock before
   setting BT_LISTEN.

2. State resurrection after shutdown() or iso_conn_del(): while sk_lock
   is dropped before/after iso_listen_bis(), a concurrent
   shutdown(SHUT_RDWR) sets SOCK_ZAPPED without disconnecting hcon
   because sk_state is still BT_BOUND, or iso_conn_del() transitions
   sk_state to BT_CLOSED and sets SOCK_ZAPPED. iso_sock_listen() then
   blindly overwrites sk_state = BT_LISTEN, leaving a shut-down or
   closed socket registered as a listener and causing subsequent
   listen() calls for the same address/SID to fail with -EADDRINUSE.

3. Missing hci_conn_drop(hcon) in iso_listen_bis() if iso_chan_add()
   fails after hci_pa_create_sync() took a reference on hcon.

Fix these by checking SOCK_ZAPPED and sk_shutdown, performing the
duplicate listener lookup and BT_LISTEN transition atomically under
iso_sk_list.lock while still holding hdev->lock and sk_lock in
iso_listen_bis() (and under iso_sk_list.lock in iso_listen_cis()), and
dropping hcon if iso_chan_add() fails or a concurrent listener raced.

Fixes: 168e28305b87 ("Bluetooth: iso: Fix circular lock in iso_listen_bis")
Fixes: 555ff78fa719 ("Bluetooth: ISO: Reject concurrent BIS listener setup")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 net/bluetooth/iso.c | 79 +++++++++++++++++++++++++++++----------------
 1 file changed, 51 insertions(+), 28 deletions(-)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index e945bd2b33e5..1f2c6b2df49a 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -1484,7 +1484,7 @@ done:
 	return err;
 }
 
-static int iso_listen_bis(struct sock *sk)
+static int iso_listen_bis(struct sock *sk, int backlog)
 {
 	struct iso_conn *conn;
 	struct hci_conn *hcon;
@@ -1502,16 +1502,6 @@ static int iso_listen_bis(struct sock *sk)
 
 	BT_DBG("%pMR -> %pMR (SID 0x%2.2x)", &src, &dst, bc_sid);
 
-	write_lock(&iso_sk_list.lock);
-
-	if (__iso_get_sock_listen_by_sid(&src, &dst, bc_sid))
-		err = -EADDRINUSE;
-
-	write_unlock(&iso_sk_list.lock);
-
-	if (err)
-		return err;
-
 	hdev = hci_get_route(&dst, &src, src_type);
 	if (!hdev)
 		return -EHOSTUNREACH;
@@ -1519,11 +1509,20 @@ static int iso_listen_bis(struct sock *sk)
 	hci_dev_lock(hdev);
 	lock_sock(sk);
 
-	if (sk->sk_state != BT_BOUND || iso_pi(sk)->conn) {
+	if (sk->sk_state != BT_BOUND || iso_pi(sk)->conn ||
+	    sock_flag(sk, SOCK_ZAPPED) || sk->sk_shutdown) {
 		err = -EBADFD;
 		goto unlock;
 	}
 
+	read_lock(&iso_sk_list.lock);
+	if (__iso_get_sock_listen_by_sid(&iso_pi(sk)->src, &iso_pi(sk)->dst,
+					 iso_pi(sk)->bc_sid))
+		err = -EADDRINUSE;
+	read_unlock(&iso_sk_list.lock);
+	if (err)
+		goto unlock;
+
 	/* Fail if the QoS was set for the other type */
 	if (!iso_qos_check_type(&iso_pi(sk)->qos, BT_ISO_QOS_BCAST)) {
 		err = -EINVAL;
@@ -1555,9 +1554,32 @@ static int iso_listen_bis(struct sock *sk)
 	}
 
 	err = iso_chan_add(conn, sk, NULL);
-	iso_conn_put(conn);
-	if (err)
+	if (err) {
+		iso_conn_put(conn);
+		hci_conn_drop(hcon);
 		goto unlock;
+	}
+
+	write_lock(&iso_sk_list.lock);
+	if (__iso_get_sock_listen_by_sid(&iso_pi(sk)->src, &iso_pi(sk)->dst,
+					 iso_pi(sk)->bc_sid)) {
+		write_unlock(&iso_sk_list.lock);
+		iso_conn_lock(conn);
+		conn->sk = NULL;
+		iso_conn_unlock(conn);
+		iso_pi(sk)->conn = NULL;
+		iso_conn_put(conn);
+		iso_conn_put(conn);
+		hci_conn_drop(hcon);
+		err = -EADDRINUSE;
+		goto unlock;
+	}
+	sk->sk_max_ack_backlog = backlog;
+	sk->sk_ack_backlog = 0;
+	sk->sk_state = BT_LISTEN;
+	write_unlock(&iso_sk_list.lock);
+
+	iso_conn_put(conn);
 
 unlock:
 	release_sock(sk);
@@ -1566,7 +1588,7 @@ unlock:
 	return err;
 }
 
-static int iso_listen_cis(struct sock *sk)
+static int iso_listen_cis(struct sock *sk, int backlog)
 {
 	int err = 0;
 
@@ -1578,9 +1600,16 @@ static int iso_listen_cis(struct sock *sk)
 
 	write_lock(&iso_sk_list.lock);
 
-	if (__iso_get_sock_listen_by_addr(&iso_pi(sk)->src, &iso_pi(sk)->dst))
+	if (__iso_get_sock_listen_by_addr(&iso_pi(sk)->src, &iso_pi(sk)->dst)) {
 		err = -EADDRINUSE;
+		goto unlock;
+	}
 
+	sk->sk_max_ack_backlog = backlog;
+	sk->sk_ack_backlog = 0;
+	sk->sk_state = BT_LISTEN;
+
+unlock:
 	write_unlock(&iso_sk_list.lock);
 
 	return err;
@@ -1596,7 +1625,8 @@ static int iso_sock_listen(struct socket *sock, int backlog)
 	sock_hold(sk);
 	lock_sock(sk);
 
-	if (sk->sk_state != BT_BOUND) {
+	if (sk->sk_state != BT_BOUND || sock_flag(sk, SOCK_ZAPPED) ||
+	    sk->sk_shutdown) {
 		err = -EBADFD;
 		goto done;
 	}
@@ -1607,24 +1637,17 @@ static int iso_sock_listen(struct socket *sock, int backlog)
 	}
 
 	if (!bacmp(&iso_pi(sk)->dst, BDADDR_ANY)) {
-		err = iso_listen_cis(sk);
+		err = iso_listen_cis(sk, backlog);
 	} else {
 		/* Drop sock lock to avoid potential
 		 * deadlock with the hdev lock.
 		 */
 		release_sock(sk);
-		err = iso_listen_bis(sk);
-		lock_sock(sk);
+		err = iso_listen_bis(sk, backlog);
+		sock_put(sk);
+		return err;
 	}
 
-	if (err)
-		goto done;
-
-	sk->sk_max_ack_backlog = backlog;
-	sk->sk_ack_backlog = 0;
-
-	sk->sk_state = BT_LISTEN;
-
 done:
 	release_sock(sk);
 	sock_put(sk);
-- 
2.43.0



