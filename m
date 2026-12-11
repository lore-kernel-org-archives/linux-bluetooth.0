Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001042;
	b=QbqR+7vKsp0XQgAdb3BmpOzTdcLvrQz01mptPFWYiNg0IKmcuDdAzXdx15fzTN0kED5K
	 ImW/7kpqZk+Rl06uftm1YiQnAE8S5eFwYQLvGjWIO/7cpfUfdxCJ2leR/phgE323D6PWS
	 WBH7P6mN4VYpuZ/lIS+clHiiEdv2F2uk8J3GGErO/HpqwcJXMlW2UL5wI90xZrGCRekP7
	 EIN+Znm1TgdSJ9E9zpP84EM5usWrSZwZ3zAU2W4VH4pNHayhB4w8kKaZW2L9bLVuuLoOw
	 KtgrcloxrKjvgamzGAiPytki1lnb+UQrLEmhuA6T+7Y5AmuyYptoxOh+knLbZaVYELw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D75SQiEVxxdlFMPik70dawHus46EFf8NWX/WvqQue2Q=;
	b=B53q4Pn1xPBqyw7qDyaqYxrV1V2wKfj93+YTC26ht/fMVW3sEA5mM8S+4wP/SouDKEYa
	 EHRAXDbTiqnnWMhtNktLf+R3WUrDjum4tWedrpWIkh/Hg9YQXT+9s4S0hhr1/Mv9gHqvn
	 snauhek2gUTuJAhbJcwPAXAQc35VZDLoUfVykxaWgTVmPf9pUmUM7SGzaM8foCFa894At
	 4mzsteWHP/0/VQ1hW/gGV/T5R56wws169vxmZshftgLN0uI78lPTuaC1ZZ28CzVRGJ7BK
	 XBnUHGmvbaysibeMQtOwQ09NCHLyUoJhmO1f8/vpi1rJTV6JVc8bbhSsIu4dow1eSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KibJaEL9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02DD606A335;
	Fri, 11 Dec 2026 14:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KibJaEL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40DC41F01562;
	Fri, 11 Dec 2026 14:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001042;
	bh=D75SQiEVxxdlFMPik70dawHus46EFf8NWX/WvqQue2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KibJaEL90er0h3hSrPW7GMntoXOLmgsOl+ZBoPCOku0otU9ZEYE3I9jBx4o5gDc8G
	 VKXAi3aeLl5zOte4HGNhGh30PTKpSCnib9I9MYC/PVYNz3oy7nPlm99OXH8aOSe5Dz
	 wvnaXCEwfVAOkKHbJBcp3Qp0JmrRXrysRp+2sNs9pegS69VW15fV7oUg+rXPVMDJGl
	 HlIsa0hHm5zDs8VeDb0OGzsKC4DkX+pi3PqAhWVBHsBCKKhq2Pyocp6Ws+oVbJZuYc
	 vG0Dk+pwlcikLAn8avjBNpp0ih4p7LjwJcQwyon5KORVhUPwbMgok/p1MT+JTwFQJw
	 GHaEyDH9NLjyA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 9/9] Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock
Date: Fri, 11 Dec 2026 14:54:09 +0000
Message-ID: <20261211145535.4008466-10-lee@kernel.org>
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

hci_add_ltk() and smp_chan_destroy() mutate hdev->long_term_keys
without locking against concurrent hci_remove_ltk(),
hci_smp_ltks_clear(), or Load Long Term Keys.  In addition,
smp_chan_destroy() dereferences smp->ltk->type and calls list_del_rcu()
and kfree_rcu() directly on smp->ltk and smp->responder_ltk even if
they were already removed concurrently, causing double-free and
use-after-free.

Following the link_keys_lock pattern, add hdev->ltks_lock to serialise
all writers of hdev->long_term_keys, and add hci_del_ltk() and
hci_del_debug_ltk() so smp_chan_destroy() only removes entries that are
still present on the list.

Fixes: 759331d7cc66 ("Bluetooth: Fix clearing SMP keys if pairing fails")
Closes: https://sashiko.dev/#/bug/linux-3394eae1-8363-452b-a31f-f1fba565b95b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 include/net/bluetooth/hci_core.h |  4 +++
 net/bluetooth/hci_core.c         | 57 ++++++++++++++++++++++++++++++--
 net/bluetooth/hci_event.c        | 16 ++++++---
 net/bluetooth/smp.c              | 28 ++++++----------
 4 files changed, 79 insertions(+), 26 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 025e4e0c4bd3..81088f3db77e 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -578,6 +578,8 @@ struct hci_dev {
 	/* Serializes the writers of link_keys, see hci_add_link_key() */
 	struct mutex		link_keys_lock;
 	struct list_head	long_term_keys;
+	/* Serialises the writers of long_term_keys */
+	struct mutex		ltks_lock;
 	struct list_head	identity_resolving_keys;
 	/* Serialises the writers of identity_resolving_keys */
 	struct mutex		irks_lock;
@@ -1983,6 +1985,8 @@ struct smp_ltk *hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 struct smp_ltk *hci_find_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 			     u8 addr_type, u8 role);
 int hci_remove_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 bdaddr_type);
+void hci_del_ltk(struct hci_dev *hdev, struct smp_ltk *ltk);
+void hci_del_debug_ltk(struct hci_dev *hdev, struct smp_ltk *ltk);
 void hci_smp_ltks_clear(struct hci_dev *hdev);
 int hci_remove_link_key(struct hci_dev *hdev, bdaddr_t *bdaddr);
 
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index a69530c66ad7..077b59e124c7 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1126,10 +1126,14 @@ void hci_smp_ltks_clear(struct hci_dev *hdev)
 {
 	struct smp_ltk *k, *tmp;
 
+	mutex_lock(&hdev->ltks_lock);
+
 	list_for_each_entry_safe(k, tmp, &hdev->long_term_keys, list) {
 		list_del_rcu(&k->list);
 		kfree_rcu(k, rcu);
 	}
+
+	mutex_unlock(&hdev->ltks_lock);
 }
 
 void hci_smp_irks_clear(struct hci_dev *hdev)
@@ -1419,13 +1423,17 @@ struct smp_ltk *hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 	struct smp_ltk *key, *old_key;
 	u8 role = ltk_role(type);
 
+	mutex_lock(&hdev->ltks_lock);
+
 	old_key = hci_find_ltk(hdev, bdaddr, addr_type, role);
-	if (old_key)
+	if (old_key) {
 		key = old_key;
-	else {
+	} else {
 		key = kzalloc_obj(*key);
-		if (!key)
+		if (!key) {
+			mutex_unlock(&hdev->ltks_lock);
 			return NULL;
+		}
 	}
 
 	bacpy(&key->bdaddr, bdaddr);
@@ -1440,6 +1448,8 @@ struct smp_ltk *hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 	if (!old_key)
 		list_add_rcu(&key->list, &hdev->long_term_keys);
 
+	mutex_unlock(&hdev->ltks_lock);
+
 	return key;
 }
 
@@ -1521,6 +1531,8 @@ int hci_remove_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 bdaddr_type)
 	struct smp_ltk *k, *tmp;
 	int removed = 0;
 
+	mutex_lock(&hdev->ltks_lock);
+
 	list_for_each_entry_safe(k, tmp, &hdev->long_term_keys, list) {
 		if (bacmp(bdaddr, &k->bdaddr) || k->bdaddr_type != bdaddr_type)
 			continue;
@@ -1532,9 +1544,47 @@ int hci_remove_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 bdaddr_type)
 		removed++;
 	}
 
+	mutex_unlock(&hdev->ltks_lock);
+
 	return removed ? 0 : -ENOENT;
 }
 
+void hci_del_ltk(struct hci_dev *hdev, struct smp_ltk *ltk)
+{
+	struct smp_ltk *k;
+
+	mutex_lock(&hdev->ltks_lock);
+
+	list_for_each_entry(k, &hdev->long_term_keys, list) {
+		if (k == ltk) {
+			list_del_rcu(&ltk->list);
+			kfree_rcu(ltk, rcu);
+			break;
+		}
+	}
+
+	mutex_unlock(&hdev->ltks_lock);
+}
+
+void hci_del_debug_ltk(struct hci_dev *hdev, struct smp_ltk *ltk)
+{
+	struct smp_ltk *k;
+
+	mutex_lock(&hdev->ltks_lock);
+
+	list_for_each_entry(k, &hdev->long_term_keys, list) {
+		if (k == ltk) {
+			if (k->type == SMP_LTK_P256_DEBUG) {
+				list_del_rcu(&ltk->list);
+				kfree_rcu(ltk, rcu);
+			}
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
@@ -2703,6 +2753,7 @@ struct hci_dev *hci_alloc_dev_priv(int sizeof_priv)
 
 	mutex_init(&hdev->lock);
 	mutex_init(&hdev->link_keys_lock);
+	mutex_init(&hdev->ltks_lock);
 	mutex_init(&hdev->irks_lock);
 	mutex_init(&hdev->req_lock);
 	mutex_init(&hdev->mgmt_pending_lock);
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 22567718b3e1..79d6747ae61c 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -7551,18 +7551,20 @@ static void hci_le_ltk_request_evt(struct hci_dev *hdev, void *data,
 	if (conn == NULL)
 		goto not_found;
 
+	mutex_lock(&hdev->ltks_lock);
+
 	ltk = hci_find_ltk(hdev, &conn->dst, conn->dst_type, conn->role);
 	if (!ltk)
-		goto not_found;
+		goto not_found_unlock;
 
 	if (smp_ltk_is_sc(ltk)) {
 		/* With SC both EDiv and Rand are set to zero */
 		if (ev->ediv || ev->rand)
-			goto not_found;
+			goto not_found_unlock;
 	} else {
 		/* For non-SC keys check that EDiv and Rand match */
 		if (ev->ediv != ltk->ediv || ev->rand != ltk->rand)
-			goto not_found;
+			goto not_found_unlock;
 	}
 
 	memcpy(cp.ltk, ltk->val, ltk->enc_size);
@@ -7573,8 +7575,6 @@ static void hci_le_ltk_request_evt(struct hci_dev *hdev, void *data,
 
 	conn->enc_key_size = ltk->enc_size;
 
-	hci_send_cmd(hdev, HCI_OP_LE_LTK_REPLY, sizeof(cp), &cp);
-
 	/* Ref. Bluetooth Core SPEC pages 1975 and 2004. STK is a
 	 * temporary key used to encrypt a connection following
 	 * pairing. It is used during the Encrypted Session Setup to
@@ -7589,10 +7589,16 @@ static void hci_le_ltk_request_evt(struct hci_dev *hdev, void *data,
 		clear_bit(HCI_CONN_STK_ENCRYPT, conn->flags);
 	}
 
+	mutex_unlock(&hdev->ltks_lock);
+
+	hci_send_cmd(hdev, HCI_OP_LE_LTK_REPLY, sizeof(cp), &cp);
+
 	hci_dev_unlock(hdev);
 
 	return;
 
+not_found_unlock:
+	mutex_unlock(&hdev->ltks_lock);
 not_found:
 	neg.handle = ev->handle;
 	hci_send_cmd(hdev, HCI_OP_LE_LTK_NEG_REPLY, sizeof(neg), &neg);
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index ce40a6afde14..f55e459c19d3 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -742,30 +742,22 @@ static void smp_chan_destroy(struct l2cap_conn *conn)
 
 	crypto_free_kpp(smp->tfm_ecdh);
 
-	/* Ensure that we don't leave any debug key around if debug key
-	 * support hasn't been explicitly enabled.
+	/* If pairing failed clean up any keys we might have; otherwise ensure
+	 * that we don't leave any debug key around if debug key support hasn't
+	 * been explicitly enabled.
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
+		if (smp->ltk)
+			hci_del_ltk(hcon->hdev, smp->ltk);
 
-		if (smp->responder_ltk) {
-			list_del_rcu(&smp->responder_ltk->list);
-			kfree_rcu(smp->responder_ltk, rcu);
-		}
+		if (smp->responder_ltk)
+			hci_del_ltk(hcon->hdev, smp->responder_ltk);
 
 		if (smp->remote_irk)
 			hci_del_irk(hcon->hdev, smp->remote_irk);
+	} else if (smp->ltk &&
+		   !hci_dev_test_flag(hcon->hdev, HCI_KEEP_DEBUG_KEYS)) {
+		hci_del_debug_ltk(hcon->hdev, smp->ltk);
 	}
 
 	chan->data = NULL;
-- 
2.56.1.987.g2ec0ab4260-goog

