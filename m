Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798898878;
	b=T2M5dbzkWa8B6MrF12RhQYsoEowINDfjahZCPXowcRIrD/87tcmm4YNnqH3RkUaLMxmB
	 fFZ9ijrNIby25r/mNXFMjWjw1wVbOKBpZhMmKu3+hPooWj8ZyOwlDdb6yJvj3nw7xCNzL
	 rBeBQgygiNeKnmlLm2Xadcnej6cQ8rS2eMHy+A1e0WfaPCOzsLMCjcczCfTa5KTeEM3kU
	 MVPxLIvB1AiUDh+o+2sR8ZKGay41GXiQH4wPC+7bgsgMnLLZPs9gQKP3Gspb3pO7I/bbr
	 jS6FMaKaGjWKRlJ3i4B+KKjAidWMdEIFe+E7hCV42obIcBSi9CGhZYFSB05ZtiYr3UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dsQs0+Umx3elzyP9EBfO3JJ7PRuZGHIZepOOBC4nrwY=;
	b=ZZmMFSLvrZW+mXGEs/CMBje+FuqVDeM5spWjr256FNeYIHn4iaCYEMQ9hvByAcQcDMqK
	 SsSqppmN6uNOKBaUODmmoag5yYVgcKDzVF4aAEKIISCMR96/9trc1PvFFXvBB6IQ4W7hq
	 8mQ/LZ9ZP4h5StiydpJQXH9y9akxRPCDGXZwZWvTbdp+Rht7uK0eNxa8BOJF2IU05/vuv
	 +h1/n6rewMHZSA6hvEje0zt710FeJQytNxP71tZD6K+CUtsfnnXYNm47j25Mqtcx+JKoX
	 K+xRzXf0yLvFVsSPkdhOJ+RYU6TWM/oPRLGeGRRxyGxuB8QVH86z0tpKU2Rj1CZoaSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a78FqPkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D259F606A68C;
	Sat,  2 Jan 2027 14:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a78FqPkO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798898878;
	b=hlrHU/Ey3LyWxHQMjXvRRV/iUrjb6nDeqcoO0EmTajerAfuDptq7wDEK/6ArKy3esNvV
	 LqOj2h2eIiu+7ImlK0iYInLnaRxOuxYpVxS+3RCL4UJvxq9AEaMtomMdnOOPW3pI9heCn
	 deBJqO1KuUftnWS8SE3l6JfGBTBJMeuRiqhEgYENyZhTDDNgVHGSDXOsg6RekH5rzNj+n
	 dge1bPjr1JdypI3u4iHvcHI6WjYthf1rMOtYEqv2irpQlqq2T0QpKmKWuks65QG+EQFsP
	 azX7T2lQ4V1DtzA+3LGzh1BtKAq2OKxaB9Fvslk1Jp+qNvf6bkiqPaQRRDrWGHo/yzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798898878;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dsQs0+Umx3elzyP9EBfO3JJ7PRuZGHIZepOOBC4nrwY=;
	b=WCbJOAJ9TMEu0dCXb0pJeDoOWrSIvhsDTGW5jL/XWAdQjSRrbrpWbMxj8K3zDCoQt8e8
	 wKOhX685ketbJdjbcx5odWfCviEbmbe/itNULY+MIcCjpldWpZAekbFQV4C8MuCzzLcWL
	 HFHajSr81IJsi84RSSJOMd161tfHcJiIsPfCXGixfSecbJ8xEHIoH1bAVSTZzTZJQWfcN
	 b/NQ5RQig8vqXYzFgDlqUD20oQSVhBXoK7tNhnmkqION6sybtY9I0Cimp2N5NIe8axsx4
	 h2VmY0qg+0/G95chIYtRwZ0jvzE3njNZ7scVSKCMwvpcgKRcLGQ7o0+pwO5gh/o4qmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4410F1F000CA;
	Sat,  2 Jan 2027 14:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898878;
	bh=dsQs0+Umx3elzyP9EBfO3JJ7PRuZGHIZepOOBC4nrwY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a78FqPkOEImdsJRvY5CQvNm9/cbdDmksKWz+IydotTmRnMNg3ecJ9+yDcX2g+Tqhr
	 IpKCzR33aQihs3uMNa8C07umzXzcnORM8qSqPZAfFMKXRx0T+SfdWrfMtRy5cljgfB
	 gIM0LiXXkNKNYKi1TJWZKIrNGi3sVw/MuoAqLvOgvA4lyl1tzBqS5VVAHtw5R2GaOK
	 vq3nWCqAVoFPWo75nUqSsuWdi/EwEsZW097YFgrppBjy95kjmHlE97Wm47r8DaE4aT
	 KJlrv/5+eOfqMehtf9/9db+c1tHioM4LCRDVn5vjRLU2NkOXt5S9aqU/BeuJ3hNz/C
	 GbhsxZGj7GPLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB81C595D6;
	Sat,  2 Jan 2027 14:07:57 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 22:07:50 +0800
Subject: [PATCH 2/2] Bluetooth: hci_sync: Cache EIR data after success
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
Message-Id: <20270102-patch-fix-bt-hci-sync-cache-after-success-v1-2-98c36d86af92@gmail.com>
References: <20270102-patch-fix-bt-hci-sync-cache-after-success-v1-0-98c36d86af92@gmail.com>
In-Reply-To: <20270102-patch-fix-bt-hci-sync-cache-after-success-v1-0-98c36d86af92@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798898875; l=1791;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=N2sSrTpgkNGhv8tEBCKeP5HoHKepUG76BYbbpBae1ns=;
 b=8gVc7uQ6nJpXdBR4LxWQrxgHKJZqZVFiJXzmenDaQONxWWBftIaECjYvA4vSX5xiYGCncZuG1
 SAZMGBo5XP0BViLZ4BcXncmuhtDJVLY2GK3d0wH1jt7mXEmbAHZI8BR
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

If suspend cancels Write Extended Inquiry Response or the controller
returns an error, caching cp.data into hdev->eir before sending the
command makes a subsequent retry hit the memcmp() fast path and skip
the write, leaving the controller with stale EIR data.

Release hdev->lock right after eir_create(), since all hdev->eir
accesses are serialized by hci_req_sync_lock(), and update hdev->eir
only after __hci_cmd_sync_status() succeeds.

Fixes: 161510ccf91c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 1")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 net/bluetooth/hci_sync.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 284775e0ddf8..4091233a92d9 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -925,6 +925,7 @@ EXPORT_SYMBOL(hci_cmd_sync_dequeue);
 int hci_update_eir_sync(struct hci_dev *hdev)
 {
 	struct hci_cp_write_eir cp;
+	int err;
 
 	bt_dev_dbg(hdev, "");
 
@@ -944,17 +945,19 @@ int hci_update_eir_sync(struct hci_dev *hdev)
 
 	hci_dev_lock(hdev);
 	eir_create(hdev, cp.data);
+	hci_dev_unlock(hdev);
 
-	if (memcmp(cp.data, hdev->eir, sizeof(cp.data)) == 0) {
-		hci_dev_unlock(hdev);
+	if (memcmp(cp.data, hdev->eir, sizeof(cp.data)) == 0)
 		return 0;
-	}
+
+	err = __hci_cmd_sync_status(hdev, HCI_OP_WRITE_EIR, sizeof(cp), &cp,
+				    HCI_CMD_TIMEOUT);
+	if (err)
+		return err;
 
 	memcpy(hdev->eir, cp.data, sizeof(cp.data));
-	hci_dev_unlock(hdev);
 
-	return __hci_cmd_sync_status(hdev, HCI_OP_WRITE_EIR, sizeof(cp), &cp,
-				     HCI_CMD_TIMEOUT);
+	return 0;
 }
 
 static u8 get_service_classes(struct hci_dev *hdev)

-- 
Git-157)


