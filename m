Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798708274;
	b=3iqgcItp7YvLFsKPFpAF/OTgZ80FyPPJNOxBWHmSQ6eI1V9vA0TPkS3tHMPSOzeZMXut
	 AKVshJCOerKM4kYt4GgXlg7QNH48kD/L0bkbRwE6229KVKbcZUMjzkG1QDm5txegtDZyE
	 ycOhQVbqd6zJMtDTCeDZcjUx71P7vh2zr0YbehBSLvzy5x7OEE9kKeQa82xykPULdtNer
	 I3oJoHMImHVrAvQXXphyv+5xeGpFi2ADiFzwz5p/TQiEfPzxisQ6edPxZVmiIfFEkFfXt
	 js954FP2WokAaf9Rtz0FkwzTAu2mjbikcuXtylMVo2SCkkYUNKno9quUlJVD9qDQucQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708274;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nQ8FSMZ3wuHQ7o6Xzy8Bv7JoTRfZy509OLfbNxxb17Y=;
	b=DOZwXhagEIziiqUhjUvv3W8fmBIzXonwg/F9X2GbtQG3S6NSWn16MTeNTYAbfRffTKA6
	 WYe6jU7iacUWdP5ytswb3Iukrxz+hvxkT3L8UISWY2/Lcl4OZcfwNWODM4rA3IL/Tt6AT
	 ifCFicWDSyykpoZNP8QM4zgPTAqW/U0gwF9F3NTWmXisjKXKDegnvw+4rjHp7YgQcR8Ox
	 sjYaO1oRxqVqnEV4Drpd9cKT6mI5lJ2dwUr8VBUWudO4btJge/lMfTvy2jOvCaaYnaPzY
	 jNO0eWXRn1AMN8+g3oq4/HvWknwOw0jN/UOVIh4nFSoqOv7ajeCkro64Uf4s4ufjfng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mt6OZgmB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AADE60A2638;
	Thu, 31 Dec 2026 09:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mt6OZgmB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798708273;
	b=J1t1s8+C6h+fxb++Ne4qjeBu7m5N7w/sqCjvM/U+N/Dm7dNzM6OAlayQ7NV0T3HEv7fx
	 nXF2K4Xm1PcHdXdkOpnAuKy2Oods36mUBVDemrZgcbwi8U4kPyktd9IsDYXOyXCc2uP6k
	 3wSDYngkEbj5+z0DtdSbLTK6kMnCGKivQq8x6IqpK6cOVjleGtZVwmQuoVL97mSuqUPm9
	 qeUbvzc1q5vmZ/7MnQ6bwDDJy99wAVj0ar3Ji2xFD8vh4upnRn+Y5EgyMVxIBwQmBrfdS
	 ciPcOx/5MU6Zedl7fs0ilIk1p9YVBB6M5pzkcmcgsxKINVjZCw0BQ28hKpgc4GBr+WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798708273;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nQ8FSMZ3wuHQ7o6Xzy8Bv7JoTRfZy509OLfbNxxb17Y=;
	b=SJo3nqyWAcCg7fW0t/J/gkvErmxYiUQzoXDb4uFnP4ic4r+G/BjMQ3513w4Px9qW0Im6
	 xu06I55nAVl4mrT6YN9QOEn3uZyoZOdOYA57L9VQLcwBTAlRWX0JhqiFqug86BtdhmM6Q
	 Bp++hC2BUalfziiVV0T45Y1AtcvY8KJqKdgdzRv90tc8cX4lL0b5ykAfwVOcuc8V9zb3e
	 TXlsUiv1JsxlBXkbCsH1V055avgHGuRxtSbHzpM8f7L4UKChu8eJts8XRuMIZDZ7HVzJJ
	 KUFGCaNwRGrW5rs6ejG45PIEX8EDMGALe5DJKcjcdGd9gA35nw02UXszWERG1tJIq2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1356D1F000DA;
	Thu, 31 Dec 2026 09:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798708273;
	bh=nQ8FSMZ3wuHQ7o6Xzy8Bv7JoTRfZy509OLfbNxxb17Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mt6OZgmBdMxJS3Ak3Tmj9IDeDgxvn2yj1abqR1+2aFFfR7ng3bS9wastoI4Bhwc5a
	 gJEx7NfQDDJ1BQhBdvHoWDPSFKWgZwp99Wy39ACVZew+fqHP9Lu/5shkcEBa12SolZ
	 7U7CT+V2XKqQrzJ7ejMTL32Tf52Ps699Cc3WYmkghgbI0dFXyEQte7x3/yW6ir69iK
	 5kCCbmV/F8CXNdO2QvbxcK12PRvU0bjvNgUk5bnXPA7x4RfNlLCBnM+lMbqzVxbMj0
	 wu+dVkUEFvIXpTCyEYUhfOb0VzEGNw4z96Dw4Hp4Pu5k6Z0WjfG6XlcXOG2AYlyre5
	 xMGlU7MR2Nblg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A28958E14;
	Thu, 31 Dec 2026 09:11:09 +0000 (UTC)
From: Zhang Yiming via B4 Relay <devnull+antioblivionis.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 17:10:59 +0800
Subject: [PATCH] Bluetooth: defer hci_release_dev() from bt_host_release()
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-fix-hci-release-dev-workqueue-v1-1-51dd21a30721@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MywqDMBBG4VeRWXcgSSUWX0W6COa3Di1eJhgF8
 d0bXH6Lc05KUEGitjpJkSXJPBXYR0X9GKYPWGIxOeO8dU/Lgxw89sKKH0ICR2TeZ/2uGzawCfD
 NgDo24UXlsShKcP+793X9Afoj5vlvAAAA
X-Change-ID: 20261231-fix-hci-release-dev-workqueue-0ae67fe4d7a8
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>
Cc: linux-bluetooth@vger.kernel.org, Marco Elver <elver@google.com>, 
 linux-kernel@vger.kernel.org, 
 Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 syzbot+9e95d1dea5e9b90e04ab@syzkaller.appspotmail.com
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798708267; l=11014;
 i=antioblivionis@gmail.com; h=from:subject:message-id;
 bh=2ib3vuf5Ms0VqZ9bQCEWGs81Dx55UaK/Dn3GibzPOkQ=;
 b=7n4l0Z7OGn1hiparl3KPQPmfFsZT5fFGhAfJlIcwD6VM7qBSL5hq1ZZGOnwAxL57ephlkwL/Q
 2sIvCWgvha+CGO2MdgREBvcu7+eKX4g9x2Fgqif2RxfKUQPy8HjKzaT
X-Developer-Key: i=antioblivionis@gmail.com; a=ed25519;
 pk=wJFKhGnwqqvfKVmH/5YLEVHDsfuZPHre0mOE/nI+w/k=
X-Endpoint-Received: by B4 Relay for antioblivionis@gmail.com/default with
 auth_id=2060
X-Original-From: Zhang Yiming <antioblivionis@gmail.com>
Reply-To: antioblivionis@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhang Yiming <antioblivionis@gmail.com>

When a registered hci_dev is unregistered via hci_unregister_dev(), its
final teardown is deferred to bt_host_release() -> hci_release_dev()
once all references to hdev->dev are dropped.

However, lingering objects can hold the final reference to hdev (either
directly or via hci_conn / l2cap_conn / l2cap_chan) past
hci_unregister_dev() and drop it while holding locks that sit below
hdev->workqueue and hdev->lock in the Bluetooth lock hierarchy:

  - L2CAP sockets: commit b66774b48dd9 ("Bluetooth: L2CAP: Fix UAF in
    channel timeout by holding conn ref") made l2cap_chan_destroy() call
    l2cap_conn_put(chan->conn), so l2cap_chan_put() under sk_lock or
    chan->lock (e.g. l2cap_sock_release() -> l2cap_sock_cleanup_listen(),
    l2cap_sock_shutdown(), __l2cap_sock_kill()) can drop the final hdev
    reference.
  - Other Bluetooth paths holding socket or session locks while dropping
    hdev or l2cap_conn references (e.g. sco_sock_setsockopt(),
    iso_sock_rebind_bc(), hci_sock_bind(), bnep_add_connection(); note
    that 6lowpan previously hit the same pattern under rtnl_lock and
    worked around it in commit 9707a015fe8f ("Bluetooth: 6lowpan: fix
    cyclic locking warning on netdev unregister")).

Running hci_release_dev() synchronously from bt_host_release() invokes
destroy_workqueue(hdev->workqueue), destroy_workqueue(hdev->req_workqueue),
hci_dev_lock(hdev), and debugfs_remove_recursive(hdev->debugfs),
inverting the established lock order
(hdev->workqueue -> hdev->lock -> conn->lock -> chan->lock -> sk_lock)
and triggering a lockdep circular locking dependency warning:

  WARNING: possible circular locking dependency detected
  ...
  touch_wq_lockdep_map
  __flush_workqueue
  drain_workqueue
  destroy_workqueue
  hci_release_dev
  bt_host_release
  ...
  l2cap_conn_free
  l2cap_conn_put
  l2cap_chan_destroy
  l2cap_chan_put
  l2cap_sock_cleanup_listen
  l2cap_sock_release

Defer hci_release_dev() and the trailing module_put(THIS_MODULE) to a
dedicated unbound workqueue (hci_release_wq) when bt_host_release() is
invoked for an unregistered hci_dev. Keep the module reference held
until hci_release_dev() finishes, and destroy hci_release_wq in
bt_sysfs_cleanup() before class_unregister() and debugfs teardown so
module unload always waits for any running release worker to return.

Because kobject_cleanup() frees hdev->dev.kobj.name immediately after
bt_host_release() returns, store hdev->name inline in struct hci_dev
instead of aliasing dev_name(&hdev->dev). This keeps hdev->name valid
for the full lifetime of hdev, including msft_release() debug logging
and any drained work items during deferred hci_release_dev().

To preserve the existing synchronous teardown behavior in the common
case where no lingering socket or connection outlives
hci_unregister_dev() (immediate hciX IDA/debugfs reclamation and
non-EBUSY rmmod right after driver teardown), flush hci_release_wq at
the end of hci_free_dev() when HCI_UNREGISTER was set. Because
hci_free_dev() already executed hci_release_dev() synchronously in the
common case and all hdev->workqueue instances share a single lockdep
class, flushing hci_release_wq from hci_free_dev() preserves existing
lock ordering; using WQ_UNBOUND allows release work for different
devices to execute concurrently while flush_workqueue() waits for
currently queued release work to complete.

Tested on x86_64 QEMU with vhci (no physical Bluetooth hardware):
  - Clean SMP kernel (PREEMPT, DEBUG_PREEMPT, SLUB_DEBUG,
    DEBUG_PAGEALLOC, DEBUG_MUTEXES, DEBUG_SPINLOCK, DEBUG_ATOMIC_SLEEP,
    PROVE_RCU, DEBUG_OBJECTS_WORK, DEBUG_OBJECTS_RCU_HEAD, PROVE_LOCKING,
    KASAN, DEBUG_KMEMLEAK, FTRACE, BT_SELFTEST, BT_MSFTEXT,
    DYNAMIC_DEBUG): 10/10 immediate hci0 reuse checks and 129 iterations
    of the syzbot reproducer passed with 0 warnings/leaks (clean runs
    did not hit the narrow L2CAP race window).
  - Clean UP kernel (CONFIG_SMP=n, PREEMPT_LAZY, BT_MSFTEXT,
    DYNAMIC_DEBUG, PROVE_LOCKING, KASAN, DEBUG_KMEMLEAK): 10/10
    immediate hci0 reuse checks and 984 reproducer iterations passed
    with 0 warnings/leaks.
  - Local widened-race probe (temporary msleep(300) before
    l2cap_chan_put() in l2cap_sock_cleanup_listen(), not included in
    this patch): unpatched mainline reproduced the exact lockdep warning
    in iteration 1; with this patch, ftrace confirmed 46 direct hits
    across 51 iterations through l2cap_sock_cleanup_listen ->
    bt_host_release -> hci_release_dev_work -> hci_release_dev with 0
    lockdep/KASAN/kmemleak reports.
  - Modular build (CONFIG_BT=m + CONFIG_BT_HCIVHCI=m, BT_MSFTEXT,
    DYNAMIC_DEBUG, PROVE_LOCKING, KASAN, DEBUG_KMEMLEAK, FTRACE) with a
    lingering bound HCI socket: rmmod bluetooth returned EAGAIN while
    pinned, 2 rounds ftrace-verified hci_sock_release -> bt_host_release
    -> hci_release_dev_work -> hci_release_dev, and 3 concurrent
    close(hci_sk) vs rmmod bluetooth rounds passed with 0 leaks.
  - Build/static checks (0 warnings): full x86_64 bzImage builds
    (allnoconfig, BT=n, BT=y, SMP=n, BT=m + modules), KCFLAGS=-W and
    checkstack (0 functions >= 100 bytes) on modified objects, GCC W=1
    object compiles (allmodconfig including btintel_pcie.o and
    btusb_main.o, PM=n, INET=n, SYSFS=n), and Clang 21.1.8 LLVM=1 W=1
    object compiles (x86_64, 32-bit i386, 64-bit big-endian powerpc).
    Not run: sparse C=1 (distro sparse 0.6.4 lacks __typeof_unqual__),
    CONFIG_WARN_CONTEXT_ANALYSIS (requires Clang >= 23), fault
    injection, and linux-next.

Reported-by: syzbot+9e95d1dea5e9b90e04ab@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9e95d1dea5e9b90e04ab
Fixes: b66774b48dd9 ("Bluetooth: L2CAP: Fix UAF in channel timeout by holding conn ref")
Fixes: 58ce6d5b271a ("Bluetooth: defer cleanup of resources in hci_unregister_dev()")
Cc: stable@vger.kernel.org
Signed-off-by: Zhang Yiming <antioblivionis@gmail.com>
---
 include/net/bluetooth/hci_core.h |  4 +++-
 net/bluetooth/hci_core.c         | 11 ++++++++-
 net/bluetooth/hci_sysfs.c        | 49 ++++++++++++++++++++++++++++++++++++----
 3 files changed, 57 insertions(+), 7 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaaeb7f..1ecc709a15f2 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -357,7 +357,7 @@ struct hci_dev {
 
 	struct ida	unset_handle_ida;
 
-	const char	*name;
+	char		name[16];
 	unsigned long	flags;
 	__u16		id;
 	__u8		bus;
@@ -513,6 +513,7 @@ struct hci_dev {
 	struct delayed_work	power_off;
 	struct work_struct	error_reset;
 	struct work_struct	cmd_sync_work;
+	struct work_struct	release_work;
 	struct list_head	cmd_sync_work_list;
 	struct mutex		cmd_sync_work_lock;
 	struct mutex		unregister_lock;
@@ -2039,6 +2040,7 @@ int hci_get_adv_monitor_offload_ext(struct hci_dev *hdev);
 void hci_event_packet(struct hci_dev *hdev, struct sk_buff *skb);
 
 void hci_init_sysfs(struct hci_dev *hdev);
+void hci_flush_release_wq(void);
 void hci_conn_init_sysfs(struct hci_conn *conn);
 void hci_conn_add_sysfs(struct hci_conn *conn);
 void hci_conn_del_sysfs(struct hci_conn *conn);
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..97faad83f4e9 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -28,6 +28,7 @@
 #include <linux/crypto.h>
 #include <linux/kcov.h>
 #include <linux/property.h>
+#include <linux/string.h>
 #include <linux/suspend.h>
 #include <linux/wait.h>
 #include <linux/unaligned.h>
@@ -2732,8 +2733,16 @@ EXPORT_SYMBOL(hci_alloc_dev_priv);
 /* Free HCI device */
 void hci_free_dev(struct hci_dev *hdev)
 {
+	bool unreg = hci_dev_test_flag(hdev, HCI_UNREGISTER);
+
 	/* will free via device release */
 	put_device(&hdev->dev);
+
+	/* Preserve synchronous teardown for the common case where no lingering
+	 * socket or connection outlives hci_unregister_dev().
+	 */
+	if (unreg)
+		hci_flush_release_wq();
 }
 EXPORT_SYMBOL(hci_free_dev);
 
@@ -2755,7 +2764,7 @@ int hci_register_dev(struct hci_dev *hdev)
 		return error;
 	}
 
-	hdev->name = dev_name(&hdev->dev);
+	strscpy(hdev->name, dev_name(&hdev->dev), sizeof(hdev->name));
 	hdev->id = id;
 
 	BT_DBG("%p name %s bus %d", hdev, hdev->name, hdev->bus);
diff --git a/net/bluetooth/hci_sysfs.c b/net/bluetooth/hci_sysfs.c
index c2065abf753e..632837a7792a 100644
--- a/net/bluetooth/hci_sysfs.c
+++ b/net/bluetooth/hci_sysfs.c
@@ -1,7 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Bluetooth HCI driver model support. */
 
+#include <linux/container_of.h>
+#include <linux/errno.h>
 #include <linux/module.h>
+#include <linux/workqueue.h>
 
 #include <net/bluetooth/bluetooth.h>
 #include <net/bluetooth/hci_core.h>
@@ -92,16 +95,38 @@ void hci_conn_del_sysfs(struct hci_conn *conn)
 	device_unregister(&conn->dev);
 }
 
+static struct workqueue_struct *hci_release_wq;
+
+static void hci_release_dev_work(struct work_struct *work)
+{
+	struct hci_dev *hdev = container_of(work, struct hci_dev, release_work);
+
+	hci_release_dev(hdev);
+	module_put(THIS_MODULE);
+}
+
+void hci_flush_release_wq(void)
+{
+	flush_workqueue(hci_release_wq);
+}
+
 static void bt_host_release(struct device *dev)
 {
 	struct hci_dev *hdev = to_hci_dev(dev);
 
 	if (hci_dev_test_flag(hdev, HCI_UNREGISTER)) {
-		hci_release_dev(hdev);
-	} else {
-		cleanup_srcu_struct(&hdev->srcu);
-		kfree(hdev);
+		/* Defer hci_release_dev() because put_device() on a lingering
+		 * hci_dev may be invoked under socket/channel/connection/rtnl
+		 * locks that sit below hdev->workqueue and hdev->lock in the
+		 * lock hierarchy. Keep the module reference until the worker
+		 * completes; bt_sysfs_cleanup() drains hci_release_wq on exit.
+		 */
+		queue_work(hci_release_wq, &hdev->release_work);
+		return;
 	}
+
+	cleanup_srcu_struct(&hdev->srcu);
+	kfree(hdev);
 	module_put(THIS_MODULE);
 }
 
@@ -136,16 +161,30 @@ void hci_init_sysfs(struct hci_dev *hdev)
 	dev->type = &bt_host;
 	dev->class = &bt_class;
 
+	INIT_WORK(&hdev->release_work, hci_release_dev_work);
 	__module_get(THIS_MODULE);
 	device_initialize(dev);
 }
 
 int __init bt_sysfs_init(void)
 {
-	return class_register(&bt_class);
+	int err;
+
+	hci_release_wq = alloc_workqueue("hci_release", WQ_UNBOUND, 0);
+	if (!hci_release_wq)
+		return -ENOMEM;
+
+	err = class_register(&bt_class);
+	if (err) {
+		destroy_workqueue(hci_release_wq);
+		return err;
+	}
+
+	return 0;
 }
 
 void bt_sysfs_cleanup(void)
 {
+	destroy_workqueue(hci_release_wq);
 	class_unregister(&bt_class);
 }

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-fix-hci-release-dev-workqueue-0ae67fe4d7a8

Best regards,
-- 
Zhang Yiming <antioblivionis@gmail.com>


