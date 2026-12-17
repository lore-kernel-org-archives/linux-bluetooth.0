Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517599;
	b=GY1Ow3mxrTy4h5p3pVkmGDmU/icKzq+phYIBIQpfECdYOxMORHM9nZfaElcWuEvyG4Iy
	 RWFKbAs95O5q0LtkE0+YNdpfTHR9cz/57K6zH1itZkZfMmVIacyilm5jRJjrbnn6/TSrC
	 quOehU8I9zWZqrw9/2pT2oHaQ708So0O9j0WRrFYSJQE1o1QTxBPTMM2ShfRlnBTqUzCB
	 ctNdbxT9r1M3LkpSELhJXF7Zzoh4/xr6Rb96GG4qpBENuh2+cPDiM/TxrYkqEATu4DjPo
	 zT/AqL4TnSDfry4CpjpL7Xx6X30/py+8+xgky01tfn+cn8++dme3FTUI6enGHGnAogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=enV2FcckTbxwMyeuEmVJjuwYCLXn6+D+mXNBp5cash8=;
	b=3gp4t5lscBRXXNwKHS0pFjNNQ4TGaPxAQaYH0bXvymzM6jpaexo8cq0dg76TlDIk6zE3
	 nW8hQW6WyM88EGVMpLS4LyHmJ0ejpip3h63X42mRVve+dnHvMzy/ElRLapdHB276RkAnO
	 sJUQgZnC+UJ7fQ84/lU+YY69ajl6vxCadXpG4qJDdw/xnk/3WDmcnr+Afk+Q65zkydJNK
	 eTT/aLmdg3/9TuUIfLWvQyxzlKFSLaZ7IFJhk51OK4Diwd6PBGEiREBOTR39sGpRGBcUF
	 CNVYOyeKhviso74S4WEVMBoybQjLrF29goLAPSTagKpgRVYeaItQSfbRiiGIQXB5WlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ttb1gs73;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBB1606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEBB1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ttb1gs73
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so450839a91.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 06:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517598; x=1798122398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enV2FcckTbxwMyeuEmVJjuwYCLXn6+D+mXNBp5cash8=;
        b=Ttb1gs733DJ+dmAU3U9SiJAwmwa75bk78Qi46ash4u/UDJxKb2bg3x19PgFgDeftpH
         ztOQvd8QY8A7xAW96KGMl2XCI1EpWgPBa2R0SXL7nycx/cepYxRvB6F2zFhKbB2mzHjI
         bdTbLZeZigIHDA8bMFTMIObjGc9qzAVF8H4CbQ71P9NuU79zC9triacQySA4PUG1Cs66
         hxS68T8fZEfYS48JsN+npU8pkyJC8p0yuxIftiiK8aMXiK9+vmbbZSFYceJiA0g9W/OS
         l5TdMqRZ6OkVlRHTvJd3ebOx4hat3szvuLP0379ENdcGL67rKrK5BQEZgpDZ7vo7hF+u
         5b/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517598; x=1798122398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=enV2FcckTbxwMyeuEmVJjuwYCLXn6+D+mXNBp5cash8=;
        b=iQZ70r3l4xSSmw7ynwnpsf8PWSxCAtGHllskDTSqjqdObm0trH9QJ2zQpk735VpfdN
         iuhxpgSJhU9vN6+Gz5FeXM6rwDqxY7HNharx+Rag3QctmfqsTIyqxCOmiK5YoCeNDqot
         0R3ZGWCBpDjgDsl9nR33vCUKApe3Lrzb5voNtLfiShDKeVrc61QJ4lDBEMNOX/QiqXQO
         M8wm1+yjsIWzTQ410AZbAtj/oO+qwLByhtIm+ed3gC4pDKgXnq29Rm9B41BpdTtJFuZG
         DO+EGXmUaeQ5lOuGHDpJ/b3ygUaCJqeE5aiIorbf6TCmaeMib+3w4VTPlDwi4Ja0QWhj
         RW6Q==
X-Forwarded-Encrypted: i=1; AL+hErHFWUUko9ZBrqnTjKZd/8WANvUCT0/FOrT+MY24KABc/vCF/r1nnL8nJ2cyFKMK0SlM0+qdB4nhStTlzFUMxvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1HTFZdI0b/AISOLOqCtdN2aruDGR6fFIppKk3MyoXUQv6UYvj
	aR57poHnqDxfb4T//sxhxntJWnkw1cph2ydDCc0QSsS2untd3hRK6Gak
X-Gm-Gg: AZFdTZcR+O5HX1IRPrifzMszPF+dtn78JnAzBOmUjAXwmVR7x0IXBeZGMfl8Wp5AEp4
	lslEOxAlyui/D6NZ2cdNTSIwbbdNtJH8KcxDzQPIpyaGuj4Q0dfxRN4NRdrtnc2JIOhanUxHEeO
	2vywHQwXeWojCi4w7wjN8/wT5HXLTSEmCuVPV7TAjh7nx8bhKWr61SRggkYoMSO7xkP7r05CKUo
	2RJEx9awnlyn4rpCA3GVQ9DkLGCIMB9dKlVA/AG4DnJulgLhqa/fbkOXlijSIHQfU8H3T0SM0CQ
	pHkOqM3ETouuDkCQUOzHl+ChJHogXgGvZlIcUnHobeNTxDNACMGOrvC3ERyc2cv1IHBpj2tJzBg
	WcEjjDljxUROyY6iaOsutFletpDxSyzZXfiO1vfp1DIRB5CSMvsVOZNlgCWH0Oa2BRTUKRgE+gl
	7MWE3nCSiJPY9KwxHNTeVEEakh2kCFRQzyVFZWL56eDH0sQuqEMNe+bier4xRtifEGb0KhZxJ7c
	ORP5mnqBjx88F4C1m1BaKGglIkxagYztz+6XeqcB21Es46hD8M40OHgeO3xrMd9xlwN+HT5LOKi
	Fq8LVIsqPy299Rgb9S2ZWoJttWooguGWL8TkIN1oS1Kq3pSQ7rIde3VhSt0qmL6JmZSEZq3Dgmu
	isYsxXE9aSCIVS0/N9vDHtDDcZ8o4OaL1iFI85tSAFJt2Gpu4sVni/hWwsdCJw4BHNQhm
X-Received: by 2002:a17:90b:3841:b0:3b4:fa58:73d4 with SMTP id 98e67ed59e1d1-3b96fff280cmr1772830a91.50.1797517597938;
        Thu, 17 Dec 2026 06:26:37 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm17076916a91.1.2026.12.17.06.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:26:37 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: hci_serdev: serialize receive callbacks with protocol teardown
Date: Thu, 17 Dec 2026 22:26:28 +0800
Message-Id: <20261217142629.2183686-2-shunsheng1218@gmail.com>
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

Unlike hci_uart_tty_receive() in hci_ldisc.c, hci_uart_receive_buf()
checks HCI_UART_PROTO_READY, calls hu->proto->recv(), and updates
hu->hdev->stat.byte_rx without holding hu->proto_lock.

Teardown paths (hci_uart_unregister_device(), hci_uart_close(), and
hci_uart_init_work()) clear HCI_UART_PROTO_READY under
percpu_down_write(&hu->proto_lock) and then close the protocol or free
hdev before the serdev port itself is closed. Without the read lock, a
concurrent receive callback can slip past the flag check and race with
p->close() and hci_free_dev().

Hold hu->proto_lock for read across hci_uart_receive_buf() and drop the
outdated comment claiming no lock is needed.

Fixes: 82f5169bf3d3 ("Bluetooth: hci_uart: add serdev driver support library")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Tested in QEMU with KASAN and lockdep using a virtual serdev controller
(no physical BT UART hardware).

 drivers/bluetooth/hci_serdev.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.c
index dfa921afce784..e1fdcc4f26db0 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -318,17 +318,20 @@ static size_t hci_uart_receive_buf(struct serdev_device *serdev,
 		return 0;
 	}
 
-	if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
+	percpu_down_read(&hu->proto_lock);
+
+	if (!test_bit(HCI_UART_PROTO_READY, &hu->flags)) {
+		percpu_up_read(&hu->proto_lock);
 		return 0;
+	}
 
-	/* It does not need a lock here as it is already protected by a mutex in
-	 * tty caller
-	 */
 	hu->proto->recv(hu, data, count);
 
 	if (hu->hdev)
 		hu->hdev->stat.byte_rx += count;
 
+	percpu_up_read(&hu->proto_lock);
+
 	return count;
 }
 
-- 
2.34.1

