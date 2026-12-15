Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359110;
	b=Rk5+N7vyPFPcnfPGnzTThnUrOotJT0sYIPclnQIpbaEu23gcCSqy8Ec6QA/hVUKMUNvT
	 wOBV3wnJyPvoB9ls+8xmBRnXKgDe4TlClfd6xeogQci14nPAnz78nDYhEsKap+zMqmhZ9
	 XileKd6XViSf0fbj9LrEq1wINVCFY/L/7WrZQhKX+TJXiYQWJ2RnTtiJutHjORa0Fb0mJ
	 7pP2p74ot3qW0o80aJuXyVcG4NvgQUmWq86CpVd/yI2ucC6hKxCKA2IXpM+j7EOF23yyp
	 g0bFN3g2K/D2DEWE01GE5oAgzsiOlRDazvQaVNDGmestnIgUOoOg0b/nyORgjtHNnhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZTWlLJ5Q+fRclWD97FbivMJ6mCSfXs3S+WRCq6mC+Ts=;
	b=SX2J0BCTCjHApH9GXSqibshr50X1CBtCR4QlK3ZsT3mbdoFY97eF2UeGhiNL0/XLBXWx
	 OhL099VtrQiF+dW32J0thmSLbZpxr7yxbAX/KuW3nln0A2F2q5+OLIl9c9+sQp8nrIYgO
	 DLkddJ5v0vn/kRrzTPauBk/q2KmpcdukwBbI/wjiiRS+3A6tCP/Pp7RB3HJWUIk0r7ZZ9
	 7wpWltQAtHsjjaO4xt6vPWAcx8snBlANH8NC2ctbiAxvv1rYdc00zicdBe3f3P89W2sqt
	 IqEWHfmG5V73oyYoSF5dcGblOV/ZH+tHIvcO4HVb5KKfIna7f1rr+nO1ihrfmS9uJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIrkK3r9;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B826606A327
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B826606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIrkK3r9
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f0230648f1so441051e0c.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359109; x=1797963909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZTWlLJ5Q+fRclWD97FbivMJ6mCSfXs3S+WRCq6mC+Ts=;
        b=ZIrkK3r9R4czpizxYZutny1LcUUCep4QT86V9g7pGPPKrkYQmAA+dL9LqGQmrVex88
         ZH1KVyaja+ufazRGHYBYv8O7I2erUCM9y9akhgr8x5og8e7V8XQPPIE5MwU1s3NQwbOw
         spVE7IvjT72tItFJinS5r8ZcIm4Ypeu/4Coi3t/a9JI4rAq46UtfazOIDy4fTZgNkiff
         3ZAatqyMZsw+ZNIjzaohEnhaXBlT8Mlao9YufSTqQ0l2JKh5OjZ0vQDv8cI1XOkYLCJf
         ObWA29ov/6wEAX7rm+JWX596pFYwxGalm4xjDzGCqMONqAcA52pD65GkPLsZ0N73IMet
         yVsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359109; x=1797963909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZTWlLJ5Q+fRclWD97FbivMJ6mCSfXs3S+WRCq6mC+Ts=;
        b=oGdmzoBg/qB7xvZWMUxPIu7KcpNnAnfbZ792Lg+11VM5SHNGLGhQQQV6r3BFLVRi1s
         j+DycDiUJzTxPzfIVBm6sHbqsdgk7F2c3tzlTNuw11FRhTPto1tw4YV6hhfU5kGd/SxM
         xxTzm4roCoDFXEYmRJY3DaP5zRPzT9m7d9aKqJNxw89GghgbhWCiL4Y1/7jPHrMQAUZW
         ee8HdePzdLoKa4crRqRtC/wBn2L1U1sVEoXUWCCsv2cD0vD/91poOcYI4/Kq9wKripPJ
         VFkicj9m+S13lvE8uA08VN0MC305kM/1T+60djRR4210jr11orW2P2mlm8lLc400qZJ0
         Rx5w==
X-Gm-Message-State: AB4q+uFSWy/Jyf4G5hsWGki30wlW9RU8GnCpPqV0WP6GkAE391FvtdMU
	FkHCNtvLLp3ZuipZw4aG/cKiIGVsqJ+wAKpKmPR2bKYTQ4WmlSMAJPIkJfxVM/DUHMk=
X-Gm-Gg: AZFdTZdOQnm2iIOaAaGENGWlVrDPrscsjs7uqQFZ5PHyt1NUa0PMNKPwO/7DP6P9RSz
	Cgpv8DPFkuFQiU7IfXJz4U5cBzYSVA4gImDIUWvmWZtYnZ040s8haYV3XD/aupkxZKNOxZxDEnA
	wQp3G9n3BdjloWW6tWoD6EBduiy0AkElyNglabeWxUlaKw4qnrTKOSe4+hDeRTBn+6B9asXJF0u
	QKTiK3k8Jq525BmGRo9NNp0Wdoor5xecN/y1pLqCMBsMTA728XNp3G+VnSgeEV0ZIB7h1xpvO0Y
	a+XTTZFQleCfN8Zzh7ytVMXb1gm4tPPCkFdY64Ffue/q8hI8zjdlWhkgMtPHaiKVznUEPMP06ro
	nH4O/4CMGsX5YYZ9U4uqc1ThqxaYC1szrR/m8VHCK17GK1Dia6HglnexABiA897QqmkkfuZ9zoi
	4lTHseEviD7xf6cxT4PKgv3E9l1c5u1gSNA6UrVuV1BCJ6bZe3pkSmq9U0VmAoCLx7udAX2MoGd
	E9eH8zPiRglN6qepYwys/ge9ShlihYZkhPc/3pQ+SEF3Llzb7+XK5a3RLDYf2N40xdvcYRBSZ0B
	kYI6Me2yAcCbHq8eDeHzfpUysovI7c7MHSDzyqTZlkiyRBlrCFUGAOjTq3vac3SsAl+htfgOJX6
	kB9A+guDk6yNeMuS7U6eR+Ktn48hXRwleG4ZO1EdgHOL4cBxB2pJbm+0k5ilkjQ==
X-Received: by 2002:a05:6122:511:b0:5f0:1bea:339a with SMTP id 71dfb90a1353d-5f1ab57341dmr451422e0c.7.1797359109266;
        Tue, 15 Dec 2026 10:25:09 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b3578esm780826e0c.16.2026.12.15.10.25.08
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:25:08 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v24 3/4] Bluetooth: btintel: Add TOP silent reset hooks
Date: Tue, 15 Dec 2026 13:24:57 -0500
Message-ID: <20261215182458.1743156-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215182458.1743156-1-luiz.dentz@gmail.com>
References: <20261215182458.1743156-1-luiz.dentz@gmail.com>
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

From: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>

Add an INTEL_TOP_RESET flag so that btintel_boot() returns -ECANCELED
before the Intel soft reset and the transport can run a TOP silent reset
instead. btintel_boot() clears the flag when it stops. Cache boot_addr
in struct btintel_data so the transport can replay the soft reset.

btintel_bootloader_setup_tlv() keeps the flag across its flag clearing.
Return -EALREADY unless the controller is in the bootloader so the
transport falls back to PLDR for IML, operational or unknown images.

No change until a transport sets INTEL_TOP_RESET.

Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v24:
- No changes.

v23: https://lore.kernel.org/linux-bluetooth/20261215175812.1677267-1-luiz.dentz@gmail.com/
v22: https://lore.kernel.org/linux-bluetooth/20261215145826.1632858-1-luiz.dentz@gmail.com/
v21: https://lore.kernel.org/linux-bluetooth/20261214212231.1399584-1-luiz.dentz@gmail.com/
v20: https://lore.kernel.org/linux-bluetooth/20261214203457.1348942-1-luiz.dentz@gmail.com/
v19: https://lore.kernel.org/linux-bluetooth/20261214194728.1197352-1-luiz.dentz@gmail.com/
v18: https://lore.kernel.org/linux-bluetooth/20261214190710.1154296-1-luiz.dentz@gmail.com/
v17: https://lore.kernel.org/linux-bluetooth/20261214181413.1116836-1-luiz.dentz@gmail.com/
v16: https://lore.kernel.org/linux-bluetooth/20261214170657.1024896-1-luiz.dentz@gmail.com/
v15: https://lore.kernel.org/linux-bluetooth/20261214160401.927726-1-luiz.dentz@gmail.com/
v14: https://lore.kernel.org/linux-bluetooth/20261214151932.893281-1-luiz.dentz@gmail.com/
v13: https://lore.kernel.org/linux-bluetooth/20261211202238.46312-1-luiz.dentz@gmail.com/
v12: https://lore.kernel.org/linux-bluetooth/20261211191533.14764-1-luiz.dentz@gmail.com/
v11: https://lore.kernel.org/linux-bluetooth/20261211153355.4081218-1-luiz.dentz@gmail.com/
v10: https://lore.kernel.org/linux-bluetooth/20261210194453.3777417-1-luiz.dentz@gmail.com/
v9: https://lore.kernel.org/linux-bluetooth/20261210163235.4149575-1-chandrashekar.devegowda@intel.com/
v8: https://lore.kernel.org/linux-bluetooth/20261207143213.3804076-1-chandrashekar.devegowda@intel.com/
v7: https://lore.kernel.org/linux-bluetooth/20261119174014.3355314-1-chandrashekar.devegowda@intel.com/
v6: https://lore.kernel.org/linux-bluetooth/20261113052538.3030771-1-chandrashekar.devegowda@intel.com/
v5: https://lore.kernel.org/linux-bluetooth/20261111193103.2992252-1-chandrashekar.devegowda@intel.com/
v4: https://lore.kernel.org/linux-bluetooth/20261027151930.386971-1-chandrashekar.devegowda@intel.com/
v3: https://lore.kernel.org/linux-bluetooth/20261027054408.318002-1-chandrashekar.devegowda@intel.com/
v2: https://lore.kernel.org/linux-bluetooth/20261023094033.212251-1-chandrashekar.devegowda@intel.com/
v1: https://lore.kernel.org/linux-bluetooth/20261014114752.174669-1-chandrashekar.devegowda@intel.com/

 drivers/bluetooth/btintel.c | 29 +++++++++++++++++++++++++++++
 drivers/bluetooth/btintel.h |  2 ++
 2 files changed, 31 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index ca98bd106b86..fc147773c201 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1323,8 +1323,13 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
 				     const struct firmware *fw,
 				     u32 *boot_addr)
 {
+	struct btintel_data *data = hci_get_priv(hdev);
 	const u8 *fw_ptr;
 
+	/* Invalidate the cache, a different image is about to be parsed */
+	if (hdev->bus == HCI_PCI)
+		data->boot_addr = 0;
+
 	fw_ptr = fw->data;
 
 	while (fw_ptr - fw->data < fw->size) {
@@ -1342,6 +1347,9 @@ static bool btintel_firmware_version(struct hci_dev *hdev,
 
 			*boot_addr = le32_to_cpu(params->boot_addr);
 
+			if (hdev->bus == HCI_PCI)
+				data->boot_addr = *boot_addr;
+
 			bt_dev_info(hdev, "Boot Address: 0x%x", *boot_addr);
 
 			bt_dev_info(hdev, "Firmware Version: %u-%u.%u",
@@ -2150,6 +2158,18 @@ static int btintel_boot(struct hci_dev *hdev, u32 boot_addr)
 	ktime_t calltime;
 	int err;
 
+	/* Let the transport replace the Intel soft reset for a TOP reset */
+	if (hdev->bus == HCI_PCI &&
+	    btintel_test_flag(hdev, INTEL_TOP_RESET)) {
+		bt_dev_info(hdev,
+			    "TOP silent reset, skipping Intel soft reset");
+		/* The transport tells this stop from a cancelled command by
+		 * the flag being gone
+		 */
+		btintel_clear_flag(hdev, INTEL_TOP_RESET);
+		return -ECANCELED;
+	}
+
 	calltime = ktime_get();
 
 	btintel_set_flag(hdev, INTEL_BOOTING);
@@ -3949,6 +3969,7 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	struct intel_version_tlv new_ver;
 	struct btintel_data *data = hci_get_priv(hdev);
 	u8 hw_variant = INTEL_HW_VARIANT(ver->cnvi_bt);
+	bool top_reset = btintel_test_flag(hdev, INTEL_TOP_RESET);
 
 	bt_dev_dbg(hdev, "");
 
@@ -3965,6 +3986,14 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	for (int i = 0; i < __INTEL_NUM_FLAGS; i++)
 		btintel_clear_flag(hdev, i);
 
+	if (top_reset)
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
+
+	if (top_reset && ver->img_type != BTINTEL_IMG_BOOTLOADER) {
+		bt_dev_warn(hdev, "TOP reset needs the bootloader, doing PLDR");
+		return -EALREADY;
+	}
+
 	btintel_set_flag(hdev, INTEL_BOOTLOADER);
 
 	data->unlocker = false;
diff --git a/drivers/bluetooth/btintel.h b/drivers/bluetooth/btintel.h
index 71d91e2e3dcc..750b563d1a7c 100644
--- a/drivers/bluetooth/btintel.h
+++ b/drivers/bluetooth/btintel.h
@@ -267,6 +267,7 @@ enum {
 	INTEL_ACPI_RESET_ACTIVE,
 	INTEL_WAIT_FOR_D0,
 	INTEL_UNLOCKER_LOADED,
+	INTEL_TOP_RESET,
 
 	__INTEL_NUM_FLAGS,
 };
@@ -276,6 +277,7 @@ struct btintel_data {
 	int (*acpi_reset_method)(struct hci_dev *hdev);
 	u32 cnvi_bt;
 	u8	guid_lock_status;
+	u32 boot_addr;	/* PCIe only; 0 if the firmware has no BOOT_ADDR */
 	bool	unlocker;
 };
 
-- 
2.56.1

