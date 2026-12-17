Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510610;
	b=vDfXDaW7tsuI3SSieb9lKYV9IWwzd/tVZvweWdK8xdA/Eqq137gVq01M0jXlWyQsMB2o
	 1VjvZv3ZVhYItCY1hDDRLmzN0D6VSXtGeaJqOsepRtARebjbAepCmLndjqKB4+MPKSzUL
	 aKgacfUpGVS3bFR1dsDZnRspi4GouVnMGM/SCCiJaTM2ecVo67vYsDPCNgd1+pEpHUMaO
	 2DdVebUSEx9IN8C67RkRbJT+fLdXTsL0sFQ6t3slzaH3Se9VZQ68/Z0QikhNarQK+C5/X
	 z7U7l5EQ5lFqJ5Fh0u+I5AVwp4z1ZOyBiJGamhF8bZBJ2I5MbtvpQ+XiIqlSVANTfqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jOeWkD1YnTInYyjSDJPkcpMhvyJCh0DyTcRLMeG/VE8=;
	b=kuZrCHHVXqlxHGhm9li89esG3zGUpL1jYOl5wJJ9A+oWbr/OAUGSBHMuuLbsa1rp1WUy
	 WyTmXA9/Axmolyyxs4NDBww6JYWro2ZkwBttB81U5nXfjDjlzUbfU5WSJaq+hi5Zoy2V4
	 72ZBK//DdBtBmi3vPuM/SFDH96XBXLYY13uW2wf6dFMkbT3RX5lf9HoLjQFt05PrKYFRa
	 S79JnQAwBT50I/u2wjR/B5rv8jBK1DdP0lam5+i3TKWlogAtzrMayLVF8NKm4QkJrZfxn
	 e2Mt8JE/LxkhLB+0LJDbwgW/KqTWQWc0FH0/oB228SwlhHmtDgUXq5RnYVtTldcMFvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/8/GvAA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC29606A32D;
	Thu, 17 Dec 2026 12:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/8/GvAA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEBC31F00936;
	Thu, 17 Dec 2026 12:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510610;
	bh=jOeWkD1YnTInYyjSDJPkcpMhvyJCh0DyTcRLMeG/VE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/8/GvAAl8KefX2YMowph6y/0yjzk9LiMdhzgG4mXvPmCEiCKc333B2Qyr1bRntr0
	 HqRXIrNCUIkHhm+8L27tjwSW6bXi7ZpONEZIvQvyB8uRPMuZqmTyoDOXofRmQWR/Ni
	 bAibxBIL6cUDys63/PhArqepvGu+Nmqu2btiSN2wJ79putg8YSr0GdomzX5GRe6Ude
	 yo8TKGb6iSOFbWUdykKsZUaG/80D4wl8WhP27IflDBB4DC/dNuwyIs8Jx3qe1KxI5w
	 iBVcGqkUjPJG7zSpxxU8tywOUTTsAPjruNeK5IxB0AntMW+vfz+OWYmXheO9DX+bPn
	 BhCzPSIsXS65Q==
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
Subject: [PATCH v2 3/9] Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
Date: Thu, 17 Dec 2026 12:27:37 +0000
Message-ID: <20261217122930.2573814-4-lee@kernel.org>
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

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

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
index e60795d3c272..0df82cc754f7 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

