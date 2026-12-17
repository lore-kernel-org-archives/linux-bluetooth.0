Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493520;
	b=s3C+1n2uNFlcXPQ/FJ6eJkiJdwnlyQQEYR6uMY1YKH8Pf8+a3rauSUHQL9A6lL2J/2DS
	 RYGZwpAo4XqBRvEQ5xt8g16E9wmBsdAFI8/MNuvSMnR2G0TMSC6WdIfvnu3zCiEX7xqD2
	 1s4V82BZJ/P19ewAVOu397fIAi+i0lbHROPqm9p9iL8EpLPJ2LemFZedDZ8dTNPuZOfF/
	 V2mo/qP5EyyUl6g3Iez98Ji37c8YO4yBXnvO9idVe4QCy0+x+m5ZveZlKdCVXYE0vWLRk
	 WAhZtw8vFH1a2kh1EfD/ooT39xwlJMjkR3sWTUI2SxKjmYbZpE7ZSDR9F30qYxiwI4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493520;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fbuAwG8NU8sMni+Dx4d6Rol0v4Ymk0XuK8JUE1pciqk=;
	b=ccO8gtFj84noNd1rRkqvW57P/j/S1Za4YSIFeKqwuDkZIKo8MzApO5rZDT61I4O1mB4w
	 bNn+YfydehweKkJ9jJUxRdaFJDfc0Z4IFN6iULjmJxljXglQ8w9RpipTCu732hOiZOq8B
	 J4YgSb1XJxNJGP4YDjtUqAQi/+Lp8YznrYM+FimpID8gumaDg0AdLC3cQoWf/EfHYy0Rv
	 76uYf340EOWJnVUlYgdORcuGDsE54GcmWBEkGOpJpnYj2MrrkzTEANcbDAB8CkZlCCPhv
	 b/meKY1aufwHO3e2HOjma/v9M6k8IL7DN1pARgqJzT67jB/MOIRgxRcu1N2hHs+i0Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCcFxRvd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3F9606A684
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 07:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCcFxRvd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797493519;
	b=k1tQF0Wc4+D0cjPFUMx6ePaMw1r9r91CBfOry66an0aV63YzCsqoaYPvp3NITas8dEXe
	 u0Zp22pY11YBx8pFLugGq9XX6kxjDI4V2385NgO3vX8aZAvDdzZo3nx7RvyGQIWOewfgJ
	 faegPB6xCYJEzDAPdUzFJLSMMP+HmVIMPlSPze22cUeeSA12Gh4H82L8fUmX3BbKhTq2o
	 ls7/RU5XVMEZs0AwkuLuWBPVLtvACl8kQ6p0EEqkrbd7nGvePQAgZAqtaQxFF0z7fO6jP
	 ZIh4JhSwl1jLErVtPqjT9oETLXONXdNA1n+8xxBiUHKawSZfCS1XHqaBDM+uxfnmaYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493519;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fbuAwG8NU8sMni+Dx4d6Rol0v4Ymk0XuK8JUE1pciqk=;
	b=ZYPVSTaagd5I1XSFz+uNqeTvp18SBhI/H4J/sOAjVz+hD0yU6u9nuUaQ5Ik0Zi1KipWE
	 BmXtz3jUe9Q3A0LrbNwR60ZpwHUNLinPAxQ2qu1rEXYNI1sPH2mHEP+13vDtBJHFuJ/+p
	 4Z0z24i+YSX919BAA1mJT6wh3+H3wBBfAy0Wy+kX5YLgprI4FDxNIEcBZyGvWL9xHtSlF
	 ToWm+EK/WK7BDm49OXuPdxm1J9epiZHIBaXoDxdDGVeFcXA39Fq0fZwTsEypKsz6HfN89
	 s/GYo9zTUEIMrcCgbulmvsaLZfeIL887SUD05a4b8nD3NXJqTrXzKH5NTODb1Om61OQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FDF31F01565;
	Thu, 17 Dec 2026 07:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493519;
	bh=fbuAwG8NU8sMni+Dx4d6Rol0v4Ymk0XuK8JUE1pciqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=cCcFxRvdzd0+/g/4LlfOUF4FGRTc+0bhZWLAlBIvnziLOSGlzWAdcW/36GXm+OSGl
	 5alMMfxHRhgKsWxLG4Ub8C1VvwOH/YHR/9h7akHPvg06OJxav7t5W5SlPqNdM3/Rj7
	 I9cm5m/o8YHWneav9V/62yv1iyx1CVoBo2M858T2m3GJvjjA/VXtmFz5qCuqIuBxbN
	 OtpB8sBTYSpoSj4pTL7OLoUp9YVphUzuRNY5i06aRyQGYORpZAI/iadk+ZQYVo7p6a
	 XAN1MgsjhynZLJzjW6p0krhomvsxPsFvxrUZbfTO9ODYudsV3+N4CtOYlrK6cWgCSV
	 K5cWXn3hUQBHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C338154B01;
	Thu, 17 Dec 2026 07:45:18 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, 
 Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH 1/2] Bluetooth: btintel_pcie: Enforce 32-bit DMA and add RX
 barriers
Date: Thu, 17 Dec 2026 15:45:18 +0800
Message-Id: <20261217-btintel-pcie-ptl-1-1797493497@gmail.com>
In-Reply-To: <20261217-btintel-pcie-ptl-0-1797493497@gmail.com>
References: <20261217-btintel-pcie-ptl-0-1797493497@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493518; l=1915;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=WefQwQfMSFFRmqes6Kr0d+7MPJIDNBoLOl2v+uAIyaw=;
 b=1tvqd7S8Uj9it63t50jfBWD4M1ZCl/h+leDTL6lo5Oh6qhAofElwutEnflrTw/utxlzpuXrtF
 DnOMcYyWsXSD8wDhz8LLa5aNBSpy6HeqBObxMPDcgVOX2ejTF4oZ4NV
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com
Content-Transfer-Encoding: 7bit

From: Qianyou Wu <qianywu@gmail.com>

On Panther Lake CNVi Bluetooth (8086:e476) running under Intel VT-d
with MGAW = 42, enabling 64-bit DMA hands >32-bit IOVAs to the
controller, triggering thousands of DMAR faults on radio power cycles:

  DMAR: [DMA Write NO_PASID] Request device [0000:00:14.7]
        fault addr 0xd500ee910000 [fault reason 0x04] Access beyond MGAW

Enforce a 32-bit DMA mask in btintel_pcie_config_pcie(), and insert
dma_wmb() barriers between writing the FRBD descriptor, updating the RX
index array tr_hia, and ringing the RX doorbell register in
btintel_pcie_submit_rx(). Tested on Panther Lake 8086:e476 with zero
DMAR faults across repeated radio cycles.

Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/bluetooth/btintel_pcie.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 2ed0cf4..95a3e3e 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -796,9 +796,11 @@ static int btintel_pcie_submit_rx(struct btintel_pcie_data *data)
 	 * buffer
 	 */
 	btintel_pcie_prepare_rx(rxq, frbd_index);
+	dma_wmb();
 
 	frbd_index = (frbd_index + 1) % rxq->count;
 	data->ia.tr_hia[BTINTEL_PCIE_RXQ_NUM] = frbd_index;
+	dma_wmb();
 	ipc_print_ia_ring(data->hdev, &data->ia, BTINTEL_PCIE_RXQ_NUM);
 
 	/* Set the doorbell to notify the device */
@@ -3869,12 +3871,9 @@ static int btintel_pcie_config_pcie(struct pci_dev *pdev,
 
 	pci_set_master(pdev);
 
-	err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
-	if (err) {
-		err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
-		if (err)
-			return err;
-	}
+	err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
+	if (err)
+		return err;
 
 	data->base_addr = pcim_iomap_region(pdev, 0, KBUILD_MODNAME);
 	if (IS_ERR(data->base_addr))
-- 
2.56.1



