Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002468;
	b=kev0l6Jy/dVqB4g7g8+IFly+/l8Re2TFCyl20ajn1cb2azlYLCV9iS5AsSh8GHKOOUKL
	 tkK+houtp9roZJeMMms734FhEJRHxLKdakTUBE9dqCX2mBGfDk7OI4XnM40k3SgjDRkU0
	 cD2dzAMX3TsZgv7vNQuBGoqvgusv8mXrDpJFwffZ99EOmips+fakF+oClPF1tH3KXO1Fp
	 JkOIJq3j6wXqh/psTdeeaS1K7cPV0KTIduqZo2jyMbSZqk8zhlBYMunUv0pusp6KDtFsw
	 zoJQaXF/t2Y5wb/9vN8mOznJgD9J2dr8qXRvUIuQggYkkfIgQ6PE50zq7K/YwDW2Chg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002468;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=dbMIKztep4qs8PYv02VN+Yd49sliI93bLssRE/eKDXc=;
	b=KtumIBMnxaW2m05W30hZuzMs1prle+j7U6BL2SZs0I86B03dvqKfo7lCX7b1L5IW7b9I
	 fI7gr+Gi6eweajJfCxUGTd+aNNCXqPITCHbdjLb4y4Mq5QvBvoseYtyzHDBO3pP8TUR9L
	 MDzBcDs6pQFf9qjbxph1CHpYRf/ApixslvnbHtL00H8w5OpFeLpfjWPxzCpqUKnPNfbnV
	 3t4Iutch8W09+LI/6sHDTHRNhEYptNTIcwBPrL6SiZ69lFiNy4ecq0sOaAKDeh+KE7tYm
	 Kn5FJpISlOdYvTd+aJr9ENTLnh/Vk0nMAzaGOtV2cvA7OUbi5xbvNQi3CyUvPM39TLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=dZcKdOkE;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB80606A31A;
	Fri, 11 Dec 2026 15:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=dZcKdOkE
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f14c89;
	Fri, 11 Dec 2026 23:20:57 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Yang Li <yang.li@amlogic.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	"Ye He stable @ vger . kernel . org" <ye.he@amlogic.com>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: hci_aml: initialize aml_dev_data earlier in probe
Date: Fri, 11 Dec 2026 23:20:54 +0800
Message-ID: <20261211152056.1711456-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa265b171d403a1kunme920e647e3c15
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTR4aVh9LSE0dS05KHUJMTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=dZcKdOkE2gzJ/igobwn1tou3TSjH9C0Pn60syxjc3P8ervaVeXvEHzc4FwpyJylZ758PQnjwxGJShvbdOMFtbwVn6kLxrUR042Qu3EAsrSTLY743QNPby78i9DTliDcMxNMZ4rPoPjLS7j25mh0wt8xZPYlx+dUU+hgquBDXHrc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=dbMIKztep4qs8PYv02VN+Yd49sliI93bLssRE/eKDXc=;
	h=date:mime-version:subject:message-id:from;

aml_serdev_probe() publishes the HCI device with hci_uart_register_device()
before assigning amldev->aml_dev_data.  hci_uart_register_device() calls
hci_register_dev(), which queues the power_on work before returning, so
aml_setup() can run on the req_workqueue while the probe thread is still
inside hci_uart_register_device() and aml_dev_data is still NULL.

aml_setup() reaches aml_download_firmware(), which dereferences
amldev->aml_dev_data->iccm_offset with no NULL check once
request_firmware() has succeeded and the firmware passes the minimum
header size check (sizeof(struct aml_fw_len)), and crashes.  Trace
from an unmodified v7.3 kernel with KASAN and lockdep, triggered by
binding the driver to a stub serdev device:

  BUG: KASAN: null-ptr-deref in aml_setup+0x37f/0xa80 [hci_uart]
  Read of size 4 at addr 0000000000000000 by task kworker/u9:0/82

  Workqueue: hci0 hci_power_on [bluetooth]
  Call Trace:
   aml_setup+0x37f/0xa80 [hci_uart]
   hci_dev_open_sync+0x23b/0xf60 [bluetooth]
   hci_power_on+0xb6/0x390 [bluetooth]
   process_one_work+0x59e/0xd00

Move the device_get_match_data() assignment ahead of
hci_uart_register_device().  It only depends on the serdev device, which is
already set up at that point, and the error path after
hci_uart_register_device() is unchanged.

Fixes: 37bac77e4649 ("Bluetooth: hci_uart: Add support for Amlogic HCI UART")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/bluetooth/hci_aml.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested with an out-of-tree hci_uart build against a stub serdev device
that presents the amlogic,w155s2-bt compatible, on a v7.3 forensic
kernel with KASAN and lockdep; a test kretprobe module busy-waited
10 s in the return path of hci_register_dev() to hold the race window
open (naturally it is microseconds wide; the unaided window was not
tried).  On the unmodified driver the NULL dereference above was hit
in 4/4 runs.  With this change applied, the same run showed no crash
and the serdev device bound; the minimal 16-byte test firmware was
then rejected by aml_download_firmware()'s length checks, so the full
bring-up was not exercised (1/1 run).  On torvalds/master b83b037f934e
only git am and checkpatch.pl were run.

A reproducer is available privately on request.

diff --git a/drivers/bluetooth/hci_aml.c b/drivers/bluetooth/hci_aml.c
index 6ee7b653eb74..5370991f4206 100644
--- a/drivers/bluetooth/hci_aml.c
+++ b/drivers/bluetooth/hci_aml.c
@@ -704,13 +704,13 @@ static int aml_serdev_probe(struct serdev_device *serdev)
 	amldev->dev = &serdev->dev;
 	serdev_device_set_drvdata(serdev, amldev);
 
+	amldev->aml_dev_data = device_get_match_data(&serdev->dev);
+
 	err = hci_uart_register_device(&amldev->serdev_hu, &aml_hci_proto);
 	if (err)
 		return dev_err_probe(amldev->dev, err,
 			      "Failed to register hci uart device");
 
-	amldev->aml_dev_data = device_get_match_data(&serdev->dev);
-
 	return 0;
 }
 
-- 
2.43.0

