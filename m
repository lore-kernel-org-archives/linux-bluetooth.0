Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829478;
	b=AAjblX5c+DlwzQw7AgBjhL3ShPoNkhqqotfE//GAMu2zLGHHympNfUpeCS8P7tQwxgUQ
	 nRSbIH3xQI76RZLF02OXHwgmKnStqE+o9D9IldzADajU5onjbVAG7Bsa22J8qd1ui54TX
	 LV/q99IKJVTs2huoY+lHXQkgrDgh9zj3JbQHG6G8pOJkfJkwnaipHmTLtQyAAnMJzb03Z
	 UqNlUE82Fn8AG5aP/t5v1TSMekXOv7FBE5BVXbRX8ac2JYa32oziSeUCpa7J3L1/8uvHc
	 I4UMZ860dM395tp7Y/cvhTfY/m/bVS5T0Uug3prKPFWMq0DahUEEaeMBKc/icDYgj6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829478;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=+d20mFUpE3GUtCBaaDl1XKngAwZBrzArQpu8OvUvQXA=;
	b=eQcJy/zkicutCuHAQJY/Tby9CGH36sqZgFp+6ukiPxKB5hUNzOHFlvH2OORn3ulf3uou
	 8I11Qpwi+by63VgO71iYwzKgpnk5FvrtoY58vdCUipBORNTH03/a6jEfTJGxKcd22oo7b
	 NvOERKfRRNp0v05HrGKZKwTw9G9sUR94+Xkwf0LFQzOimsaeenTT5Genf33M9l2fyIHNC
	 m1kCe+C+4WzNweWR+eJjDUA1lxxyRPbBF/n17j1UH1vbWpbKywnEIyWxNXIMoyxq6plTK
	 +/Huug/ou5p5DOj9dSvqVcNX/nw5XWGOWv+1A0L2pGL4j8ERcLFglDVDZuQXSzmLmVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AA3606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 05:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S4;
	Mon, 21 Dec 2026 13:04:34 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Subject:
 [PATCH] Bluetooth: hci_ldisc: add smp_mb__after_atomic() before wake_up_bit()
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946957.3834726.17877735251955936600@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S4
X-Coremail-Antispam: 1UD129KBjvJXoW7trWxuw45WFWxur4rur4UJwb_yoW8Gw18pF
	s0gF1Y9r4Fqr409rWUAa1UAFW5GF4rWa9IkryrZa45JFn8trWFyw1DC3y3JayDCrZ0ya12
	vF1UJ3s3Wa4FvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0E
	x4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4
	vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJV
	W8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5JM
	a5UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Insert `smp_mb__after_atomic()` before `wake_up_bit(&hu->tx_state, HCI_UART_SENDING)` in `drivers/bluetooth/hci_ldisc.c`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/bluetooth/hci_ldisc.c:188`

```c
	}

	clear_bit(HCI_UART_SENDING, &hu->tx_state);
	if (test_bit(HCI_UART_TX_WAKEUP, &hu->tx_state))
		goto restart;

	wake_up_bit(&hu->tx_state, HCI_UART_SENDING);
}

void hci_uart_init_work(struct work_struct *work)
{
	struct hci_uart *hu = container_of(work, struct hci_uart, init_ready);
	int err;
```

Analysis:
`wake_up_bit()` missed-wakeup defect in `drivers/bluetooth/hci_ldisc.c:184-188`.

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/bluetooth/hci_ldisc.c b/drivers/bluetooth/hci_ldisc.c
--- a/drivers/bluetooth/hci_ldisc.c
+++ b/drivers/bluetooth/hci_ldisc.c
@@ -185,6 +185,7 @@
 	if (test_bit(HCI_UART_TX_WAKEUP, &hu->tx_state))
 		goto restart;
 
+	smp_mb__after_atomic();
 	wake_up_bit(&hu->tx_state, HCI_UART_SENDING);
 }

