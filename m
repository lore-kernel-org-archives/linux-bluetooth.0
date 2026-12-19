Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698381;
	b=N8Lhv0buPfajLflCCc6ZkcyCi1tTPqqTSAJdjybt49APwfr3m/JjCpGK5CSbECdFMk05
	 jWd2QnctEuB6lTJoCKDyEOWU41sCjaDPAtj3FZ3sAhRjaeqSWYFuEaVpZw0+nFkdprtVa
	 7dNzja+BjvhpebMEVtaoFv6VhuwD4Cpybg7YxpLhsB2+qfbs8XaPDiziVNkjkvGoC+YhN
	 gkZMKhIMA4erSLs9esKMU2Nj8iVGQJZ6F/CGXv/4SvrmWXFBAxPzDTDQpSZJFYbd8aCU3
	 C9md6SusK/VN4o2BfyJ3I3AZFN3gOFAN0TSZZ+eSO/6QgXd9JmIXe3VzFqntwoPuGHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qiX10wGx5eOKo6E+yG3ngMuqwACkarasFKPri1138yY=;
	b=Xas0ZhIs3QoHa2GGRj+vXg+fkm88mUQmqHb0x3pEsmavhqXISFUWId6c4yfNHMRaKLYL
	 pG9J2AhgBcs2pUmUnEk9QW8382TBhXYpfCEmMW+1G+/wsO/FXUf4apYtQaH2TzpNE0VPE
	 hh3Hna0oKWvnywJAFH+jRngdbaL9gumwgs1wdnALJXbhHy/5PiUF91asEaiDer8qLeP5K
	 fwoCgMDnVoNanETbcSTVgZEFP5aDYaWIhiTZbf5bTOmkBjFwe1LhA1+Iwn42nFRzZJlCq
	 AT6duuMAB6LMTgTG6EzaklXVE1HJ0BjdpLtwXqu7XWhxXSpyyuuZeK/xMTuuGsOjvWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sos4j5uc;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BB8606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 16:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BB8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sos4j5uc
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f052ae3c86so15554605ad.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 08:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698380; x=1798303180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qiX10wGx5eOKo6E+yG3ngMuqwACkarasFKPri1138yY=;
        b=Sos4j5ucvy1baNm+fZ1xad3A2gw9GGWIA7BxsUbPiMNrTK7PjFb6Qo1yBkc+4caTHZ
         DBGvRr3pTBFWETIojhctY6DxOesYgt2UnckyMiJP8joTnOtp3VdFfighq7dJBs0Kc8HE
         z0lOInyKdhJWWTgUoxrdw38Y+dEtYt8xrg3ptBgq9fxbVvia6mOB1vr+hXgeFG8f/EYj
         Gy7Gkn9iYDJEX1maT2qY1jJevGKY9q+o7KUIYyQD+fXtNCsxvtJfvGzPRoXDsCC7k8fK
         ylnJGcUcoTetSqAKtr+uTPfugUeCmM+TGVxHfXXrF/fLaaOMAPHpPfrkfVwXWOPMTEin
         3zgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698380; x=1798303180;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qiX10wGx5eOKo6E+yG3ngMuqwACkarasFKPri1138yY=;
        b=quNs1xqRjmt/Zxq3FhabLB38HBqJB+H8I782Oaly+uAdKhx5bm0mc7HggvEeSoIpMt
         jnl1x+TDuGYNR84kR/V+oW0uYLfGUeFq3BF8bAsbbIDrMpuRZTjCEgyCrIUvICGVdu6U
         M8AhKBxWM8N2PvxcIpwXakQCebv5D6SBvx5TIkNd9zVQ6XF7QlS4ninjmbDVxyhTTwa7
         0ayyoVVjdl46BacSWFSwm1YKA5va/kLJq8KgaxljmSaxMxQgTY4SoBgC4GypAEeoZGYV
         XwuZjFHpZQEi18yE6HP2U0QHoiqzP7Pxjfzdga8bWPcYnvAGfy+A0x1S8g6v0GsMVfwD
         mb7g==
X-Gm-Message-State: AB4q+uG0EplnFWcCeEVoHYQpVXkh1xhd3no0DV3xI5vN0/CbC3ddMjJL
	26vrkCU9ESrlSyRHQkSw1KxCpXIO4pXQQ3a6JAp7Zzdk0Fjs/cbng3lMUzajV+iU
X-Gm-Gg: AZFdTZechEoHa6GxOFqI9hhfNuelRCKFLBTTUXcLowDbQkSS0VsLToRMo9nkLySZJsv
	r75eIIyF96HyPloiGTHjfEdtR/KE+qNKLl3HOeu+4GiIjtd3Kfghr5cX/Dx2q+CicCJUcVtkkB9
	tcczUuYJ/qKIm0Pknqh3/9+1An/RWvkPQ+X2Wx4COErdfPP+ff5IfMRpeHHI/oGK/j1LD1QBKx1
	bq4f5ObmIcXNgP8v94KCdgUQzT9m/dbFd4RYME132dvc+pqA5hPOGEwMSjdEecPR3V75SWXE/7k
	ZsASAiSSXtdVI6EfTtNhx7o/zA4rkPx0pTi6va/KRsGgS25oEgcCeAZmkOrRg7kfF7eu2vVfts2
	aPLOObm94Q0ED1/8RDDwTWMxjn4T3fNcrO5mHtikHZKCFz7THUcoGxB66VUYxJwb9/i3upfWsp4
	AhZQO+T4NUDJ09ZlK4BPR+lmCSVrHeHvGvtCNBbWohFpQePQqludoR9792NaAY2VdPHqlQ4DlPG
	UYSTl7LRl/tAu4L+MrRTv+lfllLodxqPGU9XYkOdZwPFguZzfKMmD9FlRXxtGMDHTIrWrRxWFln
	ArjS7OmuED1zcWfRMNQpDrXBSO3dcNOe0EonPJxDQS/0sizqlfAabDOp+QgaHwCYE7ofPyLLKys
	=
X-Received: by 2002:a17:903:2285:b0:2f6:612e:7061 with SMTP id d9443c01a7336-2f6612e70e3mr4606005ad.58.1797698379857;
        Sat, 19 Dec 2026 08:39:39 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm11149665ad.23.2026.12.19.08.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:39:39 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH bluetooth-next] Bluetooth: 6lowpan: wait for RCU readers before freeing channel on close
Date: Sun, 20 Dec 2026 00:39:35 +0800
Message-ID: <20261219163935.127913-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

In bt_xmit(), setup_header() looks up the destination peer via
peer_lookup_dst(), which drops rcu_read_lock() before returning the
peer pointer.  bt_xmit() then passes peer->chan to send_pkt() ->
l2cap_chan_send() without holding an RCU read lock or a channel
reference.  send_mcast_pkt() holds rcu_read_lock() across send_pkt(),
but chan_close_cb() only defers freeing struct lowpan_peer via
kfree_rcu() and calls l2cap_chan_put(chan) immediately under
devices_lock; the caller (l2cap_disconnect_req() / l2cap_conn_del())
then drops its temporary reference and frees struct l2cap_chan while
bt_xmit() or send_mcast_pkt() is still transmitting on it.  When a
second peer keeps the 6LoWPAN netdev up, ifdown() does not run to drain
in-flight transmits.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN) with
two LE IPSP peers connected and one peer disconnecting while UDPv6
traffic is transmitted to it:

  BUG: KASAN: slab-use-after-free in l2cap_chan_send+0x2946/0x2dc0
  Read of size 2 at addr ffff88810a32b024 by task bt_peer/401
  Call Trace:
   l2cap_chan_send+0x2946/0x2dc0
   send_pkt+0x167/0x2c0
   bt_xmit+0x7b8/0x2500
   dev_hard_start_xmit+0x1b6/0x700
   __dev_queue_xmit+0x252e/0x4170
  Freed by task 396:
   kfree+0x307/0x540
   l2cap_chan_put+0x2b5/0x3f0
   l2cap_disconnect_req+0x456/0x6a0

Keep rcu_read_lock() held in bt_xmit() across setup_header() and the
unicast send_pkt() call (renaming peer_lookup_dst() to
__peer_lookup_dst() to match the existing __lookup_dev() convention),
and move l2cap_chan_put(chan) in chan_close_cb() out of devices_lock
after synchronize_rcu().  Because l2cap_chan_destroy() acquires
chan_list_lock without disabling BH and can drop the last l2cap_conn
reference, draining RCU readers in sleepable chan_close_cb() context
before dropping the channel reference protects both unicast and
multicast transmits without calling l2cap_chan_put() from softirq
context or taking devices_lock on the transmit fast path.

Compile-tested on bluetooth-next/master (0c7c851510a2) with KASAN and
-Werror; the fix itself was not runtime-tested.

Fixes: 6b8d4a6a0314 ("Bluetooth: 6LoWPAN: Use connected oriented channel instead of fixed one")
Fixes: 90305829635d ("Bluetooth: 6lowpan: Converting rwlocks to use RCU")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Note: based on bluetooth-next due to recent setup_header() context
changes in net/bluetooth/6lowpan.c.  An earlier unmerged patch
("Bluetooth: 6LoWPAN: Serialize multicast sends with peer removal")
addressed only send_mcast_pkt() by taking spin_lock_bh(&devices_lock);
extending the RCU read section in bt_xmit() and draining RCU readers in
chan_close_cb() covers both unicast and multicast paths without adding
spinlock contention on transmit.

 net/bluetooth/6lowpan.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index ed6dd85e1b4a..90df97241da0 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -138,9 +138,9 @@ __peer_lookup_conn(struct lowpan_btle_dev *dev, struct l2cap_conn *conn)
 	return NULL;
 }
 
-static inline struct lowpan_peer *peer_lookup_dst(struct lowpan_btle_dev *dev,
-						  struct in6_addr *daddr,
-						  struct sk_buff *skb)
+static inline struct lowpan_peer *__peer_lookup_dst(struct lowpan_btle_dev *dev,
+						    struct in6_addr *daddr,
+						    struct sk_buff *skb)
 {
 	struct rt6_info *rt = dst_rt6_info(skb_dst(skb));
 	int count = atomic_read(&dev->peer_count);
@@ -173,17 +173,13 @@ static inline struct lowpan_peer *peer_lookup_dst(struct lowpan_btle_dev *dev,
 
 	BT_DBG("gw %pI6c", nexthop);
 
-	rcu_read_lock();
-
 	list_for_each_entry_rcu(peer, &dev->peers, list) {
 		BT_DBG("dst addr %pMR dst type %u ip %pI6c",
 		       &peer->chan->dst, peer->chan->dst_type,
 		       &peer->peer_addr);
 
-		if (!ipv6_addr_cmp(&peer->peer_addr, nexthop)) {
-			rcu_read_unlock();
+		if (!ipv6_addr_cmp(&peer->peer_addr, nexthop))
 			return peer;
-		}
 	}
 
 	/* use the neighbour cache for matching addresses assigned by SLAAC */
@@ -192,15 +188,12 @@ static inline struct lowpan_peer *peer_lookup_dst(struct lowpan_btle_dev *dev,
 		list_for_each_entry_rcu(peer, &dev->peers, list) {
 			if (!memcmp(neigh->ha, peer->lladdr, ETH_ALEN)) {
 				neigh_release(neigh);
-				rcu_read_unlock();
 				return peer;
 			}
 		}
 		neigh_release(neigh);
 	}
 
-	rcu_read_unlock();
-
 	return NULL;
 }
 
@@ -426,7 +419,7 @@ static int setup_header(struct sk_buff *skb, struct net_device *netdev,
 		 * or user set route) so get peer according to
 		 * the destination address.
 		 */
-		peer = peer_lookup_dst(dev, &ipv6_daddr, skb);
+		peer = __peer_lookup_dst(dev, &ipv6_daddr, skb);
 		if (!peer) {
 			BT_DBG("no such peer");
 			return -ENOENT;
@@ -550,8 +543,10 @@ static netdev_tx_t bt_xmit(struct sk_buff *skb, struct net_device *netdev)
 	 *   0 - this is a multicast packet
 	 *   1 - this is unicast packet
 	 */
+	rcu_read_lock();
 	err = setup_header(skb, netdev, &addr, &addr_type);
 	if (err < 0) {
+		rcu_read_unlock();
 		kfree_skb(skb);
 		return NET_XMIT_DROP;
 	}
@@ -565,7 +560,9 @@ static netdev_tx_t bt_xmit(struct sk_buff *skb, struct net_device *netdev)
 		} else {
 			err = -ENOENT;
 		}
+		rcu_read_unlock();
 	} else {
+		rcu_read_unlock();
 		/* We need to send the packet to every device behind this
 		 * interface.
 		 */
@@ -861,8 +858,6 @@ static void chan_close_cb(struct l2cap_chan *chan)
 			       last ? "last " : "1 ", peer);
 			BT_DBG("chan %p orig refcnt %u", chan,
 			       kref_read(&chan->kref));
-
-			l2cap_chan_put(chan);
 			break;
 		}
 	}
@@ -872,6 +867,8 @@ static void chan_close_cb(struct l2cap_chan *chan)
 		list_del_rcu(&entry->list);
 		spin_unlock(&devices_lock);
 
+		synchronize_rcu();
+
 		cancel_delayed_work_sync(&dev->notify_peers);
 
 		ifdown(dev->netdev);
@@ -879,7 +876,12 @@ static void chan_close_cb(struct l2cap_chan *chan)
 		schedule_work(&entry->delete_netdev);
 	} else {
 		spin_unlock(&devices_lock);
+		if (!err)
+			synchronize_rcu();
 	}
+
+	if (!err)
+		l2cap_chan_put(chan);
 }
 
 static void chan_state_change_cb(struct l2cap_chan *chan, int state, int err)

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.49.0

