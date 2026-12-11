Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020570;
	b=5ZtirXgnU2iQ+h2QLOHSqDjHKygwxdPHwWg13x01MgXrOFtCvYEVxNvzGKiWrUMciQcM
	 9NGs5EAxAOoDrpf+1RXRuYX3VDelQnAoQU2FrvF/wBp3mKsuX8AlRuvJS+AQnlun6shlk
	 1fR/vU4F8/fSxUXfw0dS/CYQReLGesD2w8prBxij5iIiOr6lGQ0CDAaFLvN6sTjU73WGD
	 NW3Ge6rWMQHoOKRaLi5OfRVdU10xfw1gohVjzxsA1YQqYQH5TkFhuJDiUDpz6yESWw4ua
	 pbwWw4FouZZnuwip5pUPYX/ilfbBbbAp4J+T8ymWLiHYzUDVVCo92U62Qtekom7uH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=saqGtvAHnr7rftj18vP2sON7HNo6HxMnks6IOPq9wyU=;
	b=wThE2N+2SQkXeA/FnNuGRaMTWUSOR983QK6kUJipBQabFurUoL/K/aZLuKbEvpyiubzG
	 D51x8NwRMCpRZKC9Qj8JRLV7crqqU8xhvyeY7+Gm30kUCMAQEtHmhtI7giKghcD0f06ZP
	 KsMesQBZEavHxHLTkhvHDbz3dk820u3YKbKMDbCsTgNMZAariU7C1gSciMFwudX1ZAwql
	 7FG6UQb/LNlNNpUfcPDHMJ1ohdHNKemxAemaIqQFYy/bMACfldA/EHUp4MsUp9l9dHu3X
	 pBIHaAtsqCR5LoFo9BUXSgPVb+yNcxfH8szwhlx060SHjpeqUkLY5Wj4TPo4V3koZFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvH34e7k;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB993606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB993606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvH34e7k
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso349958241.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 12:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020569; x=1797625369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=saqGtvAHnr7rftj18vP2sON7HNo6HxMnks6IOPq9wyU=;
        b=AvH34e7kDf3JNvIM2Sij9Tue45pGCdwIrW8K24UGtDftt/6bD4pE4k6NqJtzxQwzfL
         b6ISvhOMn8dP6Y1rNTwPuvYlX5LkRhN7IW8Q5KpI6ymGx4IjlxutFko3Dr43hmjlIdO9
         ddv2qcc/RnE0YM4zTFhRVk8Rj/pOW5UdOXnptuWGLiszENaYTA+CtmgbPVnMNHC+kuvj
         z5Wz9WorqM/pcXutvzR+n1TN7qqHKMDaI7vFWPx48Wxo0P8Vx1zHz2emgpfUCLlAJGJ1
         lD4qlZxhDzunhS+sLDZfGR3WidGo3QEqNM8MDD1ytB3kh81JfJ0DnFLmrgJbFCr7uCT9
         ZYBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020569; x=1797625369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=saqGtvAHnr7rftj18vP2sON7HNo6HxMnks6IOPq9wyU=;
        b=K+lEQjIQGAypJlPQdE5Vmo4x/aXnqXWIpgGDv7rMiVn0VWLpzuZ5li8SPF8tHg1jMj
         /iJlp398tdUWSP7Lkpm68HHY7ON+olwsoUeJxb5v5NOjTbcLK948RN1DKfQSXmcCXw5S
         uvPtBqHpcGjdseU8AL9ta8M58yEn7ADobJz7VBgL9LgEFV9gQaShY4Tnfun166UAVE9f
         6YYlCbTTUJwxTF1u1bxG9d/aqFsYvbntlZZ16Ij/BFi6h+xJ2174m0N8HMpSDEGRT3hl
         hFzhUi2uBSIzKq/ElRbZWIQAmlqyGpjSwW44KM70phr9GakGgjKCOYYA9rJcZMAUqjFC
         0cDg==
X-Gm-Message-State: AB4q+uHwSd0Rm7mxgAxoZuPQlyvNwIDLOJzPCXImYPT25iZPM2Bc1hYv
	ja+kiZmm/it5Tt2ifSxzP3+oqPeyE9CrgoErS0zH1zjWejahhpaL9vSlkTCPDx7m
X-Gm-Gg: AZFdTZeaznNveBNZfiIkY7lwS4PTeqr4fIOD6EdMC68hMLdeIlYtgNOfN5m0RZxoN6l
	eNwzQUVBxFZrxMZPo8/Cz1cIJWxMY8FnuxkKx1fcKhYoo6HpA4wU+v4U82NsQMRzRj9QUVZcq60
	4uiOxVga6cip2DiULUCDzBZfhl1NR2LkyOrp2Vtl8nOS+TcUC1bOibAycWehJRM+EdzJ2EvZ2BG
	iFH7lAa1ZQg0684Chtf2uDG9mpVq4EgXPxxagx+WixGqA3XIt206R26KBVqlRgc7jmNq3RqJNXW
	rRczerpYmfWiIR6T9zSgDm9/oxAi7bNltyvijCfPo3iXmA88Y+avCtW39a1CSr4XekS4J78TTnw
	cVBWaHHQMhKhLztqZ/pedIbMMxz/BDzfphgnCZoDUnFZO6CkVa+WQJjg8AqquRdnoV1lEjDJvxJ
	3um+BQgubCJk0WfxJMZQOKrE8Tt6Y7iimf/5rUW2Eo48Cu3PfWQStdGfywTnOna360LGMK5IVSe
	WHboigrTwK4inFgLNLpVx/IsWbLgOW6HFgHfD8Ph7iAcfKWU6nVqsVNo5BvFGL5fG5/O8tx97tz
	1r1ShwjnCPUYL8evY3UJ+Kg4HscnAV6BbvEJT1ntA9zvwho5h5w9nkk1Tld7YahA/zZ9AxYqQPA
	51acIMix3kl6ojhPnBWzBcpuMUDvFIFPIbyonHgmWfUHMBoj3y+O99Cs=
X-Received: by 2002:a05:6102:50a0:b0:7db:1765:cd74 with SMTP id ada2fe7eead31-7db7325802amr2924947137.25.1797020568503;
        Fri, 11 Dec 2026 12:22:48 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm1300592241.7.2026.12.11.12.22.47
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:22:48 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v13 2/3] Bluetooth: btintel: Add TOP silent reset hooks
Date: Fri, 11 Dec 2026 15:22:37 -0500
Message-ID: <20261211202238.46312-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211202238.46312-1-luiz.dentz@gmail.com>
References: <20261211202238.46312-1-luiz.dentz@gmail.com>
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
---
Changes in v13:
- No changes.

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

