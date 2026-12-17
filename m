Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517603;
	b=dgU6PUvsR84x/b9LkI3N8eNyXWaeBPVA/gWIkVvR2cenwRLzkOO9dAnW3C6JMIWeUX5Z
	 9zmE0DnubxyqY9I15KOXXTp/8iVBXavuXNUDex4sL144A8h7H61xi/Vhi6KG4PnLX/kpX
	 b3uBmzUUfkkrrmv6Jy24xejLTItdfWiw5/hmUHBW3KkagRTpVzeA/jNUmoKXNsI8V6yDf
	 /InPYfps0jUy177BIUwRZV9Wug51F/TRMloNeaA1CwUPYjmNEkZ4NQxlyeKpr0gplrWBY
	 rrho3Zu+FSzPqPbd8BTdxT4mRiCUEyUtvieKe77M1hg8I9/SFCP5iz4Uqd6I0K3mJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iuXv09a3rAkQu4C3MXyDgnZdRb94GAx2JM+hFlO/I6Y=;
	b=nXO6WXwbi/lpC4n8qx4FMYGmHMiWoC3+JZRyHUVy1Hv9Uy2nhRtY1tiINjwzHuqIpbAX
	 /fu78PCIl9H+cxUsFYyyZlBh1iDgafqirVS2W6KqvMUeTp3dcefppiF3EcZyQFQUj45wS
	 RQvXb3QoAbscf6N3P9aUtqA7+wM7AmeUY/1ywQt7KV4eFyHCcm/rS2V2NlqLeCW+v10th
	 oy4neADnU0HafRWVBWEI4t3cZdc1vaM6FMQJCaUOyOX/6q7y+/yKv+9BvOmlPXpn4SOz9
	 FqIi4F7P29oMoC3Rs9Etc+XYF4hoqf++ChjWtsbVR8jIb+zga9Q8GmHoLPVMl2/6z1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPpXjADY;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A182606A695
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A182606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPpXjADY
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so450912a91.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 06:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517602; x=1798122402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iuXv09a3rAkQu4C3MXyDgnZdRb94GAx2JM+hFlO/I6Y=;
        b=KPpXjADYbU+VgvGOqT3C570Rl+5XvFjRvJLgUgO+XDODQQtzwjIEYo1e6fdsIL74jX
         WTs3mxpz9CYDhmWrUP/aq6FirJIEBklm5HR2UJs9iat6tZ/GOmcf05Cg6CZ7HkNI+LSi
         +NAkrUw5nOQPwbs2xfbnqgM/GdB/NeeYdlajRe28TI99UKavI4kiJ/09iuAIAVikCzf0
         uq6QwS6+Ml2P6Tkdzk9eh1tJrkARGxsOVSc/65AxYEPk7lVTIELSDiiitqVQyEoO8eGn
         xS+OXWvl9pnW2a9cRK6Iz/nlsWCxmGNNQDZlZRs5wSlnVrXG0IHd/iEpeh/Z59vBurB9
         JCwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517602; x=1798122402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iuXv09a3rAkQu4C3MXyDgnZdRb94GAx2JM+hFlO/I6Y=;
        b=JFJxsRE6vQ0wvejmZb/nVyIW7Q0M/L8KCgYuUl4RuoWMWdjTBoOrWOIVG2P9qr4NzB
         u9jZZe22yc3V8U3drexld6sLqPlA/tNW/lE4TaHFn6k34fXAP7U43xON+OQ0kiZ2WHDt
         JqMKe3KBtQtJt5i85OhFy/Fqde9X2uv4qJZmrJHxI8zY6ijGibbkfiGC/Ag81e3UrAkj
         UZem+lPbP3I8BH7buDvfFx70BmesQuUtPMPP7v2V/R/aK71zXGScVV3KXElO8jYzbsgb
         tfmmC7VkV8AtQ/gF1rCgJ6q8UgwDTV78xFvHN0jpFAk7wJOP02KEvoBuwzMfEmIddjRZ
         a5Jg==
X-Forwarded-Encrypted: i=1; AL+hErHkuu0jduQS9P5nLfdHntMgzVCQse2y1F44KKEV1ervq1u2p9PmzCE2MsqvtBOz9fsTrSF3yjSfEhVmJaOSv8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5eAHxDIJm1I5I5NrFeXkuSPwOeZnGWoUwdVAqlMRTWkk9jPUq
	nUWXY7iRQSN8++N7Rud/8VOO9zoa3OFya3Yxk4y6M3bV6ucLI2MX4Kq2
X-Gm-Gg: AZFdTZdmbv/mhLItN7Fc6Ql3gJq/YhDY6QTBcvNbl5/WevcJhVRA62qY2197fKpHD6i
	AFBLfVUUv+xCrnt+wbEeLWVFOnoA4EoPvYfGrwPVJz1ZMqlzKlU+1sJqdiC6NCtnMq8+NFPawJR
	UsjFY7TpeSzTuTUVs5s0Aa0chghPMpPZiJNvnKrlzsSw/kGIOWwuU0k5aZIiRtavlB2whqRC7uA
	8Fvk+jfZ1cjmeudppt39rnFGrmDwaGeVEXasifsJqFwQr4l9K64c1aVq8J1iCdoFKW4K3tIuPD2
	A9Nx32bHC4BnUq4Q/5pybHNARRC7FOUY5T3oYs1gBARxUInK3QTa/8aaP7bXOHFYMFBzbZXrAUD
	tmusvgU2drSTuQHZS2yGmso3mKmfLShL2rFFvxoEarXnawIhXofRqLI5eCTkSzIMrsVoMWBKoon
	KcXSDrQkfGiEScstkrWpBFBKisjJaweMZnxokILj9/v5iXLhFY+Drs5MngKszTFSMAhs+KVI4Kh
	EMdTh1gqvyq5jVO0Jry+hFR5ysA0+w1jkYNpNVX2jMA9Qp/5x8xn8etIKabz0eW2wfyXXXdUCXR
	AWKkB/pmm98LRAq4/E6NNcMUVyv2pnkHQi1crTOkR4HV9/O37OxssF77kFeeXa5/Ty7OlY5v0Hs
	LcLxZHZniQq3nLEkhcW66V4MgMJIC1xFfAXFlsaz/MfYdIzpjkFf+bbtcUjviHG+26+4V
X-Received: by 2002:a17:90a:e7cd:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b96f55b4f5mr1586982a91.3.1797517601726;
        Thu, 17 Dec 2026 06:26:41 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm17076916a91.1.2026.12.17.06.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:26:41 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] Bluetooth: hci_serdev: initialize HCI state before publishing protocol readiness
Date: Thu, 17 Dec 2026 22:26:29 +0800
Message-Id: <20261217142629.2183686-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217142629.2183686-1-shunsheng1218@gmail.com>
References: <20261217142629.2183686-1-shunsheng1218@gmail.com>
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

hci_uart_register_device_priv() opens the serdev port and protocol and
sets HCI_UART_PROTO_READY before allocating hu->hdev or initializing
hu->init_ready and hu->write_work. Protocol ->open() callbacks that log
via hu->hdev (such as bcm_open() and aml_open()) therefore see
hu->hdev == NULL, and early serdev callbacks can run before hdev and
write_work are initialized.

On top of that, if hci_register_dev() fails, err_register frees hdev
before clearing HCI_UART_PROTO_READY under proto_lock, cancelling
pending work, and closing the protocol and serdev port.

Allocate and set up hdev and the work items before opening the serdev
port and protocol, set HCI_UART_PROTO_READY only after protocol open and
quirk setup succeed, and mirror hci_uart_unregister_device()'s teardown
sequence under err_register.

Fixes: 82f5169bf3d3 ("Bluetooth: hci_uart: add serdev driver support library")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Tested in QEMU with KASAN, lockdep, and DEBUG_OBJECTS across serdev and
protocol open failures, HCI_UART_INIT_PENDING registration, and
hci_register_dev() failure unwind (no physical BT UART hardware).

 drivers/bluetooth/hci_serdev.c | 41 +++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.c
index e1fdcc4f26db0..3802dc609fab4 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -344,8 +344,8 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 			     const struct hci_uart_proto *p,
 			     int sizeof_priv)
 {
-	int err;
 	struct hci_dev *hdev;
+	int err;
 
 	BT_DBG("");
 
@@ -354,26 +354,16 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 	if (percpu_init_rwsem(&hu->proto_lock))
 		return -ENOMEM;
 
-	err = serdev_device_open(hu->serdev);
-	if (err)
-		goto err_rwsem;
-
-	err = p->open(hu);
-	if (err)
-		goto err_open;
-
-	hu->proto = p;
-	set_bit(HCI_UART_PROTO_READY, &hu->flags);
-
-	/* Initialize and register HCI device */
+	/* Initialize HCI device and work items before opening serdev/protocol */
 	hdev = hci_alloc_dev_priv(sizeof_priv);
 	if (!hdev) {
 		BT_ERR("Can't allocate HCI device");
 		err = -ENOMEM;
-		goto err_alloc;
+		goto err_rwsem;
 	}
 
 	hu->hdev = hdev;
+	hu->proto = p;
 
 	hdev->bus = HCI_UART;
 	hci_set_drvdata(hdev, hu);
@@ -397,6 +387,14 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 		hdev->wakeup = hci_uart_wakeup;
 	SET_HCIDEV_DEV(hdev, &hu->serdev->dev);
 
+	err = serdev_device_open(hu->serdev);
+	if (err)
+		goto err_serdev;
+
+	err = p->open(hu);
+	if (err)
+		goto err_open;
+
 	if (test_bit(HCI_UART_NO_SUSPEND_NOTIFIER, &hu->flags))
 		hci_set_quirk(hdev, HCI_QUIRK_NO_SUSPEND_NOTIFIER);
 
@@ -406,6 +404,8 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 	if (test_bit(HCI_UART_EXT_CONFIG, &hu->hdev_flags))
 		hci_set_quirk(hdev, HCI_QUIRK_EXTERNAL_CONFIG);
 
+	set_bit(HCI_UART_PROTO_READY, &hu->flags);
+
 	if (test_bit(HCI_UART_INIT_PENDING, &hu->hdev_flags))
 		return 0;
 
@@ -420,12 +420,21 @@ int hci_uart_register_device_priv(struct hci_uart *hu,
 	return 0;
 
 err_register:
-	hci_free_dev(hdev);
-err_alloc:
+	cancel_work_sync(&hu->init_ready);
+	percpu_down_write(&hu->proto_lock);
 	clear_bit(HCI_UART_PROTO_READY, &hu->flags);
+	percpu_up_write(&hu->proto_lock);
+	cancel_work_sync(&hu->write_work);
+	kfree_skb(hu->tx_skb);
+	hu->tx_skb = NULL;
+	serdev_device_write_flush(hu->serdev);
 	p->close(hu);
 err_open:
 	serdev_device_close(hu->serdev);
+err_serdev:
+	hu->hdev = NULL;
+	hu->proto = NULL;
+	hci_free_dev(hdev);
 err_rwsem:
 	percpu_free_rwsem(&hu->proto_lock);
 	return err;
-- 
2.34.1

