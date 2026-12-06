Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517137;
	b=agQJtbVB4SmNmLaZ0TXi08wN8K3TpQTRtYdM76VwFF6KJu1V8cZPB1OuA3D/sc1tHFGh
	 YPzzqic4KOtnmfA/j7Op9lYp1Xmd/9USti2L0lxvw3XO+Hf8ClbGPyHb5jfJ2vVSJBzlx
	 K9SHCOdGph7IIDzK3EHYCrTJ0fyta+YCbJjHbSi80LZC7ERil0NGy1tXn5D7d3++LmfKV
	 qU08Gxc8pAZ0DLbYMhx3Y2WotDZqcZXQe4qM2a2GZ4R+0O/fyj52FsfHp9F9+I45gXN86
	 VCJW1Vv65Y3oDS31wPkDLNL209JY6gZu3g8YBrNZQZ1xbo/K+aT8vwrx4i0FOptC45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Xzn+ujBpvq7sk8yZflMGQgNAKApgsxlzD6en68H2CC8=;
	b=HjWCMIfzo+Y9Y5Awg3WxLqR/da84SJGOGpZ3FbaT83E9HGiWP1f/m+Fk/aM8mEOWgP4I
	 VBk34DzI39FIiZaTq5EWosHWK/KdCp4JTBlswjuzJfM8X8gQlZo3EhlkGlRrIiLB+If1h
	 0HwI9m8NlBB6nHJvJZAWuq4GgRcTL/zyW8uuEcS0JlhiFNrzNeEer14JsYs8atsmFIl4b
	 YDCq96LroZyDWtjcwRvMsVIjXdPHaSxOC+9GYN5QDgonRHNY6ZY3DWPISInTTTpnISb0j
	 pi5/Jd0DS/zv6VY9PlP2ywRSTsm+/wp1MO9uNz88MJMhVoUcWP90vMYE6Fmme3aqksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXPGiqFY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F0A606A322
	for <linux-bluetooth@vger.kernel.org>; Sun,  6 Dec 2026 00:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXPGiqFY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso19366015e9.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 16:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517136; x=1797121936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xzn+ujBpvq7sk8yZflMGQgNAKApgsxlzD6en68H2CC8=;
        b=dXPGiqFYyDNVqcwKoBQw2mvJZQCD1FQeYnuezU2+jLuv78HkixmYxbPUL8HW+izBf/
         4NV+wKUX3WW9ocPOr9/YdAHaF7XCYICYJr+BN6nMxhdDCmFFrTbngLFRigsPKBkmM9Si
         0YVuIu0A+dwXZTuzNVs3bcWN6QkihGlvzg7euy2/gJsjfonHhHit+7CmnAt+1onEGQLO
         Br00HTy06U3L98d8hbSRLfdxxf5Cd/XYz/2Eua0URI8LCopicB6ua31qaz2O9Abxk0fv
         I+IZv9StV1XNTjwWLC5PM3bgjR2U1nhyjz0+j8TaoozaDC+miJMwYW4De8KpqJZRHS9f
         GqTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517136; x=1797121936;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xzn+ujBpvq7sk8yZflMGQgNAKApgsxlzD6en68H2CC8=;
        b=O0qOkOkkANR7pwGt0YrXtIRBWkPRPYlM9l/hGvSIuIhoNrlG5TRYNZCcJ52i42jlqt
         c6q0Qr7JFX3Junqn8W0l6qu/AuD8UbHkKzC3FCtzh0t8slbxe/EgZiurhN+D7fVa3Ryj
         6QfnnR5pXNsoIAZWON+Vm9VlDzE6gr+mS+Xzkd6d756YaDkRlm2kVh38pXgQSF9UFD/U
         fTtfK2QnusVHBOlmVWTzM0QLcKTkAo0xw+cZzU+6R99/A/4sWDypiYWqRnA0O03l/n18
         oAbJQfh3KK4jKsS2qfOrmaH88q5xqYkeTRHbizbaDAZQArJJ4iYSmM1sd8A9MPXod9me
         gxXQ==
X-Gm-Message-State: APuU4Z8pHgyA2hqXjFKR5Qa/5bZQNsKHFVwX6lMaz1Aqyz+zsdFjqrzr
	389KHghI26J8G8SvmDLFSSvqX8iNk9hnZvlL/aWZnYBIha4gs+RHLHUW
X-Gm-Gg: AZFdTZfsrrZS040oUqCJTezvf8RZpNAY3AeJF8d9Ekof4RG4I/L6TXVCtnjCdm9bj3p
	IOTg8j202BJ4yO7y7/FrfFVRQUtYyyDdz2B3yIwHdWJ9yqrGfp8VhH1jaNDgDhdqddw7hVugCYT
	mT317BGO0lwewFA8Sy6I6IXfw0iOMVlq9Wx1+GSQoMXactf4m2Rf9DglCcQ5D0aZkz3INsoFVzu
	Fcd6ntdF+ww54bkskcOfw8B/EgGhQCpZJsqxG6yuDpzALeFor2PN4LfLjjWv8Xh314K9GKh5mwb
	HIfcTQR3p1Wio8MJ2+XpVqA/oWE4qCqEP5qgNkqPBggWg8OUk1ecH8lvg3L8KjS/1ApSAwU8cPO
	IpCwGvVo2Oa3yQ1ZHVLxZUU3qZQzIcDIhaME6oIhZW26rr+JbHRX7SSJcN5fush3Mx0lP3lGSrU
	lSh6CR51VJ5dj0Arac5pQYu94F5NYsdxl3mS35zW6bdITMczWkFj798pSc9nmWGTzweF2QADmN/
	60sPcYdyWDqWW8J4hQbkWOjqBRGyl2bA9hFX30r20mpL7oRcSSsEh6yiyV7WSd5LWSd+J21stXV
	zxZxI+rg9hHVVpKDtwe5aj4=
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bbeb6ec6a7mr129067135e9.2.1796517135678;
        Sat, 05 Dec 2026 16:32:15 -0800 (PST)
Received: from kali ([169.224.126.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm276945375e9.15.2026.12.05.16.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:32:15 -0800 (PST)
From: Ali Firas <alishmery18@gmail.com>
To: luiz.dentz@gmail.com,
	marcel@holtmann.org
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	iam@sung-woo.kim,
	pav@iki.fi,
	stable@vger.kernel.org
Subject: [PATCH v2] Bluetooth: SCO: avoid deadlock in sco_conn_free()
Date: Sun,  6 Dec 2026 03:32:03 +0300
Message-ID: <20261206003203.76893-1-alishmery18@gmail.com>
X-Mailer: git-send-email 2.53.0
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

sco_conn_free(), the struct sco_conn kref release, cancels the connection
timeout work synchronously with disable_delayed_work_sync().  It runs in
whatever lock context drops the last reference.  sco_sock_timeout(), the
work it cancels, takes lock_sock(sk).  When the last reference is dropped
under lock_sock(sk) while the work is running, disable_delayed_work_sync()
waits for the work and the work waits for the socket lock: an AB/BA
deadlock.

Commit 0f8a5dcc6664 ("Bluetooth: sco: Fix a race condition in
sco_sock_timeout()") moved the cancel out of lock_sock() on the
sco_sock_close() path.  sco_conn_del() still drops the last reference under
the socket lock: it holds lock_sock(sk) across sco_chan_del(), which
releases the socket's sco_conn reference, and on the teardown paths that is
the last one.  This happens on a failed outgoing link, shown here as
hci_conn_complete_evt() -> hci_sco_setup() -> sco_connect_cfm() ->
sco_conn_del().  The Disconnection Complete path (sco_disconn_cfm()) and
sco_sock_shutdown() reach sco_conn_free() under lock_sock(sk) the same way,
by inspection.

This is reachable by an unprivileged local user.  The stuck hci_rx_work
holds hdev->lock and hci_cb_list_lock, so Bluetooth stays unusable until
reboot.

On a PROVE_LOCKING kernel (bluetooth-next, 7.3.0-18264-gf57f78086ab5)
lockdep reports:

  WARNING: possible circular locking dependency detected
  kworker/u9:0 is trying to acquire lock:
   ((work_completion)(&(&conn->timeout_work)->work)), at: __flush_work
  but task is already holding lock:
   (sk_lock-AF_BLUETOOTH-BTPROTO_SCO), at: sco_conn_del

  -> #1 (sk_lock-AF_BLUETOOTH-BTPROTO_SCO):
         lock_sock_nested
         sco_sock_timeout
         process_one_work

  -> #0 ((work_completion)(&(&conn->timeout_work)->work)):
         __flush_work
         disable_delayed_work_sync
         sco_conn_put
         sco_chan_del
         sco_conn_del
         sco_connect_cfm
         hci_sco_setup
         hci_conn_complete_evt
         hci_event_packet
         hci_rx_work
         process_one_work

   Possible unsafe locking scenario:
         CPU0                    CPU1
         ----                    ----
    lock(sk_lock-AF_BLUETOOTH-BTPROTO_SCO);
                   lock((work_completion)(&(&conn->timeout_work)->work));
                   lock(sk_lock-AF_BLUETOOTH-BTPROTO_SCO);
    lock((work_completion)(&(&conn->timeout_work)->work));

   *** DEADLOCK ***

   locks held by kworker/u9:0:
    #2 (&hdev->lock), at: hci_conn_complete_evt
    #3 (hci_cb_list_lock), at: hci_sco_setup
    #4 (sk_lock-AF_BLUETOOTH-BTPROTO_SCO), at: sco_conn_del
   Workqueue: hci0 hci_rx_work

Fix it the way the ISO transport did in commit 200fa1629c57 ("Bluetooth:
ISO: avoid deadlocks in iso_sock_timeout"): move timeout_work out of the
refcounted struct sco_conn, which is freed under the socket lock, and into
struct sco_pinfo, so its lifetime follows the socket.  sco_conn_free() no
longer cancels the work; sco_sock_disable_timer() does the synchronous
cancel outside lock_sock() in sco_conn_del(), sco_sock_kill() and
sco_sock_close(), and asserts the socket lock is not held.

Pauli Virtanen proposed moving timeout_work into sco_pinfo in an RFC
("Bluetooth: SCO: remove sco_conn and simplify locking scheme").

Reproducer available on request.

Fixes: e6720779ae61 ("Bluetooth: SCO: Use kref to track lifetime of sco_conn")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Firas <alishmery18@gmail.com>
---

Notes:
    v2 base: bluetooth-next f57f78086ab5
    v1: https://patchwork.kernel.org/project/bluetooth/list/?series=1149255
    
    Since v1: rebased; the changelog explains the remaining teardown
    paths; the lockdep trace is from the current tree. The only
    conflict was comment-only, against 816fb1590a4c.
    
    Tested in QEMU (PROVE_LOCKING, KASAN) with a /dev/vhci controller:
    unpatched, the deadlock reproduced 20/20 with a Page Timeout on an
    outgoing connect, and 1/6 with an injected early link failure;
    patched, 0/6 and 0/12. A debug WARN for a socket freed with its
    timeout_work still armed fired 0/12 (4/4 with the cancel removed).
    sco-tester was not run locally.

 net/bluetooth/sco.c | 76 +++++++++++++++++----------------------------
 1 file changed, 28 insertions(+), 48 deletions(-)

diff --git a/net/bluetooth/sco.c b/net/bluetooth/sco.c
index 8be48ca9f4c5..b553f3ab57a8 100644
--- a/net/bluetooth/sco.c
+++ b/net/bluetooth/sco.c
@@ -46,8 +46,6 @@ struct sco_conn {
 	spinlock_t	lock;
 	struct sock	*sk;
 
-	struct delayed_work	timeout_work;
-
 	unsigned int    mtu;
 	struct kref	ref;
 };
@@ -69,6 +67,7 @@ struct sco_pinfo {
 	__u16		setting;
 	struct bt_codec codec;
 	struct sco_conn	*conn;
+	struct delayed_work	timeout_work;
 };
 
 /* ---- SCO timers ---- */
@@ -91,9 +90,6 @@ static void sco_conn_free(struct kref *ref)
 	 * left to release towards hcon here.
 	 */
 
-	/* Ensure no more work items will run before the connection is freed */
-	disable_delayed_work_sync(&conn->timeout_work);
-
 	kfree(conn);
 }
 
@@ -140,53 +136,45 @@ static struct sock *sco_sock_hold(struct sco_conn *conn)
 
 static void sco_sock_timeout(struct work_struct *work)
 {
-	struct sco_conn *conn = container_of(work, struct sco_conn,
-					     timeout_work.work);
-	struct sock *sk;
-
-	conn = sco_conn_hold_unless_zero(conn);
-	if (!conn)
-		return;
-
-	sco_conn_lock(conn);
-	if (!conn->hcon) {
-		sco_conn_unlock(conn);
-		sco_conn_put(conn);
-		return;
-	}
-	sk = sco_sock_hold(conn);
-	sco_conn_unlock(conn);
-	sco_conn_put(conn);
-
-	if (!sk)
-		return;
+	struct sco_pinfo *pi = container_of(work, struct sco_pinfo,
+					    timeout_work.work);
+	struct sock *sk = &pi->bt.sk;
 
 	BT_DBG("sock %p state %d", sk, sk->sk_state);
 
 	lock_sock(sk);
-	sk->sk_err = ETIMEDOUT;
-	sk->sk_state_change(sk);
+	if (!sock_flag(sk, SOCK_ZAPPED)) {
+		sk->sk_err = ETIMEDOUT;
+		sk->sk_state_change(sk);
+	}
 	release_sock(sk);
-	sock_put(sk);
 }
 
 static void sco_sock_set_timer(struct sock *sk, long timeout)
 {
+	lockdep_assert(lockdep_sock_is_held(sk));
+
+	cancel_delayed_work(&sco_pi(sk)->timeout_work);
+
 	if (!sco_pi(sk)->conn)
 		return;
 
 	BT_DBG("sock %p state %d timeout %ld", sk, sk->sk_state, timeout);
-	cancel_delayed_work(&sco_pi(sk)->conn->timeout_work);
-	schedule_delayed_work(&sco_pi(sk)->conn->timeout_work, timeout);
+	schedule_delayed_work(&sco_pi(sk)->timeout_work, timeout);
 }
 
 static void sco_sock_clear_timer(struct sock *sk)
 {
-	if (!sco_pi(sk)->conn)
-		return;
+	BT_DBG("sock %p state %d", sk, sk->sk_state);
+	cancel_delayed_work(&sco_pi(sk)->timeout_work);
+}
+
+static void sco_sock_disable_timer(struct sock *sk)
+{
+	lockdep_assert(!lockdep_sock_is_held(sk));
 
 	BT_DBG("sock %p state %d", sk, sk->sk_state);
-	cancel_delayed_work(&sco_pi(sk)->conn->timeout_work);
+	disable_delayed_work_sync(&sco_pi(sk)->timeout_work);
 }
 
 /* ---- SCO connections ---- */
@@ -210,7 +198,6 @@ static struct sco_conn *sco_conn_add(struct hci_conn *hcon)
 
 	kref_init(&conn->ref);
 	spin_lock_init(&conn->lock);
-	INIT_DELAYED_WORK(&conn->timeout_work, sco_sock_timeout);
 
 	hcon->sco_data = conn;
 	conn->hcon = hcon;
@@ -293,9 +280,10 @@ static void sco_conn_del(struct hci_conn *hcon, int err)
 	if (!sk)
 		return;
 
+	sco_sock_disable_timer(sk);
+
 	/* Kill socket */
 	lock_sock(sk);
-	sco_sock_clear_timer(sk);
 	sco_chan_del(sk, err);
 	release_sock(sk);
 	sock_put(sk);
@@ -577,6 +565,8 @@ static void sco_sock_kill(struct sock *sk)
 
 	BT_DBG("sk %p state %d", sk, sk->sk_state);
 
+	sco_sock_disable_timer(sk);
+
 	/* Sock is dead, so set conn->sk to NULL to avoid possible UAF */
 	lock_sock(sk);
 	if (sco_pi(sk)->conn) {
@@ -619,23 +609,11 @@ static void __sco_sock_close(struct sock *sk)
 /* Must be called on unlocked socket. */
 static void sco_sock_close(struct sock *sk)
 {
-	struct sco_conn *conn;
-
-	lock_sock(sk);
-	conn = sco_pi(sk)->conn;
-	if (conn)
-		sco_conn_hold(conn);
-	release_sock(sk);
-
-	if (conn)
-		disable_delayed_work_sync(&conn->timeout_work);
+	sco_sock_disable_timer(sk);
 
 	lock_sock(sk);
 	__sco_sock_close(sk);
 	release_sock(sk);
-
-	if (conn)
-		sco_conn_put(conn);
 }
 
 static void sco_sock_init(struct sock *sk, struct sock *parent)
@@ -667,6 +645,8 @@ static struct sock *sco_sock_alloc(struct net *net, struct socket *sock,
 	sk->sk_destruct = sco_sock_destruct;
 	sk->sk_sndtimeo = SCO_CONN_TIMEOUT;
 
+	INIT_DELAYED_WORK(&sco_pi(sk)->timeout_work, sco_sock_timeout);
+
 	sco_pi(sk)->setting = BT_VOICE_CVSD_16BIT;
 	sco_pi(sk)->codec.id = BT_CODEC_CVSD;
 	sco_pi(sk)->codec.cid = 0xffff;

base-commit: f57f78086ab54f3b3122fbaeba2c842ba7bb6d00
-- 
2.53.0

