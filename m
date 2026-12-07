Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658585;
	b=uYpcTX5R22vpCOIp7Kb/EqLuhnTb1FPAMN4W/DXX25N6YxCbZNAJF6CFC9ggffNM/PDq
	 mjQ2eNEFd6Dmspkyo+CROUv+Y4PjFBijeqAMvz5rpFW9naAD0ecU5zC4PqoMlgDKMQt0W
	 5UNw/eUdaWQhpmUjBYo5PHWNFAF98pzeW+vFdFsigXlzTbxx0ndigD182Dm6XHXltMQbS
	 HVnlt3JmMmpjKypkSQd2ineQcEyj6gBvhIl/eWZe27j1h91zF4u//5KlSM7Yk95cO/dBh
	 Z8UGx5jOKyXny1XvxJlz6SW8gZS8azK9QPJm2Suff5N70xfDlfIbvwxAxyYGlRr97Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eDz9F30E3YUYfbd4bQ4C7RAZRzoL0ERhhrbULjC2AEg=;
	b=0VTWgzs3/TJBTmsGti/sYI2JZ/p1KAb5AfgcNc9islWnNID4Dss1HndknSfLBwByiqgc
	 U8XPRKAZZDWZBic2XXormzTzhfhGQhrrtlsFXBj43E8YqxRu6Ia5iUSE9aaFcGBiOejsk
	 Z0cLnCpwVhfBDlgq7wh8qbgz0jruu6EOW+Qm5FQbDQDlKeoRWwc3Ztp8ge7VBehAO/fiO
	 aLaHsU8IAs3IDf8xxzsAi/azuteGYxLhyV3vgWxh+1R+VshlGwCET6wAA7P4yJTjvtoMZ
	 ZFOi0ek5UzVUXvy4xV7RQy4KseZ9nIBIiPTbWchjThO967I3OBKOBLu/d5jS4i52aKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P9TYJEc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0440C606A321;
	Mon,  7 Dec 2026 15:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9TYJEc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681951F00936;
	Mon,  7 Dec 2026 15:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658584;
	bh=eDz9F30E3YUYfbd4bQ4C7RAZRzoL0ERhhrbULjC2AEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P9TYJEc/Pawz997IN9C0HXUGa0Maqlm3D1hMXFv50VQ7jl+G+wyaTNE3cvF5ZB2Hw
	 IUK4cnHx8rY2lPm7kU0T3UXkPsvmO8Ge1uZQSP+82DSuTkIufR/n+9emanv/lBLdby
	 tUDErf+kLAsR43XHb4XTg+RllSBtRYNDEj8rLVzt5z6MBLGceG+ZlL6WTZX3/y0eoL
	 fq3McpAcUfWVT6MIqfjhc0pO8IdiLUi0xXf6RQS6JWuG7EDkSEHCxttppcsdmtpNKU
	 Asa/jvelDKzeiWaOMLmkzwC5FL9FrtRK6VM2QYyRF0Fyz1b9pVfpj+5nScU5KMLXCP
	 HWwpdYoBVAc0A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] Bluetooth: 6lowpan: Serialise device teardown with peer insertion
Date: Mon,  7 Dec 2026 15:48:25 +0000
Message-ID: <20261207154915.2417-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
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

When the last peer disconnects in chan_close_cb(), devices_lock is
released while the device remains on bt_6lowpan_devices until
delete_netdev() later triggers NETDEV_UNREGISTER.  Meanwhile,
chan_ready_cb() calls lookup_dev() outside devices_lock and later
attaches the peer, allowing a concurrent chan_ready_cb() or
disconnect_devices() to race with device destruction and cause a
use-after-free or double unregistration.

Unlink the device from bt_6lowpan_devices under devices_lock in
chan_close_cb() and wait for an RCU grace period before tearing it down.
In chan_ready_cb() and setup_netdev(), allocate the peer first and
perform device lookup and peer insertion atomically under devices_lock
so a dying device cannot receive new peers and a newly registered device
is never published without a peer.

Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices")
Closes: https://sashiko.dev/#/bug/linux-d3253c60-57da-43b7-87ea-fa5f722d4240
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 net/bluetooth/6lowpan.c | 86 +++++++++++++++++++++++++----------------
 1 file changed, 53 insertions(+), 33 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 655e51856edc..613bfe0dcd47 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -221,6 +221,18 @@ static struct lowpan_peer *lookup_peer(struct l2cap_conn *conn)
 	return peer;
 }
 
+static struct lowpan_btle_dev *__lookup_dev(struct l2cap_conn *conn)
+{
+	struct lowpan_btle_dev *entry;
+
+	list_for_each_entry(entry, &bt_6lowpan_devices, list) {
+		if (conn->hcon->hdev == entry->hdev)
+			return entry;
+	}
+
+	return NULL;
+}
+
 static struct lowpan_btle_dev *lookup_dev(struct l2cap_conn *conn)
 {
 	struct lowpan_btle_dev *entry;
@@ -654,9 +666,9 @@ static struct l2cap_chan *chan_create(void)
 	return chan;
 }
 
-static struct l2cap_chan *add_peer_chan(struct l2cap_chan *chan,
-					struct lowpan_btle_dev *dev,
-					bool new_netdev)
+static void unregister_dev(struct lowpan_btle_dev *dev);
+
+static struct lowpan_peer *alloc_peer(struct l2cap_chan *chan)
 {
 	struct lowpan_peer *peer;
 
@@ -665,26 +677,17 @@ static struct l2cap_chan *add_peer_chan(struct l2cap_chan *chan,
 		return NULL;
 
 	peer->chan = chan;
-
 	baswap((void *)peer->lladdr, &chan->dst);
-
 	lowpan_iphc_uncompress_eui48_lladdr(&peer->peer_addr, peer->lladdr);
-
-	spin_lock(&devices_lock);
 	INIT_LIST_HEAD(&peer->list);
-	peer_add(dev, peer);
-	spin_unlock(&devices_lock);
 
-	/* Notifying peers about us needs to be done without locks held */
-	if (new_netdev)
-		INIT_DELAYED_WORK(&dev->notify_peers, do_notify_peers);
-	schedule_delayed_work(&dev->notify_peers, msecs_to_jiffies(100));
-
-	return peer->chan;
+	return peer;
 }
 
-static int setup_netdev(struct l2cap_chan *chan, struct lowpan_btle_dev **dev)
+static int setup_netdev(struct l2cap_chan *chan, struct lowpan_peer *peer,
+			struct lowpan_btle_dev **dev)
 {
+	struct lowpan_btle_dev *existing;
 	struct net_device *netdev;
 	bdaddr_t addr;
 	int err;
@@ -707,21 +710,14 @@ static int setup_netdev(struct l2cap_chan *chan, struct lowpan_btle_dev **dev)
 	(*dev)->netdev = netdev;
 	(*dev)->hdev = chan->conn->hcon->hdev;
 	INIT_LIST_HEAD(&(*dev)->peers);
-
-	spin_lock(&devices_lock);
 	INIT_LIST_HEAD(&(*dev)->list);
-	list_add_rcu(&(*dev)->list, &bt_6lowpan_devices);
-	spin_unlock(&devices_lock);
+	INIT_DELAYED_WORK(&(*dev)->notify_peers, do_notify_peers);
 
 	err = lowpan_register_netdev(netdev, LOWPAN_LLTYPE_BTLE);
 	if (err < 0) {
 		BT_INFO("register_netdev failed %d", err);
-		spin_lock(&devices_lock);
-		list_del_rcu(&(*dev)->list);
-		spin_unlock(&devices_lock);
-		synchronize_rcu();
 		free_netdev(netdev);
-		goto out;
+		return err;
 	}
 
 	BT_DBG("ifindex %d peer bdaddr %pMR type %d my addr %pMR type %d",
@@ -729,10 +725,20 @@ static int setup_netdev(struct l2cap_chan *chan, struct lowpan_btle_dev **dev)
 	       &chan->src, chan->src_type);
 	set_bit(__LINK_STATE_PRESENT, &netdev->state);
 
-	return 0;
+	spin_lock(&devices_lock);
+	existing = __lookup_dev(chan->conn);
+	if (existing) {
+		peer_add(existing, peer);
+		spin_unlock(&devices_lock);
+		unregister_dev(*dev);
+		*dev = existing;
+		return 0;
+	}
+	peer_add(*dev, peer);
+	list_add_rcu(&(*dev)->list, &bt_6lowpan_devices);
+	spin_unlock(&devices_lock);
 
-out:
-	return err;
+	return 0;
 }
 
 static inline void chan_ready_cb(struct l2cap_chan *chan)
@@ -740,25 +746,37 @@ static inline void chan_ready_cb(struct l2cap_chan *chan)
 	__must_hold(&chan->conn->lock)
 {
 	struct lowpan_btle_dev *dev;
-	bool new_netdev = false;
+	struct lowpan_peer *peer;
 
 	if (!try_module_get(THIS_MODULE))
 		return;
 
-	dev = lookup_dev(chan->conn);
+	peer = alloc_peer(chan);
+	if (!peer) {
+		l2cap_chan_del(chan, -ENOMEM);
+		module_put(THIS_MODULE);
+		return;
+	}
+
+	spin_lock(&devices_lock);
+	dev = __lookup_dev(chan->conn);
+	if (dev)
+		peer_add(dev, peer);
+	spin_unlock(&devices_lock);
 
 	BT_DBG("chan %p conn %p dev %p", chan, chan->conn, dev);
 
 	if (!dev) {
-		if (setup_netdev(chan, &dev) < 0) {
+		if (setup_netdev(chan, peer, &dev) < 0) {
+			kfree(peer);
 			l2cap_chan_del(chan, -ENOENT);
 			module_put(THIS_MODULE);
 			return;
 		}
-		new_netdev = true;
 	}
 
-	add_peer_chan(chan, dev, new_netdev);
+	/* Notifying peers about us needs to be done without locks held */
+	schedule_delayed_work(&dev->notify_peers, msecs_to_jiffies(100));
 	ifup(dev->netdev);
 }
 
@@ -823,7 +841,9 @@ static void chan_close_cb(struct l2cap_chan *chan)
 	}
 
 	if (!err && last && dev && !atomic_read(&dev->peer_count)) {
+		list_del_rcu(&entry->list);
 		spin_unlock(&devices_lock);
+		synchronize_rcu();
 
 		cancel_delayed_work_sync(&dev->notify_peers);
 
-- 
2.56.1.915.g69d5ec7298-goog

