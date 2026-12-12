Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049133;
	b=WGNOIOhzerJ4ajJ+EqOPk4LH284F7aft/5ecDQD4B0fTLD4PziDysGJ6hmojgVebD88P
	 UMnnQ99Mz6xkguQTxs1jgOlmIk06jSfoRZT4n+J1g2ctlsXm05cELsgEbiIDSwJQKp5nr
	 vYYI7kJVdo37PBEIl7npNK2ZThAFJDXxb31mECxo08VA4l+B8oLqpnYfMobbM2aal83qP
	 66PUmSF22xR6XBR4miv0XvLWxHf8Yb2fFF4Jk8l30e0T9tvQbFuXt6ckSuW3uJnhZ13dy
	 VGj7PY2wvAidDbXkdE+X5FIGmSrc4ra2ISttttlI+KIe+FIID9TLrusPEhl/WLInAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049133;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=lU0fMF+dxa2rQCY3Uz2/AuYNwR1a2hnNxMwBmYBU+xg=;
	b=ERjJKXDcDs5VJklswOuHF5rsrILM8tGk8iMlYKAdvmfSJZEoWvXScm95RJ3NSND9Mn7b
	 L+7Xw4mpzNqJjZ/5fyjYukXpR5lnBF9qJb3sRJz6UaayzveI32lqnsFg05sPS3l/kBgQz
	 n32Jbe7NWsfZMry9pKDFRVNIuu2OW2xW/dq9lvvQIxSCX2tlyGolDSI4dCTxHsl0oWPyf
	 /B/AXY8hKhsEYDqidlm5BpV2IRg0pORvVgxsvNgdndvPtnMEq+Z6QaXLrG/fWpGOpnHJL
	 t0+7Ami88mV0VuT3+KF06GwxuJzmDPMJuVbwAYcrz0Mp9hujxcIsuCYyJd//VIgzLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CYK9wJtD;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90678606A31A;
	Sat, 12 Dec 2026 04:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90678606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CYK9wJtD
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9dbf16;
	Sat, 12 Dec 2026 12:18:47 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Song Xue <song.xue_1@nxp.com>,
	Alex Zhou <alex.zhou@nxp.com>,
	Amitkumar Karwar <amitkumar.karwar@nxp.com>,
	Neeraj Kale <neeraj.sanjaykale@nxp.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH] Bluetooth: btnxpuart: set up power save before registering the HCI device
Date: Sat, 12 Dec 2026 12:18:45 +0800
Message-ID: <20261212041846.2913522-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26879935a03a1kunm55c3b31c1022fb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGUpJVh9DGUlOHR8aQ0kaQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CYK9wJtDWERz/arS8UQ6ZG5T2ze5ZuZdJ9hjSN+DTGsOPfKZ/vyALQGN40Su4CMO39+js/2diCjmSOywN6FQ/X3AXZSE7fj1TmdGJodGcy1xDEIag8JuJkcbJ0I0Og3RKeRbWvZ7mMfh1zDvf4O4vWH7jQl8YGgMCZm70gHUs+A=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=lU0fMF+dxa2rQCY3Uz2/AuYNwR1a2hnNxMwBmYBU+xg=;
	h=date:mime-version:subject:message-id:from;

nxp_serdev_probe() calls hci_register_dev() before ps_setup().
hci_register_dev() queues the power_on work
(queue_work(hdev->req_workqueue, &hdev->power_on)), so the open ->
setup chain starts on a workqueue before the probe thread has returned:
hci_init_sync() sends the first command (HCI Reset), nxp_enqueue()
queues its skb for btnxpuart_tx_work, and btnxpuart_tx_work() calls
ps_wakeup(), which takes mutex_lock(&psdata->ps_lock) while ps_setup()
-- which does the mutex_init(), INIT_WORK() and timer_setup() for
psdata -- has not run yet. nxpdev comes from devm_kzalloc(), so the
mutex is all-zero.

With CONFIG_DEBUG_MUTEXES this hits
DEBUG_LOCKS_WARN_ON(lock->magic != lock) at
kernel/locking/mutex.c:625 from btnxpuart_tx_work. Without it nothing
warns: ps_wakeup() -- which has no guard on this path -- simply takes a
mutex that mutex_init() has never run on, so the driver's power-save
locking is not established. The natural window is about 1 s (the first
command goes out after nxp_check_boot_sign()'s 1 s boot-signature
timeout); the trace below was taken with a test kretprobe that delayed
the return of hci_register_dev() by 8 s:

 DEBUG_LOCKS_WARN_ON(lock->magic != lock)
 WARNING: kernel/locking/mutex.c:625 at __mutex_lock
 Workqueue: events btnxpuart_tx_work [btnxpuart]
 Call Trace:
  <TASK>
  btnxpuart_tx_work+0x4d/0x1f0 [btnxpuart]
  process_one_work+0x59e/0xd00
  worker_thread+0x30f/0x5b0
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>

Move ps_setup() before hci_register_dev(). ps_setup() only uses nxpdev,
hdev (allocated earlier by hci_alloc_dev()), the serdev device and OF
properties, all available before registration. On failure before
registration there is nothing to unregister, so the new
probe_fail_cleanup label runs ps_cleanup() and then the common
probe_fail path (reset_control_assert() and hci_free_dev()); a
hci_register_dev() failure takes the same route.

Fixes: e4db90e4eb8d ("Bluetooth: btnxpuart: Resolve TX timeout error in power save stress test")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/bluetooth/btnxpuart.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

Tested in a QEMU guest on a v7.3 test kernel with KASAN, lockdep and
CONFIG_DEBUG_MUTEXES (CONFIG_BT disabled; the bluetooth core was built
out-of-tree from the same v7.3 source), with the btnxpuart module built
from an unmodified v7.3 source and bound to a stubbed serdev controller;
a test kretprobe delayed the return of hci_register_dev() by 8 s so the
power_on work ran within that window, producing the report above in 3/3
runs.  With this patch applied the same test gave no report in 1/1 run
and probe completed normally.  The order is unchanged on
torvalds/master e844957d87c06463, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.c
index f219bd458619..4d431a1b41fc 100644
--- a/drivers/bluetooth/btnxpuart.c
+++ b/drivers/bluetooth/btnxpuart.c
@@ -1944,15 +1944,15 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 	if (bacmp(&ba, BDADDR_ANY))
 		hci_set_quirk(hdev, HCI_QUIRK_USE_BDADDR_PROPERTY);
 
-	err = hci_register_dev(hdev);
-	if (err < 0) {
-		dev_err(&serdev->dev, "Can't register HCI device\n");
+	if (ps_setup(hdev)) {
+		err = -ENODEV;
 		goto probe_fail;
 	}
 
-	if (ps_setup(hdev)) {
-		err = -ENODEV;
-		goto probe_fail_unregister;
+	err = hci_register_dev(hdev);
+	if (err < 0) {
+		dev_err(&serdev->dev, "Can't register HCI device\n");
+		goto probe_fail_cleanup;
 	}
 
 	hci_devcd_register(hdev, nxp_coredump, nxp_coredump_hdr,
@@ -1960,8 +1960,8 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 
 	return 0;
 
-probe_fail_unregister:
-	hci_unregister_dev(hdev);
+probe_fail_cleanup:
+	ps_cleanup(nxpdev);
 probe_fail:
 	reset_control_assert(nxpdev->pdn);
 	hci_free_dev(hdev);
-- 
2.43.0

