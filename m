Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451845;
	b=C+CKXWzaBpYWJKYE49vKYvUExek4svwm+xdIEaJA60XU3cl3bFRQRxxBDdCZvEdRg/VJ
	 P9GcgT8Qk/0wKvsaTsmRX0CnCxQwRtzV3tcU9VkTKyQyjrW8kmpdmiTXKo1FIqnxbhtmQ
	 5T63mlRMFm4AX6gbyObu9yYUmJ9tZIZi+PJIAHi7Lk8qJ4bJ1s+zZ1bxS0RyButL9Jwwv
	 SRpChTcl/8Mz0zWr7N2OT0XyI32f2PZZXp711TnWFCBSEXez+IZ0qnUqHmoDtTJRmo9H0
	 L0jpdTKkb6AooNBupEmM95SbM0Hbk+LNpZRWF/cxXpRgWGBZzQht8KsthFDzavV2LPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+OAoycPkAVuEUeg6t03lufT1ufZcqDfy7pBRLTLcHfw=;
	b=w/tsryCqp08cydI9jCc2Koh7tCsgtnh+KG0SMPJpg74UG/ULcy5Nmbf9v3/2ajZkMA2Y
	 Ym93/E4I98suBWKBZEGB0mqpE5UJV64OIVbABEUzIjB/zj5Sf4puJ9idyYhheD+COAUex
	 4pICFoa9uX9vUTF3VFJWfnkpJsla5oVgmwtx4OYAWqrkPbThEdei3d/Jzl8ge4WYLyYNq
	 yNWxuKaWn0SV1zVubmVw9MK/4bFr99EzRNjxcRAfuaglLakSoCOXWHBlXQC8xUDmAeIrn
	 jxDepxsj9cluVgRtXlKo13GZMoXF6ahCT7pnO+S9pbf252ii5rl06fy85bY3FuE+bvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkJIZ8wo;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59795606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 20:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59795606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkJIZ8wo
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f03f549e15so1454863e0c.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 12:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451841; x=1798056641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+OAoycPkAVuEUeg6t03lufT1ufZcqDfy7pBRLTLcHfw=;
        b=kkJIZ8wo+NoaIkDlLxJaOPaM+mJRrq34MmLvngtV7feGJy8MSZ7Gath9+GoztMRGzH
         qJ1zZJ33a/WklAMBkkjw/4dAezckdoRqjgXMACeou1bfAH09u1SIkDljgN+eSl8ozjbi
         R7LJKVNbjkIL4dsuiptqXK4gwKI9qqp/nhjK++MRyTULm8SkR7YOCmZNvWQgnfBoEaNt
         5R3ncFV0QSBaMZzPJeVwr12ZzWLknh6FOQew2I5VxA7pm/TN6DWkyrfsNO2umL4N/+xo
         4cnfhyZmxiVwafAkt+iO0SZV6v3KG+2RZjl8v3vK2RgT81dxanWKwurtgE2FZ7vPZivu
         CgJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451841; x=1798056641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+OAoycPkAVuEUeg6t03lufT1ufZcqDfy7pBRLTLcHfw=;
        b=wFZCReVpWPx7QvMyLpUUWqQVhmSk3SzXCUSY11DOcXfaIue0J+MQvZQLq52abaAh9L
         SZ3x1utscJ0m8l/hSelpgB+Bj1rLTp+NJAYiA4F/FbUdncJbSh+V/KUW9u37S4l6iyUO
         HF7NjcFDy5pIOWPpxKR7u2iOHkdFanKjoNH3/tUdwsb622jDOqsbKc5BnoBXnFzvrtay
         PnpCN18NiNSuRMn8zSAcwitNMkaGNcN4UQ0ETAS3W7s5/lmWT7nLD8VrzuchJkJz7Kv2
         Gtjnqvp5BBQkglyHKcbm6IuBbpMVDN5C/wpuEsZwBp5N+RyzpmjRXqMuNFMhLiVUmqne
         mr0g==
X-Gm-Message-State: AB4q+uHcx/81irWyKEBTDm6w+w5iJcmdjX3jKP+7KgrZfGFRiuDJXfHQ
	7q9Td1dGubb5RLzH0EXAsAeSpQ+VMigxYRdOq85On+5EMLYqhDaMKd7vhIbL1OCA
X-Gm-Gg: AZFdTZf2BKw3wiAJxd69vJIr13ihFz6dxuPzW3KB2MDWdE6Xv+G8lIBt8ruCZ2Jlvzo
	41Cu4c7EH+tsOFGPOMsxjHR1x5gU6hGnOr7loaUuwWtdEG7rdqJAlQM3pkXn0jPO2X2lDN7OMZX
	MQHhQS+wMxCXSBTeih0BjnvmSoLvDIk0u1HVk/IlL5G1aw19HVVboOn7RfLfruPCcqkgpjUK07h
	0Xjw/IGZJP8iA2ce/Iu5GLMvs7tGkpghQNXVw7eRL00V9nVgh8ZNYvHzatdggAnrCeP5TRwFyBX
	mblNsoanrN8WYUYYpLxN3fqKEyxjCu7Nz2eLLHbsf8fGfBD2Gd8eaKHRDwiCpIN10RR9bwhSFKl
	Xp5wtE1C60Bko9feKs3Gkczin8RkpC851wG4trLvVfiv6Q9qwTFzPX4EGOxU0OVbOVcrDYoSevh
	8va6+1Ab5gi7a6dGqHD8DaIwBhvI9AdTobcvAkbQEKuubS2wj2DJbn7YpvZ1SUzw6VjKQF1rxnA
	rfXm7+NVPUnHM0cJJR+7bV7aa2NsloRUJijMMzho+JwOvQ64VWa8EzLRa9j8lOjN0rmO/WFJao/
	AZZoYkpgMLJw4pvtrnnSUrp3weeSnzAFU907lde8xEwpsrPhM5LxbLmcCAjKoyXg0COlk54q4yz
	2mano7xZ1+fxgOWPzRQafcACp7fjJGG42pzUjDVq/d//pNynO1Gq9qdK6Nj5yE2p06pYLVVkzTK
	wL5Q==
X-Received: by 2002:a05:6122:882:b0:5f1:7ddb:bebe with SMTP id 71dfb90a1353d-5f1ab570a06mr2623965e0c.7.1797451841307;
        Wed, 16 Dec 2026 12:10:41 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b4ca7bbasm626841e0c.9.2026.12.16.12.10.39
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:10:40 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1 5/6] Bluetooth: btintel_pcie: Coordinate TOP reset requests with WiFi
Date: Wed, 16 Dec 2026 15:10:25 -0500
Message-ID: <20261216201026.345685-6-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216201026.345685-1-luiz.dentz@gmail.com>
References: <20261216201026.345685-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Enable TOP for error 0x13 on PEP controllers from SCP2 onwards except
BZRIW. Preserve latched GP1 requests during suspend. Drain the mailbox
after flushing dumps and again if a failed reset leaves GP1 masked.
A pending follower request blocks TX and upgrades a queued FLR before
the worker touches the hardware, without charging the BT retry budget.

Enable initiation here so every enabled controller can also respond
to a WiFi-initiated request.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 drivers/bluetooth/btintel_pcie.c | 102 +++++++++++++++++++++++++------
 drivers/bluetooth/btintel_pcie.h |   1 +
 2 files changed, 86 insertions(+), 17 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 86bc3c622d16..aa32478fa47c 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -98,6 +98,7 @@ struct btintel_pcie_dev_recovery {
 	enum btintel_phase next;
 	bool extra;
 	bool deferred;
+	bool wifi;
 	char name[];
 };
 
@@ -722,6 +723,8 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
+static int btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				      enum btintel_phase action, bool limit);
 static void btintel_pcie_reset_work(struct work_struct *wk);
 
 static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
@@ -2664,6 +2667,15 @@ static void btintel_top_reply(struct btintel_pcie_data *data, u32 msg)
 	struct btintel_reset *r = data->reset;
 
 	guard(spinlock)(&r->lock);
+	/* A follower request is independent of the BT error budget. During
+	 * setup or a queued reset, leave it for the owner to consume.
+	 */
+	if (msg == BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST) {
+		WRITE_ONCE(r->history->wifi, true);
+		if (r->phase == RESET_IDLE || r->phase == RESET_FAILED ||
+		    (r->phase == RESET_NEW && READ_ONCE(data->hdev)))
+			btintel_pcie_request_reset(data, RESET_PLDR, false);
+	}
 	if (r->phase != TOP_WAIT)
 		return;
 	if (r->response == TOP_NACK)
@@ -2694,7 +2706,7 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 	data->mbox.mbox_status = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_STATUS_REG);
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1) {
 		data->mbox.mbox1 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_1_REG);
-		/* The single GP1 thread owns split MBOX1/MBOX2 messages. */
+		/* MBOX2 may arrive in a later GP1 interrupt. */
 		data->reset->fragment = data->mbox.mbox1 ==
 					BTINTEL_PCIE_TOP_SILENT_RESET;
 		if (data->mbox.mbox1 ==
@@ -3905,7 +3917,8 @@ static void btintel_pcie_msix_gp2_handler(struct btintel_pcie_data *data)
 		wake_up(&data->rfkill_wait_q);
 }
 
-#define BTINTEL_ASYNC_CAUSES BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP
+#define BTINTEL_ASYNC_CAUSES (BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP | \
+			      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1)
 
 static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 {
@@ -4581,7 +4594,9 @@ static int btintel_pcie_send_frame(struct hci_dev *hdev,
 	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return -ENODEV;
 
-	if (btintel_pcie_resetting(data))
+	/* A pending WiFi reset also stops TX during firmware download. */
+	if (btintel_pcie_resetting(data) ||
+	    READ_ONCE(data->reset->history->wifi))
 		return -ENODEV;
 
 	/* Account for the 4-byte PCIe type header prepended before the
@@ -5049,7 +5064,7 @@ static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 		if (fips_crc_failed || err == -ENODEV ||
 		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
 		    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
-		    top)
+		    READ_ONCE(data->reset->history->wifi) || top)
 			break;
 
 		bt_dev_err(hdev, "Firmware download retry count: %d",
@@ -5057,7 +5072,8 @@ static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 		btintel_pcie_dump_debug_registers(hdev);
 		btintel_pcie_disable_interrupts(data);
 		btintel_pcie_synchronize_irqs(data);
-		if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+		if (READ_ONCE(data->reset->history->wifi) ||
+		    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
 		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
 			btintel_pcie_enable_interrupts(data);
 			break;
@@ -5125,7 +5141,7 @@ static int btintel_pcie_top_reset(struct btintel_pcie_data *data)
 	if (!intel->boot_addr)
 		return -EINVAL;
 	scoped_guard(spinlock, &r->lock) {
-		if (r->exception ||
+		if (r->history->wifi || r->exception ||
 		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 			return -ENODEV;
 		reinit_completion(&r->reply);
@@ -5193,7 +5209,8 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 	 * when a pending WiFi request skips firmware download altogether.
 	 */
 	WRITE_ONCE(data->hdev, hdev);
-	err = btintel_pcie_download(hdev, top);
+	err = READ_ONCE(rec->wifi) ? -ECANCELED :
+		btintel_pcie_download(hdev, top);
 	if (top) {
 		if (err == -ECANCELED &&
 		    !btintel_test_flag(hdev, INTEL_TOP_RESET))
@@ -5204,10 +5221,10 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 	}
 
 	guard(spinlock)(&r->lock);
-	if (top) {
+	if (rec->wifi || top) {
 		enum btintel_phase next = RESET_PLDR;
 
-		if (!r->exception && !err)
+		if (!rec->wifi && !r->exception && !err)
 			next = TOP_COMPLETE;
 		WRITE_ONCE(r->phase, RESET_FAILED);
 		return btintel_pcie_request_reset(data, next, false);
@@ -5242,6 +5259,7 @@ static void btintel_drop_intent(struct btintel_pcie_dev_recovery *rec)
 	rec->recovering = false;
 	rec->extra = false;
 	rec->deferred = false;
+	rec->wifi = false;
 }
 
 #ifdef CONFIG_ACPI
@@ -5482,11 +5500,11 @@ static int btintel_pcie_retry_flr(struct btintel_pcie_data *data)
 	return err;
 }
 
-/* A failed reset leaves the original binding responsible for recovery. */
-static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
+/* Return true if recovery left the interrupt sources masked. */
+static bool btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 {
 	struct btintel_reset *r = data->reset;
-	bool latched;
+	bool latched, halted;
 	u32 causes;
 
 	clear_bit(BTINTEL_PCIE_COREDUMP_INPROGRESS, &data->flags);
@@ -5522,7 +5540,8 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 	if (r->exception || !btintel_pcie_stage_ready(data))
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 
-	if (!test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
+	halted = test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	if (!halted) {
 		/* Ignore the reply to a dump cancelled by reset_work. */
 		btintel_pcie_wr_reg32(data,
 				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
@@ -5538,13 +5557,35 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 				BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HW_RFKILL);
 		}
 	}
-	if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) &&
-	    !test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+	if (!halted && test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
 		WRITE_ONCE(r->phase, RESET_IDLE);
 	else
 		WRITE_ONCE(r->phase, RESET_FAILED);
 	if (latched)
 		btintel_pcie_queue_hwexp(data);
+
+	return halted;
+}
+
+/* With GP1 masked and its IRQ synchronized, the worker owns the mailbox,
+ * including any partial message left by the IRQ thread. Acknowledge the
+ * cause before reading the mailbox, just as the IRQ thread does.
+ */
+static void btintel_pcie_drain_gp1(struct btintel_pcie_data *data)
+{
+	u32 causes;
+
+	scoped_guard(spinlock, &data->irq_lock) {
+		causes = btintel_pcie_rd_reg32(data,
+					BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES);
+		if (causes == U32_MAX ||
+		    !(causes & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1))
+			return;
+		btintel_pcie_wr_reg32(data,
+				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+				      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	}
+	btintel_pcie_msix_gp1_handler(data);
 }
 
 static void btintel_pcie_reset_work(struct work_struct *wk)
@@ -5593,6 +5634,15 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 		goto unlock;
 
+	/* A WiFi request may have latched while we drained the dumps. */
+	btintel_pcie_drain_gp1(data);
+	scoped_guard(spinlock, &r->lock) {
+		if (rec->wifi) {
+			WRITE_ONCE(rec->wifi, false);
+			action = RESET_PLDR;
+		}
+	}
+
 	/* A sequence has at most two hardware attempts per binding. Never
 	 * requeue the exception or collect a second dump to retry it.
 	 */
@@ -5612,7 +5662,9 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	}
 	if (err) {
 		bt_dev_err(data->hdev, "Recovery failed (%d)", err);
-		btintel_pcie_reset_complete(data);
+		/* A halted controller keeps GP1 masked after reset failure. */
+		if (btintel_pcie_reset_complete(data))
+			btintel_pcie_drain_gp1(data);
 		goto unlock;
 	}
 
@@ -5696,8 +5748,17 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
 	enum btintel_phase action = RESET_FLR;
 
-	if (code == 0x13)
+	if (code == 0x13) {
+		struct btintel_data *intel = hci_get_priv(hdev);
+		u8 variant = INTEL_HW_VARIANT(intel->cnvi_bt);
+		u16 subsystem = data->pdev->subsystem_device;
+
 		action = RESET_PLDR;
+		if (variant >= BTINTEL_HWID_SCP2 &&
+		    variant != BTINTEL_HWID_BZRIW &&
+		    subsystem == BTINTEL_PCIE_SUBSYSTEM_ID_PEP)
+			action = TOP_PREPARE;
+	}
 	bt_dev_err(hdev, "Hardware exception 0x%02x", code);
 	btintel_pcie_reset(data, action, true);
 }
@@ -5950,6 +6011,13 @@ static int btintel_pcie_bind(struct pci_dev *pdev,
 	data->yoyo.hdev = data->hdev;
 	bt_dev_dbg(data->hdev, "cnvi: 0x%8.8x cnvr: 0x%8.8x", data->cnvi,
 		   data->cnvr);
+	/* GP1 may have arrived before hdev was published. Do not depend
+	 * on power_on running: userspace can cancel that work.
+	 */
+	scoped_guard(spinlock, &data->reset->lock) {
+		if (data->reset->phase == RESET_NEW && rec->wifi)
+			btintel_pcie_request_reset(data, RESET_PLDR, false);
+	}
 	return 0;
 
 exit_error:
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 1e3818ff1095..6c99f72a21fd 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -13,6 +13,7 @@
 #define BTINTEL_PCIE_CSR_FUNC_CTRL_REG		(BTINTEL_PCIE_CSR_BASE + 0x024)
 #define BTINTEL_PCIE_CSR_HW_REV_REG		(BTINTEL_PCIE_CSR_BASE + 0x028)
 #define BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR	(BTINTEL_PCIE_CSR_BASE + 0x02C)
+#define BTINTEL_PCIE_SUBSYSTEM_ID_PEP		0x0012
 #define BTINTEL_PCIE_TOP_SILENT_REQUEST		BIT(9)
 #define BTINTEL_PCIE_CSR_RF_ID_REG		(BTINTEL_PCIE_CSR_BASE + 0x09C)
 #define BTINTEL_PCIE_CSR_BOOT_STAGE_REG		(BTINTEL_PCIE_CSR_BASE + 0x108)
-- 
2.56.1

