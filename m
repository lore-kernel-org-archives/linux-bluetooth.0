Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510672;
	b=4+qGqTQtkoJchxfrEIYkaqatFp7bEusFSKUK3izPpjnmjT9HgFn01XqjWn6nZ247+h4o
	 0ny5CRXJzGheH9F4JBlmlNao2wYC5Gd8I69qQ5jsZcSIkH0ET7vRJD3EjB80gFYa3frSQ
	 D9ykNvDDqqR6QZL4Ms8BFU59HLXCtiymBPv6qRUasojPxEBZ+7FIG5UdZLmzU1mP3yO0j
	 nowo1J5mtlbKQuPu+49CfmIDrMb8yRTfLSUQ7GQNuNneSsZ52BqoBvvHN0eRASYLaKudZ
	 33ZkgfwM0tmQbN6WKEK7nPZCcWa0cH+6GP5/w3JsNxdM4Ljon8sAtpOPVF1g3goMJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fOdi8JuRUHR8YrNxTa9/+YKsHnCT+tAj6JdoIJLxOyc=;
	b=Lza0eDV1PWytGkj9h4RSWN5qPoJjk3UxcCuWUnhwaFfrzLXyGF6TeguFgqq+2kYifXMP
	 OYSNAUZMVun7GLOdKwp7jgc4FQCi5e2IRn5ox1yAPrjZxH7CZK5HoIB29HXHQIIMLea8Q
	 nNBPbcauv3XmGzSF2NmWSX3oGTTJkJ+YHdvq5QQnSP9Wgqp30QXa/ord1UAjDSj0Sn0TL
	 Z/ba3FkH9ACZqhFvO4mG+2HmRUoKvyn/WRqUoGtTYbf4X5539gyxmWEbqvXs1DjmlyG88
	 J286EFXi7WZd8IA0fTsKqT5J/FAys9K2fgU2Fm6beoxuYiCSRjZjOgVqMqAgPkVKwew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aR4u/ZPZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2B9606A31D;
	Thu, 17 Dec 2026 12:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR4u/ZPZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A491F01564;
	Thu, 17 Dec 2026 12:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510672;
	bh=fOdi8JuRUHR8YrNxTa9/+YKsHnCT+tAj6JdoIJLxOyc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aR4u/ZPZ5V67WBwwLeK/hxRXLz1wEutnVKqzDRi8Ka/rczMQ+0k03bhj2oP+j7ab4
	 J6twmjx9X+FqIPXkZOpqr+5fYQknGFXD6actS8dfyqDgJcCFF0ZgDgxgv3sKuFjLfO
	 hDu6X1wFh+jgmO3fzZ159GpyJSlCa+jrQgDwjqHBKq4O9xKd/dhPjc2T2As4jUYrIL
	 9Uo4kwlNEQ9R6GzLu3Yxd9Bpt9ASTP4iU2tswcJUWtlkABv5xgF8J7pOf4eq+RLPfY
	 29u9Q+cR72rsufY/nBngQWY/NYJ97vaZe4Dsopo3IsWngfBFpvAu7P7YeiDaAUzGUg
	 vzQ+XERBpwBDg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 8/9] Bluetooth: SMP: Serialise identity_resolving_keys writers with irks_lock
Date: Thu, 17 Dec 2026 12:27:42 +0000
Message-ID: <20261217122930.2573814-9-lee@kernel.org>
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

Writers to hdev->identity_resolving_keys are not serialised with each
other: mgmt load_irks() and unpair_device() run under hdev->lock while
SMP modifies the list under l2cap_chan_lock() without hdev->lock.
Concurrent writers can corrupt the RCU list, double-free entries, or
free an entry while smp_notify_keys() is still using it.

Add a dedicated hdev->irks_lock leaf mutex (mirroring
hdev->link_keys_lock) to serialise all writers of
hdev->identity_resolving_keys, keep in-place updates in __hci_add_irk()
so existing hdev->lock lookup callers cannot observe an entry freed
without hdev->lock, defer IRK insertion from smp_cmd_ident_addr_info()
to smp_notify_keys() under hdev->irks_lock so struct smp_chan no longer
holds a raw pointer to an RCU-freed smp_irk, and run hci_remove_irk()
after releasing l2cap_chan_lock() in smp_cancel_and_remove_pairing() so
an in-flight smp_notify_keys() cannot leave a newly added IRK behind.

Fixes: adae20cb2d20 ("Bluetooth: Convert IRK list to RCU")
Closes: https://sashiko.dev/#/bug/linux-28f50f0a-19d0-4724-8ce3-2e6c216a9ac4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Update existing IRK entries in place under irks_lock (matching
   link_keys_lock in commit e428ab70fb33) so callers holding hdev->lock
   across allocations cannot hit a use-after-free
 - Make hci_add_irk() void and invoke hci_remove_irk() after
   l2cap_chan_unlock()
 - Rebase onto latest linux-next

 include/net/bluetooth/hci_core.h |  8 ++++--
 net/bluetooth/hci_core.c         | 32 +++++++++++++++++++++---
 net/bluetooth/smp.c              | 42 ++++++++++++++++----------------
 3 files changed, 56 insertions(+), 26 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 41070da03748..ed2b81771a67 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -579,6 +579,8 @@ struct hci_dev {
 	struct mutex		link_keys_lock;
 	struct list_head	long_term_keys;
 	struct list_head	identity_resolving_keys;
+	/* Serializes the writers of identity_resolving_keys, see hci_add_irk() */
+	struct mutex		irks_lock;
 	struct mutex		remote_oob_lock;
 	struct list_head	remote_oob_data;
 	struct list_head	le_accept_list;
@@ -1988,8 +1990,10 @@ int hci_remove_link_key(struct hci_dev *hdev, bdaddr_t *bdaddr);
 struct smp_irk *hci_find_irk_by_rpa(struct hci_dev *hdev, bdaddr_t *rpa);
 struct smp_irk *hci_find_irk_by_addr(struct hci_dev *hdev, bdaddr_t *bdaddr,
 				     u8 addr_type);
-struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
-			    u8 addr_type, u8 val[16], bdaddr_t *rpa);
+struct smp_irk *__hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
+			      u8 addr_type, u8 val[16], bdaddr_t *rpa);
+void hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
+		 u8 addr_type, u8 val[16], bdaddr_t *rpa);
 void hci_remove_irk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 addr_type);
 bool hci_is_blocked_key(struct hci_dev *hdev, u8 type, u8 val[16]);
 void hci_blocked_keys_clear(struct hci_dev *hdev);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..d9995a5449cf 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1136,10 +1136,14 @@ void hci_smp_irks_clear(struct hci_dev *hdev)
 {
 	struct smp_irk *k, *tmp;
 
+	mutex_lock(&hdev->irks_lock);
+
 	list_for_each_entry_safe(k, tmp, &hdev->identity_resolving_keys, list) {
 		list_del_rcu(&k->list);
 		kfree_rcu(k, rcu);
 	}
+
+	mutex_unlock(&hdev->irks_lock);
 }
 
 void hci_blocked_keys_clear(struct hci_dev *hdev)
@@ -1439,11 +1443,14 @@ struct smp_ltk *hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 	return key;
 }
 
-struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
-			    u8 addr_type, u8 val[16], bdaddr_t *rpa)
+/* This function requires the caller holds hdev->irks_lock */
+struct smp_irk *__hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
+			      u8 addr_type, u8 val[16], bdaddr_t *rpa)
 {
 	struct smp_irk *irk, *old_irk;
 
+	lockdep_assert_held(&hdev->irks_lock);
+
 	old_irk = hci_find_irk_by_addr(hdev, bdaddr, addr_type);
 	irk = old_irk;
 	if (!irk) {
@@ -1453,7 +1460,6 @@ struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 
 		bacpy(&irk->bdaddr, bdaddr);
 		irk->addr_type = addr_type;
-
 	}
 
 	memcpy(irk->val, val, 16);
@@ -1465,6 +1471,21 @@ struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 	return irk;
 }
 
+/* The writers of hdev->identity_resolving_keys are serialized with
+ * hdev->irks_lock so the list can be modified without hdev->lock (e.g. from
+ * SMP, where it can't be taken after the l2cap channel lock).  Callers that
+ * need to access the added entry must use __hci_add_irk() while holding
+ * hdev->irks_lock.  Updating an existing entry in place ensures removals
+ * only ever happen under hdev->lock.
+ */
+void hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
+		 u8 addr_type, u8 val[16], bdaddr_t *rpa)
+{
+	mutex_lock(&hdev->irks_lock);
+	__hci_add_irk(hdev, bdaddr, addr_type, val, rpa);
+	mutex_unlock(&hdev->irks_lock);
+}
+
 int hci_remove_link_key(struct hci_dev *hdev, bdaddr_t *bdaddr)
 {
 	struct link_key *key;
@@ -1530,6 +1551,8 @@ void hci_remove_irk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 addr_type)
 {
 	struct smp_irk *k, *tmp;
 
+	mutex_lock(&hdev->irks_lock);
+
 	list_for_each_entry_safe(k, tmp, &hdev->identity_resolving_keys, list) {
 		if (bacmp(bdaddr, &k->bdaddr) || k->addr_type != addr_type)
 			continue;
@@ -1539,6 +1562,8 @@ void hci_remove_irk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 addr_type)
 		list_del_rcu(&k->list);
 		kfree_rcu(k, rcu);
 	}
+
+	mutex_unlock(&hdev->irks_lock);
 }
 
 bool hci_bdaddr_is_paired(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 type)
@@ -2673,6 +2698,7 @@ struct hci_dev *hci_alloc_dev_priv(int sizeof_priv)
 
 	mutex_init(&hdev->lock);
 	mutex_init(&hdev->link_keys_lock);
+	mutex_init(&hdev->irks_lock);
 	mutex_init(&hdev->req_lock);
 	mutex_init(&hdev->mgmt_pending_lock);
 	mutex_init(&hdev->remote_oob_lock);
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index 3656b4270610..5e6a1d0bcd43 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -77,6 +77,7 @@ enum {
 	SMP_FLAG_REMOTE_OOB,
 	SMP_FLAG_LOCAL_OOB,
 	SMP_FLAG_CT2,
+	SMP_FLAG_REMOTE_IRK,
 };
 
 struct smp_dev {
@@ -111,7 +112,6 @@ struct smp_chan {
 	struct smp_csrk	*responder_csrk;
 	struct smp_ltk	*ltk;
 	struct smp_ltk	*responder_ltk;
-	struct smp_irk	*remote_irk;
 	u8		*link_key;
 	unsigned long	flags;
 	u8		method;
@@ -764,10 +764,6 @@ static void smp_chan_destroy(struct l2cap_conn *conn)
 			kfree_rcu(smp->responder_ltk, rcu);
 		}
 
-		if (smp->remote_irk) {
-			list_del_rcu(&smp->remote_irk->list);
-			kfree_rcu(smp->remote_irk, rcu);
-		}
 	}
 
 	chan->data = NULL;
@@ -1043,16 +1039,29 @@ static void smp_notify_keys(struct l2cap_conn *conn)
 				SMP_AUTH_BONDING);
 	}
 
-	if (smp->remote_irk) {
-		mgmt_new_irk(hdev, smp->remote_irk, persistent);
+	if (test_bit(SMP_FLAG_REMOTE_IRK, &smp->flags)) {
+		struct smp_irk *irk;
+		bdaddr_t rpa;
+
+		if (hci_bdaddr_is_rpa(&hcon->dst, hcon->dst_type))
+			bacpy(&rpa, &hcon->dst);
+		else
+			bacpy(&rpa, BDADDR_ANY);
+
+		mutex_lock(&hdev->irks_lock);
+		irk = __hci_add_irk(hdev, &smp->id_addr, smp->id_addr_type,
+				    smp->irk, &rpa);
+		if (irk)
+			mgmt_new_irk(hdev, irk, persistent);
+		mutex_unlock(&hdev->irks_lock);
 
 		/* Now that user space can be considered to know the
 		 * identity address track the connection based on it
 		 * from now on (assuming this is an LE link).
 		 */
-		if (hcon->type == LE_LINK) {
-			bacpy(&hcon->dst, &smp->remote_irk->bdaddr);
-			hcon->dst_type = smp->remote_irk->addr_type;
+		if (irk && hcon->type == LE_LINK) {
+			bacpy(&hcon->dst, &smp->id_addr);
+			hcon->dst_type = smp->id_addr_type;
 			/* Use a short delay to make sure the new address is
 			 * propagated _before_ the channels.
 			 */
@@ -2526,7 +2535,6 @@ int smp_cancel_and_remove_pairing(struct hci_dev *hdev, bdaddr_t *bdaddr,
 	int err;
 
 	err = hci_remove_ltk(hdev, bdaddr, addr_type);
-	hci_remove_irk(hdev, bdaddr, addr_type);
 
 	hcon = hci_conn_hash_lookup_le(hdev, bdaddr, addr_type);
 	if (!hcon)
@@ -2550,7 +2558,6 @@ int smp_cancel_and_remove_pairing(struct hci_dev *hdev, bdaddr_t *bdaddr,
 		 * remove and free already invalidated rcu list entries. */
 		smp->ltk = NULL;
 		smp->responder_ltk = NULL;
-		smp->remote_irk = NULL;
 
 		if (test_bit(SMP_FLAG_COMPLETE, &smp->flags))
 			smp_failure(conn, 0);
@@ -2562,6 +2569,7 @@ int smp_cancel_and_remove_pairing(struct hci_dev *hdev, bdaddr_t *bdaddr,
 	l2cap_chan_unlock(chan);
 
 done:
+	hci_remove_irk(hdev, bdaddr, addr_type);
 	return err;
 }
 
@@ -2666,7 +2674,6 @@ static int smp_cmd_ident_addr_info(struct l2cap_conn *conn,
 	struct l2cap_chan *chan = conn->smp;
 	struct smp_chan *smp = chan->data;
 	struct hci_conn *hcon = conn->hcon;
-	bdaddr_t rpa;
 
 	bt_dev_dbg(hcon->hdev, "");
 
@@ -2712,14 +2719,7 @@ static int smp_cmd_ident_addr_info(struct l2cap_conn *conn,
 
 	bacpy(&smp->id_addr, &info->bdaddr);
 	smp->id_addr_type = info->addr_type;
-
-	if (hci_bdaddr_is_rpa(&hcon->dst, hcon->dst_type))
-		bacpy(&rpa, &hcon->dst);
-	else
-		bacpy(&rpa, BDADDR_ANY);
-
-	smp->remote_irk = hci_add_irk(conn->hcon->hdev, &smp->id_addr,
-				      smp->id_addr_type, smp->irk, &rpa);
+	set_bit(SMP_FLAG_REMOTE_IRK, &smp->flags);
 
 distribute:
 	if (!(smp->remote_key_dist & KEY_DIST_MASK))
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

