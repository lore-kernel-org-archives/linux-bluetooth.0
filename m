Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731034;
	b=2JoQxsNFoufcYdsfacAU95lQ1ANgv/g/SbPXlhF0j0NvplT5k+aLJ7tnCtqOvH7XdhH4
	 rmorMo8Euthm8X0qivDL7F+1ohhm1LfQl5Oe+LgvOPmFdmAdvUhNc0b3nxk+VOS1KXGxe
	 Y0ZUSgqOmibk8x7vFsfEEnLeMKG9RsgSLEC0xqDnoIPhPOOdri6TYkhDB+A8MMkI76YQX
	 Kwvm4nOF+AAww2tEmKqc/ablgNh9u8V1xMx7N9+PkNgFKYvjmJw3p0V5AsuwGzFECim1S
	 0YYo6OQPgBZ/ptVRVs0huSi2kR7Qey9rog4q00p4TFLExJ9MSPmZ+c3DuIo6H1qQc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0eBTkgULcbJGjPmRdKJVfUhxOiwuVH8aGZr4Ro2g8gg=;
	b=klsoDDXNS1b8mDeVqpyZVZgxy5bEZ7nCeCgxJxAG94ON+s0hmJeHWMUPwK0fUqdFxxCV
	 +rSfZ2MzvtRI/xrR6uj/KcD9wL3DUYG8Pe8McjYJR+8nCysa5rHiDq+5t+fNyWSkZEVeN
	 s27NBF7TSNfiULlVni4lJG8HueT3LYcGGAmmDznEfUQBvEabtIzEHU7Bv1klDwwdTlnRf
	 94/+6bF4tkIB5uZqQsKBdTY8/HjXBmLBIhDpMqePJh2FCIZSLkv2MYkw45wwuZIQqQvQA
	 R9KQV8fv4JVXe5zYKxwXmXlSkvfqYfx/UhJo+Cckkc3unKNlEQ6LX9jWoMhxGSoiJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoeBaKUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF722606A33F;
	Tue,  8 Dec 2026 11:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoeBaKUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03B311F0092B;
	Tue,  8 Dec 2026 11:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731034;
	bh=0eBTkgULcbJGjPmRdKJVfUhxOiwuVH8aGZr4Ro2g8gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YoeBaKUOKSgtnD6ES5lKaNupTAlMUEv9tQiPdYlDkHTDHLy0rXQBpa5XQ8/on+/pe
	 nZv75y44QAO7e0HFdaCa0ydP9k0zAngKtO5fIQykUI6JUrUdEuqrwnQqnwIDNowsVf
	 Wn+OBX50L/sNZ2Ov6Ua02pu3jk1RwvbafrehwgTwDWmm89qhkeFRJ6UlGQqt1JrRQm
	 rarWb34sODONBp2fl8esVNOOVyEUWqVPPUlw9UjSOA5uH5RKhXiTiZMkOfAfeTp0Ag
	 DWlap3+gvNWc+YL9eWqI2Eh/sxoWvzAOW+ng6cJB7pbb/jWfJtVmLWzPLz4olmttt1
	 /ufCYHyRhy77g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Ho-Jeong An <tedd.an@intel.com>,
	Kiran K <kiran.k@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/8] Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
Date: Tue,  8 Dec 2026 11:55:55 +0000
Message-ID: <20261208115641.3436920-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208115641.3436920-1-lee@kernel.org>
References: <20261208115641.3436920-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/bluetooth/btintel_pcie.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 8e907ec629d8..b157435d3e0b 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -2743,16 +2743,17 @@ static void btintel_pcie_msix_tx_handle(struct btintel_pcie_data *data)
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
 
@@ -3468,8 +3469,8 @@ static void btintel_pcie_msix_rx_handle(struct btintel_pcie_data *data)
 	int ret;
 	struct hci_dev *hdev = data->hdev;
 
-	cr_hia = data->ia.cr_hia[BTINTEL_PCIE_RXQ_NUM];
-	cr_tia = data->ia.cr_tia[BTINTEL_PCIE_RXQ_NUM];
+	cr_hia = READ_ONCE(data->ia.cr_hia[BTINTEL_PCIE_RXQ_NUM]);
+	cr_tia = READ_ONCE(data->ia.cr_tia[BTINTEL_PCIE_RXQ_NUM]);
 
 	bt_dev_dbg(hdev, "RXQ: cr_hia: %u  cr_tia: %u", cr_hia, cr_tia);
 
@@ -3479,8 +3480,9 @@ static void btintel_pcie_msix_rx_handle(struct btintel_pcie_data *data)
 
 	rxq = &data->rxq;
 
-	if (cr_hia >= rxq->count) {
-		bt_dev_err(hdev, "RXQ: invalid cr_hia %u", cr_hia);
+	if (cr_hia >= rxq->count || cr_tia >= rxq->count) {
+		bt_dev_err(hdev, "RXQ: invalid cr_hia %u cr_tia %u",
+			   cr_hia, cr_tia);
 		return;
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

