Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475298;
	b=5A+Kuh4HjRlcy8BAuoiJOiWnIrFYuSkQqUvm5hkm3K1+tH7X62qVT6ee79lLlP1Vn9oz
	 Int57KySP0oBR9xKD4oAU9cPUfap2Mwho9PC1zA7copKNVK7kruBIEJSqoqvQMBnvo9HX
	 BSjNAIm9vYv0Fiprh99IEoULwOjXgi1ED68gbU2Pw4uwMP/KHX66/4XgYmjU6t88BXovm
	 HGc9z/ELgIDHsKakDVG7tuERCPForiGeo1/4qYgof2kP4a+EuHVayxxZf1gakpe1c2TJB
	 UOC3xRKfsEWZ7X7A1GBwm4LIAMo2M6TOx751iZ9kozWKKHLcS8n3TL7/qBjmFcyTh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475298;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=okaEK4PpeK6NFJeodNbqtJLbDxxy4yXR274tu3ym/l0=;
	b=dp9Kh13ZFJ4Nig5uwQ6Y4gRgnt85uPieVqAUVdPCUty3iKF1hKJjJiCKcz67R8dvVCSF
	 sDqNp2JjaMt5eM5qAMc93A64y7Q6TNKfeXRut8+ERrBt142v5kxX+QAaFFVN1hIFg2cy1
	 173Oc+4lANg4y4BwowJJ+ozSvKziVB7bFj6CCaywwqbTPKUCVVMfm9ubYljEKTcZSeEyU
	 +CaBXuz8t06EH19CjOTS0I9Pfg2Xz1FqQ3Hhf7WsU0ShNVDyClAR2z7z49ho5AG970a0o
	 Yc9Ow+HamrBefaDVj5NeTujtAcXzlK0/4PvCho+zswFsHUcGph7epjkO+etFQM7gj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nX5fWNRQ;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F633606A31F;
	Mon, 28 Dec 2026 16:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F633606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nX5fWNRQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ok
	aEK4PpeK6NFJeodNbqtJLbDxxy4yXR274tu3ym/l0=; b=nX5fWNRQzX7XqAzVWg
	9Am688ls6LI9r5aZ5qJq2wEkDwrcidhZUbEbSdMvZwpb2WOWQu3d6NAeacKwIEhp
	C311Mm72TUytwIvwtC/izXod8QHXRatUN92hSjBWbQ2TRsq9R1GQj61EkPAmrz5h
	8qjHb8vVEWUzDKh1mpbteXHd8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3N98PjjJrWS8KRA--.21068S2;
	Tue, 29 Dec 2026 00:28:00 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: brgl@kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	jjohnson@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] Bluetooth: hci_qca: apply two pending upstream candidates
Date: Tue, 29 Dec 2026 00:27:59 +0800
Message-ID: <20261228162759.6710-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-10-wireless-cover-20261228@163.com>
References: <river-v2-10-wireless-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3N98PjjJrWS8KRA--.21068S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CF1kuw4fZrykZFyfJr4DXFb_yoW8ur4xpF
	Z5Was3CF18XrWxJanIya18XFWrC3Z2q3yDCrWDW3s3Ar4YqryYkr95AFyFqFW7KFWUtrW2
	vF1kXryrCa1UKr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joJP_UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BAPE2syjhAG6QAA3I

- Reset the in-band sleep state on power off: stop IBS work/timers and put
  tx/rx IBS state back to asleep when the controller loses power.
- Break endless crash and recovery loop: flush hci tx, rx_work and cancel
  error_reset before retrying BT power on.
Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/bluetooth/hci_qca.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index fda05b040..9225c95d8 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2087,12 +2087,18 @@ static int qca_setup(struct hci_uart *hu)
 		if (retries < MAX_INIT_RETRIES) {
 			bt_dev_warn(hdev, "Retry BT power ON:%d", retries);
 			if (hu->serdev) {
+				if (hdev->flush)
+					hdev->flush(hdev);
 				qca_port_close(hu);
 				ret = qca_port_open(hu);
 				if (ret) {
 					bt_dev_err(hdev, "failed to open port");
 					return ret;
 				}
+				flush_work(&hdev->rx_work);
+				if (cancel_work(&hdev->error_reset))
+					bt_dev_warn(hdev, "Cancel hardware error 0x%2.2x recovery on retry",
+						    hdev->hw_error_code);
 			}
 			retries++;
 			goto retry;
@@ -2261,7 +2267,22 @@ static void qca_power_off(struct hci_uart *hu)
 	 */
 	spin_lock_irqsave(&qca->hci_ibs_lock, flags);
 	set_bit(QCA_IBS_DISABLED, &qca->flags);
+	spin_unlock_irqrestore(&qca->hci_ibs_lock, flags);
+
+	/*
+	 * The controller loses the IBS state with its power and comes back
+	 * with both sides asleep, as qca_open() assumes.  Stop the IBS work
+	 * and timers, drop what they queued and start over from there.
+	 */
+	cancel_work_sync(&qca->ws_awake_device);
+	cancel_work_sync(&qca->ws_awake_rx);
+	timer_delete_sync(&qca->wake_retrans_timer);
+	timer_delete_sync(&qca->tx_idle_timer);
+
+	spin_lock_irqsave(&qca->hci_ibs_lock, flags);
 	qca_flush(hu);
+	qca->tx_ibs_state = HCI_IBS_TX_ASLEEP;
+	qca->rx_ibs_state = HCI_IBS_RX_ASLEEP;
 	spin_unlock_irqrestore(&qca->hci_ibs_lock, flags);
 
 	/* Non-serdev device usually is powered by external power
-- 
2.43.0

