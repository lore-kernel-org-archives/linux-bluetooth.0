Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042525;
	b=HfWNddPDslBkPay7iKWci8+lO9f2vfdrjGHQligzoZXuGFp2g4NoP1KaIE3nqRyEMfJF
	 VDgSUlN2fEqtY8rmxqhFj7hj/VbBMXvMFPW79QTGQXE7+v4hnOmXY3x4gGSWfaHwOBSH6
	 aXyjRIKzpOc84UBEKQLCoP3HRgLV6vZ385VXQfDcJ5bTxr9PnrgA5SUW3DEvaBmKbH3ML
	 ZqyCUMb0QFscm9OWuubP9Q0vrQwij375MF9G1jVxXvBh58436Ht7Yjf1DieuYbHTSDs5V
	 fRzItJrgAFiz9zjqgaqxZzHBuINOdCXmYP2Vul5WtRqBl96AkEvgge/gLaXcVhmYK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042525;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o/x4TUqvlInvYGVnOgGyWnb/pQRhVibtAN+GvuYiKnI=;
	b=tha9epFu0Hh+ZgxigcjCwichIGCT8LpILida0edl3K+me4Q76hpVvw3Nnz2Lp9PPBUli
	 I19pc13DPt5UsQYUtr4w8+doyM0NiZRewDfL9ph8ejkzw4jBlTetyybrWY0lkcCcvyhvt
	 RuMZCmzGIoLSnXBwREj9ZNqaXBUfdSrGay+QyHVjU66Dv52zDLbFmPlzLegkTQblTpifz
	 5rPQiVOgpXrmdaUXx8UH+jl/wpbDqhT5q6tZiKF1i6M/j/M6bRmDVHdpZopyEMdKoFWNs
	 mJs337pUPSIK2HyP7QTvyMlInZenDy+0Po2z4yM9KCn5wvuE4XUfGwfkKazMjhibJow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBOm0e1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21EA606A31A;
	Wed, 23 Dec 2026 16:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBOm0e1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4602E1F000D9;
	Wed, 23 Dec 2026 16:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042525;
	bh=o/x4TUqvlInvYGVnOgGyWnb/pQRhVibtAN+GvuYiKnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mBOm0e1wG5itAVDS8QqfZhCii4UWB2M6GvzNMe+s+UegfS9PRVUFoFz/FRpYGfbbr
	 KI5k4htXoZNqx3nBmdwBPtGggsB4kKpID+aU4KdMpFEBEBGqoNJMLpYOAoik7AcixY
	 n+yR/Xc8q8wEpJYvWtaWy/Vqccm86kXcaMfCf4Csc+QZoV8zjUqiv8vwb8HyJyhHgz
	 RjxpUinfkbAsa09LgvRl6YxvJM/0cbUWWniOSfRrPwOq+eishcMO7cobinfkQcwT+e
	 7RKGHlyxYBtU/vNBO3/cSaYNITF9rejxFwZM08kRwNKkWhszMRZz8CdK0MgGwOFxns
	 NXeF4/781QkCQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 8/9] Bluetooth: SMP: Serialise identity_resolving_keys writers with irks_lock
Date: Wed, 23 Dec 2026 16:10:31 +0000
Message-ID: <20261223161304.2290575-9-lee@kernel.org>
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

Writers to hdev->identity_resolving_keys are not serialised with each
other: mgmt load_irks() and unpair_device() run under hdev->lock while
SMP modifies the list under l2cap_chan_lock() without hdev->lock.
Concurrent writers can corrupt the RCU list, double-free entries, or
free an entry while smp_notify_keys() is still using it.

Add a dedicated hdev->irks_lock leaf mutex (mirroring
hdev->link_keys_lock) to serialise all writers of
hdev->identity_resolving_keys, keep in-place updates in __hci_add_irk()
so existing hdev->lock lookup callers cannot observe an entry freed
without hdev->lock, and defer IRK insertion from
smp_cmd_ident_addr_info() to smp_notify_keys() under hdev->irks_lock so
struct smp_chan no longer holds a raw pointer to an RCU-freed smp_irk.
In smp_cancel_and_remove_pairing(), cover both LE and BR/EDR CTKD
connections using conn->smp_lock, run hci_remove_irk() after releasing
l2cap_chan_lock(), and return the matched LE connection to
unpair_device() so disconnect requests still terminate links whose
address transitioned from an RPA to an identity address.

Fixes: adae20cb2d20 ("Bluetooth: Convert IRK list to RCU")
Closes: https://sashiko.dev/#/bug/linux-28f50f0a-19d0-4724-8ce3-2e6c216a9ac4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Cover both LE and BR/EDR CTKD connections via conn->smp_lock in
   smp_cancel_and_remove_pairing(), remove keys for the resolved
   address, and return the matched LE connection to unpair_device()
   (preferring exact hcon->dst matches over smp->id_addr)
 - Rebase onto latest linux-next

v1 => v2:
 - Update existing IRK entries in place under irks_lock (matching
   link_keys_lock in commit e428ab70fb33) so callers holding hdev->lock
   across allocations cannot hit a use-after-free
 - Make hci_add_irk() void and invoke hci_remove_irk() after
   l2cap_chan_unlock()
 - Rebase onto latest linux-next

 include/net/bluetooth/hci_core.h |   8 +-
 net/bluetooth/hci_core.c         |  32 +++++-
 net/bluetooth/mgmt.c             |  38 +++++--
 net/bluetooth/smp.c              | 172 ++++++++++++++++++++-----------
 net/bluetooth/smp.h              |   2 +-
 5 files changed, 180 insertions(+), 72 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 41a8c2ea7482..ffff4b3dcbdc 100644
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
@@ -1990,8 +1992,10 @@ int hci_remove_link_key(struct hci_dev *hdev, bdaddr_t *bdaddr);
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
index a6b822fcb818..4fe00b82300e 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1164,10 +1164,14 @@ void hci_smp_irks_clear(struct hci_dev *hdev)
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
@@ -1467,11 +1471,14 @@ struct smp_ltk *hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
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
@@ -1481,7 +1488,6 @@ struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 
 		bacpy(&irk->bdaddr, bdaddr);
 		irk->addr_type = addr_type;
-
 	}
 
 	memcpy(irk->val, val, 16);
@@ -1493,6 +1499,21 @@ struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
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
@@ -1558,6 +1579,8 @@ void hci_remove_irk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 addr_type)
 {
 	struct smp_irk *k, *tmp;
 
+	mutex_lock(&hdev->irks_lock);
+
 	list_for_each_entry_safe(k, tmp, &hdev->identity_resolving_keys, list) {
 		if (bacmp(bdaddr, &k->bdaddr) || k->addr_type != addr_type)
 			continue;
@@ -1567,6 +1590,8 @@ void hci_remove_irk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 addr_type)
 		list_del_rcu(&k->list);
 		kfree_rcu(k, rcu);
 	}
+
+	mutex_unlock(&hdev->irks_lock);
 }
 
 bool hci_bdaddr_is_paired(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 type)
@@ -2701,6 +2726,7 @@ struct hci_dev *hci_alloc_dev_priv(int sizeof_priv)
 
 	mutex_init(&hdev->lock);
 	mutex_init(&hdev->link_keys_lock);
+	mutex_init(&hdev->irks_lock);
 	mutex_init(&hdev->req_lock);
 	mutex_init(&hdev->mgmt_pending_lock);
 	mutex_init(&hdev->remote_oob_lock);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index c380a1a82c08..9eecb6e2f8d8 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -3301,6 +3301,9 @@ static void unpair_device_complete(struct hci_dev *hdev, void *data, int err)
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_unpair_device *cp = cmd->param;
 
+	if (cmd->user_data)
+		hci_conn_put(cmd->user_data);
+
 	if (!err)
 		device_unpaired(hdev, &cp->addr.bdaddr, cp->addr.type, cmd->sk);
 
@@ -3316,12 +3319,16 @@ static int unpair_device_sync(struct hci_dev *hdev, void *data)
 
 	hci_dev_lock(hdev);
 
-	if (cp->addr.type == BDADDR_BREDR)
+	if (cmd->user_data) {
+		conn = hci_conn_valid(hdev, cmd->user_data) ?
+		       cmd->user_data : NULL;
+	} else if (cp->addr.type == BDADDR_BREDR) {
 		conn = hci_conn_hash_lookup_ba(hdev, ACL_LINK,
 					       &cp->addr.bdaddr);
-	else
+	} else {
 		conn = hci_conn_hash_lookup_le(hdev, &cp->addr.bdaddr,
 					       le_addr_type(cp->addr.type));
+	}
 
 	if (conn)
 		hci_conn_get(conn);
@@ -3404,7 +3411,9 @@ static int unpair_device(struct sock *sk, struct hci_dev *hdev, void *data,
 	addr_type = le_addr_type(cp->addr.type);
 
 	/* Abort any ongoing SMP pairing. Removes ltk and irk if they exist. */
-	err = smp_cancel_and_remove_pairing(hdev, &cp->addr.bdaddr, addr_type);
+	conn = NULL;
+	err = smp_cancel_and_remove_pairing(hdev, &cp->addr.bdaddr, addr_type,
+					    &conn);
 	if (err < 0) {
 		err = mgmt_cmd_complete(sk, hdev->id, MGMT_OP_UNPAIR_DEVICE,
 					MGMT_STATUS_NOT_PAIRED, &rp,
@@ -3412,26 +3421,36 @@ static int unpair_device(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto unlock;
 	}
 
-	conn = hci_conn_hash_lookup_le(hdev, &cp->addr.bdaddr, addr_type);
+	if (!conn || bacmp(&conn->dst, &cp->addr.bdaddr) ||
+	    conn->dst_type != addr_type) {
+		struct hci_conn *exact;
+
+		exact = hci_conn_hash_lookup_le(hdev, &cp->addr.bdaddr,
+						addr_type);
+		if (exact)
+			conn = exact;
+	}
 	if (!conn) {
 		hci_conn_params_del(hdev, &cp->addr.bdaddr, addr_type);
 		goto done;
 	}
 
-
 	/* Defer clearing up the connection parameters until closing to
 	 * give a chance of keeping them if a repairing happens.
 	 */
 	set_bit(HCI_CONN_PARAM_REMOVAL_PEND, conn->flags);
 
 	/* Disable auto-connection parameters if present */
-	params = hci_conn_params_lookup(hdev, &cp->addr.bdaddr, addr_type);
+	params = hci_conn_params_lookup(hdev, &conn->dst, conn->dst_type);
 	if (params) {
 		if (params->explicit_connect)
 			params->auto_connect = HCI_AUTO_CONN_EXPLICIT;
 		else
 			params->auto_connect = HCI_AUTO_CONN_DISABLED;
 	}
+	if (bacmp(&conn->dst, &cp->addr.bdaddr) ||
+	    conn->dst_type != addr_type)
+		hci_conn_params_del(hdev, &cp->addr.bdaddr, addr_type);
 
 	/* If disconnection is not requested, then clear the connection
 	 * variable so that the link is not terminated.
@@ -3458,11 +3477,14 @@ static int unpair_device(struct sock *sk, struct hci_dev *hdev, void *data,
 	}
 
 	cmd->cmd_complete = addr_cmd_complete;
+	cmd->user_data = hci_conn_get(conn);
 
 	err = hci_cmd_sync_queue(hdev, unpair_device_sync, cmd,
 				 unpair_device_complete);
-	if (err < 0)
+	if (err < 0) {
+		hci_conn_put(conn);
 		mgmt_pending_free(cmd);
+	}
 
 unlock:
 	hci_dev_unlock(hdev);
@@ -4040,7 +4062,7 @@ static int cancel_pair_device(struct sock *sk, struct hci_dev *hdev, void *data,
 		hci_remove_link_key(hdev, &addr->bdaddr);
 	else
 		smp_cancel_and_remove_pairing(hdev, &addr->bdaddr,
-					      le_addr_type(addr->type));
+					      le_addr_type(addr->type), NULL);
 
 	if (conn->conn_reason == CONN_REASON_PAIR_DEVICE)
 		hci_abort_conn(conn, HCI_ERROR_REMOTE_USER_TERM);
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index 1f71cbba12d5..3f7a66d6016d 100644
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
@@ -2517,51 +2526,106 @@ bool smp_pairing_in_progress(struct hci_conn *hcon)
 }
 
 int smp_cancel_and_remove_pairing(struct hci_dev *hdev, bdaddr_t *bdaddr,
-				  u8 addr_type)
+				  u8 addr_type, struct hci_conn **hconp)
 {
 	struct hci_conn *hcon;
-	struct l2cap_conn *conn;
-	struct l2cap_chan *chan;
-	struct smp_chan *smp;
 	int err;
 
+	lockdep_assert_held(&hdev->lock);
+
 	err = hci_remove_ltk(hdev, bdaddr, addr_type);
+
+	list_for_each_entry(hcon, &hdev->conn_hash.list, list) {
+		struct l2cap_conn *conn;
+		struct l2cap_chan *chan;
+		struct smp_chan *smp;
+		bdaddr_t *peer_addr;
+		u8 peer_addr_type;
+		bdaddr_t dst;
+		u8 dst_type;
+		bool match;
+
+		if (hcon->type != LE_LINK && hcon->type != ACL_LINK)
+			continue;
+
+		lockdep_assert_held(&hcon->hdev->lock);
+		conn = hcon->l2cap_data;
+		if (!conn)
+			continue;
+
+		spin_lock(&conn->smp_lock);
+		chan = conn->smp;
+		if (chan)
+			chan = l2cap_chan_hold_unless_zero(chan);
+		spin_unlock(&conn->smp_lock);
+		if (!chan)
+			continue;
+
+		/* Wait until SMP channel locks are released */
+		l2cap_chan_lock(chan);
+
+		dst_type = hcon->dst_type;
+		bacpy(&dst, &hcon->dst);
+
+		if (hcon->type == LE_LINK) {
+			peer_addr = hcon->out ? &hcon->resp_addr :
+						&hcon->init_addr;
+			peer_addr_type = hcon->out ? hcon->resp_addr_type :
+						     hcon->init_addr_type;
+			match = (!bacmp(&dst, bdaddr) &&
+				 dst_type == addr_type) ||
+				(bacmp(peer_addr, BDADDR_ANY) &&
+				 !bacmp(peer_addr, bdaddr) &&
+				 peer_addr_type == addr_type);
+		} else {
+			match = !bacmp(&dst, bdaddr) &&
+				addr_type == ADDR_LE_DEV_PUBLIC;
+		}
+
+		smp = chan->data;
+		if (!match && smp && test_bit(SMP_FLAG_REMOTE_IRK, &smp->flags))
+			match = !bacmp(&smp->id_addr, bdaddr) &&
+				smp->id_addr_type == addr_type;
+
+		if (!match) {
+			l2cap_chan_unlock(chan);
+			l2cap_chan_put(chan);
+			continue;
+		}
+
+		if (smp) {
+			/* Set keys to NULL to make sure smp_failure() does not
+			 * try to remove and free already invalidated rcu list
+			 * entries.
+			 */
+			smp->ltk = NULL;
+			smp->responder_ltk = NULL;
+
+			if (test_bit(SMP_FLAG_COMPLETE, &smp->flags))
+				smp_failure(conn, 0);
+			else
+				smp_failure(conn, SMP_UNSPECIFIED);
+			err = 0;
+		}
+
+		l2cap_chan_unlock(chan);
+		l2cap_chan_put(chan);
+
+		if (hcon->type == LE_LINK) {
+			bool exact = !bacmp(&dst, bdaddr) &&
+				     dst_type == addr_type;
+
+			if (hconp && (exact || !*hconp))
+				*hconp = hcon;
+			if (!exact) {
+				if (!hci_remove_ltk(hdev, &dst, dst_type))
+					err = 0;
+				hci_remove_irk(hdev, &dst, dst_type);
+			}
+		}
+	}
+
 	hci_remove_irk(hdev, bdaddr, addr_type);
-
-	hcon = hci_conn_hash_lookup_le(hdev, bdaddr, addr_type);
-	if (!hcon)
-		goto done;
-
-	lockdep_assert_held(&hcon->hdev->lock);
-
-	conn = hcon->l2cap_data;
-	if (!conn)
-		goto done;
-
-	chan = conn->smp;
-	if (!chan)
-		goto done;
-
-	l2cap_chan_lock(chan);
-
-	smp = chan->data;
-	if (smp) {
-		/* Set keys to NULL to make sure smp_failure() does not try to
-		 * remove and free already invalidated rcu list entries. */
-		smp->ltk = NULL;
-		smp->responder_ltk = NULL;
-		smp->remote_irk = NULL;
-
-		if (test_bit(SMP_FLAG_COMPLETE, &smp->flags))
-			smp_failure(conn, 0);
-		else
-			smp_failure(conn, SMP_UNSPECIFIED);
-		err = 0;
-	}
-
-	l2cap_chan_unlock(chan);
-
-done:
 	return err;
 }
 
@@ -2666,7 +2730,6 @@ static int smp_cmd_ident_addr_info(struct l2cap_conn *conn,
 	struct l2cap_chan *chan = conn->smp;
 	struct smp_chan *smp = chan->data;
 	struct hci_conn *hcon = conn->hcon;
-	bdaddr_t rpa;
 
 	bt_dev_dbg(hcon->hdev, "");
 
@@ -2712,14 +2775,7 @@ static int smp_cmd_ident_addr_info(struct l2cap_conn *conn,
 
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
diff --git a/net/bluetooth/smp.h b/net/bluetooth/smp.h
index 0537762e2775..d3e2e94eddb5 100644
--- a/net/bluetooth/smp.h
+++ b/net/bluetooth/smp.h
@@ -180,7 +180,7 @@ enum smp_key_pref {
 
 /* SMP Commands */
 int smp_cancel_and_remove_pairing(struct hci_dev *hdev, bdaddr_t *bdaddr,
-				  u8 addr_type)
+				  u8 addr_type, struct hci_conn **hconp)
 	__must_hold(&hdev->lock);
 bool smp_sufficient_security(struct hci_conn *hcon, u8 sec_level,
 			     enum smp_key_pref key_pref);
-- 
2.98.0.rc2.307.g244b56dba8-goog

