Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731056;
	b=b1HXQNotQFcFXkSIqHz1jH7io5m2toypvKIJP0x9wN7LDb0DOxTZxizFuJI8ym+2AfZv
	 QdLuj/LG2qUJZGUe2RXF7eIY3211mOqBcKiCoZPhtqvm1cmxKR06fMGeTqGcJYHiS17Yf
	 18w5G56s24ZzlQIy+iBI6M4tA220gTRxdgKYBwhrSEv0U/d1yammeq2UoQRSeDzpis3yj
	 G2z/K5duzD32do6jeWyfUWr8ksa1142PQPuhsF/3B60jLj6RpThAdWus4nB66F/J/p1yz
	 p2gDItFA66Pe2qFof7kHsHNfA7AAY0HQGbi7HP2Uu2BpDUI8kDalj2Kg3k/ZsiDvk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zuAo+1w7ajN4Q4GLkt3qk8lAvRDCZRik+5htADtL8ZE=;
	b=gVQCEyXzqcDmbg7ezLnbQHSHVfgmbbqJNqrqtWFb5fWyLygyp0U/2ZABNcgs/iGVi65Q
	 TZuBFp5GMbk7PYdGj3EfcNVJACTIZ3/5IfVsJHuZ4+jGY5rfcjYy9eug3lfMlwwdwHs1z
	 ZleeMjHAGm+P5pHJZBXlw6Wjq9DA8t8y5z+B/oNo872tey3QD8bPenWPmWj47Cx1KDdJ6
	 VTJs3HCECKKOWcEB4zsLMH4hKe0m19W43tFzdZlFWFr/SBlvx0Q1n0CHEZR92MKtDjDhp
	 eIaARu2HafpsL8XyFP7bUhLTAA532Ve+IcNtMWK7wioafgbyjm0YrAibUlLjKumizTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cw9Vq0jO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2DD606A32F;
	Tue,  8 Dec 2026 11:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cw9Vq0jO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAABB1F00A11;
	Tue,  8 Dec 2026 11:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731056;
	bh=zuAo+1w7ajN4Q4GLkt3qk8lAvRDCZRik+5htADtL8ZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cw9Vq0jOwZ5jt40cdRgb4sWYhtP3b/xVvQf/7SXxeg5MZctbFDHJGQQi3jbZpbwRu
	 Iq5lXKZ4E1zqECE3r6rDJ3z5hqo3pJ26irpxjjgp+f/lpISXf0Ss2mRYokUkHVSLPB
	 8GOBmQT06PyhNbB229iQgYmBMWyOZ3W0rDRjVbI+Y+fBzOjpWVc5lqDD+kwvUUXrqW
	 GPmJip6wLoHr7GJjwUDxf92hVgrP0rvs7hh8UvHvHFXfXyUggPBApUdRJSTpAsAW/8
	 GPlucDh2HU/BjS6Ab+ldVOIM9CVV7SAahI7snQHiPnnoRSZ51yB8T560X1hcRglhQn
	 rlaFkk5tsWBPA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>,
	Hans de Goede <hansg@kernel.org>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: [PATCH v2 7/8] Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()
Date: Tue,  8 Dec 2026 11:55:58 +0000
Message-ID: <20261208115641.3436920-8-lee@kernel.org>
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
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Hans de Goede

 drivers/bluetooth/hci_bcm.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/bluetooth/hci_bcm.c b/drivers/bluetooth/hci_bcm.c
index 161bcb435476..39525ecff09f 100644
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
2.56.1.987.g2ec0ab4260-goog

