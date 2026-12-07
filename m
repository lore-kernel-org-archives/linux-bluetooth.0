Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658597;
	b=D+7lUPKM+2zR0Kx9Su+v47FQfWe59zDU3J9x0qWWpCO1pSlOFqSMS6cUHmj5XwFYpN6p
	 3Cdlt3YoiwL1Z1/oFfjBXnxX3k1xyNeDKunv4fxNJLDFJtDTiTkJ3D8GtHfyBOGlq2bc9
	 MwfWDiOrRMTi7QJhBY3hOZflyVCegcsGkLNmx45P+jQNh/ZQYKWeJ9MqRP2nLXZQl7m4/
	 luxBx0DAgNXoeKn0m9pyYmut8uxFMXV0hq48EIQWUOOq2z3FucIbTLfk3NLav4sdvX5Ou
	 xezeMvFt6oq2d0G0iSHT2SMBdkCytiBcp8oCEIubO/DRu6LXrU0vwbiaI+wCDNW3BcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FkFKCYXfwW9GWxktzMZzCo+daXI1qZXWrJIROL+5z04=;
	b=OSi1qDNGvZQPGqCRKL3TZ/hvQ2e+xXX+umCU5t+Ac4BaLSStuW/Bq5yQWGNyIN6GojYf
	 Rbj1NGZL3DC5Nkb6KScgE7yhCkQnySg4UO9gas5KqEB817cqlOooeXmXfLJRw7wBu6r0x
	 VwsX7W4+tImkY5TTG3U1iCGKUvt3PYJ8pfqdWRnPYJpoDPt7DcjExsSvhlWtTuX5j8ZOM
	 4NYZ65PXigVCRFu0O8LLa5dkWtjFKjL+CfE004DIhGEpjthQBrXCzWgWhJeSkTK+/AReq
	 t1Z78CfN/HalFhP8Khm8mpoIWkWKkTTRwgclVFn152GebZ4Q1juRMou+W6jBX1S1o/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/FxsAPF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C22606A321;
	Mon,  7 Dec 2026 15:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/FxsAPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679401F0093B;
	Mon,  7 Dec 2026 15:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658596;
	bh=FkFKCYXfwW9GWxktzMZzCo+daXI1qZXWrJIROL+5z04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L/FxsAPFIhuY78naQDwTOzXOEIfXr+25+xgg9yuZPxTKcpJ+1yo3wepilZh8qU0US
	 7K1Vd2O3fVo5sXLb+N30UsFJPz2X5taTNUfcWWnf6VPoVxDl5ethIDA+UVwDcSkfGJ
	 SRUe7p28swtjalEE3G8caJbnObTKxHAtW7jRf3fq6kPgs/16xj6cmwY0wqAY5yFU1d
	 w4XPUA1sgmyT3ZIQ5ugliD/vFuSWuyEmWqAGLB8ytfHOL7ZpmkvcOirbGuiH+Ntwyc
	 Naq4sEbx7bfVPBF1Hy3miA7m6ov29jDfXrXGYTALbwItuZ1xnkaZpaktlCh8FmBB8V
	 QQCUwzmGvMj6g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Ho-Jeong An <tedd.an@intel.com>,
	Kiran K <kiran.k@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
Date: Mon,  7 Dec 2026 15:48:27 +0000
Message-ID: <20261207154915.2417-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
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

btintel_pcie_msix_tx_handle() and btintel_pcie_msix_rx_handle() read
cr_hia and cr_tia from DMA-coherent device memory and validate only
cr_hia against the queue count.  A corrupt or malicious device can set
cr_tia >= count, causing an out-of-bounds access into txq->urbd0s or
rxq->urbd1s on the first iteration of the ring loop.

Read cr_hia and cr_tia with READ_ONCE() and bounds-check cr_tia as well
as cr_hia before indexing the ring arrays.

Fixes: c2b636b3f788 ("Bluetooth: btintel_pcie: Add support for PCIe transport")
Closes: https://sashiko.dev/#/bug/linux-d1b8e3bb-a1f7-4aa8-9b4c-7b65b802ea12
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/bluetooth/btintel_pcie.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index ab24c3c75f1b..8b1796214146 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -2735,16 +2735,17 @@ static void btintel_pcie_msix_tx_handle(struct btintel_pcie_data *data)
 	struct txq *txq;
 	struct urbd0 *urbd0;
 
-	cr_tia = data->ia.cr_tia[BTINTEL_PCIE_TXQ_NUM];
-	cr_hia = data->ia.cr_hia[BTINTEL_PCIE_TXQ_NUM];
+	cr_tia = READ_ONCE(data->ia.cr_tia[BTINTEL_PCIE_TXQ_NUM]);
+	cr_hia = READ_ONCE(data->ia.cr_hia[BTINTEL_PCIE_TXQ_NUM]);
 
 	if (cr_tia == cr_hia)
 		return;
 
 	txq = &data->txq;
 
-	if (cr_hia >= txq->count) {
-		bt_dev_err(data->hdev, "TXQ: invalid cr_hia %u", cr_hia);
+	if (cr_hia >= txq->count || cr_tia >= txq->count) {
+		bt_dev_err(data->hdev, "TXQ: invalid cr_hia %u cr_tia %u",
+			   cr_hia, cr_tia);
 		return;
 	}
 
@@ -3460,8 +3461,8 @@ static void btintel_pcie_msix_rx_handle(struct btintel_pcie_data *data)
 	int ret;
 	struct hci_dev *hdev = data->hdev;
 
-	cr_hia = data->ia.cr_hia[BTINTEL_PCIE_RXQ_NUM];
-	cr_tia = data->ia.cr_tia[BTINTEL_PCIE_RXQ_NUM];
+	cr_hia = READ_ONCE(data->ia.cr_hia[BTINTEL_PCIE_RXQ_NUM]);
+	cr_tia = READ_ONCE(data->ia.cr_tia[BTINTEL_PCIE_RXQ_NUM]);
 
 	bt_dev_dbg(hdev, "RXQ: cr_hia: %u  cr_tia: %u", cr_hia, cr_tia);
 
@@ -3471,8 +3472,9 @@ static void btintel_pcie_msix_rx_handle(struct btintel_pcie_data *data)
 
 	rxq = &data->rxq;
 
-	if (cr_hia >= rxq->count) {
-		bt_dev_err(hdev, "RXQ: invalid cr_hia %u", cr_hia);
+	if (cr_hia >= rxq->count || cr_tia >= rxq->count) {
+		bt_dev_err(hdev, "RXQ: invalid cr_hia %u cr_tia %u",
+			   cr_hia, cr_tia);
 		return;
 	}
 
-- 
2.56.1.915.g69d5ec7298-goog

