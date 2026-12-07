Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658610;
	b=eNvw7ylQXMxd0RWueopYmolY+3oViexs9Tnnfa3AzuY2TSOdzP7AaMaG398I8pDb1r3V
	 o1DR4mRRxZ/dQpjeSN1HAofCDYZHLiCe5qh8/PxtV8D2aKwqxPaMciNmby4R+qPG78lrx
	 i0smOdSBtdKR99FkG+FlN4SH+LcyU252qkLD26Jhx2XPdIup6LfWjyqX7j4KXRHgnE3ET
	 Bnig9KVr5l93W7yv6tEVanTioKNavkIuyqaTs/hcgHSh6DODmRCvF0ej5GSZhZxQX5o5W
	 aYCGbSI9bb5ukPqb6QDspU3tP+nUJWh+IxI9N6Kdyl34idgckfz/EoBOhEXtqLmo6Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nIFhD+hDXov/wh7zqATloX+qYVAB9c8uSc0V7qqG6xw=;
	b=J1rCv+cmm9bAr3CXY+YUyDYdEzyZyVoX+YiiXhDfIBrlf3M700/XyXNp2ESN2TaEt+2M
	 oIQo4b4SFvG8qZYPJQJ4uI5jkM3GmeLEcNVss4tKKEFWkPqR/Fp0gViozEl166jc1qsuP
	 epfqkbIc2w1axAiAFmsHehT+XJDu8Axn1Om2HfR1ViG+k2tFRXf3Tu94VNuWochXoO6ud
	 N7Szx6ARyNPiiKdyenFgSfZgnhYAFv7V4wYWhzHcfMEWpkp54m0nCUfahjuq2Sf+tDMQ4
	 GSBzF9jejkzzzF52rRbii/+fOz1s1EzzllXeclcG0rF4aZDEicnxBP5RNg0BCzLZyWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUPOh1Rb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FC6606A31D;
	Mon,  7 Dec 2026 15:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUPOh1Rb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB191F00A10;
	Mon,  7 Dec 2026 15:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658610;
	bh=nIFhD+hDXov/wh7zqATloX+qYVAB9c8uSc0V7qqG6xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fUPOh1RbIDX7+Yjnbm1MNHYm+8Ez/1+MLArRDS6WQTnClGXWvqjSd6Yu2sA2MOnxi
	 kjIoPqd5yaYhvGOYfrScsHPo4PvpCluEBBpwHC7YzrWdsrlF/H0TqyXSS8IX6Q7IGf
	 nmNR/2ddOWZWZYiu2+g02keUhw/sqwzEKbF78s2WRmRNSsmZoJgOuTY5Mif2IhPaEI
	 KWMXeYdDqAL9IP+uyUsY3U5xSdWgkcx9dijldIpDbgeiKje1xVocgl0++qDXN4Fc1F
	 9H+15YUTm+rboibgaOWz4GL3geYQYCfKHSsP5AHLF6r9wUttIv5D3AKqWeTaLOk/Fu
	 DRDPqLTPhGxAQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sean Wang <sean.wang@mediatek.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chris Lu <chris.lu@mediatek.com>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH 08/10] Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
Date: Mon,  7 Dec 2026 15:48:29 +0000
Message-ID: <20261207154915.2417-9-lee@kernel.org>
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

btmtkuart_recv_event() dereferences hdr->evt (pointing into skb->data)
after passing skb to hci_recv_frame().  Once queued to the HCI core,
skb can be consumed and freed immediately on another CPU, resulting in a
use-after-free.

Save hdr->evt in a local variable before calling hci_recv_frame().

Fixes: 7237c4c9ec92 ("Bluetooth: mediatek: Add protocol support for MediaTek serial devices")
Closes: https://sashiko.dev/#/bug/linux-4e83c7db-4df9-4f07-bb5d-ef11814dd8f4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/bluetooth/btmtkuart.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btmtkuart.c b/drivers/bluetooth/btmtkuart.c
index 744a87acaadc..4166c62ce8a8 100644
--- a/drivers/bluetooth/btmtkuart.c
+++ b/drivers/bluetooth/btmtkuart.c
@@ -211,6 +211,7 @@ static int btmtkuart_recv_event(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct btmtkuart_dev *bdev = hci_get_drvdata(hdev);
 	struct hci_event_hdr *hdr = (void *)skb->data;
+	u8 evt = hdr->evt;
 	int err;
 
 	/* When someone waits for the WMT event, the skb is being cloned
@@ -228,7 +229,7 @@ static int btmtkuart_recv_event(struct hci_dev *hdev, struct sk_buff *skb)
 	if (err < 0)
 		goto err_free_skb;
 
-	if (hdr->evt == HCI_EV_WMT) {
+	if (evt == HCI_EV_WMT) {
 		test_and_clear_wake_up_bit(BTMTKUART_TX_WAIT_VND_EVT,
 				       &bdev->tx_state);
 	}
-- 
2.56.1.915.g69d5ec7298-goog

