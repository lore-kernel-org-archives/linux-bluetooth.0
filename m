Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000970;
	b=zKPHaZsrfaflW2LsqyBWESA5fi5PnWKnv60syfmjD04TwAIZrwTqYeLuQyK0wnbaLhTP
	 CEPo4DMm2duWaqTTt7tW4FAPjHLbwx2IfAT00F8+Oo3ioI3aFaXGIsT0rY5ilnjWIkEZV
	 HWpy37HfPJlzDSQkEvhGpPMsexCpQqWsdrNsGymZyn7ML66pcVyx4Rl01OEtiIEQz+b4g
	 shs6XlqTN9GPMAIhoI0UDQB50rTn8ptxqTr2Y1n6VPk/6t/BpWv6S86RvJCDmExvjWxmK
	 wEGr+ZcO6Nk6ANy82frmyCnV6AfBv1d9CzODqKjy6mGa38l2GmUb+w7Nboji2I9gt+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p/QEA9sJpwN/GUda4E5uMVE4clGxlPEXRZoj4/Cvi7o=;
	b=nciU4yKfRQs8LPrb/PKy0dK6ISq9u5VB1G6jsm0Mlr+PNTpoLsoL8ffx1AiJlJ1Dfadk
	 whZFuzXFXfNn3TPn9V6sPZOUtVH1bpFkmfv/2XXEttAbufbCoqesmbF4LUHKMfB7QjV4b
	 TwlaJ9bvNV5kPbT9Cq4QRs984CRcL3jAazztkZGghLS6YfjdKpkaHYd+ZQgatJU0l/bNc
	 WYV3oGhWi1r/fhPRwybpPAXGZjiVeXVSMFNovQI8IueKQQsvk5YVAYV7ZJbMYQX+ozBXV
	 u/tWfB5ivh1V9bLbS97OSuoGVYM3DwErJH8RQI6kTHxWiAHyxrCj9vA43gNnAdtcT+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GSKam/Ae";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9A4606A329;
	Fri, 11 Dec 2026 14:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSKam/Ae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7381F01565;
	Fri, 11 Dec 2026 14:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000970;
	bh=p/QEA9sJpwN/GUda4E5uMVE4clGxlPEXRZoj4/Cvi7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GSKam/AeRHDFLNc6PxNyOb8Atrm1preF3qDqYucQ2TA5gzGh9sqPRX+rChHi7DCs0
	 P76Zujlf/ZaBceVLR26epWy5ns2yOv90Q9zQ/SyOMqKByRJykUdXh/S5Kau2YkJ5d7
	 /DMDHKu9BhxehMctj3XH3JNB0m03bI2DrkFaJBFL2QJQu2Zz8yD6AJBYoM/LWKgXt1
	 k/nPZDxM5OAs0dK6AWzLKaN/KhS5DjHk1k+nkucvWGlbClxZuhK3OH23m+Tmi+n0wy
	 8BoFYSES/VQsan6FFirEFLLNaBPfItRI3MbkEFtNM5CV50GDdsEG3muHN2dds2fC5+
	 /4hY/w3LL9xuw==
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
Subject: [PATCH 3/9] Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
Date: Fri, 11 Dec 2026 14:54:03 +0000
Message-ID: <20261211145535.4008466-4-lee@kernel.org>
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

l2cap_sock_setsockopt() calls smp_conn_security() while holding only
the ATT channel lock and socket lock, without holding conn->lock.
smp_conn_security() reads conn->smp unlocked and calls
l2cap_chan_lock(chan) while a concurrent l2cap_conn_del() ->
smp_teardown_cb() can clear conn->smp and drop the last reference to
chan, causing a use-after-free.

Add a leaf spinlock conn->smp_lock to protect clearing conn->smp in
smp_teardown_cb() and taking a reference with
l2cap_chan_hold_unless_zero() in smp_conn_security(), re-checking
conn->smp after acquiring the channel lock and releasing the reference
before returning.

Fixes: fc75cc8684d2 ("Bluetooth: Fix locking of the SMP context")
Closes: https://sashiko.dev/#/bug/linux-3afcf5d1-2211-4635-a704-8b7e78e213f7
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 include/net/bluetooth/l2cap.h |  2 ++
 net/bluetooth/l2cap_core.c    |  1 +
 net/bluetooth/smp.c           | 18 ++++++++++++++++--
 3 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/include/net/bluetooth/l2cap.h b/include/net/bluetooth/l2cap.h
index 627b8c1f342f..96e835b0c173 100644
--- a/include/net/bluetooth/l2cap.h
+++ b/include/net/bluetooth/l2cap.h
@@ -660,6 +660,8 @@ struct l2cap_conn {
 
 	__u8			disc_reason;
 
+	/* Protects conn->smp pointer lookup against teardown */
+	spinlock_t		smp_lock;
 	struct l2cap_chan	*smp;
 
 	struct list_head	chan_l __guarded_by(&lock);
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index c29d90865024..8b9ee8ef3d41 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -7823,6 +7823,7 @@ static struct l2cap_conn *l2cap_conn_add(struct hci_conn *hcon)
 	     hci_dev_test_flag(hcon->hdev, HCI_FORCE_BREDR_SMP)))
 		conn->local_fixed_chan |= L2CAP_FC_SMP_BREDR;
 
+	spin_lock_init(&conn->smp_lock);
 	scoped_guard(mutex_init, &conn->lock) {
 		INIT_LIST_HEAD(&conn->chan_l);
 	}
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index 62a6b1e8f7cb..3656b4270610 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -2431,7 +2431,11 @@ int smp_conn_security(struct hci_conn *hcon, __u8 sec_level)
 		if (smp_ltk_encrypt(conn, hcon->pending_sec_level))
 			return 0;
 
+	spin_lock(&conn->smp_lock);
 	chan = conn->smp;
+	if (chan)
+		chan = l2cap_chan_hold_unless_zero(chan);
+	spin_unlock(&conn->smp_lock);
 	if (!chan) {
 		bt_dev_err(hcon->hdev, "security requested but not available");
 		return 1;
@@ -2439,6 +2443,11 @@ int smp_conn_security(struct hci_conn *hcon, __u8 sec_level)
 
 	l2cap_chan_lock(chan);
 
+	if (!READ_ONCE(conn->smp)) {
+		ret = 1;
+		goto unlock;
+	}
+
 	/* If SMP is already in progress ignore this request */
 	if (chan->data) {
 		ret = 0;
@@ -2480,6 +2489,7 @@ int smp_conn_security(struct hci_conn *hcon, __u8 sec_level)
 
 unlock:
 	l2cap_chan_unlock(chan);
+	l2cap_chan_put(chan);
 	return ret;
 }
 
@@ -3159,7 +3169,9 @@ static void smp_teardown_cb(struct l2cap_chan *chan, int err)
 	if (chan->data)
 		smp_chan_destroy(conn);
 
-	conn->smp = NULL;
+	spin_lock(&conn->smp_lock);
+	WRITE_ONCE(conn->smp, NULL);
+	spin_unlock(&conn->smp_lock);
 	l2cap_chan_put(chan);
 }
 
@@ -3263,7 +3275,9 @@ static void smp_ready_cb(struct l2cap_chan *chan)
 	 * l2cap_core.c ensures that there's no risk this function won't
 	 * get called if smp_new_conn_cb was previously called.
 	 */
-	conn->smp = chan;
+	spin_lock(&conn->smp_lock);
+	WRITE_ONCE(conn->smp, chan);
+	spin_unlock(&conn->smp_lock);
 
 	if (hcon->type == ACL_LINK && test_bit(HCI_CONN_ENCRYPT, hcon->flags))
 		bredr_pairing(chan);
-- 
2.56.1.987.g2ec0ab4260-goog

