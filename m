Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456842;
	b=ZY5KNMJhuSz/rQSLzDg3xKWJfZ4zioe4TEpFKRzymQtfatgqNkFYazOM2YoDxaKbJ/W5
	 Qc6X7eLXhpmJARhr1ZC2uDpns2puA/rgoFKQnE5hQ5CtYvDJkImhNDi6r48GIfvQM9DGz
	 CamwISdisS2Bv0vZH4/Pgw1cYjZRubvKs0R5QEgEtWM7jAr0Llo685NJ2WwqcYnqM4xgN
	 ZLKL++T993mKsgYaXLKcAABBVQykC5iUTaNEyQyxQgTg+4uM/y7ZRNcfy0/7DdCHZAxN3
	 3QhoOyB4U0DCtHSG+7tQ8J6BwAjwVRM5gRFJCREgk/eaSgYQghWCAzmoIaHxeVK9T+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Iu25Z//mZq5SJqoFq+p1VQj4OOXpsRy7evI1xGknuLI=;
	b=tnHM18/Yn/sB1dnZ/yOBvHfAqm9k4o22vrtIiYNULPiCjrp+N7V6CyCX4Hj2shpoo7gB
	 zmxMMLc1jcZBo0VS/LZTXRZKA++0OFkPT4VVhc9oBjtlmyyOwK/cbW02vl1QcOnPmT7jx
	 abGhmF9eoUYqFr6Alk075xf0V5ZdH8oHY9UG8uxQhv6h1YzXRe2ZRvpDD3wLK8BJenclN
	 BxqqzTHws7Zlu8mkXvst+KHMOUZ0vFnTW3EVSoT0O1LEvTTH4xSglHbMXF30g4U4bflhd
	 egAK+8hPyYayVgr7ARGv6Qnwf0QWia/Pgql1MOMV+77XqUGtpMhHLTMG3II0TjbP/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9aqjrY8;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55F8606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 11:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9aqjrY8
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso3292860b3a.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 03:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456841; x=1799061641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iu25Z//mZq5SJqoFq+p1VQj4OOXpsRy7evI1xGknuLI=;
        b=K9aqjrY8U8N62Xc5hrimTj6A+HFFFubTUN38rjg6bR6I1D5Jb9Ys+A2t71BWmV0OLG
         2W6BEzW/nE++PDkkHmn/kGkGB6nsR0Ie+C1c4hfwMB9eZEkaZVHUkpNiPiEwMVLr1H+T
         KMhYbWVHXqZ5EeLMUqATy3sULPbk1zq5ljMdcpnqHedCNDGphpZ2kO4VrdcYIeTpE+WM
         DF/hTahvFXko6+WI1GKrQUJx8LJGyS16Vzs+zD7CNpJbdYNlL8SuOx43oG7cOJRNLpgG
         ozEb9GMleaRvPtB/Mq4mGc7COUDahBEp9Idbo1E9tYXRcn9qhtMSS9NezWz0fBRs+tmC
         7n7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456841; x=1799061641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iu25Z//mZq5SJqoFq+p1VQj4OOXpsRy7evI1xGknuLI=;
        b=XIH39NOU2Fsiry2/knZineUj2f9bwE2jSsWxwdGmtYeQDpxDaTgREa9d7EETnjJ/So
         +hxhGZw452ZriVgoCwJy5Wl34i39JG1nagzZ1j7b9EzEu2KBXAY6hMSXMIXEq+d9P0L4
         61OGUneMsV8XbmdhhMGIO4LC0EqgXpFIreneV70PHiXO3TmA1tWQCkMDAaex+qzIQn+Z
         63Wbc4sohABtcwdJKmLowULSTFvSYSL0V8Oa2K1NuTTl12iustnC7hEn+pYZcnsLoSXc
         rNwXfV/TeUBoOT4bD6sZ9R7sGqzUHFuUOriUCzNvS3TT05ewh21ZC1zfsVXJgMlQidiw
         w/Nw==
X-Gm-Message-State: AB4q+uGJwJ/zgwYpNKaUXopfeQTDYR2ZsdfVfg3terlNceqvobip582r
	iTNJEFjcwjU/x2PpzyZ6iMwHo21XskvfToNse7ZaKLahEpfq53qDoH6Ui2Tofg==
X-Gm-Gg: AZFdTZe25xqKDmuNoYDO1sunPNRgLb1iB2xYDBATMocMIfA/agM2a0cZbmfa+HV9sev
	SJfc4efgP9Ewx+d3dbGvI/qvzVCO2JZ1SYq9W8/LJMqWn9Adcqw4IegejzzQ3l9QkQ/eIxIF71A
	LoZfxOJN14vLaMcFXDjWb06rTUItbKNTTm4SA7pwkKCsD30+EL6ff4klFd8Liz0+61080mPF+x2
	myFT5a+s4EViXzlmqHIS9XkIfNPCVprDU0AbJFrx+DjkvT9hG9Oy4WuO9fDxevfTWBE9I9PkRUJ
	9Pei0MNPWYt+DfUWYyu87gAi+Jo4Tw1c++c0kl+UnqCPYKP3edZXYBFQPZr5HW4tIyWrh+TV6GS
	AC6bq0eWbOgHdCOLJhdGvGc2Ywi+Zr6Cge9REsMCmkkHfiD6fdeXGpKzgXaEVn674OEdsgWFMbw
	a7r8ILkeStXdA3mIyHfuJzvSIxhybSenqQYK1oatVKZkmGDb3UIRJpuszXJm18sKiTpiZO8d4Ys
	4OdGCz6Ws1hZJIidBuOCLgqYE9YXgwIvuEa1Uk15tzL1VlXmxH9qA89f5cExTikNVxuy7MJ+bun
	rSO4/SC7SIhKqw5xTkL8xrnxs8iJcyCxYxXk55To5u8scSo=
X-Received: by 2002:a05:6a00:2d89:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8f26fc37df0mr11800961b3a.31.1798456841038;
        Mon, 28 Dec 2026 03:20:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm19725596b3a.3.2026.12.28.03.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:20:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: 6lowpan: Flush delete_netdev work on module exit
Date: Mon, 28 Dec 2026 18:20:34 +0700
Message-Id: <20261228112034.4114365-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Both chan_ready_cb() (on add_peer_chan() error) and chan_close_cb()
(via peer_del()) drop the module reference with module_put(THIS_MODULE)
and remove the device from bt_6lowpan_devices while scheduling
delete_netdev on system_wq.

Because bt_6lowpan_exit() only disconnects devices still on
bt_6lowpan_devices and never flushes pending delete_netdev works, a
racing module unload can unmap the module while delete_netdev() is still
pending or executing, causing a use-after-free.

Allocate a dedicated bt_6lowpan_wq workqueue in bt_6lowpan_init(),
queue delete_netdev works onto it, and call
destroy_workqueue(bt_6lowpan_wq) in bt_6lowpan_exit() before
unregistering the netdevice notifier (and on init error unwind).

Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/bluetooth/6lowpan.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index ed6dd85e1b4a..317c1d6126c7 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -44,6 +44,7 @@ struct skb_cb {
  * The list contains struct lowpan_dev elements.
  */
 static LIST_HEAD(bt_6lowpan_devices);
+static struct workqueue_struct *bt_6lowpan_wq;
 static DEFINE_SPINLOCK(devices_lock);
 
 static bool enable_6lowpan;
@@ -792,7 +793,7 @@ static inline void chan_ready_cb(struct l2cap_chan *chan)
 				dev->closing = true;
 				list_del_rcu(&dev->list);
 				spin_unlock(&devices_lock);
-				schedule_work(&dev->delete_netdev);
+				queue_work(bt_6lowpan_wq, &dev->delete_netdev);
 			} else {
 				spin_unlock(&devices_lock);
 			}
@@ -876,7 +877,7 @@ static void chan_close_cb(struct l2cap_chan *chan)
 
 		ifdown(dev->netdev);
 
-		schedule_work(&entry->delete_netdev);
+		queue_work(bt_6lowpan_wq, &entry->delete_netdev);
 	} else {
 		spin_unlock(&devices_lock);
 	}
@@ -1343,6 +1344,12 @@ static struct notifier_block bt_6lowpan_dev_notifier = {
 
 static int __init bt_6lowpan_init(void)
 {
+	int err;
+
+	bt_6lowpan_wq = alloc_workqueue("bt_6lowpan", 0, 0);
+	if (!bt_6lowpan_wq)
+		return -ENOMEM;
+
 	lowpan_enable_debugfs = debugfs_create_file_unsafe("6lowpan_enable",
 							   0644, bt_debugfs,
 							   NULL,
@@ -1351,7 +1358,15 @@ static int __init bt_6lowpan_init(void)
 						     bt_debugfs, NULL,
 						     &lowpan_control_fops);
 
-	return register_netdevice_notifier(&bt_6lowpan_dev_notifier);
+	err = register_netdevice_notifier(&bt_6lowpan_dev_notifier);
+	if (err) {
+		debugfs_remove(lowpan_enable_debugfs);
+		debugfs_remove(lowpan_control_debugfs);
+		destroy_workqueue(bt_6lowpan_wq);
+		return err;
+	}
+
+	return 0;
 }
 
 static void __exit bt_6lowpan_exit(void)
@@ -1366,6 +1381,7 @@ static void __exit bt_6lowpan_exit(void)
 	}
 
 	disconnect_devices();
+	destroy_workqueue(bt_6lowpan_wq);
 
 	unregister_netdevice_notifier(&bt_6lowpan_dev_notifier);
 }
-- 
2.25.1

