Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658616;
	b=cgLiqicY+hR27+sipPqOl0BKfT7Lf0QjYynV1qRa9d2SPUFPnv79raCVSPc+ZNrSBFr/
	 iWOcQpDrMBpEAW2UWA75e3gzpA+nv5kGebUPBT3++P9mJLdNUxvbDt+6oZsv5K5p5EfT/
	 kDgyI0t73CAUpU1xPJedDxSFt8uh7aQbFUpboqseFDPFbxYkxtALRUqSZQLWiztSQHpV6
	 Ll/hgGzD5nwXZnKJBZM6lkOilZ/bCWescpYQDEQain0NbTD78WGZzyfNCKdYsxfMb3CFk
	 sDogVjk48vDo03dP43XyRaMTRZVEL7F4u76lAkeYg9d3CWUbb+Xuu1uC0hRStlBL84w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V+qpkaxy+h8eVolOiJ1gC5VVq76RYzbYv4CI73qhvxE=;
	b=wecqGJR1/jMCZdMHh+c+PWoovFJnMEn2Z0iJApDyPuXnkX2WH5RfTakjLvnHGq044lty
	 KpoYlQIwbnJ0i+Rhvgfr3JPYRqGsuoRIkuPFeg2i76yrYO5xXdta6rhOY22UjPyYdcC98
	 k9vzuIHSashjH1lFld6MIIt6Qt/4GxrUGgbVJtsQ3hCvwDmA6oKC6SY3ABYHs5JqtiIts
	 8pLDidjllQW2+dpvkn6Os5scj5woGDGjIDPIlr+ocMMpO/bla3GgcYmfhz0TLQ6M69Y+V
	 v9UOc625B2KMRCSrCyVFugwBR4GKf3S9NJHxkpcnKEFKtUTCJnTX+gHQkrSYGPClwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IG/0nS1s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B556606A31D;
	Mon,  7 Dec 2026 15:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IG/0nS1s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC6131F00A07;
	Mon,  7 Dec 2026 15:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658616;
	bh=V+qpkaxy+h8eVolOiJ1gC5VVq76RYzbYv4CI73qhvxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IG/0nS1sDQDMtLFuvLcVZIBl35L27QUFQvHI0njZUqNeahDVIIDsg3fL9H7nISmaF
	 uZ7LUgTEomGapjAlX0GFZE2MIwvgDlv/r9Jcj6UetaBKnwNXl3KvClIR1ZC4XtIuQY
	 +5oA5J1afvINpemPwPnf30nxyISh4x/eziAjRF2mJYdyR0vO0y2Cm/21uIO4n6o+v6
	 OgjdTkxbSJ1a1kFg0VPgnLL7HSo+M9O+N+cL/5C8g3lbrHyT3nXGfDxUfitfZymwMY
	 HVCYFp1QJcJQivT2Jwmbj03oHSntlF5Dlmk9anh127Ghon4qh64xOo7BKm9htoPIgQ
	 Vc4jKSlzqpZ+A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>,
	Hans de Goede <hansg@kernel.org>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()
Date: Mon,  7 Dec 2026 15:48:30 +0000
Message-ID: <20261207154915.2417-10-lee@kernel.org>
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

bcm_device_exists() is used to verify whether a cached bcm_device
pointer is still present on bcm_device_list after platform or ACPI
unbinding.  However, with CONFIG_PM enabled, it dereferences device->hu
before scanning the list, causing a use-after-free whenever the
underlying bcm_device has already been removed and freed.

Pass the live struct hci_uart pointer into bcm_device_exists() and check
hu->serdev directly without dereferencing the untrusted device pointer.

Fixes: 8a92056837fd ("Bluetooth: hci_bcm: Add (runtime)pm support to the serdev driver")
Closes: https://sashiko.dev/#/bug/linux-047cc845-677e-473e-b1b6-9fc628888239
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/bluetooth/hci_bcm.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/bluetooth/hci_bcm.c b/drivers/bluetooth/hci_bcm.c
index 1f62a8c2fb38..bd523eaa8053 100644
--- a/drivers/bluetooth/hci_bcm.c
+++ b/drivers/bluetooth/hci_bcm.c
@@ -226,13 +226,16 @@ static int bcm_set_baudrate(struct hci_uart *hu, unsigned int speed)
 }
 
 /* bcm_device_exists should be protected by bcm_device_lock */
-static bool bcm_device_exists(struct bcm_device *device)
+static bool bcm_device_exists(struct hci_uart *hu, struct bcm_device *device)
 {
 	struct list_head *p;
 
+	if (!device)
+		return false;
+
 #ifdef CONFIG_PM
 	/* Devices using serdev always exist */
-	if (device && device->hu && device->hu->serdev)
+	if (hu && hu->serdev)
 		return true;
 #endif
 
@@ -331,13 +334,14 @@ static irqreturn_t bcm_host_wake(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-static int bcm_request_irq(struct bcm_data *bcm)
+static int bcm_request_irq(struct hci_uart *hu)
 {
+	struct bcm_data *bcm = hu->priv;
 	struct bcm_device *bdev = bcm->dev;
 	int err;
 
 	mutex_lock(&bcm_device_lock);
-	if (!bcm_device_exists(bdev)) {
+	if (!bcm_device_exists(hu, bdev)) {
 		err = -ENODEV;
 		goto unlock;
 	}
@@ -410,7 +414,7 @@ static int bcm_setup_sleep(struct hci_uart *hu)
 	return 0;
 }
 #else
-static inline int bcm_request_irq(struct bcm_data *bcm) { return 0; }
+static inline int bcm_request_irq(struct hci_uart *hu) { return 0; }
 static inline int bcm_setup_sleep(struct hci_uart *hu) { return 0; }
 #endif
 
@@ -536,7 +540,7 @@ static int bcm_close(struct hci_uart *hu)
 
 	if (hu->serdev) {
 		bdev = serdev_device_get_drvdata(hu->serdev);
-	} else if (bcm_device_exists(bcm->dev)) {
+	} else if (bcm_device_exists(hu, bcm->dev)) {
 		bdev = bcm->dev;
 #ifdef CONFIG_PM
 		bdev->hu = NULL;
@@ -654,7 +658,7 @@ static int bcm_setup(struct hci_uart *hu)
 	if (hci_test_quirk(hu->hdev, HCI_QUIRK_INVALID_BDADDR))
 		hci_set_quirk(hu->hdev, HCI_QUIRK_USE_BDADDR_PROPERTY);
 
-	if (!bcm_request_irq(bcm))
+	if (!bcm_request_irq(hu))
 		err = bcm_setup_sleep(hu);
 
 	return err;
@@ -716,7 +720,7 @@ static int bcm_recv(struct hci_uart *hu, const void *data, int count)
 	} else if (!bcm->rx_skb) {
 		/* Delay auto-suspend when receiving completed packet */
 		mutex_lock(&bcm_device_lock);
-		if (bcm->dev && bcm_device_exists(bcm->dev)) {
+		if (bcm_device_exists(hu, bcm->dev)) {
 			pm_runtime_get(bcm->dev->dev);
 			pm_runtime_put_autosuspend(bcm->dev->dev);
 		}
@@ -747,7 +751,7 @@ static struct sk_buff *bcm_dequeue(struct hci_uart *hu)
 
 	mutex_lock(&bcm_device_lock);
 
-	if (bcm_device_exists(bcm->dev)) {
+	if (bcm_device_exists(hu, bcm->dev)) {
 		bdev = bcm->dev;
 		pm_runtime_get_sync(bdev->dev);
 		/* Shall be resumed here */
-- 
2.56.1.915.g69d5ec7298-goog

