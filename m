Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308485;
	b=2dUWyxP1wAGAqwKAwTRkZQt1t1vkdlTtp2LipfISEX4EgTnVZO5CrSoOtZl/YFnhouMA
	 9rbAXBGqU3NiSoK7tiXnB21FZ5kC4bqMqbR3DiSVU0Ov/VSVkndFN4mYc9XtRHRmIEIOF
	 U9cWyJEfryvnYn+q4sLC9Cd1HtqmGQ1ubQSztTpgNjcQKeR4cYBqhO+C28+GS86jc9KXo
	 shXNxEhDFyJEWeS9kVATGA+zEiWTsiOaFl992w3n6Fpj61EvdBsg/csr5BqRjYzM6ShY4
	 xGkRGlNbylOZdGvEzHDmOHQz465YHFCypfl7xqJHxgjF6Aj06GozSYxKYEqpH68tW/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308485;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3R9g19oIiFm7ZATtCP4XrGfyDf5zSAmroaIA2Hcc+X8=;
	b=gDcXNkcj9mbFKvLkgKKTSvocW/SzU4wWL65TScAAbx4PDHGOUUS8mx6QZHVQTkGNGZPM
	 1I3wE0KC2I268yrIRE05d4hBUomrAMT0k1AWV6tS6FNplBbuG0AH4z+D0S8WYAgOQiOn6
	 nWnfyoLfxrBk7e3HilKvi2Ob6pAsSCGQXCE/BzXyO+/mjC9FumU0sYvU++TW7r3oyFcLI
	 oLA4GK9ZGQ5rRAUrA5/9+2br1RspdYkIXv3nT3cuoYfnRNzeEkvwabe/pR5hUXx+9HCND
	 zdXKjrzkBu7ZRmZN/TgUZg1mrbgTLP2d9W3v5JjON3ZMFeKW7vYSptbOgpXaQot2y8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiYnzQFj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8B8606A31A;
	Sat, 26 Dec 2026 18:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiYnzQFj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308485;
	b=Cm93P9PfD6k0PmDmZYVetBdy4x0WXV9gjJrReOsQkpReP9z0q4M7SB/5iOTTKRV/C2Xq
	 ZeQx9ddiuMz5mXexJS53W1C0XTL/01acLgD0eNKtLFYKjxAtvt3TkLupPjL+eFvHU3U8B
	 W723F8RM9FJaiHxjNN3H1xEMLjfRrEVA6u4+zgJOyKI6SSngOf9S3/U3H/S6kgwLBDaa7
	 Nib36u7dbDTgLS0XyvJQDTSq4elIYC4bKrUSICrnxpFAxa/lOFlotU8uF745wqh2A+L2W
	 djBX7dEQc3PNoYpmSCyAqssrzJDRU8Nh4dV6P9k+aM9Jvvcg8Q87owqWhapng5uN4Hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308485;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3R9g19oIiFm7ZATtCP4XrGfyDf5zSAmroaIA2Hcc+X8=;
	b=cOPYR7ON00/TCN9l0KMOWmp8PRujLi748VKYMeJ3RxGflkVWF4+9RltmtmoKd+KQafUO
	 xN2pU8DMbuXCoWjQLt1JcsfHnoaL0bC7EFUc00bIwXp+d4WApnnsI4oY8d0czGVQ2zPGD
	 aMepTwDIUoL4I8CSgfyhi7NPp/CnDu8TGpabMr1ggXl2SStYf4w2B9dCZjDV7N10F0udX
	 Yk4gYy11f5oh99B9a08j1SAAe0e0UB3pRCGA3dX/uia4OGvOX1F/RUgchIsGnhqshHxFo
	 Ktk0PvMoMJuao++Q7JQAIZa5KeLrng/dZmz1Rr9i25wxarg9Prr3NcJJnfokf7KqGIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DD581F000DD;
	Sat, 26 Dec 2026 18:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308485;
	bh=3R9g19oIiFm7ZATtCP4XrGfyDf5zSAmroaIA2Hcc+X8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CiYnzQFjYkEWvmtBuJUZRVxRGqj2TR7sSY9mx7GtDhYLXBnnf1DYaPm+F2SHB1PYE
	 qkju2ozsIpeZT8a+oekNA12vE2Y/vMW6663yTQHPodJQ0+8ATp26VCz6zdFhIE0O6r
	 XGc70Lv4TG3m29TmOKGPJIIyzOWi98RDrJ0144E+El35/ZbhHMzUKMD+UNOWuUCndc
	 aTFS+tcELRz4oQ/7+TBcwJ/8zKfvrcXNDnEi3yeh0dWwgXFpjfApVomqlEp9avZwgD
	 j1csxsUnyGIHBhH6jK3xK7J78UdntZkNs1tr/YYqsnzNSZ5dkupOunGq+D0HAX/3hy
	 QcyycIlCMhb9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9232F57DAB;
	Sat, 26 Dec 2026 18:08:04 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:08:03 +0800
Subject: [PATCH] Bluetooth: btqcomsmd: Allocate hci_dev before opening
 RPMsg channels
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
Message-Id: <20261227-lumia-08-btqcomsmd-probe-v1-1-4ed92b9cefad@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIICMGsC/yXMUQ6CMBCE4auQfXYTWAWMVzE+0DLqGkuhC8aEc
 HerPn6ZzL+SISmMTsVKCS81jUNGtSvI37vhBtY+m6SUphJp+bkE7bg8spsnH4OFnscUHTiPNXB
 o6n0rlO9jwlXfv/T58rct7gE/f3u0bR8DzwlhfAAAAA==
X-Change-ID: 20261227-lumia-08-btqcomsmd-probe-2275ee465372
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308483; l=3564;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=Ce6BMVpL01+yGOmba1dryRlbVHHmAoFKOBUAe+7HcBU=;
 b=pB0dWPZiHxjzTEIasu9F666c6RtgyZuXm0lMGe8HyboDVIrswgLasEdhEK3NiTb5NaakcFIlx
 nCaEqiIY9QzCU2dHqm9WR34VrsKBsOu+qaPjIdfYl/u8qLHa2UatYIB
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

btqcomsmd_probe() opens the APPS_RIVA_BT_ACL and APPS_RIVA_BT_CMD RPMsg
channels with btq as callback private data before calling hci_alloc_dev()
and assigning btq->hdev. Because qcom_wcnss_open_channel() immediately
exposes the endpoints to incoming traffic from WCNSS/RIVA, an early
packet delivered during boot or remoteproc recovery invokes
btqcomsmd_recv() while btq->hdev is still NULL.

Allocate and initialize hci_dev and assign btq->hdev before opening the
ACL and CMD channels. This also simplifies the probe error path while
preserving the endpoint-before-hci_free_dev teardown order established
by commit f5a427b16e45 ("Bluetooth: btqcomsmd: destroy RPMsg endpoints
before freeing hci_dev").

Tested on Nokia Lumia 1020 (MSM8960 / WCN3660 RIVA).

Fixes: 1511cc750c3d ("Bluetooth: Introduce Qualcomm WCNSS SMD based HCI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with investigating
early RIVA RPMsg RX races during recovery and drafting this patch; the
fix was verified on real MSM8960 / WCN3660 hardware (Nokia Lumia 1020
RM-875) running Linux 6.12 and rebased onto linux-next (next-20261221).
---
 drivers/bluetooth/btqcomsmd.c | 41 +++++++++++++++++++----------------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/drivers/bluetooth/btqcomsmd.c b/drivers/bluetooth/btqcomsmd.c
index 5a0cd7f88..613de9740 100644
--- a/drivers/bluetooth/btqcomsmd.c
+++ b/drivers/bluetooth/btqcomsmd.c
@@ -150,23 +150,9 @@ static int btqcomsmd_probe(struct platform_device *pdev)
 
 	wcnss = dev_get_drvdata(pdev->dev.parent);
 
-	btq->acl_channel = qcom_wcnss_open_channel(wcnss, "APPS_RIVA_BT_ACL",
-						   btqcomsmd_acl_callback, btq);
-	if (IS_ERR(btq->acl_channel))
-		return PTR_ERR(btq->acl_channel);
-
-	btq->cmd_channel = qcom_wcnss_open_channel(wcnss, "APPS_RIVA_BT_CMD",
-						   btqcomsmd_cmd_callback, btq);
-	if (IS_ERR(btq->cmd_channel)) {
-		ret = PTR_ERR(btq->cmd_channel);
-		goto destroy_acl_channel;
-	}
-
 	hdev = hci_alloc_dev();
-	if (!hdev) {
-		ret = -ENOMEM;
-		goto destroy_cmd_channel;
-	}
+	if (!hdev)
+		return -ENOMEM;
 
 	hci_set_drvdata(hdev, btq);
 	btq->hdev = hdev;
@@ -179,23 +165,34 @@ static int btqcomsmd_probe(struct platform_device *pdev)
 	hdev->setup = btqcomsmd_setup;
 	hdev->set_bdaddr = btqcomsmd_set_bdaddr;
 
+	btq->acl_channel = qcom_wcnss_open_channel(wcnss, "APPS_RIVA_BT_ACL",
+						   btqcomsmd_acl_callback, btq);
+	if (IS_ERR(btq->acl_channel)) {
+		ret = PTR_ERR(btq->acl_channel);
+		goto hci_free_dev;
+	}
+
+	btq->cmd_channel = qcom_wcnss_open_channel(wcnss, "APPS_RIVA_BT_CMD",
+						   btqcomsmd_cmd_callback, btq);
+	if (IS_ERR(btq->cmd_channel)) {
+		ret = PTR_ERR(btq->cmd_channel);
+		goto destroy_acl_channel;
+	}
+
 	ret = hci_register_dev(hdev);
 	if (ret < 0)
-		goto hci_free_dev;
+		goto destroy_cmd_channel;
 
 	platform_set_drvdata(pdev, btq);
 
 	return 0;
 
-hci_free_dev:
-	rpmsg_destroy_ept(btq->cmd_channel);
-	rpmsg_destroy_ept(btq->acl_channel);
-	hci_free_dev(hdev);
-	return ret;
 destroy_cmd_channel:
 	rpmsg_destroy_ept(btq->cmd_channel);
 destroy_acl_channel:
 	rpmsg_destroy_ept(btq->acl_channel);
+hci_free_dev:
+	hci_free_dev(hdev);
 
 	return ret;
 }

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-08-btqcomsmd-probe-2275ee465372

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


