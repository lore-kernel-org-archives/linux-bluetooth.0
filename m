Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482607;
	b=RGCqO/nra/FfSg58hSqvEQ6DtooKULe46zT79TndHa4v+W+WpWkiA/7iukDvu8jStedv
	 h3N+OVh5xJXV8In3O2JxTjZAWxMaeqMMb5N24LIkpwAJx1SSZD83NLd79YuWGG9Nz2/ti
	 hnuBE/0f6yNRWZxCnqmlV99NKLCwRJ/DdsiieuklXXJdfYD5cHnXckbaTLLtx5yBYrRvc
	 tZ/wp4WHnm8sdhVKLwbvFfgY8N32AW9WJ7IO6KvMa/NTDXuofkrm5iGsBwzVtRBRGlVvn
	 ALVehdFMJnkRkwwBGEQrYbrXQ5iyADuXwBzSMHCh3Zp38IWt3oSzt4nj0xh9V+L2Icg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mJ1X0IOA/XdKLNjUY53Goo68ZwYan5BWlvwgIAMwhwk=;
	b=cA1IZwggzIl4eVijFh2zzKsRX3J5BXsyNL2EIR6+wBvrBliOE3EppIPRukM4F1srcmE+
	 yoQRxg4LcBOutuFIJtUXTw6fxxM1ow3YCiwsbG6dgnLD4/DhYBNyN8babGVSispLUdADJ
	 cxe+P81ppnCQooK7McRQQ+fvkcBl6fjdeM02imFmq/OItUJdFEoQ9QHxfoLCRbKWNmFqW
	 i48O2I7L8doBrhSrTL6f18sWrU8nqAL4UW3VCq6DVtLeQj850V2Sn+zcKqYuobe8rHgfQ
	 S4adKRGSZSQP1Q1ZXq51fggk/TRH+9HhojTGeChbBfFf5BiwKSh79LkCRZDC8F1uxvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOeCpQOP;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD9A606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 18:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOeCpQOP
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3319113f8f.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 10:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798482606; x=1799087406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mJ1X0IOA/XdKLNjUY53Goo68ZwYan5BWlvwgIAMwhwk=;
        b=WOeCpQOPC6XR9V4grAsVAE6L7AfwTwXQ8dPSMQXvsVNF6DzUka+6+YXoMgHWJlTOp6
         RaUr4Nky4Dh1M/ZHBsHhZHWDi/vz10x1qUPWKaX8cSeGKn4WUiWaNfQv/9KndZpAvfCr
         ECVHNoLff7FmbxH6xNjlsc1dSl6BXLPVZXCzYm1peOpBP7s6eP93PAeZQZWlofew8A+m
         PC5I6RPE3xyTtVABHkGEf4Z4Nh22iQA5t4WYFhlUl3OJrMvy185EnUALFg8RQaR1KifU
         MYbn5K7Kf4DCz2FfxTQNvySFZ9JBTgT+zUrCxStRIZskVsD3sQ4DRtk0h3XnZROsipDu
         eWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482606; x=1799087406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJ1X0IOA/XdKLNjUY53Goo68ZwYan5BWlvwgIAMwhwk=;
        b=ahGyQaqQ9iyz63oOS7jchNY9x1OMcZUXHLUhNCK5mdx2wnWC3MYvZhPqgz0Ggbybgq
         JQVDIs6Cx1QcOMEZYyhdx6M8Y8367QOyhsZTcOcqdwyRLxf0SFZyYAlvHEyuc8j0rUHU
         w5IycVX1o4VfPUxbsyxtMurLPHB8WgWS5SoCZKw9pmZ3Su8LW8qDWKQb7XjIDOrUz8BS
         dAy7lEIhKom8Ya1NU3ce1Aqh/eQUqHwECJvGz8b72EfLhmqf7VFbN1YwpfJ+82VKPJ6a
         4h0HQSgYCCjyIdY2KcIgBaFhn2VCEvVi1vFbcNj7RmGasXOp6kjDN5+/OFAyaLOQ7jgB
         +32w==
X-Gm-Message-State: AB4q+uGxnOe8Fl1ZxAqjjMJATO6fLuw+8Sp+MoGeip762hLy4FMNEMgS
	WnWwrEkGwt+qP4NlXAHWwpZZ8cKn5zwREZClzAH2nB6GyQpRywTaFot0
X-Gm-Gg: AZFdTZcdI0SHUqdTClYeokMEnZb6G/YUuCOV/xO7DGfSjIhRw/W4aDN7s5ZjbnlEuRM
	gkI+CrE9mLfs0aZBxj8MQ7ekMNMV8sBpwYFGVA9i79gM1jYVlIo0yb1ifcQwf5iYZXD21rNu+r7
	I1YSiBjGUNWIYz7vOFHWxIFRG7pLeyHchDtLfig4o/AhO1q0VLB3GMBRsSzDZrN1KoOmZSXGF+a
	ZQEE12PzpeUbBsCV1EicU3xq0h3RaAPLpDhHpL/5gCn4w8Zc9pGApQnXivXkY91Ap4FSkxfUy7S
	iPG0NmAWSONuh0wq9CqYiX2NGbMMqCj2+CEm3fQeW9p7lDTAyKlxXE/D8Rz16uNxjIY0XBjXyNU
	KAq8aWa6y/fRfrv7arhJLZEdQvy2MjHEZpsMlIuVEgsQqh1JtCedzQW+UqEihJtbqqsPrdtOP8+
	8FbyQIB+82pq1PLSco8n1KJ+aO9WM5IcXjfdXEHb9v/I7TZlGjRstxq9MA5OJ4PYzCfVD0v4Ks9
	xpOwXuLxtLLtSkyHUAwoEpBxYW+2t1qCVBeztxNkHcInnMYHZCNfnONyKKoZO3mbxN9Xps8Cx2B
	AdB97rhw0Twz27fFjOBptfx3cidpyyKriXwm8+mYnwWwggzb0FlKYogf93aP1/QR34jBvwPpp77
	jCf+BJfErqvzrBjjBon6O+GtUZOlo7oZL
X-Received: by 2002:a5d:618c:0:b0:4ef:f93c:85dc with SMTP id ffacd0b85a97d-4f00def13fbmr29585654f8f.38.1798482605580;
        Mon, 28 Dec 2026 10:30:05 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm37971698f8f.18.2026.12.28.10.30.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:30:05 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH] Bluetooth: hci_core: Fix false LE tx timeout with shared buffers
Date: Mon, 28 Dec 2026 18:29:54 +0000
Message-ID: <20261228182954.1452647-1-killallthehumans@gmail.com>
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

If a controller has no dedicated LE buffers (le_pkts is 0), LE and ACL
links share acl_cnt, but __check_timeout() still looks at the last tx of
the one link type only. If ACL traffic keeps acl_cnt at 0, an LE link
which has had nothing to send for 45 seconds is reported as timed out
each time the tx work runs, although the controller is returning buffers
all the time:

  Bluetooth: hci0: link tx timeout
  Bluetooth: hci0: link tx timeout
  ...

This was seen up to 160 times per second on a CSR 4.0 dongle (0a12:0001)
with a game controller connected over LE while streaming A2DP. No link
is dropped, as hci_link_tx_to() finds no LE connection with outstanding
packets, but it floods the log. The reverse also happens: with LE
traffic using up the shared buffers, an idle ACL link is reported.

The timeout is about the controller not returning buffers, so the
timestamp has to follow the buffer pool and not the link type. Use
acl_last_tx for LE as well if the ACL buffers are shared.

Tested with an emulated controller on /dev/vhci. The false timeouts are
gone with either link type busy and the other one idle, and links are
still disconnected if the controller really stops returning buffers,
with both shared and dedicated LE buffers.

Fixes: 116523c8fac0 ("Bluetooth: hci_core: Fix not handling link timeouts propertly")
Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---
 net/bluetooth/hci_core.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..13ec4ea2a0f2 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3842,8 +3842,14 @@ static void __check_timeout(struct hci_dev *hdev, unsigned int cnt, u8 type)
 	case LE_LINK:
 		/* tx timeout must be longer than maximum link supervision
 		 * timeout (40.9 seconds)
+		 *
+		 * Without dedicated LE buffers cnt is acl_cnt, which either
+		 * link type can use up, so go by the last use of that pool.
 		 */
-		timeout = hdev->le_last_tx + HCI_ACL_TX_TIMEOUT;
+		if (hdev->le_pkts)
+			timeout = hdev->le_last_tx + HCI_ACL_TX_TIMEOUT;
+		else
+			timeout = hdev->acl_last_tx + HCI_ACL_TX_TIMEOUT;
 		break;
 	case CIS_LINK:
 	case BIS_LINK:
@@ -4000,7 +4006,10 @@ static void hci_sched_le(struct hci_dev *hdev)
 			skb = skb_dequeue(&chan->data_q);
 
 			hci_send_conn_frame(hdev, chan->conn, skb);
-			hdev->le_last_tx = jiffies;
+			if (hdev->le_pkts)
+				hdev->le_last_tx = jiffies;
+			else
+				hdev->acl_last_tx = jiffies;
 
 			(*cnt)--;
 			chan->sent++;
-- 
2.53.0

