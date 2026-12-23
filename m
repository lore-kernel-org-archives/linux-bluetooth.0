Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043468;
	b=JoN/+uEMq+fF7HZdjaaxIaI9/VLEqMEtVn1u+6ooTcM3cMpPiYOgkNJHaxzy6T8yoHFy
	 c57raEXjw+AxSH6dvDvvvlLmPYva/EJVIEum4mZs4W/stXuCuQM5ntMGHEsOT2WwuZaeL
	 dO/UWy0W6IYm52wqg5WqcOnJnoSh5uPJeQooK2aC2y3ulltbGlg5MQM2+fLinMVbnBcNK
	 p64/NRQePfllepWnJfunzMzdEfdG+so/7IHhBFLPke39htojmxaJ8cBiLAIGTrREa5pRo
	 ijBA9wPWjUaLnPVzkDvMJKGGus8IAsXRSwBi+EtSO9ovZFu7iV9uEfFh45NIOhqLczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rgH9WeWzTc/gckou0+y7HvkwPxttTI1KFPcHw97C5oc=;
	b=m3cxfmH6cvu0jMwGmLNCm25y3OIIh0ck0TN6ctF4TVp+TlqCsOs+pVIiUvHUTPk9c+p9
	 CcVpBlNGfOxRilX1anijZesNoqpSyRxWmtli5NWML+gDoEq5OB6/aUMPV4juDihiUGbIv
	 tqP9vpfIQ9rOLHwmbbBpEYIIqb9aXTkzO0f0TOWBh2JL/R2AfOeD3rG+oPbDA3Mz0zG1p
	 Ylyo+A7kFvhlv8D7hkwmity5RBsF3/w0DGHONo9vny6R2pIBuvaLVJ53e7OPcaUTYomaL
	 ALRkUqXZOudLN3OGUrtui3NfMpU7vmm2C8R6RwwKzbbL9n4aPVBuPiGmgVjTRYGFcUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUgpiZvs;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B33606A33C
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 16:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B33606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUgpiZvs
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86611ce2fabso1259649a34.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043467; x=1798648267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgH9WeWzTc/gckou0+y7HvkwPxttTI1KFPcHw97C5oc=;
        b=fUgpiZvs7y5+ugl9SmzpNgfM+oipqHdss6prEgd5t3Um8lwrtD4rRn+dzNY7LOKl1g
         xKNIvgjNZYZVsll0doH/gNPz3Sw4CEa6Po6Zja6+eI2YHJMvWTz9SVoLd6s0kD9r+hxB
         8yp2ArJG1SObY++nmLFoGx3wA/Y6BvZN9iUBQ9qSkSA5ZXn2j9DmzCv2LxggWIQTBF9k
         p65HCGA4dNGyGwQltBUaDw2etnb5mmgZgZ9KZV0QVMVNEMe9ojvRxiGdNKZ22M3Gg+n3
         YvfDHuY+yK0EuL77p0GYhJIBrLa00M3fPdVdg/72xGTk54AbhuCokjTmwLN98qsCk9Qq
         2K5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043467; x=1798648267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgH9WeWzTc/gckou0+y7HvkwPxttTI1KFPcHw97C5oc=;
        b=LUXYJs/meXf+zHBz+BLgeGpHmruGMmnx7WzWv5zXNFqTqnzi+7DJOZLWrNNanPDYU6
         jDg9oVn40mYiSoRJ6zMYcH+WBWhjF1Q7RiBoIzr83Jj/fcNmbgvKy3X0ZBpwjirOk34O
         p85DX1aH8aHGQ9uOva5TpPXWWTzjKEqQNksbLWA0Gq6qp0+qSdyBi3GOyZA18Vwbq/jS
         Bk06FNaW2Ed49vNAZbCQiQv4Gshlh0d1u1JygPgLpIioeKgsauLZDsCpB1f3YUOQ0f50
         KwoLxs4047VADkRWZk+2hVY+p14mGZ+MSfpyXH5xbbI8MvdT+e7CXOkHGGWkd3KjtzMm
         siSg==
X-Gm-Message-State: AB4q+uGIwQeynpXibqZYSqiTqEeH/MI0QxzTAM3r2TvVDmi8S4IpG4QG
	RT4IJmFXZ/4qr0InjqaVDjUSuyE7GnAD5AH+QS/f4glKnLi6dyV4+PXE
X-Gm-Gg: AZFdTZcEV4NTTdzqpJjwkdF4I4wFhc0UqhJWJRPbxvavPKWjxUF3txLSXodiww/aDFj
	1GYIb9WlE8qLSgOCnA2IQa/2jSMSGpGOGnldToQSHY7Kzih245LmsXGf5epO62cLgQD3EkUWuf9
	W+iFsyjs2mxQMB9v/PvlXkCHO14Z1hLvwhfK12GCHnE0A7YRpegn1PJhKXghfx4c29D4jCESqDq
	5oV055iTSH4GEBkHl7CPFYJcB76jvCyF4/8HS++qfFoCQIHq15bOPxFQtfgQj+4/0HSaAoF9Doh
	KWrRgWrEHaGC5T+01VrQMOzseGOcIuFqvLKIpZfz+L7+lUYwW3ekyxvImbD+2HRKt1s5LLAI/II
	snggAFsyFGyu8t2gkgkhdrTgDTQ6OVXXVyuwxfnAb/1utBrYGK1zsy69It/8ITtvE/pEUE0HvP1
	k7np4ychjfrLxIqqhBns4k/h3oLMH0LAw7gn2Ww/f8jUvq8IrcRqFtGNuzEKmA2i2c7whMAHkbI
	CvfqXKZIPyoyb3UI7mBzT5Q84gDWqC0Ad9RubB3oy+VX+nW+EBpM2HF/xp1h+qjOolHZiYWVUct
	X3YLIE/ivYHR0rBlxCdNAcv0iLHxixTw9EZVoEVvu43/KhQBCyejJbZ/7pJD9pGhq89GQ10tb+B
	CgbSExFVPpF5vWlSsd8/ZbwGE+/xwY4VN+1E0C5j7zb/HJm6VimLhb4biuo05
X-Received: by 2002:a05:6820:60c:b0:71c:560e:a6fa with SMTP id 006d021491bc7-73abcd62920mr4926649eaf.1.1798043467355;
        Wed, 23 Dec 2026 08:31:07 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm14546465a34.6.2026.12.23.08.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:06 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] Bluetooth: btmtkuart: Don't abort WMT command wait on signals
Date: Wed, 23 Dec 2026 16:31:03 +0000
Message-ID: <20261223163103.3461244-1-bailuyao1997@gmail.com>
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

mtk_hci_wmt_sync() waits for the answer to a WMT command with
TASK_INTERRUPTIBLE. It runs in the task that calls the HCIDEVUP and
HCIDEVDOWN ioctls, so a pending signal ends the wait at once and the
command is abandoned. On shutdown the driver then closes the port
without waiting for the answer to the function-off command.

Wait with TASK_UNINTERRUPTIBLE instead, as btmtk.c has done since
commit 099799fa9b76 ("Bluetooth: btmtk: Fix wait_on_bit_timeout
interruption during shutdown"). HCI_INIT_TIMEOUT still bounds the wait.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with the driver bound to a software serial port that
answers WMT commands after 500 ms: 5 HCIDEVDOWN calls that received a
signal all returned -EINTR without this patch, with the port closed
before the answer arrived. With it all 5 waited for the answer and
returned 0.

Fixes: 7237c4c9ec92 ("Bluetooth: mediatek: Add protocol support for MediaTek serial devices")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bluetooth/btmtkuart.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

An HCIDEVUP that receives a signal still fails with -EINTR after this
patch, in the next __hci_cmd_sync() of the setup. That is outside this
driver and not changed here.

diff --git a/drivers/bluetooth/btmtkuart.c b/drivers/bluetooth/btmtkuart.c
index 00c43cb6aedc..19e8cb426c26 100644
--- a/drivers/bluetooth/btmtkuart.c
+++ b/drivers/bluetooth/btmtkuart.c
@@ -136,12 +136,7 @@ static int mtk_hci_wmt_sync(struct hci_dev *hdev,
 	 * WMT command.
 	 */
 	err = wait_on_bit_timeout(&bdev->tx_state, BTMTKUART_TX_WAIT_VND_EVT,
-				  TASK_INTERRUPTIBLE, HCI_INIT_TIMEOUT);
-	if (err == -EINTR) {
-		bt_dev_err(hdev, "Execution of wmt command interrupted");
-		clear_bit(BTMTKUART_TX_WAIT_VND_EVT, &bdev->tx_state);
-		goto err_free_wc;
-	}
+				  TASK_UNINTERRUPTIBLE, HCI_INIT_TIMEOUT);
 
 	if (err) {
 		bt_dev_err(hdev, "Execution of wmt command timed out");

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

