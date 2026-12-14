Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261584;
	b=p4qQpaHKh4lKiJQzo8B4ovflIjHQd982H8OL41KpttEDxq2gNU12uNVG2du0EwCqBTPm
	 n++evVpxK9VVJcJFS2aySGtI3JQTyIQ2MFKzP4pR6iQtxpTabAx3SMLpYEuyR89VTRWo+
	 Q3R9wftaPjH4Qx4FNSZWuajqrKOtTAj2w1osRrp8Ks4Bpfa/Bsngptj3ZsL5kMYPF72nq
	 ucmg4Cdu8euYN18SABe81bxDksUxrMfzi/KWbumz8q1o54dYdSXD87Phz2YWlDpn1G7ac
	 JxvZt6IchlUkKwRGYs2OCsM4HKJf9Lcsh03fcxFxhhZ43CwE2e2D/4L9C94Zu3wz23A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wAX2LXx4gRF2T7i1PdSkIN8njqRXltXnsnFSBv7Zpvk=;
	b=GqHFzvX0FjbTktz+n9ibr2ohHBc3ei9Q72hb2REl0hVLoSQM97qiaUiW/tDkig+DMhnd
	 nvaP5WiRLHagzpJafia5hzyEBdqcSEFs/YmVKtjivqBUJy4KO/ML4Ry/s5/Fj0heXznZW
	 fK+aMrFnX3kwPgMfAVqwYTRgZ6tOkZCm/JbcLp6H6QKUFSILrvuJ5bEO3pKpePP40MGrp
	 3ft4l520lJw61oEubUTMZUlefV1S7g0kV3wL+B3OgHLHoaSu7fBaZFPvVxk56pLIqIKw5
	 8ZDrq6XbD/tySrfv7GsQIYAwJ/7V1rBJmIlkgPyU6B/jXvNL7U6+8eI5knEF/iholnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQHB9zoh;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6396B606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6396B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQHB9zoh
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f039516555so1046127e0c.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261583; x=1797866383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wAX2LXx4gRF2T7i1PdSkIN8njqRXltXnsnFSBv7Zpvk=;
        b=jQHB9zoh2YY5mNilJcPtk5bDKLivV0pj0bVgmvam+vuD8Rd4JUVbIqRixaGZsYHNKj
         umbGDSzS89wai7WCJiq6NHRvoWFxd3DrQq9tgNAmDstUwsfhHw4sCJWvGwIjmp+iYZwf
         RdMGEhXpTN2b5TS4TMpFAMEhPCF5iThVL7bkE0wXQojucMdS/ty6j6BuqZlLrrzJ1vcL
         tDwbFDaE/iZkvdkcnkSQ1A+SzHWApXBwemPd7Yh/fjYo/x0toP5y8YhWGf7Naah3tnCp
         ETfC18wbxr93HJA+KKL5VvU77bC3y57ExOPTN5xb4nvkfUCRxRC/f7NccKgNpzD2NqtS
         /15Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261583; x=1797866383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wAX2LXx4gRF2T7i1PdSkIN8njqRXltXnsnFSBv7Zpvk=;
        b=jeqTQAZMrNV+3flZMc817+w3mLEcr5QeOmg2OTTDQ5YvKVEyANQ3EQzTGmDXhOKljL
         g1f/YFGBFTIMKD4vmt2NnOxGon+VXXPoW84HVLhxN7MhXDQ0mHXpA98KdIezc/ePDMR5
         CXQ8OGmqT6xDSXNdCnU851VY4agirGzxPnLmX7TxhuePz1CUGk0DNLpQ0CKmb/JJi7D0
         Qel30qeKX5uRZpveATeGqhqNPGVTDuqeclr6aM/OBdb01VpAsjzx6xM0vzy3FiZNATVk
         QOmEwGa+IB/vOicflwgsYzddUyklXj05811YesKgMcD19f92lwgBxwuR0Jhzq4AmwHQR
         CLQg==
X-Gm-Message-State: AB4q+uEtsON0WFbaABC42NRRza28vM+E+17BtqXGk5EfEF49QbE0vtW2
	rmL6aOVrz0MEjm4J4niganuzlfDY+ct+5hKJ38pUx9HCEVoU5sERDjrukIfwLxJY
X-Gm-Gg: AZFdTZdOoGP8kpaas+PY0GgNdazYaC64fR9Gn1YuBiG+kHHqQzrj75n4qbU6zXOo5jH
	gVWRuohveNcRsBaAzFdMNAyUNz6YQ+nkItEAv+U3TNN2d4qBno7uEPyptc/hdGro/kYCJo3J3go
	dkfIyvuPTfL/ZsBJuEGNXQ9gu/LZ4CJVV4Z00Mt3U0Bbt8FaPZ4VROGRyYAgRLLlzkfz3kaIycE
	xB9QI5kbYw3iiBLN9YURJrmctxp+ZFVJ1lIwd4ALSsR1hgg7thazBTbSx9C1gcdbvnVajgIzFA+
	Z1hu5fb1h8voag9TUdFVKl/qqUVEBtpjz7nTncrmvErOaS+WA5J4/xCdKDP4f+bBts8Ta+1Dwhi
	Rz2Gh8sWUV6W4Fax1rZ523yYq945dNoB0BHcZ7xs7WfxXSJ26Ef9gn745Y/39RUDJ5/3pYQfZ93
	XAK2uk+W0PuVRw6ZSJ/5lWwJYAri4Cji0lsjd/Ogf1c+YikM/8C1UITHt1T8HCp1mzDm67Mwfmq
	j4ej8ntEgDQvboJPq2enDLna5zNh+pePKPjJDampKkQQOdKzAmbwZ/gojkyBCRK7o7/PKO+0h83
	p6I5dcZ75Rm+x0CB5dJzfTQiDleBsaiwqdLOdKrjAmIQCt3Ihy7Uwx1b2yrvaIagQ3x8DeDcysC
	LjFZrEEUvCOso3DjUY1JI969Ja4jaUVQWhqwJucInuWQ1JiwRlpd7DPo=
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr3049603e0c.10.1797261583071;
        Mon, 14 Dec 2026 07:19:43 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993861sm2132965241.4.2026.12.14.07.19.42
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:19:42 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v14 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Mon, 14 Dec 2026 10:19:31 -0500
Message-ID: <20261214151932.893281-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214151932.893281-1-luiz.dentz@gmail.com>
References: <20261214151932.893281-1-luiz.dentz@gmail.com>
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
If the controller runs the operational firmware, return -EALREADY so the
transport can fall back to PLDR.

No change until a transport sets INTEL_TOP_RESET.

Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v14:
- No changes.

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
index ca98bd106b86..318354ff7342 100644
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
@@ -2150,6 +2158,17 @@ static int btintel_boot(struct hci_dev *hdev, u32 boot_addr)
 	ktime_t calltime;
 	int err;
 
+	/* Let the transport replace the Intel soft reset for a TOP reset */
+	if (hdev->bus == HCI_PCI &&
+	    btintel_test_flag(hdev, INTEL_TOP_RESET)) {
+		bt_dev_info(hdev, "TOP silent reset requested, skipping Intel soft reset");
+		/* The transport tells this stop from a cancelled command by
+		 * the flag being gone
+		 */
+		btintel_clear_flag(hdev, INTEL_TOP_RESET);
+		return -ECANCELED;
+	}
+
 	calltime = ktime_get();
 
 	btintel_set_flag(hdev, INTEL_BOOTING);
@@ -3949,6 +3968,7 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	struct intel_version_tlv new_ver;
 	struct btintel_data *data = hci_get_priv(hdev);
 	u8 hw_variant = INTEL_HW_VARIANT(ver->cnvi_bt);
+	bool top_reset = btintel_test_flag(hdev, INTEL_TOP_RESET);
 
 	bt_dev_dbg(hdev, "");
 
@@ -3965,6 +3985,15 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hdev,
 	for (int i = 0; i < __INTEL_NUM_FLAGS; i++)
 		btintel_clear_flag(hdev, i);
 
+	if (top_reset)
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
+
+	if (top_reset && ver->img_type == BTINTEL_IMG_OP) {
+		bt_dev_warn(hdev,
+			    "TOP reset requested but the controller runs the operational firmware instead of the bootloader, falling back to PLDR");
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

