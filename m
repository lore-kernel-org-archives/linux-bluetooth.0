Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061185;
	b=C/5WoQ3LibzTY6VEh2epLiZDvHpK+Hr1UFWeXuX/Cup9Lift2Jj6OFzMTcXZPju4MNFq
	 0rqwayw2zkuFdY3NdkpxxJjag/vCCWrS6dJAw+Rnko5K+csosfKZPpN06mXL+vu/t5Azm
	 x+SX2aamOKx7pxFLemDthr4k/+4SLGyypYx2rOxatgGSzFdEHJNJ4HQAjB9INt74EVJJ/
	 tDnazerc4rOuHJO6S2dAjo9eOJsOElKPENDenKlRfcA8YFStaQJnv54N+XJl6QGFT58QF
	 2Ft5E2S4gTBIOpsAPzoumPN+X1EhsB9Emn4Rj0usEQzep+yh1bGNUGic9QG7ApWSPZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061185;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=5D8J/heLw91HltJDxpq4vVLLtp51Y8nYubwNr/Ovjfc=;
	b=P8DAurf5xqaq2nYOBmH/FUyhrKCYFyDhIq9lbAqu0gUSqc09xJNapY6yvDDfbYPHWvpK
	 8Vgwy9ThKk6FzAmpj18Gsao/AaP+M7YWGIUjptjNhkoYwf0ndZNH49XBtB0XRoYUwx8er
	 IS4zQj0WA2aJm0OoqlTQG8URJIkWRH3N9nNndAzTOlmFCBhaulsuH0d/ehyeX/N2hlCh4
	 LeGCk77PlaTjmeMRBOlIXksqLZ+uvw4FLLfi90j0Q2+z+8V9Fh45H5j25/ZmnoLiI4JMv
	 pbXGPblbhqTQMiOgq/vY5kq4aJ9yzOUEcpbf9hI/62jZ2OzfnYJCmFZXTld2PIzf1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BKRY7DB0;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD19606A31D;
	Sat, 12 Dec 2026 07:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BKRY7DB0
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac47259;
	Sat, 12 Dec 2026 15:39:41 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	stable@vger.kernel.org,
	David Vrabel <david.vrabel@csr.com>
Subject: [PATCH] Bluetooth: btsdio: set drvdata before hci_register_dev()
Date: Sat, 12 Dec 2026 15:39:39 +0800
Message-ID: <20261212073940.3135841-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa269317fda03a1kunm319ef1d710bcce
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSB1JVklJSUhNHh5OSkJCS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BKRY7DB0IyyZ/tJBiJ26z5BnUieup5SBMN3YIYRwn/orbEXWnym1xzehZqpke4q1wlka/tszEdLBR36UssPYdeXUfEZetm/ifMYBZU+0T+U1JNZMzE/YAdMeDNy8y3s+Rn37O8WdAnuI5beeiOmmM1lPbf5TKXPvxx6djmjzp2w=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=5D8J/heLw91HltJDxpq4vVLLtp51Y8nYubwNr/Ovjfc=;
	h=date:mime-version:subject:message-id:from;

btsdio_probe() publishes the HCI device with hci_register_dev()
(drivers/bluetooth/btsdio.c:332) before sdio_set_drvdata() stores the
driver data on the SDIO function (:338).  As soon as hci_register_dev()
adds the device it queues the power_on work item, which calls
btsdio_open() -> sdio_claim_irq() and enables SDIO interrupt delivery.
If an SDIO interrupt is dispatched in that window, btsdio_interrupt()
(btsdio.c:167) reads the driver data with sdio_get_drvdata(), gets
NULL, and dereferences it: the first load of data->func in the inlined
btsdio_rx_packet() reads offset 8 of a NULL pointer, and the kernel
oopses.

Move sdio_set_drvdata() ahead of hci_register_dev().  Clear it again on
the hci_register_dev() failure path, before hci_free_dev(), so that the
function does not keep a stale driver-data pointer to the
devres-managed btsdio_data after a failed probe.

Fixes: ddbaf13e3609 ("[Bluetooth] Add generic driver for Bluetooth SDIO devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Trace from a v7.3 KASAN test kernel with an unmodified btsdio module
and a virtual SDIO function provided by a test module.  The natural
window between the two calls is a few instructions; the test module
held the probe thread for 1 s right after hci_register_dev() with a
kprobe.  The trace below is from a run in which the natural
ksdioirqd/mmc0 SDIO IRQ thread dispatched btsdio_interrupt() inside
that window:

 BUG: KASAN: null-ptr-deref in btsdio_interrupt+0xe3/0x280 [btsdio]
 Read of size 8 at addr 0000000000000008 by task ksdioirqd/mmc0/86
 
 CPU: 1 UID: 0 PID: 86 Comm: ksdioirqd/mmc0 Tainted: G           O        7.3.0 #1 PREEMPT(lazy) 
 Tainted: [O]=OOT_MODULE
 Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
 Call Trace:
  <TASK>
  dump_stack_lvl+0x68/0xa0
  kasan_report+0x96/0xd0
  ? btsdio_interrupt+0xe3/0x280 [btsdio]
  btsdio_interrupt+0xe3/0x280 [btsdio]
  ? __pfx_btsdio_interrupt+0x10/0x10 [btsdio]
  ? __pm_runtime_resume+0x61/0xc0
  ? __mmc_claim_host+0x22d/0x440
  ? __mmc_claim_host+0x3b1/0x440
  ? __mmc_claim_host+0x128/0x440
  process_sdio_pending_irqs+0x1d3/0x300
  ? __pfx_process_sdio_pending_irqs+0x10/0x10
  ? __pfx_default_wake_function+0x10/0x10
  ? lock_release+0xc9/0x290
  ? __pfx_sdio_irq_thread+0x10/0x10
  sdio_irq_thread+0x19d/0x300
  ? __pfx_sdio_irq_thread+0x10/0x10
  kthread+0x1dc/0x220
  ? kthread+0xcb/0x220
  ? __pfx_kthread+0x10/0x10
  ret_from_fork+0x3ca/0x530
  ? __pfx_ret_from_fork+0x10/0x10
  ? __switch_to+0x2c4/0x6c0
  ? __pfx_kthread+0x10/0x10
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 ==================================================================
 Disabling lock debugging due to kernel taint
 BUG: kernel NULL pointer dereference, address: 0000000000000008
 #PF: supervisor read access in kernel mode
 #PF: error_code(0x0000) - not-present page
 PGD a442067 P4D a442067 PUD a63a067 PMD 0 
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

Tested in a QEMU guest on that kernel: with the unmodified driver this
setup produced the report above in 4 of 7 runs; the other 3 runs did
not land a dispatch inside the window (one was aborted by an early bug
in the test environment before the interrupt was ever enabled; in one
the test thread never observed the registered interrupt handler before
the probe resumed; in the last one the dispatch was still waiting for
the SDIO host lock when the probe resumed).  Three of the four hits
were dispatched by the test thread and the fourth (the trace above) by
the natural ksdioirqd/mmc0 SDIO IRQ thread.  With this patch applied, the
runs whose trigger landed in the window completed without the null
deref (one fully clean run; two earlier runs showed only warnings
caused by an early bug in the test environment itself).  Both driver
builds are warning-free with W=1; checkpatch.pl --strict reports only
the missing Signed-off-by, which is added before sending.  Applied on
top of b83b037f934e (torvalds/master, 2026-12-08) with git am.

A reproducer is available privately on request.
 drivers/bluetooth/btsdio.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btsdio.c b/drivers/bluetooth/btsdio.c
index a194fc85abfb..6ab9acbaa66d 100644
--- a/drivers/bluetooth/btsdio.c
+++ b/drivers/bluetooth/btsdio.c
@@ -329,14 +329,15 @@ static int btsdio_probe(struct sdio_func *func,
 	if (func->vendor == 0x0104 && func->device == 0x00c5)
 		hci_set_quirk(hdev, HCI_QUIRK_RESET_ON_CLOSE);
 
+	sdio_set_drvdata(func, data);
+
 	err = hci_register_dev(hdev);
 	if (err < 0) {
+		sdio_set_drvdata(func, NULL);
 		hci_free_dev(hdev);
 		return err;
 	}
 
-	sdio_set_drvdata(func, data);
-
 	return 0;
 }
 
-- 
2.43.0

