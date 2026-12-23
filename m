Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042556;
	b=jPkdfQ3s59XIR6vSCfr0WRfEXiIAeXWwtl5JsTqZYSqrCpdHe6EGjePKyp3OcIFQIYXz
	 apFn6pT2VnKAwL4Tt2em5n0892FNCNET97scn/z6C75byJSKbSlusoDLyrARNVQJZSRn1
	 bgBGfMK6YwzRLvx41CBz7LTPSxekE3UdTq9IrpwiQpKOStYTKAF0l0zc99FN42VIu2k2B
	 Sep9eD4ig4afIuCS1+lDBzRugMAMrT5NXMT8ru/Y5ciBFQeVMyW90b5voWPktDy1inVu3
	 /aQjJiMCcV5BuV6OjoezS5mMZ4gEX/JBwBhppyHdWohSBAFF+jTmQNvDlibFXcANszw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bZSq1xVSVSXk3SsiPqOf5QYB9yk8U0RAda9u9cbqibE=;
	b=K9GP0PO6ir8r2pgYQ2sQqv4MQBeRLUxOdU4tlFVvF6ZMN5Qre9HaRHk/iMVvaId/lshv
	 R22bI9TaLIxJpApEKI2iDds09VxHLGYS1ubQo2WrS1dgk34S+obtGGGB6i45KSrHwRqvp
	 VEFfbE1el80JojTir25QBPJ+wocJ3dgyRneHD2Ey2o56wyNe0SY5JTMnVhldVWzo4WW/R
	 XiHz3Anz156/qO4wG8iWGbummjFq0tZ/qLaqPB8lpeBxFmUBcBQynNTd7VDV4587V3iUb
	 DJwCj6NZJ98CP+fcLXgXQJqWMmKcdL+6jyMfLhCBpf+wIRVFMFIJM7ntibC4gwkplXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgQZXueN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D605C606A31A;
	Wed, 23 Dec 2026 16:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgQZXueN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4524F1F000D9;
	Wed, 23 Dec 2026 16:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042556;
	bh=bZSq1xVSVSXk3SsiPqOf5QYB9yk8U0RAda9u9cbqibE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NgQZXueNOlXgXYciTM2hEFJLGinajRrBHM9RwOz5LDKO6QJoFy2IlwFpq7ALvCsyn
	 0nClaU4a3I9Rk3tEO7fA/zV3e1BwLuzJHaRlckBSHwQMhA6quDQom5hEYIFdHJoqfh
	 dMAUPhfpnNV67KHLc3NoPu0TJPMMRXPSC1Htfl5VOawAx5TMcbx7efdYdjeGOIijc/
	 u8g8WTHVMRdxGSS1VhNBk1D9Oj45URzYCSih9YI2nJil1621+V+o9RosqLdp7FokX7
	 dT/jSt1ZbsvzW+eBPyP3Ln5cbNUAi2QID1CXvfuoEXWTt1wkbsnyjWGT+/P4o5LJHN
	 Yt/5IQ8OMNPzQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 9/9] Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock
Date: Wed, 23 Dec 2026 16:10:32 +0000
Message-ID: <20261223161304.2290575-10-lee@kernel.org>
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

Writers to hdev->long_term_keys are not serialised with each other:
mgmt load_long_term_keys() and unpair_device() run under hdev->lock
while SMP modifies the list under l2cap_chan_lock() without
hdev->lock.  In addition, smp_chan holds raw smp->ltk and
smp->responder_ltk pointers that can be removed and freed concurrently
via unpair_device() or hci_smp_ltks_clear(), and
hci_conn_key_enc_size() returns a raw pointer into an RCU-protected
key entry after dropping rcu_read_lock().

Add a dedicated hdev->ltks_lock leaf mutex (mirroring
hdev->link_keys_lock) to serialise all writers of
hdev->long_term_keys, make hci_add_ltk() void while providing a
refcounted hci_add_ltk_ref() helper and hci_ltk_put() (using
call_rcu() and kfree_sensitive() on final release so key material is
zeroed, with rcu_barrier() in bt_exit() to drain pending callbacks
before module unload), and replace matching or re-keyed entries via
list_replace_rcu() so readers never observe torn fields.  In
smp_cancel_and_remove_pairing(), unlink active smp LTKs under
l2cap_chan_lock() and run hci_remove_ltk() after releasing it so an
in-flight SMP handler cannot leave an orphaned LTK behind.  Finally,
read key encryption size by value under rcu_read_lock() in
hci_conn_key_enc_size() and validate/update the stored size atomically
under link_keys_lock or ltks_lock in hci_conn_update_key_enc_size() so
concurrent RCU replacements cannot cause a use-after-free or downgrade
check race.

Fixes: 970d0f1b2803 ("Bluetooth: Convert LTK list to RCU")
Closes: https://sashiko.dev/#/bug/linux-c0684664-c083-4278-ba43-09096d0f3a4e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Publish list_replace_rcu() before scanning and deleting stale
   identity-address duplicate LTKs in smp_notify_ltk()
 - Validate and update stored key encryption size atomically under
   link_keys_lock or ltks_lock in hci_conn_update_key_enc_size()
 - Free released smp_ltk entries via call_rcu() and kfree_sensitive() so
   key material is zeroed, with rcu_barrier() in bt_exit() to drain
   callbacks before module unload
 - Rebase onto latest linux-next

v1 => v2:
 - Make hci_add_ltk() void and document ltks_lock rules
 - Copy immutable LTK fields under ltks_lock, remove the newly inserted
   LTK on OOM in smp_notify_ltk(), unlink active SMP LTKs and call
   hci_remove_ltk() after l2cap_chan_unlock(), drop stale
   identity-address duplicates, and free LTK entries with
   kfree_sensitive()
 - Return key encryption size by value under rcu_read_lock() from
   hci_conn_key_enc_size() so concurrent RCU replacements cannot UAF
 - Rebase onto latest linux-next

 include/net/bluetooth/hci_core.h |  18 +++-
 net/bluetooth/af_bluetooth.c     |   3 +
 net/bluetooth/hci_conn.c         |  55 +++++++++--
 net/bluetooth/hci_core.c         | 113 +++++++++++++++++++---
 net/bluetooth/hci_event.c        |  38 ++++----
 net/bluetooth/smp.c              | 161 ++++++++++++++++++++++---------
 6 files changed, 297 insertions(+), 91 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index ffff4b3dcbdc..5da91d637dea 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -199,6 +199,7 @@ struct smp_csrk {
 struct smp_ltk {
 	struct list_head list;
 	struct rcu_head rcu;
+	struct kref ref;
 	bdaddr_t bdaddr;
 	u8 bdaddr_type;
 	u8 authenticated;
@@ -578,6 +579,8 @@ struct hci_dev {
 	/* Serializes the writers of link_keys, see hci_add_link_key() */
 	struct mutex		link_keys_lock;
 	struct list_head	long_term_keys;
+	/* Serializes the writers of long_term_keys, see hci_add_ltk() */
+	struct mutex		ltks_lock;
 	struct list_head	identity_resolving_keys;
 	/* Serializes the writers of identity_resolving_keys, see hci_add_irk() */
 	struct mutex		irks_lock;
@@ -1975,17 +1978,24 @@ struct link_key *__hci_add_link_key(struct hci_dev *hdev, struct hci_conn *conn,
 				    bdaddr_t *bdaddr, u8 *val, u8 type,
 				    u8 pin_len, bool *persistent);
 void hci_del_link_key(struct hci_dev *hdev, struct link_key *key);
-u8 *hci_conn_key_enc_size(struct hci_conn *conn);
+u8 hci_conn_key_enc_size(struct hci_conn *conn);
+bool hci_conn_update_key_enc_size(struct hci_conn *conn, u8 enc_size);
 struct link_key *hci_find_link_key(struct hci_dev *hdev, bdaddr_t *bdaddr);
 struct link_key *hci_add_link_key(struct hci_dev *hdev, struct hci_conn *conn,
 				  bdaddr_t *bdaddr, u8 *val, u8 type,
 				  u8 pin_len, bool *persistent);
-struct smp_ltk *hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
-			    u8 addr_type, u8 type, u8 authenticated,
-			    u8 tk[16], u8 enc_size, __le16 ediv, __le64 rand);
+void hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
+		 u8 addr_type, u8 type, u8 authenticated,
+		 u8 tk[16], u8 enc_size, __le16 ediv, __le64 rand);
+struct smp_ltk *hci_add_ltk_ref(struct hci_dev *hdev, bdaddr_t *bdaddr,
+				u8 addr_type, u8 type, u8 authenticated,
+				u8 tk[16], u8 enc_size, __le16 ediv,
+				__le64 rand);
 struct smp_ltk *hci_find_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 			     u8 addr_type, u8 role);
 int hci_remove_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 bdaddr_type);
+void hci_del_ltk(struct hci_dev *hdev, struct smp_ltk *ltk);
+void hci_ltk_put(struct smp_ltk *ltk);
 void hci_smp_ltks_clear(struct hci_dev *hdev);
 int hci_remove_link_key(struct hci_dev *hdev, bdaddr_t *bdaddr);
 
diff --git a/net/bluetooth/af_bluetooth.c b/net/bluetooth/af_bluetooth.c
index 5b8cf1463360..590c8e439d9f 100644
--- a/net/bluetooth/af_bluetooth.c
+++ b/net/bluetooth/af_bluetooth.c
@@ -23,6 +23,7 @@
 
 #include <linux/module.h>
 #include <linux/debugfs.h>
+#include <linux/rcupdate.h>
 #include <linux/stringify.h>
 #include <linux/sched/signal.h>
 
@@ -1012,6 +1013,8 @@ static void __exit bt_exit(void)
 	bt_leds_cleanup();
 
 	debugfs_remove_recursive(bt_debugfs);
+
+	rcu_barrier();
 }
 
 subsys_initcall(bt_init);
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index e2f9be1f91c3..066e56ee1045 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -3528,28 +3528,67 @@ void hci_conn_tx_dequeue(struct hci_conn *conn)
 	kfree_skb(skb);
 }
 
-u8 *hci_conn_key_enc_size(struct hci_conn *conn)
+u8 hci_conn_key_enc_size(struct hci_conn *conn)
 {
 	if (conn->type == ACL_LINK) {
 		struct link_key *key;
+		u8 pin_len;
 
+		rcu_read_lock();
 		key = hci_find_link_key(conn->hdev, &conn->dst);
-		if (!key)
-			return NULL;
+		pin_len = key ? READ_ONCE(key->pin_len) : 0;
+		rcu_read_unlock();
 
-		return &key->pin_len;
+		return pin_len;
 	} else if (conn->type == LE_LINK) {
 		struct smp_ltk *ltk;
+		u8 enc_size;
 
+		rcu_read_lock();
 		ltk = hci_find_ltk(conn->hdev, &conn->dst, conn->dst_type,
 				   conn->role);
-		if (!ltk)
-			return NULL;
+		enc_size = ltk ? READ_ONCE(ltk->enc_size) : 0;
+		rcu_read_unlock();
 
-		return &ltk->enc_size;
+		return enc_size;
 	}
 
-	return NULL;
+	return 0;
+}
+
+bool hci_conn_update_key_enc_size(struct hci_conn *conn, u8 enc_size)
+{
+	struct hci_dev *hdev = conn->hdev;
+	bool valid = true;
+
+	if (conn->type == ACL_LINK) {
+		struct link_key *key;
+
+		mutex_lock(&hdev->link_keys_lock);
+		key = hci_find_link_key(hdev, &conn->dst);
+		if (key) {
+			if (enc_size < key->pin_len)
+				valid = false;
+			else if (key->pin_len != enc_size)
+				WRITE_ONCE(key->pin_len, enc_size);
+		}
+		mutex_unlock(&hdev->link_keys_lock);
+	} else if (conn->type == LE_LINK) {
+		struct smp_ltk *ltk;
+
+		mutex_lock(&hdev->ltks_lock);
+		ltk = hci_find_ltk(hdev, &conn->dst, conn->dst_type,
+				   conn->role);
+		if (ltk) {
+			if (enc_size < ltk->enc_size)
+				valid = false;
+			else if (ltk->enc_size != enc_size)
+				WRITE_ONCE(ltk->enc_size, enc_size);
+		}
+		mutex_unlock(&hdev->ltks_lock);
+	}
+
+	return valid;
 }
 
 int hci_ethtool_ts_info(unsigned int index, int sk_proto,
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 4fe00b82300e..da8b2de7a77a 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1150,14 +1150,39 @@ void hci_link_keys_clear(struct hci_dev *hdev)
 	mutex_unlock(&hdev->link_keys_lock);
 }
 
+static void hci_ltk_rcu_free(struct rcu_head *rcu)
+{
+	struct smp_ltk *ltk = container_of(rcu, struct smp_ltk, rcu);
+
+	kfree_sensitive(ltk);
+}
+
+static void hci_ltk_release(struct kref *ref)
+{
+	struct smp_ltk *ltk = container_of(ref, struct smp_ltk, ref);
+
+	call_rcu(&ltk->rcu, hci_ltk_rcu_free);
+}
+
+/* Drop a kref reference obtained from hci_add_ltk_ref() or list ownership. */
+void hci_ltk_put(struct smp_ltk *ltk)
+{
+	if (ltk)
+		kref_put(&ltk->ref, hci_ltk_release);
+}
+
 void hci_smp_ltks_clear(struct hci_dev *hdev)
 {
 	struct smp_ltk *k, *tmp;
 
+	mutex_lock(&hdev->ltks_lock);
+
 	list_for_each_entry_safe(k, tmp, &hdev->long_term_keys, list) {
 		list_del_rcu(&k->list);
-		kfree_rcu(k, rcu);
+		hci_ltk_put(k);
 	}
+
+	mutex_unlock(&hdev->ltks_lock);
 }
 
 void hci_smp_irks_clear(struct hci_dev *hdev)
@@ -1440,21 +1465,21 @@ struct link_key *hci_add_link_key(struct hci_dev *hdev, struct hci_conn *conn,
 	return key;
 }
 
-struct smp_ltk *hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
-			    u8 addr_type, u8 type, u8 authenticated,
-			    u8 tk[16], u8 enc_size, __le16 ediv, __le64 rand)
+static struct smp_ltk *__hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
+				     u8 addr_type, u8 type, u8 authenticated,
+				     u8 tk[16], u8 enc_size, __le16 ediv,
+				     __le64 rand, bool hold)
 {
 	struct smp_ltk *key, *old_key;
 	u8 role = ltk_role(type);
 
-	old_key = hci_find_ltk(hdev, bdaddr, addr_type, role);
-	if (old_key)
-		key = old_key;
-	else {
-		key = kzalloc_obj(*key);
-		if (!key)
-			return NULL;
-	}
+	key = kzalloc_obj(*key);
+	if (!key)
+		return NULL;
+
+	kref_init(&key->ref);
+	if (hold)
+		kref_get(&key->ref);
 
 	bacpy(&key->bdaddr, bdaddr);
 	key->bdaddr_type = addr_type;
@@ -1465,12 +1490,46 @@ struct smp_ltk *hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 	key->enc_size = enc_size;
 	key->type = type;
 
-	if (!old_key)
+	mutex_lock(&hdev->ltks_lock);
+
+	old_key = hci_find_ltk(hdev, bdaddr, addr_type, role);
+	if (old_key) {
+		list_replace_rcu(&old_key->list, &key->list);
+		hci_ltk_put(old_key);
+	} else {
 		list_add_rcu(&key->list, &hdev->long_term_keys);
+	}
+
+	mutex_unlock(&hdev->ltks_lock);
 
 	return key;
 }
 
+/* Writers of hdev->long_term_keys are serialised with hdev->ltks_lock so the
+ * list can be modified without hdev->lock (e.g. from SMP, where hdev->lock
+ * cannot be taken after the l2cap channel lock).  Entries are reference
+ * counted via kref and zeroed via call_rcu()/kfree_sensitive() on final release.
+ */
+void hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
+		 u8 addr_type, u8 type, u8 authenticated,
+		 u8 tk[16], u8 enc_size, __le16 ediv, __le64 rand)
+{
+	__hci_add_ltk(hdev, bdaddr, addr_type, type, authenticated,
+		      tk, enc_size, ediv, rand, false);
+}
+
+/* Add an LTK and return a pointer with an extra kref reference that the caller
+ * must release with hci_ltk_put().
+ */
+struct smp_ltk *hci_add_ltk_ref(struct hci_dev *hdev, bdaddr_t *bdaddr,
+				u8 addr_type, u8 type, u8 authenticated,
+				u8 tk[16], u8 enc_size, __le16 ediv,
+				__le64 rand)
+{
+	return __hci_add_ltk(hdev, bdaddr, addr_type, type, authenticated,
+			     tk, enc_size, ediv, rand, true);
+}
+
 /* This function requires the caller holds hdev->irks_lock */
 struct smp_irk *__hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 			      u8 addr_type, u8 val[16], bdaddr_t *rpa)
@@ -1561,6 +1620,8 @@ int hci_remove_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 bdaddr_type)
 	struct smp_ltk *k, *tmp;
 	int removed = 0;
 
+	mutex_lock(&hdev->ltks_lock);
+
 	list_for_each_entry_safe(k, tmp, &hdev->long_term_keys, list) {
 		if (bacmp(bdaddr, &k->bdaddr) || k->bdaddr_type != bdaddr_type)
 			continue;
@@ -1568,13 +1629,36 @@ int hci_remove_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 bdaddr_type)
 		BT_DBG("%s removing %pMR", hdev->name, bdaddr);
 
 		list_del_rcu(&k->list);
-		kfree_rcu(k, rcu);
+		hci_ltk_put(k);
 		removed++;
 	}
 
+	mutex_unlock(&hdev->ltks_lock);
+
 	return removed ? 0 : -ENOENT;
 }
 
+/* Remove a specific LTK from hdev->long_term_keys if it is still linked.
+ * Callers holding their own kref from hci_add_ltk_ref() must still call
+ * hci_ltk_put().
+ */
+void hci_del_ltk(struct hci_dev *hdev, struct smp_ltk *ltk)
+{
+	struct smp_ltk *k;
+
+	mutex_lock(&hdev->ltks_lock);
+
+	list_for_each_entry(k, &hdev->long_term_keys, list) {
+		if (k == ltk) {
+			list_del_rcu(&ltk->list);
+			hci_ltk_put(ltk);
+			break;
+		}
+	}
+
+	mutex_unlock(&hdev->ltks_lock);
+}
+
 void hci_remove_irk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 addr_type)
 {
 	struct smp_irk *k, *tmp;
@@ -2726,6 +2810,7 @@ struct hci_dev *hci_alloc_dev_priv(int sizeof_priv)
 
 	mutex_init(&hdev->lock);
 	mutex_init(&hdev->link_keys_lock);
+	mutex_init(&hdev->ltks_lock);
 	mutex_init(&hdev->irks_lock);
 	mutex_init(&hdev->req_lock);
 	mutex_init(&hdev->mgmt_pending_lock);
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index c40198082f4a..3a7ecf32b214 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -732,17 +732,15 @@ static u8 hci_conn_enc_key_size_set(struct hci_dev *hdev, struct hci_conn *conn,
 		if (conn->sec_level > BT_SECURITY_LOW)
 			conn->sec_level = BT_SECURITY_LOW;
 	} else {
-		u8 *key_enc_size = hci_conn_key_enc_size(conn);
-
 		conn->enc_key_size = key_size;
 		status = 0;
 
 		/* Attempt to check if the key size is too small or if it has
 		 * been downgraded from the last time it was stored as part of
-		 * the link_key.
+		 * the link_key, and update the stored size atomically.
 		 */
 		if (conn->enc_key_size < hdev->min_enc_key_size ||
-		    (key_enc_size && conn->enc_key_size < *key_enc_size)) {
+		    !hci_conn_update_key_enc_size(conn, conn->enc_key_size)) {
 			/* As slave role, the conn->state has been set to
 			 * BT_CONNECTED and l2cap conn req might not be received
 			 * yet, at this moment the l2cap layer almost does
@@ -774,10 +772,6 @@ static u8 hci_conn_enc_key_size_set(struct hci_dev *hdev, struct hci_conn *conn,
 			if (conn->pending_sec_level > conn->sec_level)
 				conn->sec_level = conn->pending_sec_level;
 		}
-
-		/* Update the key encryption size with the connection one */
-		if (key_enc_size && *key_enc_size != conn->enc_key_size)
-			*key_enc_size = conn->enc_key_size;
 	}
 
 	/* mgmt_security_level_changed() only reports the change for
@@ -3269,7 +3263,7 @@ static void hci_inquiry_result_evt(struct hci_dev *hdev, void *edata,
 static int hci_read_enc_key_size(struct hci_dev *hdev, struct hci_conn *conn)
 {
 	struct hci_cp_read_enc_key_size cp;
-	u8 *key_enc_size = hci_conn_key_enc_size(conn);
+	u8 key_enc_size = hci_conn_key_enc_size(conn);
 	int err;
 
 	if (!read_key_size_capable(hdev)) {
@@ -3287,8 +3281,8 @@ static int hci_read_enc_key_size(struct hci_dev *hdev, struct hci_conn *conn)
 	 * l2cap_check_enc_key_size don't fail while waiting for
 	 * HCI_OP_READ_ENC_KEY_SIZE response.
 	 */
-	if (key_enc_size && *key_enc_size)
-		conn->enc_key_size = *key_enc_size;
+	if (key_enc_size)
+		conn->enc_key_size = key_enc_size;
 	else
 		conn->enc_key_size = hdev->min_enc_key_size;
 
@@ -7566,18 +7560,26 @@ static void hci_le_ltk_request_evt(struct hci_dev *hdev, void *data,
 	if (conn == NULL)
 		goto not_found;
 
+	mutex_lock(&hdev->ltks_lock);
+
 	ltk = hci_find_ltk(hdev, &conn->dst, conn->dst_type, conn->role);
-	if (!ltk)
+	if (!ltk) {
+		mutex_unlock(&hdev->ltks_lock);
 		goto not_found;
+	}
 
 	if (smp_ltk_is_sc(ltk)) {
 		/* With SC both EDiv and Rand are set to zero */
-		if (ev->ediv || ev->rand)
+		if (ev->ediv || ev->rand) {
+			mutex_unlock(&hdev->ltks_lock);
 			goto not_found;
+		}
 	} else {
 		/* For non-SC keys check that EDiv and Rand match */
-		if (ev->ediv != ltk->ediv || ev->rand != ltk->rand)
+		if (ev->ediv != ltk->ediv || ev->rand != ltk->rand) {
+			mutex_unlock(&hdev->ltks_lock);
 			goto not_found;
+		}
 	}
 
 	memcpy(cp.ltk, ltk->val, ltk->enc_size);
@@ -7588,8 +7590,6 @@ static void hci_le_ltk_request_evt(struct hci_dev *hdev, void *data,
 
 	conn->enc_key_size = ltk->enc_size;
 
-	hci_send_cmd(hdev, HCI_OP_LE_LTK_REPLY, sizeof(cp), &cp);
-
 	/* Ref. Bluetooth Core SPEC pages 1975 and 2004. STK is a
 	 * temporary key used to encrypt a connection following
 	 * pairing. It is used during the Encrypted Session Setup to
@@ -7599,11 +7599,15 @@ static void hci_le_ltk_request_evt(struct hci_dev *hdev, void *data,
 	if (ltk->type == SMP_STK) {
 		set_bit(HCI_CONN_STK_ENCRYPT, conn->flags);
 		list_del_rcu(&ltk->list);
-		kfree_rcu(ltk, rcu);
+		hci_ltk_put(ltk);
 	} else {
 		clear_bit(HCI_CONN_STK_ENCRYPT, conn->flags);
 	}
 
+	mutex_unlock(&hdev->ltks_lock);
+
+	hci_send_cmd(hdev, HCI_OP_LE_LTK_REPLY, sizeof(cp), &cp);
+
 	hci_dev_unlock(hdev);
 
 	return;
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index 3f7a66d6016d..248aa2763e4a 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -743,29 +743,22 @@ static void smp_chan_destroy(struct l2cap_conn *conn)
 	crypto_free_kpp(smp->tfm_ecdh);
 
 	/* Ensure that we don't leave any debug key around if debug key
-	 * support hasn't been explicitly enabled.
+	 * support hasn't been explicitly enabled, and clean up any keys if
+	 * pairing failed.
 	 */
-	if (smp->ltk && smp->ltk->type == SMP_LTK_P256_DEBUG &&
-	    !hci_dev_test_flag(hcon->hdev, HCI_KEEP_DEBUG_KEYS)) {
-		list_del_rcu(&smp->ltk->list);
-		kfree_rcu(smp->ltk, rcu);
-		smp->ltk = NULL;
-	}
-
-	/* If pairing failed clean up any keys we might have */
 	if (!complete) {
-		if (smp->ltk) {
-			list_del_rcu(&smp->ltk->list);
-			kfree_rcu(smp->ltk, rcu);
-		}
-
-		if (smp->responder_ltk) {
-			list_del_rcu(&smp->responder_ltk->list);
-			kfree_rcu(smp->responder_ltk, rcu);
-		}
-
+		if (smp->ltk)
+			hci_del_ltk(hcon->hdev, smp->ltk);
+		if (smp->responder_ltk)
+			hci_del_ltk(hcon->hdev, smp->responder_ltk);
+	} else if (smp->ltk && smp->ltk->type == SMP_LTK_P256_DEBUG &&
+		   !hci_dev_test_flag(hcon->hdev, HCI_KEEP_DEBUG_KEYS)) {
+		hci_del_ltk(hcon->hdev, smp->ltk);
 	}
 
+	hci_ltk_put(smp->ltk);
+	hci_ltk_put(smp->responder_ltk);
+
 	chan->data = NULL;
 	kfree_sensitive(smp);
 	hci_conn_drop(hcon);
@@ -1014,6 +1007,78 @@ static u8 smp_random(struct smp_chan *smp)
 	return 0;
 }
 
+static void smp_notify_ltk(struct hci_dev *hdev, struct smp_ltk **ltkp,
+			   bdaddr_t *bdaddr, u8 addr_type, bool persistent)
+{
+	struct smp_ltk *old = *ltkp;
+	struct smp_ltk *new_ltk = NULL;
+	struct smp_ltk *k, *tmp;
+	bool present = false;
+
+	if (!old)
+		return;
+
+	if (old->bdaddr_type != addr_type || bacmp(&old->bdaddr, bdaddr)) {
+		new_ltk = kzalloc_obj(*new_ltk);
+		if (!new_ltk) {
+			hci_del_ltk(hdev, old);
+			return;
+		}
+	}
+
+	mutex_lock(&hdev->ltks_lock);
+
+	list_for_each_entry(k, &hdev->long_term_keys, list) {
+		if (k == old) {
+			present = true;
+			break;
+		}
+	}
+
+	if (!present) {
+		mutex_unlock(&hdev->ltks_lock);
+		kfree_sensitive(new_ltk);
+		return;
+	}
+
+	if (new_ltk) {
+		kref_init(&new_ltk->ref);
+		kref_get(&new_ltk->ref);
+		bacpy(&new_ltk->bdaddr, bdaddr);
+		new_ltk->bdaddr_type = addr_type;
+		memcpy(new_ltk->val, old->val, sizeof(new_ltk->val));
+		new_ltk->authenticated = old->authenticated;
+		new_ltk->ediv = old->ediv;
+		new_ltk->rand = old->rand;
+		new_ltk->enc_size = old->enc_size;
+		new_ltk->type = old->type;
+
+		list_replace_rcu(&old->list, &new_ltk->list);
+		hci_ltk_put(old);
+		*ltkp = new_ltk;
+		hci_ltk_put(old);
+
+		/* Drop any stale entry already keyed under the identity addr */
+		list_for_each_entry_safe(k, tmp, &hdev->long_term_keys, list) {
+			bool same_role;
+
+			if (k == new_ltk || k->bdaddr_type != addr_type ||
+			    bacmp(&k->bdaddr, bdaddr))
+				continue;
+			same_role = (k->type == SMP_LTK && new_ltk->type == SMP_LTK) ||
+				    (k->type != SMP_LTK && new_ltk->type != SMP_LTK);
+			if (smp_ltk_is_sc(k) || smp_ltk_is_sc(new_ltk) || same_role) {
+				list_del_rcu(&k->list);
+				hci_ltk_put(k);
+			}
+		}
+	}
+
+	mutex_unlock(&hdev->ltks_lock);
+
+	mgmt_new_ltk(hdev, *ltkp, persistent);
+}
+
 static void smp_notify_keys(struct l2cap_conn *conn)
 {
 	struct l2cap_chan *chan = conn->smp;
@@ -1083,17 +1148,10 @@ static void smp_notify_keys(struct l2cap_conn *conn)
 		mgmt_new_csrk(hdev, smp->responder_csrk, persistent);
 	}
 
-	if (smp->ltk) {
-		smp->ltk->bdaddr_type = hcon->dst_type;
-		bacpy(&smp->ltk->bdaddr, &hcon->dst);
-		mgmt_new_ltk(hdev, smp->ltk, persistent);
-	}
-
-	if (smp->responder_ltk) {
-		smp->responder_ltk->bdaddr_type = hcon->dst_type;
-		bacpy(&smp->responder_ltk->bdaddr, &hcon->dst);
-		mgmt_new_ltk(hdev, smp->responder_ltk, persistent);
-	}
+	smp_notify_ltk(hdev, &smp->ltk, &hcon->dst, hcon->dst_type,
+		       persistent);
+	smp_notify_ltk(hdev, &smp->responder_ltk, &hcon->dst, hcon->dst_type,
+		       persistent);
 
 	if (smp->link_key) {
 		struct link_key *key;
@@ -1145,9 +1203,10 @@ static void sc_add_ltk(struct smp_chan *smp)
 	else
 		auth = 0;
 
-	smp->ltk = hci_add_ltk(hcon->hdev, &hcon->dst, hcon->dst_type,
-			       key_type, auth, smp->tk, smp->enc_key_size,
-			       0, 0);
+	hci_ltk_put(smp->ltk);
+	smp->ltk = hci_add_ltk_ref(hcon->hdev, &hcon->dst, hcon->dst_type,
+				   key_type, auth, smp->tk, smp->enc_key_size,
+				   0, 0);
 }
 
 static void sc_generate_link_key(struct smp_chan *smp)
@@ -1307,9 +1366,10 @@ static void smp_distribute_keys(struct smp_chan *smp)
 		smp_send_cmd(conn, SMP_CMD_ENCRYPT_INFO, sizeof(enc), &enc);
 
 		authenticated = hcon->sec_level == BT_SECURITY_HIGH;
-		ltk = hci_add_ltk(hdev, &hcon->dst, hcon->dst_type,
-				  SMP_LTK_RESPONDER, authenticated, enc.ltk,
-				  smp->enc_key_size, ediv, rand);
+		ltk = hci_add_ltk_ref(hdev, &hcon->dst, hcon->dst_type,
+				      SMP_LTK_RESPONDER, authenticated, enc.ltk,
+				      smp->enc_key_size, ediv, rand);
+		hci_ltk_put(smp->responder_ltk);
 		smp->responder_ltk = ltk;
 
 		ident.ediv = ediv;
@@ -2529,12 +2589,10 @@ int smp_cancel_and_remove_pairing(struct hci_dev *hdev, bdaddr_t *bdaddr,
 				  u8 addr_type, struct hci_conn **hconp)
 {
 	struct hci_conn *hcon;
-	int err;
+	int err = -ENOENT;
 
 	lockdep_assert_held(&hdev->lock);
 
-	err = hci_remove_ltk(hdev, bdaddr, addr_type);
-
 	list_for_each_entry(hcon, &hdev->conn_hash.list, list) {
 		struct l2cap_conn *conn;
 		struct l2cap_chan *chan;
@@ -2594,12 +2652,16 @@ int smp_cancel_and_remove_pairing(struct hci_dev *hdev, bdaddr_t *bdaddr,
 		}
 
 		if (smp) {
-			/* Set keys to NULL to make sure smp_failure() does not
-			 * try to remove and free already invalidated rcu list
-			 * entries.
-			 */
-			smp->ltk = NULL;
-			smp->responder_ltk = NULL;
+			if (smp->ltk) {
+				hci_del_ltk(hdev, smp->ltk);
+				hci_ltk_put(smp->ltk);
+				smp->ltk = NULL;
+			}
+			if (smp->responder_ltk) {
+				hci_del_ltk(hdev, smp->responder_ltk);
+				hci_ltk_put(smp->responder_ltk);
+				smp->responder_ltk = NULL;
+			}
 
 			if (test_bit(SMP_FLAG_COMPLETE, &smp->flags))
 				smp_failure(conn, 0);
@@ -2625,6 +2687,8 @@ int smp_cancel_and_remove_pairing(struct hci_dev *hdev, bdaddr_t *bdaddr,
 		}
 	}
 
+	if (!hci_remove_ltk(hdev, bdaddr, addr_type))
+		err = 0;
 	hci_remove_irk(hdev, bdaddr, addr_type);
 	return err;
 }
@@ -2684,9 +2748,10 @@ static int smp_cmd_initiator_ident(struct l2cap_conn *conn, struct sk_buff *skb)
 	skb_pull(skb, sizeof(*rp));
 
 	authenticated = (hcon->sec_level == BT_SECURITY_HIGH);
-	ltk = hci_add_ltk(hdev, &hcon->dst, hcon->dst_type, SMP_LTK,
-			  authenticated, smp->tk, smp->enc_key_size,
-			  rp->ediv, rp->rand);
+	ltk = hci_add_ltk_ref(hdev, &hcon->dst, hcon->dst_type, SMP_LTK,
+			      authenticated, smp->tk, smp->enc_key_size,
+			      rp->ediv, rp->rand);
+	hci_ltk_put(smp->ltk);
 	smp->ltk = ltk;
 	if (!(smp->remote_key_dist & KEY_DIST_MASK))
 		smp_distribute_keys(smp);
-- 
2.98.0.rc2.307.g244b56dba8-goog

