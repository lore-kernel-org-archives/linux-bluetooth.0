Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644879;
	b=vccdyoR9dA5o87G50bHwHwjpVNxTiRwwUHym1czmUKBhf2dZuqdSrJxOncptHoA2C9Mu
	 eZhamQG9aLRHw/dGzyVkHZu1+92Vq0gDoJsDFA5BjGE8QF4dHp2Nf5o9SK/AHzP2J/sT9
	 t+iN2OhSuHz9T18CPNggN09sGFJhE73t1X1aXQ8CQ/oxuwoDaYY5bcWPkE7j94yQr7Rq6
	 yuVoaFMaFaGdSrxfxgGBjxA1nCPkyQk8RvT2pYoJSQIsm522agcFVB2kiYhAmr4PWKTxN
	 UVCvc0ys+4v0LB3aR2wN58BTaJZQsZJfqieORM701AHHPCGPHgpJtj114WFnKc/730Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UPJ30hO6+qNgq1lQZtSQYzAzCaymawbwT8F8BiT/x9U=;
	b=Tp+Mpeqq17cx8j9wlKTWLe0h0bKB7AzE2RbbOzec5meq2fC0GAiD+WtYxLAaMUHY4g9w
	 ZDc15YrjjCIeis2aumd230IevnsVPAx/9hO75zgnu1uGztijZSSDKs0sRTn5fYxph3lmt
	 5IAMNVy8Kz7ku6wcHCDSzjx2QCqJVe02aXzF5EvURXtYQDg3iC2wQHSuhFd+rPBD2yEa2
	 ytAjw8X6X5mwrL/gVhbIoaONKRH2+HatK44/FY1n5oXbkukuH+KxmGqbGYEz19rP8IAt0
	 y4L/nMivSa6cn1BHIR91cQr9bjt5RG2o/+eliQ1Xpshb85jaKx5EWedkKhvC30vJpMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1i2IcCY;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBA8606A683
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBA8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M1i2IcCY
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so3614620a91.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 07:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644878; x=1799249678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPJ30hO6+qNgq1lQZtSQYzAzCaymawbwT8F8BiT/x9U=;
        b=M1i2IcCYOlyB0ZGRP1isKJPpZUtetRy+YPQzcpwFqJfXrRVCPM3mX1I3LLMhNvITvs
         ASZliVSUNwrbZyrhJ5QMyWvOZcBr39EgSi+6HZGsN0zQFuWw/3dfC2UAhAk+PS3VYlb1
         1CTPPvg+aBOJhBKWj8eBd1gwgzo1SbACNnGnFX51Rsj8U+V8A1lnGngZxNtegu/jCX1E
         TPfiEHwU3BJLPpAmwrtVSgAAW0YTh4wgDXSSgIi9TpBZvOiMT+gaZAOB7Mzjtecdqrtk
         A0wM0Smc5SV1u3kAAIGedcjjZ+FZ0ReCVcuRR/N/R50eyS3Em3OkbMLeJqKBAgD4eKP9
         CN3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644878; x=1799249678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPJ30hO6+qNgq1lQZtSQYzAzCaymawbwT8F8BiT/x9U=;
        b=K9ONDNf5p/fyGHvxSv4IKYDj7x5CkslJY14NAjuPObmOfj7lhEXJeIhzekaPucGDQc
         co1c1f3eRBeRB93PfgbjBahiGg8NXXE0EyGhNuPWhpXgwpkKFMJk7pTcQzNWFcburJNt
         r8/eaZhJAqRi9KsLo1VdZYxWVL31xRhZd4IxbsyXKHEy+eeNFcqPr2fuffI1Ikf9FlbM
         NOSZf3qH0W+5oOE7wfMH6stu9e2NCRhHsLyKX9/LZq1cSXZe2ggZTdY33QMwNjG+8urd
         /oMf2NbSJ+fuZ820M1G71DmR4FKmrd/UtcfrR/j9VkaN+YMZIh20qxlHncM5Fs4POXkI
         dLcg==
X-Gm-Message-State: AB4q+uEm/K5jcfppG67VrVQkXMjhBtWVrRXYh/44JISlJrYzvYVx53Xd
	TgTNkwB9jZf3F/EQftjDVJmTqECT4l8pTHCcv7YoM4K6nTebUMzHAuQZ
X-Gm-Gg: AZFdTZeF8LOcQwnV4tdCKzwZxAZ4Ur5miCwAhhvc9nGXYWxcpjzBfoa/817duA8f0+l
	GcUoai3N017XaVqv3Mr0kdAMQAjl3QhsyPMdh4REK1a8I8paA4ca/K2g/eyud4OJkG3Ktgcqy5A
	ES/uNnbQwZhB6TiHbKd6cn/b75sfPys7UpA11lOynX0rNHXtMNpca8tYWzi/WlnFeF7VAexYWa3
	G+pQpm6A38ZPa4wVQ53SfmkyGWC+08i8O6G4C0i88ogA/bJJGNgMTUPc5wOcVP6hHUU86biJfrI
	jvxiCMOKSb+MipyMcg/1vs4Dr7+xptAG0HLH3G+wWhd6q+ey5BpsRgpVIMedwbsEhmkF18l6AVH
	AQg3UVNe85HavR3uGwNv4oArEnNVPlniEiB2qGtfwcxY1Rp4ROrz7BIP1bkun+1yIL9GJopWz/A
	hJlJuM7nHziT56rGwpwvdyuiwgIc8ONaHwH7fTHeVFL2D/6OwbDOcFZdHaSC2bUp9Yc/YpVIlW4
	ndXVSGFCwCcBqb0YJcqksOW345CQQtOUQ/rjjNZa1wZAHYEsXLeOfO/g3ekz9qPof2mdaOTZuQs
	mim8/ZeS2qwww6jhRMPfbwdPYoD0eQ4YnKg=
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr15252894a91.4.1798644877942;
        Wed, 30 Dec 2026 07:34:37 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm29700945a91.4.2026.12.30.07.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:34:37 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Song Xue <song.xue_1@nxp.com>,
	Alex Zhou <alex.zhou@nxp.com>,
	Amitkumar Karwar <amitkumar.karwar@nxp.com>,
	Neeraj Kale <neeraj.sanjaykale@nxp.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btnxpuart: run ps_cleanup() after hci_unregister_dev()
Date: Wed, 30 Dec 2026 23:34:32 +0800
Message-ID: <20261230153432.1757162-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In nxp_serdev_remove(), ps_cleanup() currently runs before
hci_unregister_dev(). Inside ps_cleanup(), ps_control(PS_STATE_AWAKE)
can schedule nxpdev->tx_work via btnxpuart_tx_wakeup(), after which
ps_cleanup() cancels psdata->work and calls mutex_destroy(&ps_lock)
while hdev and serdev are still active.

A concurrent btnxpuart_tx_work() or HCI shutdown traffic initiated by
hci_unregister_dev() can then call ps_wakeup(), locking the destroyed
ps_lock mutex and re-scheduling psdata->work after cancel_work_sync().
ps_work_func() may subsequently run after hci_free_dev(hdev) and devres
release nxpdev, causing a use-after-free. If a wakeup IRQ was requested
via devm_request_threaded_irq(), its handler can also dereference
nxpdev->hdev after hci_free_dev(hdev).

Wake the chip while serdev is still open via ps_control(), unregister
the HCI device first, free the optional wakeup IRQ, and only then shut
down ps_timer, disable psdata->work and tx_work, and destroy ps_lock
before hci_free_dev(). Also clear psdata->wakeup_source and skip
disable_irq()/device_init_wakeup() in ps_setup() if requesting the
wakeup IRQ fails, so nxp_serdev_remove() never frees an unrequested
IRQ.

Fixes: 35237475384a ("Bluetooth: btnxpuart: Fix random crash seen while removing driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_BT_NXPUART=y, make W=1,
  0 warnings). Reproduced pre-fix destroyed-mutex warning and KASAN
  slab-use-after-free in ps_control/btnxpuart_tx_work and verified
  10/10 clean iterations post-fix in QEMU with a mock serdev harness;
  not tested on physical hardware.

 drivers/bluetooth/btnxpuart.c | 36 ++++++++++++++---------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.c
index f219bd4..31cf3f2 100644
--- a/drivers/bluetooth/btnxpuart.c
+++ b/drivers/bluetooth/btnxpuart.c
@@ -420,14 +420,6 @@ static void ps_start_timer(struct btnxpuart_dev *nxpdev)
 		cancel_work_sync(&psdata->work);
 }
 
-static void ps_cancel_timer(struct btnxpuart_dev *nxpdev)
-{
-	struct ps_data *psdata = &nxpdev->psdata;
-
-	flush_work(&psdata->work);
-	timer_shutdown_sync(&psdata->ps_timer);
-}
-
 static void ps_control(struct hci_dev *hdev, u8 ps_state)
 {
 	struct btnxpuart_dev *nxpdev = hci_get_drvdata(hdev);
@@ -551,10 +543,13 @@ static int ps_setup(struct hci_dev *hdev)
 						NULL, ps_host_wakeup_irq_handler,
 						IRQF_ONESHOT,
 						dev_name(&serdev->dev), nxpdev);
-		if (ret)
+		if (ret) {
 			bt_dev_info(hdev, "error setting wakeup IRQ handler, ignoring\n");
-		disable_irq(psdata->irq_handler);
-		device_init_wakeup(&serdev->dev, true);
+			psdata->wakeup_source = false;
+		} else {
+			disable_irq(psdata->irq_handler);
+			device_init_wakeup(&serdev->dev, true);
+		}
 	}
 
 	psdata->hdev = hdev;
@@ -585,17 +580,10 @@ static bool ps_wakeup(struct btnxpuart_dev *nxpdev)
 static void ps_cleanup(struct btnxpuart_dev *nxpdev)
 {
 	struct ps_data *psdata = &nxpdev->psdata;
-	u8 ps_state;
-
-	mutex_lock(&psdata->ps_lock);
-	ps_state = psdata->ps_state;
-	mutex_unlock(&psdata->ps_lock);
 
-	if (ps_state != PS_STATE_AWAKE)
-		ps_control(psdata->hdev, PS_STATE_AWAKE);
-
-	ps_cancel_timer(nxpdev);
-	cancel_work_sync(&psdata->work);
+	timer_shutdown_sync(&psdata->ps_timer);
+	disable_work_sync(&psdata->work);
+	disable_work_sync(&nxpdev->tx_work);
 	mutex_destroy(&psdata->ps_lock);
 }
 
@@ -1992,8 +1980,12 @@ static void nxp_serdev_remove(struct serdev_device *serdev)
 		}
 	}
 
-	ps_cleanup(nxpdev);
+	ps_control(hdev, PS_STATE_AWAKE);
 	hci_unregister_dev(hdev);
+	if (nxpdev->psdata.wakeup_source)
+		devm_free_irq(&serdev->dev, nxpdev->psdata.irq_handler,
+			      nxpdev);
+	ps_cleanup(nxpdev);
 	reset_control_assert(nxpdev->pdn);
 	if (nxpdev->pwrseq)
 		pwrseq_put(nxpdev->pwrseq);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

