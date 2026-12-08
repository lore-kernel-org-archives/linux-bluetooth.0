Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731049;
	b=RohrVSEMWTvZ7Q+I5U6QjdzThxwL4bx1tmeWKMDlI2E3qz2hHYYrXQbmE6kfhYE1Z6WM
	 6PkTwDcOBZFLP3eTIvMxBqgCx3FW7qpxcE/6yEGYjDA3m77iSGNS/PKSNHTqV2QOreEsB
	 AW8fU2eszUibpOUzjUGttBrTUSHyuyzVPrIUlrhbwukPQ06SRPuWnej1CtzOUDuZucLud
	 9THQErpxKlUgHR7Mc4hKlWYlNIZnXkoyCRfCKNQTvuWHTQ0v3soackgBpFVcp8AOAQPFS
	 meQFKR8qesJiADsnlX4mZfrkQmwI5R7EfnQGvm/Bti/mZmCxVaKzynZTl5xBVJFm0ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IVtZclwtR0YbjXnV/aoTuqY12oO/zebvh34y0n39uiM=;
	b=KCXTBC50l0ogUWpPsbL+4qhjrVd9XltYRx97REEq1uf2UGjQg+Zi0seqB6eWTvp08onb
	 XSdkCzqDkZMvXh4iMX2vmx0pH+us0Tlt3maMGgM9bfRfYxJbeHyVaItcFVrRcDnuitW/P
	 pmvWfWUw7f2Kkl6APbIwiT+JhnW6QsBH3KF1ZgLTiwaXMuFsjI3bT3ZIM9pyIvqsUmrOK
	 KrutF1sXhZyegRXWdtLCpoDLjXPKTKyqVPmOGya+GoN4Swq1CuJy4imCoMUhZcYfqyjYP
	 unR24v42qiTX7bxXfk5wg7kjuOQL08/Goc+UXMBkIpUWfoX//bLeP5kNYon5pPL+isg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jm/o2MYL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03DD606A31D;
	Tue,  8 Dec 2026 11:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jm/o2MYL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2B11F00A04;
	Tue,  8 Dec 2026 11:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731049;
	bh=IVtZclwtR0YbjXnV/aoTuqY12oO/zebvh34y0n39uiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jm/o2MYLHSs8pZElOGYCS3blq0ACwHrrkk+9Liu1Rj+mYIIK6SJiwArnGoPw07K5H
	 W5TmPA/WtpF03TfaBm1HpwEwa6QAPHhIYjLIlgfBtkWeQrOQzWmHVlgJyMpwh5TMWk
	 ex7UFl5ngc1FL44CiU2aHVr5cSDaYrcubSkpfhIYYFhUjB7GUUfYg2PsFK/khe2nM3
	 K9z5NB13wXPq7ILRVhHDGjxjG1y0EtdqTevhGPzvxLRgJGwI7bD8FDw71QlaMCxNeN
	 C8NVdC38Jj/UqW9h4g1/NfLXkmxDYvykZ6H6DwPmWDE17XBc+HZCivXS0v2IIrGrU1
	 LhFc/pzumXy5g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sean Wang <sean.wang@mediatek.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Arnaud Bonnet <abo@medichon.fr>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 6/8] Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
Date: Tue,  8 Dec 2026 11:55:57 +0000
Message-ID: <20261208115641.3436920-7-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/bluetooth/btmtkuart.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btmtkuart.c b/drivers/bluetooth/btmtkuart.c
index e1f6b5f42f0f..85c142748663 100644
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
2.56.1.987.g2ec0ab4260-goog

