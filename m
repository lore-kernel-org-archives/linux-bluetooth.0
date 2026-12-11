Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001022;
	b=yHv9x9VuXrj5E1fjP4bFjd33TY2gLxXTrGEomNXySsQtbG1n/hWvwLnl0oNtvb947+cp
	 da7ro9mpe0U6atFv56mqLICGPtm4F1uczjORZRzgKdKF6Uf2LdKYhqkXHPhKjzBL3eJoy
	 DC8bkdleDyKqNnzkyfDkiSS089Ft7IqT3MY98zS7UQeIMRai80SRu3zimDcA2o2lGFdOC
	 veqyAgtE9PLWVYySpq9KlU52k+I5AUtX9nX0+faNJvNtzfllqdekiKW3KkJbTLg6bkmTi
	 z9sM34/YnU/NvfR5HKMI11mpm14PHDXS2myNsscWmTQl249ST9wCLB3vLRKe4ODZd8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ogX4WkSrWmbmt3RRFDcq6bAacLvqZbJ/fQQ28QmSr0M=;
	b=5Kq2nWqovv6qMTWq8iZe7HjOkW3nhQ3zxGHn+r3V3IKOwXkWxFWKBCcro9+IwvxczPou
	 7mkO8/7RKTvgZKx3/I2X3E3RGLf+DlyO20Zeowyf7Va9vvLMPXk/frT9sxxUqA3TeyYQx
	 B+RYaZkcn1tsh9nwsD/8TO+ru0Le+5S/fJ9nTGS+RcYWz2lUMHCZj16iMySmqJ2F9Ex2W
	 NS7YKr8CAyVPZgnMWfaBSHI7+MHjbvjAKL+aNYguXR6yjLSH2OQx9V01f2JuEuL9TXtoZ
	 VUVCu4He7gqizdP8jv5PGl1h89Wf7l+2Mhv5i3vKuyT4YdpIbdlFjgxasMrG1HnHfzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6afa9O5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C220606A68A;
	Fri, 11 Dec 2026 14:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6afa9O5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A706F1F01562;
	Fri, 11 Dec 2026 14:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001022;
	bh=ogX4WkSrWmbmt3RRFDcq6bAacLvqZbJ/fQQ28QmSr0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z6afa9O5z1fcb4bE80VTXUt1a61PoMqbxUXFaVCyX8L/6/4roe74EzLdn3PKJKehf
	 WZgAD328anraNW+HHNsGWXntL5TZki1RjwSCfGa6sOqCBpE6R4F78Zel5imbb/Yuof
	 KPnxW+w/iC39uSJ002LFz3g3SwrG9MspwwDym2gPMg4ruNFcVg2wa+4Ja3Fb5AjpSp
	 exVqgW+XGJJ0eAqPyNWuGRVpkGJ9rCHWRtC0Cbp2Wtqg9S0yAWIQ8Nm3hwzZKNOwMw
	 KWJbv+OqPFVDPu2dbdQXunE6+SajM1qfsoSe+0k6P9AtJ7k6G3UetPhNhksszh+ffK
	 CTFRESRdpcyrA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 8/9] Bluetooth: SMP: Serialise identity_resolving_keys writers with irks_lock
Date: Fri, 11 Dec 2026 14:54:08 +0000
Message-ID: <20261211145535.4008466-9-lee@kernel.org>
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

smp_cmd_ident_addr_info() and smp_chan_destroy() run from the L2CAP RX
and teardown paths without hdev->lock (which cannot be taken after the
L2CAP channel lock), yet they mutate hdev->identity_resolving_keys via
hci_add_irk() and list_del_rcu().  This races with concurrent
hci_remove_irk(), hci_smp_irks_clear(), and Load Identity Resolving
Keys, causing list corruption and use-after-free.

Following the link_keys_lock pattern, add hdev->irks_lock to serialise
all writers of hdev->identity_resolving_keys and provide hci_del_irk()
for safe deletion by pointer in smp_chan_destroy().

Fixes: adae20cb2d20 ("Bluetooth: Convert IRK list to RCU")
Closes: https://sashiko.dev/#/bug/linux-28f50f0a-19d0-4724-8ce3-2e6c216a9ac4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 include/net/bluetooth/hci_core.h |  3 +++
 net/bluetooth/hci_core.c         | 35 ++++++++++++++++++++++++++++++--
 net/bluetooth/smp.c              |  6 ++----
 3 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index a5a759e8f257..025e4e0c4bd3 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -579,6 +579,8 @@ struct hci_dev {
 	struct mutex		link_keys_lock;
 	struct list_head	long_term_keys;
 	struct list_head	identity_resolving_keys;
+	/* Serialises the writers of identity_resolving_keys */
+	struct mutex		irks_lock;
 	struct mutex		remote_oob_lock;
 	struct list_head	remote_oob_data;
 	struct list_head	le_accept_list;
@@ -1990,6 +1992,7 @@ struct smp_irk *hci_find_irk_by_addr(struct hci_dev *hdev, bdaddr_t *bdaddr,
 struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 			    u8 addr_type, u8 val[16], bdaddr_t *rpa);
 void hci_remove_irk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 addr_type);
+void hci_del_irk(struct hci_dev *hdev, struct smp_irk *irk);
 bool hci_is_blocked_key(struct hci_dev *hdev, u8 type, u8 val[16]);
 void hci_blocked_keys_clear(struct hci_dev *hdev);
 void hci_smp_irks_clear(struct hci_dev *hdev);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..a69530c66ad7 100644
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
@@ -1444,16 +1448,19 @@ struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 {
 	struct smp_irk *irk, *old_irk;
 
+	mutex_lock(&hdev->irks_lock);
+
 	old_irk = hci_find_irk_by_addr(hdev, bdaddr, addr_type);
 	irk = old_irk;
 	if (!irk) {
 		irk = kzalloc_obj(*irk);
-		if (!irk)
+		if (!irk) {
+			mutex_unlock(&hdev->irks_lock);
 			return NULL;
+		}
 
 		bacpy(&irk->bdaddr, bdaddr);
 		irk->addr_type = addr_type;
-
 	}
 
 	memcpy(irk->val, val, 16);
@@ -1462,6 +1469,8 @@ struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 	if (!old_irk)
 		list_add_rcu(&irk->list, &hdev->identity_resolving_keys);
 
+	mutex_unlock(&hdev->irks_lock);
+
 	return irk;
 }
 
@@ -1530,6 +1539,8 @@ void hci_remove_irk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 addr_type)
 {
 	struct smp_irk *k, *tmp;
 
+	mutex_lock(&hdev->irks_lock);
+
 	list_for_each_entry_safe(k, tmp, &hdev->identity_resolving_keys, list) {
 		if (bacmp(bdaddr, &k->bdaddr) || k->addr_type != addr_type)
 			continue;
@@ -1539,6 +1550,25 @@ void hci_remove_irk(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 addr_type)
 		list_del_rcu(&k->list);
 		kfree_rcu(k, rcu);
 	}
+
+	mutex_unlock(&hdev->irks_lock);
+}
+
+void hci_del_irk(struct hci_dev *hdev, struct smp_irk *irk)
+{
+	struct smp_irk *k;
+
+	mutex_lock(&hdev->irks_lock);
+
+	list_for_each_entry(k, &hdev->identity_resolving_keys, list) {
+		if (k == irk) {
+			list_del_rcu(&irk->list);
+			kfree_rcu(irk, rcu);
+			break;
+		}
+	}
+
+	mutex_unlock(&hdev->irks_lock);
 }
 
 bool hci_bdaddr_is_paired(struct hci_dev *hdev, bdaddr_t *bdaddr, u8 type)
@@ -2673,6 +2703,7 @@ struct hci_dev *hci_alloc_dev_priv(int sizeof_priv)
 
 	mutex_init(&hdev->lock);
 	mutex_init(&hdev->link_keys_lock);
+	mutex_init(&hdev->irks_lock);
 	mutex_init(&hdev->req_lock);
 	mutex_init(&hdev->mgmt_pending_lock);
 	mutex_init(&hdev->remote_oob_lock);
diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index 3656b4270610..ce40a6afde14 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -764,10 +764,8 @@ static void smp_chan_destroy(struct l2cap_conn *conn)
 			kfree_rcu(smp->responder_ltk, rcu);
 		}
 
-		if (smp->remote_irk) {
-			list_del_rcu(&smp->remote_irk->list);
-			kfree_rcu(smp->remote_irk, rcu);
-		}
+		if (smp->remote_irk)
+			hci_del_irk(hcon->hdev, smp->remote_irk);
 	}
 
 	chan->data = NULL;
-- 
2.56.1.987.g2ec0ab4260-goog

