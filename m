Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713177;
	b=WfZXHFso3tzkjwQmIKS9iK+lCthD9WhVUgqYerdK//R3qSo41nWaI1fiMcgCxxnqn8bw
	 ZX7v3O+Fhd98vVB5nDFcjUScpS1YUC8JORWeSNNVobo8Bu+VpLNQWqjkWA1PKGRZ7XGXw
	 oJvgqPgvmS0OAYSS5lqGmFqzZXLlaCzN7FfQILzw5eMV0vFpWThWSmU/NMIlpoz4QG09k
	 lBMEhrwbAJC3Er91pb4/5UbLFEw7x8EdYMVmkIPjR+jRFK3th//lXzGFFn25X1vLquLUv
	 1sIq6NAW7gm4lwNy7z1FxBWC3y6KGiv7xIM6RT0qV8mq6JKndHw/vlz4UzTXseRwLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=74+5lmrZTKQ+N+uF5XdcnOW+HDxhif3jttIhqktClQM=;
	b=hEDJM3+ru2ddhgWzqdvARPPr0LbJZBNw/zFwglFi3mhAwmDuiX+asCli35rrcVcbcG0C
	 m708aXZ4YaLrTGrA4rspKnfHRhU1uEvptamtgErImT0WcRu317G+3fTXYa8H6BdhQ25gv
	 m4/J80LV22KofagxpdxRFPxAAwzcGxxQbJoLcKQVtEH6txvqLh0Ug3YaqWS8NuHoGJltU
	 173Rmq9NLqOa+86haESO9LGk7eBkB1XwSziUfJR4wVr4thAkTqPS8DDUDT1HHxVH3BEIt
	 fhNXfZtfT5VC0brF0ELngxgv6TMqCAi7Y9YNcM4iYpj9R+OIdTkYMDaprLq7GUBzC/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAyuvrpW;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21399606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 20:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21399606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAyuvrpW
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso2822945e9.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 12:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713175; x=1798317975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74+5lmrZTKQ+N+uF5XdcnOW+HDxhif3jttIhqktClQM=;
        b=sAyuvrpWmK7mAaPgmvmwkUScOCRi220muI9t37rY/8hSaQb/W8BcQTsTKlGITIv0uD
         c/8nkd96ILi2LKvDR7E/UMuQ8mww0EC021nvvw9FtAcwl8tZ9j8DA6+SRjmPhoZ8x93V
         tCbdJ2JYqEpZT4gTkVYQPOOAHRxYxVasklZKkP3EiLL8wOc93GdZS0HC1kfSinzc/c7o
         zyJrM+i5dQkk+WtL0EuhfNTIANourTqVkwHhSsgLjjHvqaqn2HGPjysRr9+ZmeMPY+r6
         Gs6YEjiJvZ3RkX3b5CfxT4lZbF5LfM7aw6EDNvVCCrFhbwLEiFuwN0l9CenrIKeJHoiD
         d/HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713175; x=1798317975;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=74+5lmrZTKQ+N+uF5XdcnOW+HDxhif3jttIhqktClQM=;
        b=pzhVrCiUNkOWvTEPLsZBVNpv07TU1znxRROuGNhJl0tZLcGz+AVS/iMtAG1GImuERA
         zBaELwflAwl672neZBX/jVXrqNpbt5Tt8YcnUc4NR+KHcq1S55rbkPpqgwiFsSfHvHIE
         PuiUeUgd7qUirdQ2Q5Y3T27E7oEdXUyGc1OEf+ygS5Bhvml+vGvqZhRqnk5HffmP9zM0
         nyC1I0G8EHZCokK4Cw7Ye/rArm3xQWsNxxZcJcbGP+g/KsttEPk9F8qFzaxowh3kPH44
         YijgjraGZ1ggFseFEnLLGx44pGH2kpug9WmCRDx0YGl5UG7zBs2PPMKx0FoCNJAhb3Gj
         TH1A==
X-Gm-Message-State: AB4q+uGQmNO8h+r+PPf+2nAlsHwTSb899u29ZpNufMT/lsf1DS8uyhb9
	+d1sB0GM46dQ0RwFyIgihElDJb6t6h/3hcTkmAi1mAZtXcKHx5Mv86/6aOsXlg==
X-Gm-Gg: AZFdTZdKWzpjNiugmGV8L0xtVF1/qZqhfTK5VMtmFJAXdO4uboSbw+PAxbzh31JbweS
	IioNEMXSCag6XoW14TxpEWRz6pBUx8C0etkOkN9GmK6gSZVEUPgsFmmV0OWJIVCK/LoOXPLt3E4
	db7gUJds72VLukcuu2t23IbYFCKn+zs0rQTSR529bJLnuaT1w6/yX/xqM19i+7eShUQCaC2xEFQ
	/kYC64yac46H5NYzHZYxOzfd0g2QXd7tsqHvlPoqcob7jIhust9ehF/vkcmnd7UeRT+PhgQ8FV2
	9sq3TIE4KS4Q6MaohV4BXide3t+s4i2p4FPNsNFF6FBqGQ4+RBwp15PxQ4+iZ/c0xrKB7b0VpqX
	r3ebISumjc2388lDm47mSXfGrQEJPNpuKc+K2XaYYCFIxJ5Heg+hTk0caMY9zwuvnLfOLVk6vzA
	fe6B6h6IVNg3pbnjxazGRWkMmgcUUK/9g2xsI4vrGVQU3UvriSTr9V+dA3GJxJXiQNPchZafQSa
	vJrBqdDBFQW1Jwv7wtd3YCPiUE0k3bm9mxPNQZ+h4QHojgcIt2Ll+IuHv+NExn41R0S1T45awMH
	G/GcZ31Mo3QEeOejbdC/jbqAuNu3eFfWaDximiwmYxdGS7wrHNL7/JAAzN7/sFskPgzaXVn4FUk
	3GKuUFHQ3C50yRpUYaFXsrcs=
X-Received: by 2002:a05:600c:21d1:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdb2540cd5mr31275165e9.2.1797713175308;
        Sat, 19 Dec 2026 12:46:15 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:cd1:17a6:27a9:261b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm42739525e9.3.2026.12.19.12.46.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 12:46:15 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] Bluetooth: btusb: restore tx_in_flight on submission failure
Date: Sat, 19 Dec 2026 23:46:10 +0300
Message-ID: <20261219204610.88380-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

submit_or_queue_tx_urb() increments tx_in_flight before submitting the
URB. If submission fails, btusb_tx_complete() never runs and the
increment is not undone. The counter remains nonzero, preventing
runtime autosuspend until the device is disconnected.

Undo the increment under txlock when submit_tx_urb() fails. Keep this
in submit_or_queue_tx_urb(), since the isochronous SCO path also calls
submit_tx_urb() but does not increment tx_in_flight.

Sashiko reported the same issue in nfcmrvl, which was derived from
btusb. I then checked btusb with the help of Claude Code and found
the same pattern.

Compile tested with W=1 and sparse. Tested on an Intel adapter
(8087:0a2b) using temporary error injection in submit_tx_urb().
Without the fix, the device no longer enters runtime suspend after a
submission failure. With the fix, runtime suspend continues to work.

Fixes: 7bee549e197c ("Bluetooth: Add USB autosuspend support to btusb driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 3da24026a4c2..59be807ace09 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -2410,6 +2410,7 @@ static int submit_or_queue_tx_urb(struct hci_dev *hdev, struct urb *urb)
 	struct btusb_data *data = hci_get_drvdata(hdev);
 	unsigned long flags;
 	bool suspending;
+	int err;
 
 	spin_lock_irqsave(&data->txlock, flags);
 	suspending = test_bit(BTUSB_SUSPENDING, &data->flags);
@@ -2417,8 +2418,15 @@ static int submit_or_queue_tx_urb(struct hci_dev *hdev, struct urb *urb)
 		data->tx_in_flight++;
 	spin_unlock_irqrestore(&data->txlock, flags);
 
-	if (!suspending)
-		return submit_tx_urb(hdev, urb);
+	if (!suspending) {
+		err = submit_tx_urb(hdev, urb);
+		if (err < 0) {
+			spin_lock_irqsave(&data->txlock, flags);
+			data->tx_in_flight--;
+			spin_unlock_irqrestore(&data->txlock, flags);
+		}
+		return err;
+	}
 
 	usb_anchor_urb(urb, &data->deferred);
 	schedule_work(&data->waker);
-- 
2.56.0

