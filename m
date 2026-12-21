Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854819;
	b=4tpQtyCUUK8AGgwLYaJM5Zef7WAbAJXEPWUIx7WS7P/s2z+6PPDjQMcuNq4sgYjunj8Q
	 oUd/Oz6QV9chmnkPOZV7XyqqI5Wby49SnYGLUhkOTPvlad9piifbvviGirj/h8VSKsQwc
	 inFdXm4dA/8JnNzQalHXUSvOhBTUeV2R4/pImRckvS6bnen8iyaPh1mbSEgH43drgIRJZ
	 8ghnl98DbWDj4SvK8xeYDBdI0db3WBmLYnq7ZVAmri3z5+B0N8uxhE/uKf2oWGStELHsh
	 L/2mTQZ7QdeT5MsnvovlTO7vo3vXTw2XbeDPx82ktpukevqhJGacW138k2Q89HqfHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
	b=uGML7dKSz+rPSyU962AnUSNWVSZegYjDAUaspJgSc9eGsIRF8ImhwL/MQAbwXiHdjxwE
	 g9Y/EmJwqeRZus5u0O0NmUzCAzzFJ8BKUVVbHamwKiXDjLRBJssaGXxxEzEFZANTEl0XI
	 6rnsk1ucodlEoDNem9xi8j7N4mIdfPVCXpAaYGGz9jcBODsPU6Q0OZUIbU/5BcTIVN2MM
	 ImoaOP7BaURx+S5VQSdk96nsIYVLzPdrK8FbiW0JmCkPypqiZQgdua0Tmz4HU4st2GGIr
	 hbxjem1hnHWqcsLjvsXJmwbtOUgZw9WHdEMrfYlHtl9xCcwKIUJ5ySUf0n+/TV1RUew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=B5pEHDzu;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01A2606A33E
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 12:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01A2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=B5pEHDzu
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3885197c88.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 04:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797854818; x=1798459618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=B5pEHDzuQNULcB0qvZmYcl3etZAaA93jDmvOlj/7wxuMZYbYzxo35h7byFV+QhPD6u
         x+MNMbCfUTQqLn0AkSNIzeWqV7eoHuRi+9rAiUa5CfnEXr7fY2FYzHoKNOofY5ql66ao
         axc/NAAe9z4OLbLQzN+YugMiKy+PEn61qISt8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854818; x=1798459618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=nFugNiodHKxVjsxnhAgx/DCYZ2qNbEpuuXITz1w5yJj1dA4bYlOGXjQxfRWX+5kiNC
         yZCl9tsRUbrtPLuvKQoFLabvYK0P8D6sw9homRo4c7SGM1ASVUCy4AQm2LD/TJjTAWPs
         76oCMXWw0zSDr49OfAei7JGJK+/EpAB+Ph9MQQpj2RZW6WEQKIcRFeu9A2O7sZQEBqw6
         eUy3mNJ6KXA3Jm7n1PhVC7YTdfErT6dInNJntfDh0Oe+oKVioaQ+WpoQe5mzV6CKXzPA
         3v2/nDo5jb/HQdCNBSQusl9YusxORtFwa9rtvNNGxvzwq9UabYWYH5cttnWsvUkZXoAR
         WGlw==
X-Gm-Message-State: AB4q+uHQmPq/pMu15h2S454XbJxfT1734qSHMaomjozpTF1fG+vhTCJH
	d9tG9zZiYfgAs6JhJk8KBmnDBM960YuuYqY4Bx4sktH3b9ehGS+H0FSnUlPZn62N9zKcchdCFMP
	aak+ifYTFCWu6yA/R
X-Gm-Gg: AZFdTZcHtTNUasgKTOlJmWULpAz/H9Z2npbg/FmfkE1YHnQkwWVfR5Gmo9espY8W2Bf
	6OO26d9ZeHhBTBF62ocSWG1P86bFMflrxqQBmoE8rM8f4bS951JiKUAHLOBgA3rGPqtxmYIm+BN
	ZS5q5iKbVTRnf9VZOqgZ27d/fNFzXdBxDWIihE8UCsMDaf6DN61yEcDcEmVvXRDTmWNlNVYEZnm
	9X8zH5z3Lu+UcG7+1TRtrpg6ChwMV1dlIGIWxtZCA8rKaT/fk6CPvV2GkM5z0iME9XjA8Dup9aT
	Xlg4J7XQgd1OVUMEKkU7sKSwFhiHFbUIpprMWAV4V0eNoJoLzhvOwnwQxmxnUnD9mvoGhh+fk45
	2fZmcVk++oUdpuObntnxX/tiuayMMeKYTwbBBAuxKRaEyQA9WICdEMpPjdww9nF9p1hVVC3gAA5
	5OBInPhCTMywmh9zD/gUty7HNrRwZCrRiXlmXZpWsV/JkoN5PS3kroOBov62wthjoNtMGMzXeH9
	vXxm/+n0YenRZ+42lCBbWF37jGsZRLiWXczVYCz1cXcjolu9yChoTLMC7KEyjegPHPxd9WYqbno
	eLwGc/x8yvTLBUuBfm+JT12ITn1AdHp+IDOd777mNw4hy4w7np5zoIiJkre87BofWJjd6fJUAyl
	CBBdLtbh/nqPy7trY19Q=
X-Received: by 2002:a05:701a:cc1c:20b0:1ba:5489:6067 with SMTP id a92af1059eb24-1c1c3fba7bdmr6038897c88.31.1797854817854;
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
Received: from localhost (108.126.126.34.bc.googleusercontent.com. [34.126.126.108])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c15f8c886csm26016777c88.10.2026.12.21.04.06.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
From: Padmini K M <padminikm@chromium.org>
To: linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Mark Chen <mark-yw.chen@mediatek.com>,
	Chih-Ying Chiang <chih-yin.chiang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Padmini K M <padminikm@chromium.org>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btmtksdio: fix UAF in btmtksdio_probe() error path
Date: Mon, 21 Dec 2026 12:06:49 +0000
Message-ID: <20261221120649.1263452-1-padminikm@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

In btmtksdio_probe(), devm_device_init_wakeup() and
devm_gpiod_get_optional() are called after hci_register_dev() has
already succeeded and published the hci_dev (including queuing
hdev->power_on work). If either call returns an error (such as
-EPROBE_DEFER from devm_gpiod_get_optional() or -ENOMEM from
devm_device_init_wakeup()), btmtksdio_probe() returns that error
without calling hci_unregister_dev() or hci_free_dev().

The driver core then runs devres_release_all() and frees the
devm-allocated struct btmtksdio_dev while the stranded hci_dev remains
registered on hci_dev_list, causing a use-after-free when the queued
power-on worker (btmtksdio_open() / btmtksdio_setup()) or a subsequent
HCI operation dereferences hci_get_drvdata(hdev).

Calling devm_gpiod_get_optional() after hci_register_dev() also races
with btmtksdio_setup(), which reads bdev->reset asynchronously.

Initialize device wakeup and acquire the optional reset GPIO before
allocating and registering the HCI device so that no fallible operation
remains after hci_register_dev() succeeds.

Fixes: ce64b3e94919 ("Bluetooth: mt7921s: Support wake on bluetooth")
Fixes: 8fafe702253d ("Bluetooth: mt7921s: support bluetooth reset mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Padmini K M <padminikm@chromium.org>
---
 drivers/bluetooth/btmtksdio.c | 51 +++++++++++++++++++----------------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index b6e16716b169..679ccdd21c48 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -1428,6 +1428,33 @@ static int btmtksdio_probe(struct sdio_func *func,
 	INIT_WORK(&bdev->txrx_work, btmtksdio_txrx_work);
 	skb_queue_head_init(&bdev->txq);
 
+	/*
+	 * Acquire wakeup and optional reset GPIO before publishing hdev so
+	 * probe cannot fail after hci_register_dev() has succeeded.
+	 */
+	err = devm_device_init_wakeup(bdev->dev);
+	if (err) {
+		dev_err(&func->dev, "failed to initialize device wakeup\n");
+		return err;
+	}
+
+	restore_node = false;
+	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
+		restore_node = true;
+		old_node = bdev->dev->of_node;
+		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
+							     "mediatek,mt7921s-bluetooth");
+	}
+
+	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
+					      GPIOD_OUT_LOW);
+	if (restore_node) {
+		of_node_put(bdev->dev->of_node);
+		bdev->dev->of_node = old_node;
+	}
+	if (IS_ERR(bdev->reset))
+		return PTR_ERR(bdev->reset);
+
 	/* Initialize and register HCI device */
 	hdev = hci_alloc_dev();
 	if (!hdev) {
@@ -1491,29 +1518,7 @@ static int btmtksdio_probe(struct sdio_func *func,
 	 */
 	pm_runtime_put_noidle(bdev->dev);
 
-	err = devm_device_init_wakeup(bdev->dev);
-	if (err)
-		bt_dev_err(hdev, "failed to initialize device wakeup");
-
-	restore_node = false;
-	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
-		restore_node = true;
-		old_node = bdev->dev->of_node;
-		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
-							     "mediatek,mt7921s-bluetooth");
-	}
-
-	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
-					      GPIOD_OUT_LOW);
-	if (IS_ERR(bdev->reset))
-		err = PTR_ERR(bdev->reset);
-
-	if (restore_node) {
-		of_node_put(bdev->dev->of_node);
-		bdev->dev->of_node = old_node;
-	}
-
-	return err;
+	return 0;
 }
 
 static void btmtksdio_remove(struct sdio_func *func)

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.98.0.rc2.307.g244b56dba8-goog

