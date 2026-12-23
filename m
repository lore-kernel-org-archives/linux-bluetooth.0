Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042413;
	b=hvo5j+qDQYWy736Z2CVuMqy5WgWyPVS0NzZQkkqj8rU/SZMbJu+5ecsfYV4AzFweN48u
	 3olGBC2jCXFLb8rjRr1aYmLqBjT7MosWEOC60iKwarNfK3OPaJDp4rXIDQqihlN21Bn3s
	 vJlDs8dpuPwu5+gZI1FMDE3iGBg2tm+YXaGOF2S2E14dodfnrIQSeZYtrffTMApYZszc1
	 6yuM+dbiuBGAUsTAYcmdUUjVHlM+XQcOnpjBkjxpX1Ao+VgWhz0ADn16FE+rUo51R9W8Z
	 3Yoz4b/Ifgmy33S93sbtVYuG+7yd86oH1HokOJqCw0oqD8yKfjNd14eY/8AmNP+FBLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hG169l8LROPQIOAz/HdfIp5qsYLM88pqdcvuli75X8U=;
	b=ohB8gaoFAK4h/6Ne+XJ3RTk/AcDEAeSsz+VqjLfiYafxCJhhM19KFKI/IUwfm5McLP6K
	 WNLcV8W/sqE0DRRFQtFmFUNfE8KBjuF58f4iy8tvJRqewX8mBWobo7K9Cu/y1pvpPbset
	 /B0EMtpq74uQqPf2bopzDgnZd28QghxdHW0ZaWhVAu/kOztZFb+S67xwzV3CGa9puGVoH
	 /lX/hq7xHrdKl1LXTJCBOLWqdeEY23hIzp6jZ6ApXFr9vad6kuvVcAgr8zG7jl3I/EIiO
	 sDUHP7Msk+d5fE7mn4dPjmnwA8tJt9GPP/+JSe5s/ieETq2P+EFMNkk+t6HKyx6D7NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlwJpeJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40FC606A31A;
	Wed, 23 Dec 2026 16:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlwJpeJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129871F000DA;
	Wed, 23 Dec 2026 16:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042412;
	bh=hG169l8LROPQIOAz/HdfIp5qsYLM88pqdcvuli75X8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LlwJpeJGfmCSV8ZTVvbPB0o9zmO+Rs4X3msJZRu06XgQ/lWujvJz16kQ9o4p9T3XV
	 UHWXUldjsr5dwHl1TJPoWV8qTTvQmkzc6qXqceqphp4BOsFnj3X/hSnOg1aXc+Y48h
	 ot+aK3amH6ulpemCRBzkzlSnnc2mLZUS2p/wLil9zwYSF+m8Zp6JQlJ9YCIWME+cVZ
	 Cmu4gTOjyvDU63MSb9FMbt+ip4iNdRqcKAMD5baHU/dv3Mva+n9wKzRY8fTi2fgALL
	 62a7AmleeP7oO1gBKtzcQvuMfoDcm45Trm3F2YQPyaYoNfCjsOhECORjaPB8z+K75i
	 tbvMCe/4LihnA==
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
Subject: [PATCH v3 2/9] Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
Date: Wed, 23 Dec 2026 16:10:25 +0000
Message-ID: <20261223161304.2290575-3-lee@kernel.org>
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

v2 => v3:
 - Reorder ahead of the reworked patches per Luiz Augusto von Dentz
 - Rebase onto latest linux-next (no functional change)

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
index c2e3327e6c14..a8b3b863e166 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -7835,6 +7835,7 @@ static struct l2cap_conn *l2cap_conn_add(struct hci_conn *hcon)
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
2.98.0.rc2.307.g244b56dba8-goog

