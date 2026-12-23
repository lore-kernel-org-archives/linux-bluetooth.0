Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042488;
	b=dZRDo4heZxRH81AfLwugK8AjOl/TwIzcjUM5VLolROaM/ovpP5HN6Rk2EasQtApqFJ2n
	 vSWd08fHILou86LwNthcGBYmnTWqjjHk5jEhmS1uwsugjNbipLX52GKf15a6UEdLtEfLq
	 IKk6J9apHAdll2Xeh5QfTNmFlf+0Y/DzbpUElJOKUX/b4o3JDfTGPU5mk0oWzGi59BW9t
	 p/FfUzqnlIhkSgYvX4xu74hwtZjCDi0YMvn8h4BWF0mi9UFqHX2vgtYq7vk6o21bSf2WR
	 Bi+G45oDpakLgGKbDSDsk580zWbSh1hmq8hNjGqwAfwNLc+Zo1YCl2QcUmGtXjXbYow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6aUUBFt/WPyjks0DwDtqtVlDuvS1Bq1sGgpUxheAGe8=;
	b=H01WBW/eQHVeZ1IrDfBiYpzLRB8w1vqG5fMmw6ePBD/xaDucJ0C6uhifdrvbDLoF7pcU
	 bOdfRztrxia8YpmCVNazNLemmuWl6y2+hAuEy8QQftmOcTtjVTy9ZpQg59K8q6hPYbMDI
	 DI5LhQs67QfsveEMDaoibZQlxEzP5yRJRppB7dHMb0i2gSRxwjDPjX1wdToL6/0h8UQL6
	 NgQF6IwzgdElPcmUE+KgaBmtiVAVwpdvgNPSFpJ0En1lqBkFb06Kgjt8YsWaznE5KkgaA
	 bGlYEzWn5xDcLaPyH8Qc2nkOW9P05atcyMFOGsZsuc2CSghL+Ofj30d0UFuevLkYkGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMNzAB5p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1AD606A31A;
	Wed, 23 Dec 2026 16:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMNzAB5p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97CE1F000D9;
	Wed, 23 Dec 2026 16:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042488;
	bh=6aUUBFt/WPyjks0DwDtqtVlDuvS1Bq1sGgpUxheAGe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fMNzAB5pCmYjNFkMB9ZTs7Sr9nVbB9N7uCHSasHKg517lunc+yqRKAc1wdyzypGst
	 b+4AIPU45JUMTT/HWOD+tCrv6NaSZyAFbiEOBSysKB59gpEdFqolN7X1TDZMLXyUHY
	 /uXz2bEXIZcp352Wnkq/QlBFUy0yR2R/X3GSmOqOojCnhNbSyxwsGEdnqfTLZjxo7T
	 nV4oLsKGPbv9N3kMAALahGn42f0OrCcpQaE6Gf/dDXdOBfA2AJDRIP1p79liZG2+OG
	 dpsBkEZV685KA2gLVYLwSleGez+eqWUPH4OlnELQlcDGsjLOvtbm7oyCR3ISAlbzij
	 XTTNV3bXZ602g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 6/9] Bluetooth: hci_debugfs: Synchronise vendor_diag_write() with unregister
Date: Wed, 23 Dec 2026 16:10:29 +0000
Message-ID: <20261223161304.2290575-7-lee@kernel.org>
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

vendor_diag_write() can run concurrently with hci_unregister_dev()
because debugfs entries are only removed in hci_release_dev().  Since
hci_unregister_dev() sets HCI_UNREGISTER, removes hdev from
hci_dev_list, calls synchronize_srcu(&hdev->srcu), disables cmd_work,
and tears down driver state before hci_dev_do_close() acquires
hdev->req_lock, holding only hci_req_sync_lock() allows
vendor_diag_write() to invoke hdev->set_diag() after teardown has begun,
stalling on disabled cmd_work, leaking queued command skbs, or
submitting URBs to a disconnecting interface.

Add refcount-free hci_dev_srcu_read_lock() and
hci_dev_srcu_read_unlock() helpers (avoiding hci_dev_put() inside a
debugfs write callback, which would self-deadlock on
debugfs_remove_recursive() in hci_release_dev()), acquire the hdev SRCU
read section and hci_req_sync_lock() in vendor_diag_write(), and return
-ENODEV if hdev has been removed from hci_dev_list or has HCI_UNREGISTER
set.

Fixes: e04480920d1e ("Bluetooth: defer cleanup of resources in hci_unregister_dev()")
Closes: https://sashiko.dev/#/bug/linux-d9f52b97-3151-471b-9a8d-e24c9783135c
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Add refcount-free hci_dev_srcu_read_lock() and
   hci_dev_srcu_read_unlock() helpers and hold the hdev SRCU read
   section across hci_req_sync_lock() and hdev->set_diag() in
   vendor_diag_write()
 - Shorten subject to satisfy GitLint line length
 - Rebase onto latest linux-next

v1 => v2:
 - Hold hci_req_sync_lock() around the HCI_UNREGISTER check before
   touching HCI_QUIRK_NON_PERSISTENT_DIAG in vendor_diag_write()
 - Rebase onto latest linux-next

 include/net/bluetooth/hci_core.h |  2 ++
 net/bluetooth/hci_core.c         | 28 ++++++++++++++++++++++++++++
 net/bluetooth/hci_debugfs.c      | 23 +++++++++++++++++------
 3 files changed, 47 insertions(+), 6 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaaeb7f..41a8c2ea7482 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -1864,6 +1864,8 @@ static inline void *hci_get_priv(struct hci_dev *hdev)
 }
 
 struct hci_dev *hci_dev_get(int index);
+int hci_dev_srcu_read_lock(struct hci_dev *hdev, int *srcu_index);
+void hci_dev_srcu_read_unlock(struct hci_dev *hdev, int srcu_index);
 struct hci_dev *hci_get_route(bdaddr_t *dst, bdaddr_t *src, u8 src_type);
 
 struct hci_dev *hci_alloc_dev_priv(int sizeof_priv);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..a6b822fcb818 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -102,6 +102,34 @@ static void hci_dev_put_srcu(struct hci_dev *hdev, int srcu_index)
 	hci_dev_put(hdev);
 }
 
+/* Acquire the SRCU read lock for an already-pinned hdev if it is still
+ * registered in hci_dev_list, without taking or dropping a device reference.
+ */
+int hci_dev_srcu_read_lock(struct hci_dev *hdev, int *srcu_index)
+	__context_unsafe(/* conditional locking vs return */)
+{
+	struct hci_dev *d;
+	int err = -ENODEV;
+
+	read_lock(&hci_dev_list_lock);
+	list_for_each_entry(d, &hci_dev_list, list) {
+		if (d == hdev) {
+			*srcu_index = srcu_read_lock(&hdev->srcu);
+			err = 0;
+			break;
+		}
+	}
+	read_unlock(&hci_dev_list_lock);
+
+	return err;
+}
+
+void hci_dev_srcu_read_unlock(struct hci_dev *hdev, int srcu_index)
+	__context_unsafe(/* conditional locking vs return */)
+{
+	srcu_read_unlock(&hdev->srcu, srcu_index);
+}
+
 /* ---- Inquiry support ---- */
 
 bool hci_discovery_active(struct hci_dev *hdev)
diff --git a/net/bluetooth/hci_debugfs.c b/net/bluetooth/hci_debugfs.c
index 1af68bfc2257..4e3da1770360 100644
--- a/net/bluetooth/hci_debugfs.c
+++ b/net/bluetooth/hci_debugfs.c
@@ -1363,13 +1363,23 @@ static ssize_t vendor_diag_write(struct file *file, const char __user *user_buf,
 				 size_t count, loff_t *ppos)
 {
 	struct hci_dev *hdev = file->private_data;
+	int err, srcu_index;
 	bool enable;
-	int err;
 
 	err = kstrtobool_from_user(user_buf, count, &enable);
 	if (err)
 		return err;
 
+	err = hci_dev_srcu_read_lock(hdev, &srcu_index);
+	if (err)
+		return err;
+
+	hci_req_sync_lock(hdev);
+	if (hci_dev_test_flag(hdev, HCI_UNREGISTER)) {
+		err = -ENODEV;
+		goto unlock;
+	}
+
 	/* When the diagnostic flags are not persistent and the transport
 	 * is not active or in user channel operation, then there is no need
 	 * for the vendor callback. Instead just store the desired value and
@@ -1380,12 +1390,9 @@ static ssize_t vendor_diag_write(struct file *file, const char __user *user_buf,
 	     hci_dev_test_flag(hdev, HCI_USER_CHANNEL)))
 		goto done;
 
-	hci_req_sync_lock(hdev);
 	err = hdev->set_diag(hdev, enable);
-	hci_req_sync_unlock(hdev);
-
 	if (err < 0)
-		return err;
+		goto unlock;
 
 done:
 	if (enable)
@@ -1393,7 +1400,11 @@ static ssize_t vendor_diag_write(struct file *file, const char __user *user_buf,
 	else
 		hci_dev_clear_flag(hdev, HCI_VENDOR_DIAG);
 
-	return count;
+unlock:
+	hci_req_sync_unlock(hdev);
+	hci_dev_srcu_read_unlock(hdev, srcu_index);
+
+	return err < 0 ? err : count;
 }
 
 static const struct file_operations vendor_diag_fops = {
-- 
2.98.0.rc2.307.g244b56dba8-goog

