Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034549;
	b=K2rvfg5M6TwLGGz8Z0MDz8EGPWV1itio2/XUjsII7r0/snV01qmmxJm0jT00lTL+rCJH
	 5IpGrU9nlIQEQnVdDhQ711xldjAxLz6pNLp7C5gpFm7uuVAyP4seSmxanvhHihQszgoGk
	 9GGf0hugghetX2/EmCDL9KtVdBDmlh/keV5QdCLHj2ts6Q51UP8ENwiNy/OPeIN+svpc1
	 tee8CrxlTIHojfMlpG4q/u7NhPTBJsU0Jlu6krEtnP1Muhj7KrLPXp38iUwjExV1f4Thg
	 XyIle0DU2TafDom/8rugwEVUBMyQmpyz/z5MjYiNQdIy9g7FqW+2O9Erdq9iyWMH7lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OEGaleW0TMPadt6xeFoWROt1mtZnV9JlKnFqwv/+oI0=;
	b=wVcVlzI1wPl0xVA5mofW+OnetxRBYuJPc8zhmT4b66waxSM9uJ1AIHxLmy43xJRpCmAH
	 fJShmmZP8ITG5kTlyIB9/NiejJtYSOdT3XOuFD1LZvAZDZKCz/KzSpVxe6ogCtv1FlRx4
	 XkLyODj6lBpTFsFaObAtUZeJ4LpRzIiGSA18xbeAvbDTw3sh6WeWT1i3eEwNNIQBA5vKa
	 cRwUWf1DvksdI/o9eA8+4HfHgaCv7tjzFIHM0XHn5FxshtUJ3ypPr3CwoAWGFRurfEDb/
	 um0JGoiF6lNCxovFcj7nu6id1f62jwaEPpVRNZkI8djEBYE4iohV1HJeNypBnkhPs8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKJdu3FD;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD12E606A33D
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 10:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD12E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKJdu3FD
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so4731663a12.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 02:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034548; x=1796639348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OEGaleW0TMPadt6xeFoWROt1mtZnV9JlKnFqwv/+oI0=;
        b=RKJdu3FDhNGGNWSnrQOnXArMee1i41V+lt3a5enooQBFF71bP0cbOecxRwgHm+z5hz
         OUEg0U4Oj2SznEyapKlaSXcEh8aeFvbezN8PI3TgmBLhD6Is24a6j40h6S+nayULo1gw
         gKd4S8D+bRgjQL4IWSrV+qrxMsEAQrpKHjoQp/pL8orshlJveSi21SiTC4K8KSIT1XgI
         2vgHEm0xXcS42d+8KXHa4BZdW8ide5srVLJBWr3/Jo/o7wYIWtt57Gw3VFbJhtARRh2D
         ADgqYwPWsTgNuL7+OKKJ5z7bHPkD7mdYxZggC76Ddf6w/D8BRIiJZomha4gc6tapSSMo
         g6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034548; x=1796639348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OEGaleW0TMPadt6xeFoWROt1mtZnV9JlKnFqwv/+oI0=;
        b=A+Yd7OImtS6BKo0jhPLHTqC3kd5BNp2Vg5YuKL5WGsguOJw6IZ0KAXp7/PG2kKmcRf
         oOFhuJ8UJPg/0qDoYcRpqrIdmqWrUEMbhe/IFzp0ufw+v2ZhcfmHibAks/IaU9502530
         YHEHfFO8P+Dbf0eM5W7L4T7A6EG/HmMb3ickgYnfVw4OYUt3ocP8ydcSHyIyZUiAlGi5
         hJo0c6FEgl4u81ZQaZXdK00pGbgvnN31Xi0gadACBYzHVhEIUhcSpKP72JdHyexM0X48
         Y7CdVnAyoaBEI10juifLwYzNg7pCS4fA5AYfiE56SVupNPGpffMf/Q9cdr4MyK9VpQhv
         5HZw==
X-Gm-Message-State: APuU4Z/nt/V9Ts8N2s8ObympuX7KcJgwllvWDT2joj8JXRtiXKoac8rf
	IFDehDK5lfOwpsm1SQK3xinhfnameGPYEplXhXUvTgE7FqFVX3LpgS8T
X-Gm-Gg: AZFdTZcy4AK82FuP/zfcjhSDw0MVUkmBVGmejWD8g2H8o8FbuhxCJKuvUprCp1BQB4o
	7nqIonYDXEWqXT7GxhncoAYo++Lf/Uh3syhCNxnK455ZuMrm6KUjIlqqJ0x4qD0/E0QAPtnZUNk
	Z+SQQ5UH+Id9/kbhkPjFu5l/eFHo7x9GCjjLSR5awMYsv+TeTNeE9uAW3R4RLlEfTC6SZifCJtU
	Ksqk2/wUK8kvHulXDNOg4cO0nOJ/qwqxyIATF0uw70dAGMSmDrzAHxgp0tJQJvE+eFUGqi4YVWk
	5KBxcMP5KitVM/BrAPnPvlpirAv24j1YAUXg9YEImjfiR0LyN3aZbBf8jQ06rugyhHepY/DN9m7
	Y/iGZt4zTZ3wO/OB3HHKdgUNwKD2dDcnlMGFE4IKn5Pd+kMbvGxC+kb+QJW4xseGGVOQdUkxcEs
	KUAYD2etr/4YrSQzib0sFxLybrxYH09b6jzR+uQArlUe4W+XsI+4X2UNlP1/lD6TZ6O3gIo9+f1
	jKRX0d9xdfmaQCLoGgOuEpPzpg65562gpAAR6VCc1uotzFCEdR2LUZEW+6Lim0MqNWaaOJGHtkz
	+GvVc7TneG7/PywRM+orJPrJWOgYn+B2qPm46iYNXWbCw6/OGeUCF1jh+B4N6IdCHVtv9L+R4Mg
	sOciEwK61WNGNO64Uqf0hCM3wRjmWwE2UbyIPoFz6QRGJwa2WpxwayNf9URhhD5krogTCLGxi0u
	Q/4tDbri97Ay3VsZAeAT8+55VE5dsHxsmP85WB9zJ2lp3WtNu5rKhc21la6UU=
X-Received: by 2002:a17:90b:53c6:b0:3b5:834a:e1d6 with SMTP id 98e67ed59e1d1-3b5834ae2eemr2545227a91.63.1796034548007;
        Mon, 30 Nov 2026 02:29:08 -0800 (PST)
Received: from LAPTOP-3B99V33A (ec2-3-35-77-228.ap-northeast-2.compute.amazonaws.com. [3.35.77.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm54614843a91.4.2026.11.30.02.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:29:07 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] Bluetooth: 6lowpan: unlink closing device and protect RCU lookups
Date: Mon, 30 Nov 2026 18:28:54 +0800
Message-ID: <20261130102854.1553-3-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261130102854.1553-1-luob87709@gmail.com>
References: <20261130102854.1553-1-luob87709@gmail.com>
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

When the last peer disconnects, chan_close_cb() unlocks devices_lock
without removing the lowpan_btle_dev entry from bt_6lowpan_devices,
then cancels dev->notify_peers, brings the interface down, and
re-initializes and schedules entry->delete_netdev.

Because entry remains visible on bt_6lowpan_devices until delete_netdev()
eventually runs lowpan_unregister_netdev() -> device_event(), a
concurrent chan_ready_cb() for a new L2CAP IPSP channel on the same
hci_dev can look up the dying entry via lookup_dev(), add a peer, and
re-arm dev->notify_peers (100 ms delayed_work) after
cancel_delayed_work_sync() has already returned. delete_netdev() then
frees the net_device (and embedded lowpan_btle_dev) while
dev->notify_peers.timer is still armed, causing a slab-use-after-free
write in __run_timer_base().

In addition, lookup_dev() drops rcu_read_unlock() before returning the
borrowed lowpan_btle_dev pointer, leaving chan_ready_cb(),
chan_recv_cb(), chan_suspend_cb(), and chan_resume_cb() dereferencing
dev and dev->netdev outside RCU protection without a net_device
reference.

Fix both issues:
- Initialize notify_peers and delete_netdev once in setup_netdev().
- Add a closing flag to struct lowpan_btle_dev and mark entry->closing
  and unlink entry with list_del_rcu() under devices_lock in
  chan_close_cb() (and device_event()) before unlocking and scheduling
  delete_netdev.
- Check dev->closing and schedule dev->notify_peers under devices_lock
  in add_peer_chan() so notify_peers can never be re-armed once
  teardown starts; retry with a new netdev in chan_ready_cb() if the
  looked-up device is closing.
- Hold a net_device reference via dev_hold()/dev_put() across
  chan_ready_cb() (safe under rcu_read_lock() because list_del_rcu()
  always precedes lowpan_unregister_netdev() -> synchronize_net() ->
  netdev_run_todo()) and guard dev_open() with reg_state ==
  NETREG_REGISTERED.
- Keep rcu_read_lock() across atomic device and peer accesses in
  chan_recv_cb(), chan_suspend_cb(), and chan_resume_cb().

Found by static call-chain audit and reproduced under QEMU/KASAN with
hci_vhci.

Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
 net/bluetooth/6lowpan.c | 131 ++++++++++++++++++++++++++++------------
 1 file changed, 91 insertions(+), 40 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 96cb652..31c336d 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -80,6 +80,7 @@ struct lowpan_btle_dev {
 
 	struct work_struct delete_netdev;
 	struct delayed_work notify_peers;
+	bool closing;
 };
 
 static inline struct lowpan_btle_dev *
@@ -221,20 +222,26 @@ static struct lowpan_peer *lookup_peer(struct l2cap_conn *conn)
 	return peer;
 }
 
-static struct lowpan_btle_dev *lookup_dev(struct l2cap_conn *conn)
+static struct lowpan_btle_dev *__lookup_dev(struct l2cap_conn *conn)
 {
 	struct lowpan_btle_dev *entry;
-	struct lowpan_btle_dev *dev = NULL;
-
-	rcu_read_lock();
 
 	list_for_each_entry_rcu(entry, &bt_6lowpan_devices, list) {
-		if (conn->hcon->hdev == entry->hdev) {
-			dev = entry;
-			break;
-		}
+		if (conn->hcon->hdev == entry->hdev)
+			return entry;
 	}
 
+	return NULL;
+}
+
+static struct lowpan_btle_dev *lookup_dev_get(struct l2cap_conn *conn)
+{
+	struct lowpan_btle_dev *dev;
+
+	rcu_read_lock();
+	dev = __lookup_dev(conn);
+	if (dev)
+		dev_hold(dev->netdev);
 	rcu_read_unlock();
 
 	return dev;
@@ -360,15 +367,21 @@ static int chan_recv_cb(struct l2cap_chan *chan, struct sk_buff *skb)
 	/* The skb is always consumed, so never return an error that would
 	 * make the caller free it again.
 	 */
-	peer = lookup_peer(chan->conn);
-	if (!peer)
+	rcu_read_lock();
+	dev = __lookup_dev(chan->conn);
+	if (!dev || !dev->netdev) {
+		rcu_read_unlock();
 		goto drop;
+	}
 
-	dev = lookup_dev(chan->conn);
-	if (!dev || !dev->netdev)
+	peer = __peer_lookup_conn(dev, chan->conn);
+	if (!peer) {
+		rcu_read_unlock();
 		goto drop;
+	}
 
 	err = recv_pkt(skb, dev->netdev, peer);
+	rcu_read_unlock();
 	if (err)
 		BT_DBG("recv pkt %d", err);
 
@@ -598,9 +611,12 @@ static void ifup(struct net_device *netdev)
 	int err;
 
 	rtnl_lock();
-	err = dev_open(netdev, NULL);
-	if (err < 0)
-		BT_INFO("iface %s cannot be opened (%d)", netdev->name, err);
+	if (netdev->reg_state == NETREG_REGISTERED) {
+		err = dev_open(netdev, NULL);
+		if (err < 0)
+			BT_INFO("iface %s cannot be opened (%d)",
+				netdev->name, err);
+	}
 	rtnl_unlock();
 }
 
@@ -647,15 +663,14 @@ static struct l2cap_chan *chan_create(void)
 	return chan;
 }
 
-static struct l2cap_chan *add_peer_chan(struct l2cap_chan *chan,
-					struct lowpan_btle_dev *dev,
-					bool new_netdev)
+static int add_peer_chan(struct l2cap_chan *chan,
+			 struct lowpan_btle_dev *dev)
 {
 	struct lowpan_peer *peer;
 
 	peer = kzalloc_obj(*peer, GFP_ATOMIC);
 	if (!peer)
-		return NULL;
+		return -ENOMEM;
 
 	peer->chan = chan;
 
@@ -664,18 +679,22 @@ static struct l2cap_chan *add_peer_chan(struct l2cap_chan *chan,
 	lowpan_iphc_uncompress_eui48_lladdr(&peer->peer_addr, peer->lladdr);
 
 	spin_lock(&devices_lock);
+	if (dev->closing) {
+		spin_unlock(&devices_lock);
+		kfree(peer);
+		return -ENODEV;
+	}
 	INIT_LIST_HEAD(&peer->list);
 	peer_add(dev, peer);
-	spin_unlock(&devices_lock);
-
 	/* Notifying peers about us needs to be done without locks held */
-	if (new_netdev)
-		INIT_DELAYED_WORK(&dev->notify_peers, do_notify_peers);
 	schedule_delayed_work(&dev->notify_peers, msecs_to_jiffies(100));
+	spin_unlock(&devices_lock);
 
-	return peer->chan;
+	return 0;
 }
 
+static void delete_netdev(struct work_struct *work);
+
 static int setup_netdev(struct l2cap_chan *chan, struct lowpan_btle_dev **dev)
 {
 	struct net_device *netdev;
@@ -700,8 +719,9 @@ static int setup_netdev(struct l2cap_chan *chan, struct lowpan_btle_dev **dev)
 	(*dev)->netdev = netdev;
 	(*dev)->hdev = chan->conn->hcon->hdev;
 	INIT_LIST_HEAD(&(*dev)->peers);
-
 	INIT_LIST_HEAD(&(*dev)->list);
+	INIT_DELAYED_WORK(&(*dev)->notify_peers, do_notify_peers);
+	INIT_WORK(&(*dev)->delete_netdev, delete_netdev);
 
 	err = lowpan_register_netdev(netdev, LOWPAN_LLTYPE_BTLE);
 	if (err < 0) {
@@ -710,6 +730,8 @@ static int setup_netdev(struct l2cap_chan *chan, struct lowpan_btle_dev **dev)
 		goto out;
 	}
 
+	dev_hold(netdev);
+
 	spin_lock(&devices_lock);
 	list_add_rcu(&(*dev)->list, &bt_6lowpan_devices);
 	spin_unlock(&devices_lock);
@@ -730,25 +752,52 @@ static inline void chan_ready_cb(struct l2cap_chan *chan)
 	__must_hold(&chan->conn->lock)
 {
 	struct lowpan_btle_dev *dev;
-	bool new_netdev = false;
+	bool new_netdev;
+	int err;
+
+	if (!try_module_get(THIS_MODULE))
+		return;
 
-	dev = lookup_dev(chan->conn);
+retry:
+	new_netdev = false;
+	dev = lookup_dev_get(chan->conn);
 
 	BT_DBG("chan %p conn %p dev %p", chan, chan->conn, dev);
 
 	if (!dev) {
 		if (setup_netdev(chan, &dev) < 0) {
+			module_put(THIS_MODULE);
 			l2cap_chan_del(chan, -ENOENT);
 			return;
 		}
 		new_netdev = true;
 	}
 
-	if (!try_module_get(THIS_MODULE))
+	err = add_peer_chan(chan, dev);
+	if (err == -ENODEV) {
+		dev_put(dev->netdev);
+		goto retry;
+	}
+	if (err) {
+		if (new_netdev) {
+			spin_lock(&devices_lock);
+			if (!dev->closing && !atomic_read(&dev->peer_count)) {
+				dev->closing = true;
+				list_del_rcu(&dev->list);
+				spin_unlock(&devices_lock);
+				schedule_work(&dev->delete_netdev);
+			} else {
+				spin_unlock(&devices_lock);
+			}
+		}
+		dev_put(dev->netdev);
+		module_put(THIS_MODULE);
+		l2cap_chan_del(chan, err);
 		return;
+	}
 
-	add_peer_chan(chan, dev, new_netdev);
 	ifup(dev->netdev);
+	dev_put(dev->netdev);
 }
 
 static void unregister_dev(struct lowpan_btle_dev *dev)
@@ -812,13 +861,14 @@ static void chan_close_cb(struct l2cap_chan *chan)
 	}
 
 	if (!err && last && dev && !atomic_read(&dev->peer_count)) {
+		entry->closing = true;
+		list_del_rcu(&entry->list);
 		spin_unlock(&devices_lock);
 
 		cancel_delayed_work_sync(&dev->notify_peers);
 
 		ifdown(dev->netdev);
 
-		INIT_WORK(&entry->delete_netdev, delete_netdev);
 		schedule_work(&entry->delete_netdev);
 	} else {
 		spin_unlock(&devices_lock);
@@ -853,11 +903,11 @@ static void chan_suspend_cb(struct l2cap_chan *chan)
 
 	BT_DBG("chan %p suspend", chan);
 
-	dev = lookup_dev(chan->conn);
-	if (!dev || !dev->netdev)
-		return;
-
-	netif_stop_queue(dev->netdev);
+	rcu_read_lock();
+	dev = __lookup_dev(chan->conn);
+	if (dev && dev->netdev)
+		netif_stop_queue(dev->netdev);
+	rcu_read_unlock();
 }
 
 static void chan_resume_cb(struct l2cap_chan *chan)
@@ -866,11 +916,11 @@ static void chan_resume_cb(struct l2cap_chan *chan)
 
 	BT_DBG("chan %p resume", chan);
 
-	dev = lookup_dev(chan->conn);
-	if (!dev || !dev->netdev)
-		return;
-
-	netif_wake_queue(dev->netdev);
+	rcu_read_lock();
+	dev = __lookup_dev(chan->conn);
+	if (dev && dev->netdev)
+		netif_wake_queue(dev->netdev);
+	rcu_read_unlock();
 }
 
 static long chan_get_sndtimeo_cb(struct l2cap_chan *chan)
@@ -1279,6 +1329,7 @@ static int device_event(struct notifier_block *unused,
 			if (entry->netdev == netdev) {
 				BT_DBG("Unregistered netdev %s %p",
 				       netdev->name, netdev);
+				entry->closing = true;
 				list_del_rcu(&entry->list);
 				break;
 			}
-- 
2.51.0.windows.1

