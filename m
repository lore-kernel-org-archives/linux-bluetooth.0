Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797118830;
	b=dwk7ayBc5TNc4t6YTRXS0TOfois30A8q7RIevSMVjHjn+mKuygA6bhnuvvCLVQ1E7HxX
	 HQPj//8rIBulT6AtVacun5ZNXKNr6NMFcwDytI7h+I+EckIPkvkRoDdTDiOUQFJN9a0bg
	 hI0itk6wrluZI8X4rzYKxpnQTXWfhIy2H0vajTDjGMBtnTw00QPVDLLpLnbJePgV64D7P
	 EuMrrNmg78TVPmPJIv2hr7WINsatrgvR2IKwhYhskzKfuvqLyJPCyw7Tsgaa1AuwKxQrD
	 vvKZEmRsZ1f56quWXlcTWkhcHDeH70XmkdWo6a2lo06BTiYcxX98w+itlnnG/kx19/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118830;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h+Kliem4dB/CWZuqgkZclXsLl3mWukem3k8e3gkOT0U=;
	b=XMr59nH6H5iLS/u9Ed6O2/B7sSSugOs8XRSBjwj9h8o2Xg1MSnTrOs+hH12J0rOlbNoo
	 eTIJKyXWbziKm8RFp/sl0wGeMFkQHM80fHMAennQ7w5WgfLxdyf3xK9at1oX/NObJN/q4
	 3m0sOZbxO2w3aZtVED5uGTywPVXMRSl4bUb+bVUGZn3mhkJb4BHLLfk7GI2kRFmNOrhYz
	 NCeHzx4R8Bo+siBsi7uDci6C39l4oppL2wSl6VBPi1r5CuPOeyaVra0SBJiZbNpqK9knD
	 SINffKWVFXjwV1fgYCEFnknEI2dzTFIKI1LqCvg/yNSZtV+7t9oCUIUpcgwCR6ll6Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkqktzUI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9C5606A31A;
	Sat, 12 Dec 2026 23:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkqktzUI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797118829;
	b=Mtds0A3kHzLl93c7OXx+97h71L72WjZid8LXpFmw6YEQ7rLxUGbDj+k/91Kxn7DUoXSm
	 N/u4M/51Ovq4X/NsQxc738na8FT68GHwnrVMj5qDtDZcuqGjgUf5HfIFdCxLkA3xx5MNZ
	 m4WKL3psSlN3R4k+BdJM38iLZ6yxcIGOjAAgyvndL6zp1pOV0uAo40kP7IpW02Vn5q6VZ
	 Dnbz6R7m0hgbzv4qM01t0LOyvAe2yM7z0sRO1QW2d42Nx8HH03A0hUlYArwqO45pcLqFu
	 TIkHi4QQ8/3xeISnLE5M+e/3XR+gBnh+B5BbjL5lADuwioXspe+FOQ5zpmSm4XI5+Sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797118829;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h+Kliem4dB/CWZuqgkZclXsLl3mWukem3k8e3gkOT0U=;
	b=ZlAeqQr+U3S7zbYJ6loBMY/B7+8SlpEe45NkkqLmWm3trznlzC3uiJtxjjHQvXjs660Y
	 2Og9UmzWAAV4PWbo1BazVR3iEVJX5GEajmfB4Cdo/wYC4ofVyEtH330TkOPUMNL9F13Gf
	 47E/F/1ORK61/ZzEN5lb6yCi6+UaRA30vt0fu4/TGF5Rqpnr02XSpXBVe8y7xoULcscvk
	 Q5pcmJmXgSf32DzbgT6ZuUzbasQTuj10oLTFvV7u9B82FSZKWWVdYwczQJVAO2AmwXRZJ
	 S5tljamNZfZB+vARF3eNe9rMC3zkUVsPUtjp9ciQ2XFdL1arXPIZFxrG8aIkTMd7Sig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D8F01F00936;
	Sat, 12 Dec 2026 23:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797118829;
	bh=h+Kliem4dB/CWZuqgkZclXsLl3mWukem3k8e3gkOT0U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XkqktzUIbqBSGVPPVj/idEHVvSyUkTzetOVGwRStz/yMGSgVXqpQYKuQcLKg71auN
	 AMGOoFfFIjneJXGSQyGQImywRfud+R07xsTNDhAFhKzpuLqsWOLxJjdsiKRBWzbphC
	 YzQelgJAotHnKWYYOwMlBqg0z58/7qrg9nc+t8UlBEBBY9KT4xfC8eXejFImUjsgf4
	 1HboM/mcyVmKJ7p4j5UbXI5oGTJvTmH4RjttOpIa3n0Eg21QehwPUKddAtGIiQ7+vP
	 2UlwaZyShMgdJfYRu9T3U2x1pgq2J6tqzNf5Vs0xcf0j8nA/8hlay/yIOmz3a0Zak9
	 wYIYOs9sXdM4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 635915312D;
	Sat, 12 Dec 2026 23:40:28 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sun, 13 Dec 2026 00:39:58 +0100
Subject: [PATCH] Bluetooth: btusb: Clear BTUSB_ISOC_RUNNING before killing
 ISOC URBs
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
Message-Id: <20261213-btusb-isoc-running-order-v1-1-e81ac0da25df@yandex.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ7CMAxA0atUnrGEjQqUqyAGkppiBgfZDUKqe
 ncCjG/4f4EQVwk4dQu4vDS0WANtOsj3q02COjYDb3lPTDtMc42EGiWjVzO1CYuP4sh0OCbq+4E
 GhpY/XW76/q3Pl7+jpofk+fuDdf0A1WlCV3wAAAA=
X-Change-ID: 20261213-btusb-isoc-running-order-2178b1559192
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797118827; l=2023;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=Kzy2zRd0TlFvZvFgelE+rtfviFtZ+W+IaTcA2WkAlwM=;
 b=Qb/X2Jrk17Dxop8V7jJwag3H4c2FwDugI5vSCWx1KifxKl4fZo8RZufTa10GaxLmQ0xJOvp/l
 70Sn72GMAFgC+cycF1cusfV5AtwglhZ0wgd6LrqrXsGScc+Gd1uYqcj
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

In btusb_work(), when the last SCO connection closes (data->sco_num == 0),
usb_kill_anchored_urbs(&data->isoc_anchor) is currently called before
clearing BTUSB_ISOC_RUNNING.

If an ISOC URB completes normally (urb->status == 0) on another CPU around
the same time, it is unanchored during giveback, so
usb_kill_anchored_urbs() can return while btusb_isoc_complete() still sees
BTUSB_ISOC_RUNNING set and re-anchors and resubmits the URB right before
__set_isoc_interface(hdev, 0) and usb_autopm_put_interface().

Match btusb_switch_alt_setting() and btusb_close() by clearing
BTUSB_ISOC_RUNNING before calling usb_kill_anchored_urbs(), and also free
any partially reassembled SCO fragment left in data->sco_skb once the ISOC
URBs are stopped.

Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 drivers/bluetooth/btusb_main.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e3c..88e1f45bc 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -2657,9 +2657,19 @@ static void btusb_work(struct work_struct *work)
 		if (btusb_switch_alt_setting(hdev, new_alts) < 0)
 			bt_dev_err(hdev, "set USB alt:(%d) failed!", new_alts);
 	} else {
+		unsigned long flags;
+		bool isoc_running;
+
+		isoc_running = test_and_clear_bit(BTUSB_ISOC_RUNNING,
+						  &data->flags);
 		usb_kill_anchored_urbs(&data->isoc_anchor);
 
-		if (test_and_clear_bit(BTUSB_ISOC_RUNNING, &data->flags))
+		spin_lock_irqsave(&data->rxlock, flags);
+		dev_kfree_skb_irq(data->sco_skb);
+		data->sco_skb = NULL;
+		spin_unlock_irqrestore(&data->rxlock, flags);
+
+		if (isoc_running)
 			__set_isoc_interface(hdev, 0);
 
 		if (test_and_clear_bit(BTUSB_DID_ISO_RESUME, &data->flags))

---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261213-btusb-isoc-running-order-2178b1559192

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


