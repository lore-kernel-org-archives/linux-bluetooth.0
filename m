Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540302;
	b=hxqM9Uvdcuowvs8ZKte7LTXOyoYiratUDCk7Hbjj9nFQ38YEVqIxVAcR0BKkoOn+aKvs
	 IWiok2YppwHqTvDFyjpwV1zwXvhstBy2wfbFVKlBL9eV6NH5hlIVKBXW5Et08xCinMmpy
	 tCjt9kyxTUuCe4Z5BQrBwqalUuD/DzxcYBfRXnI79Wv8D6VbBTBVlCH0Qi02GIXxUQu0B
	 4cX9ugEEMuc5O/vxBF6JsdoWrmp91EirBzBEjhqlOb7GfrqlmKTXpuhfD+rKm6bI9Qhe1
	 LFEXyr9bUnjI0573gBlFX/TElWm7FOPkHsOl1W8LlEmH39dcgpuXkkE/WY+06vR4BdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X/bV1yat9thgS4rZ4lh6ZlkzsU0YauCtOIPC3DaiVdE=;
	b=gGc7YTqzcID+FKFyp0wg1G+6BfdtYxEa8L4p6TPdTL1kVYPy6fafpYDoQCY16kU4BOo5
	 X414Mrq7znWyH0PEe6AaFm/D364erR+hkGVE1onVnToMD8UnjDvGORpqZvLr+sY31CJ/h
	 sjpKNrLqyD0w5wthdw5k8f3H7Qn4v9eDp1iU5/BRbRawSIYjhK3p87R0tpl0r8LqpDc7T
	 e5kiM0JY9xRJJsIFr7IkNOJ3rEiF8rDVxxcq91z+ezl/h9q1ARTgmWT18OtmVSvPeSUOY
	 tlQzqiQlzUyj7np8nK3saGkyU/SW9CcTtXd4hQYRuHc6O5C+h0Ui+lQir0pQG6+2DvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AH9ysQox;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8202A606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 20:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8202A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AH9ysQox
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2d95c5d81so669911137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 12:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540300; x=1798145100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X/bV1yat9thgS4rZ4lh6ZlkzsU0YauCtOIPC3DaiVdE=;
        b=AH9ysQoxgbJj1ih05eHD9ibQAtcxwYhlKUNo5KjbS6bmdwromHiP16NJDWNGdkr4Gs
         xHEwf7PAB8ufq0f5fHpZqBjSHIjR3ovj6uD84vAipj/GcHIwRU8c+LwEBslmyIvxSTK0
         D6SGQeX8J/m34RecNa1jL0lYTEcAUrQH/VD40DBdko+iLcuIOZxp2ZphfSGG0aZBVAeg
         886Lt5QslVApKYvhEDDikU2Ifk/x8nLd7qv4l5v3g3U9nZmTmEGN0SWPf/yx7x8nC90J
         +y6HM0zdeNBK682j6T4KUm0comnqdGpVry8/HNOTNRD3sgoXFcnvfcefr/WoJEmnlSLt
         Jmrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540300; x=1798145100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=X/bV1yat9thgS4rZ4lh6ZlkzsU0YauCtOIPC3DaiVdE=;
        b=G0FxGK9kXpguALPJaQFqhVXk3UVu0DJN4B7UL+6woHcuxHOa2wVl+qRgWDDMR5AtoQ
         84ZfT88OAmHJ2k87ncI4AOJu65MkbG8X11ipkkdKXxnoYLo8dJZEzpQ1ICQPYvN4uFVR
         yRpHyCC33RbYPh190C6xzl4fXxvqbTDMKk/ZBLW9wVDDxPUCv8J7Z5Oud5iOCrT5Wz6X
         wud9AP6a16hQ3UFP1472jses89vbZoONcg0mqX6jOa5pvLjAewhk0o9uir3Y5FZquxtO
         c8RLcwfsO+qR3lp5djR+UCk4AWWOjgk1jTSuhMK5rweJ0IF9WrO5IeFHKiT01ChmzfdY
         O4Tw==
X-Gm-Message-State: AB4q+uFHnhh9PUsHEGDXnlg1u0RJg2YCKhpGzrCc7MBaB3Aqe3yTD0WJ
	/qROve5v14hGnr85qErT2pruI9Srk8hxpgBT9uEh9eC8bQ6/xP5SqEuNSCR6846j2gs=
X-Gm-Gg: AZFdTZd6YdQpcme6jRlr4rd4z7gMLFaceFBF2YimChfpDbwZwfj+I8z3xaja4C3sEuE
	WhzfaK+bz4fF8VYAXNEpsO1y2tdn90Ib7lS9yxDvE6+k6CekxzyXdvP/grdNHiUfmC+H+D2kUIq
	z03EU37ejP7uoFrclBA/f1q76uIXi2lOm9PuMc17bfaPnxgp8/fD6PyUx239oCAVbdLoQrCYwae
	yknVxhfIEhzGAkS7dXuqUqd+JhsaS6lk3CCOr2c8njgnDuSVx4dXEKBJDvCeAitYUykFYac7RyV
	x5sBOLlbE4z9PtvLDSPad2QHCmMDCRv0VF299dNRvtFIE29sgqHX7nELoDSjHAKghh7tB99USS8
	mvH1OpWSNkYeX+32mfurAnK6ljpueWyxHv5c/2vcVSGnORCStwRhV6csZeUZXE73fnp2eq39bYh
	zp4jdjZFhgvxo3BAnWwT+DJgOL29Bfu9FNpBxlF/A7wzNn/a9xa01rD4I1/lmvXAo81SGOj0R8F
	uxkAhBUFkBqhcup+I89wFgxiDLHcV8k/Rh0KnFMsNsXNGaLo/mwwYda4J1QC5l4SV3II6T27JEO
	ZP6DsAC0Gup02gV5VVUfO8a4YFcEKzrNW0AVI9Ls0D+qCOMDSCG06TAQgWou2fWRQz1+m/Q8TGq
	//DwBwULD0AsjCK0XckOiEpfbP/7nCcV1xCdG/nY3jukhgx2h7qsmtoxjkF2LYlnnuOU9SuhDwS
	qI
X-Received: by 2002:a05:6102:4b11:b0:7bd:ce85:b00f with SMTP id ada2fe7eead31-7dd5fd27807mr1626834137.40.1797540300258;
        Thu, 17 Dec 2026 12:45:00 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b3d7114fsm1671367e0c.3.2026.12.17.12.44.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:44:59 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v5 2/3] Bluetooth: btintel_pcie: Coordinate TOP reset requests with WiFi
Date: Thu, 17 Dec 2026 15:44:50 -0500
Message-ID: <20261217204451.1120604-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217204451.1120604-1-luiz.dentz@gmail.com>
References: <20261217204451.1120604-1-luiz.dentz@gmail.com>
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
BZRIW. A WiFi request takes priority over queued BT recovery without
starting a new BT error sequence. Keep the existing protocol choice
of PLDR for a WiFi follower request.

Latch requests during setup or suspend and let the existing reset
worker upgrade a queued FLR after draining GP1. Keep one deadline for
a split request across unrelated notifications. Replay latched GP1
after unmasking the mailbox. Leave the retry budget and ordinary
reset producers alone. Discard the preempted bootloader handoff
even if the follower PLDR fails.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v5:
- Latch WiFi requests during setup and suspend. Upgrade a queued FLR
  in the existing reset worker, without replacing reset admission.
- Discard a preempted TOP handoff even if the follower PLDR fails.
- Allow unrelated notifications during a split GP1 message. Check for
  pending mailbox traffic when restoring GP1.

Changes in v4:
- Check D3 and BAR accessibility before acknowledging GP1. Restore the
  mailbox after a failed firmware retry reset. Serialize the post-unmask
  check with the threaded handler, including split mailbox replies.

Changes in v3:
- Use the version reported by PCIe setup and select the reset under
  the admission lock. Keep WiFi handoff outside post-TOP accounting.
- Discard incomplete mailbox messages at reset boundaries, stop polling
  on removal or link loss and wait outside the PCI rescan lock. Recheck
  the binding before continuing. Let GP1 handle replies after restore.

Changes in v2:
- Keep WiFi follower resets independent of BT recovery ownership.
- Drain split GP1 messages before reset and firmware download retry.
  Restore mailbox delivery after failed reset or suspend on a halted
  controller when the registers remain accessible.

v4: https://lore.kernel.org/linux-bluetooth/20261217173421.918633-1-luiz.dentz@gmail.com/
v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 234 ++++++++++++++++++++++++++++---
 drivers/bluetooth/btintel_pcie.h |   5 +
 2 files changed, 220 insertions(+), 19 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index d8726249456f..92472eee7417 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -2600,12 +2600,29 @@ static int btintel_parse_mbox_tlv(struct btintel_pcie_data *data)
 	return err;
 }
 
+static void btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type);
+
+/* irq_lock protects the handoff between GP1, setup and suspend. */
+static void btintel_top_follow(struct btintel_pcie_data *data)
+{
+	lockdep_assert_held(&data->irq_lock);
+	if (data->top.wifi && data->top.ready && !data->top.suspended &&
+	    READ_ONCE(data->hdev) &&
+	    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		btintel_pcie_queue_reset(data, BTINTEL_PCIE_IOSF_PRR_PLDR);
+}
+
 /* GP1 completes the mailbox wait. GP0 still owns boot stage changes. */
 static void btintel_top_reply(struct btintel_pcie_data *data, u32 msg)
 {
 	struct btintel_pcie_top *r = &data->top;
 
 	guard(spinlock)(&data->irq_lock);
+	if (msg == BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST) {
+		WRITE_ONCE(r->wifi, true);
+		btintel_top_follow(data);
+	}
 	if (!r->waiting)
 		return;
 	if (r->response == TOP_NACK)
@@ -3782,6 +3799,89 @@ static void btintel_pcie_msix_gp2_handler(struct btintel_pcie_data *data)
 		wake_up(&data->rfkill_wait_q);
 }
 
+static int btintel_gp1_status(struct btintel_pcie_data *data)
+{
+	u32 stage;
+
+	stage = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+	if (stage == U32_MAX)
+		return -ENODEV;
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+	    (stage & BTINTEL_PCIE_CSR_BOOT_STAGE_D3_STATE_READY))
+		return -ESHUTDOWN;
+	return 0;
+}
+
+/* Claim the cause under the same lock as the threaded IRQ handler. */
+static int btintel_pcie_take_gp1(struct btintel_pcie_data *data)
+{
+	u32 causes;
+
+	guard(spinlock)(&data->irq_lock);
+	if (btintel_gp1_status(data))
+		return -ENODEV;
+	causes = btintel_pcie_rd_reg32(data,
+				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES);
+	if (causes == U32_MAX)
+		return -ENODEV;
+	if (!(causes & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1))
+		return 0;
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+			      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	return 1;
+}
+
+static void btintel_pcie_drain_gp1(struct btintel_pcie_data *data)
+{
+	int pending = btintel_pcie_take_gp1(data);
+
+	if (pending > 0)
+		btintel_pcie_msix_gp1_handler(data);
+	else if (pending < 0)
+		data->top.fragment = false;
+}
+
+/* An unrelated GP1 is not the second word. Keep one deadline across
+ * all notifications; neither unrelated events nor new headers renew it.
+ */
+static void btintel_pcie_finish_gp1(struct btintel_pcie_data *data)
+{
+	unsigned long end = jiffies + msecs_to_jiffies(TOP_REPLY_MS);
+
+	do {
+		btintel_pcie_drain_gp1(data);
+		if (!data->top.fragment)
+			return;
+		usleep_range(250, 1000);
+	} while (time_before(jiffies, end));
+	data->top.fragment = false;
+}
+
+/* Drain the split message while interrupts are masked. */
+static void btintel_top_drain(struct btintel_pcie_data *data)
+{
+	guard(mutex)(&data->top.gp1_lock);
+	btintel_pcie_drain_gp1(data);
+	if (data->top.fragment)
+		btintel_pcie_finish_gp1(data);
+}
+
+/* A latched GP1 need not generate another edge on unmask. */
+static void btintel_top_replay(struct btintel_pcie_data *data)
+{
+	guard(mutex)(&data->top.gp1_lock);
+	scoped_guard(spinlock, &data->irq_lock) {
+		if (btintel_gp1_status(data))
+			return;
+		btintel_pcie_clr_reg_bits(data,
+					  BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+					  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	}
+	btintel_pcie_drain_gp1(data);
+	if (data->top.fragment)
+		btintel_pcie_drain_gp1(data);
+}
+
 static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 {
 	struct msix_entry *entry = dev_id;
@@ -3792,10 +3892,24 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 	intr_fh = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES);
 	intr_hw = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES);
 	hw_mask = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK);
+	if (intr_hw == U32_MAX) {
+		spin_unlock(&data->irq_lock);
+		return IRQ_NONE;
+	}
+	/* Leave GP1 pending until the mailbox is accessible. */
+	if ((intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1) &&
+	    btintel_gp1_status(data)) {
+		hw_mask |= BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
+		btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+				      hw_mask);
+	}
+	intr_hw &= ~(hw_mask & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
 
 	/* Clear causes registers to avoid being handling the same cause */
 	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES, intr_fh);
-	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES, intr_hw);
+	/* Claim GP1 together with its mailbox under gp1_lock. */
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+			      intr_hw & ~BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
 	spin_unlock(&data->irq_lock);
 
 	if (unlikely(!(intr_fh | intr_hw))) {
@@ -3810,8 +3924,10 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP)
 		btintel_pcie_msix_hw_exp_handler(data);
 
-	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1)
-		btintel_pcie_msix_gp1_handler(data);
+	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1) {
+		guard(mutex)(&data->top.gp1_lock);
+		btintel_pcie_drain_gp1(data);
+	}
 
 	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2)
 		btintel_pcie_msix_gp2_handler(data);
@@ -4448,7 +4564,8 @@ static int btintel_pcie_send_frame(struct hci_dev *hdev,
 	int ret;
 	u32 type;
 
-	if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+	if (READ_ONCE(data->top.wifi) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return -ENODEV;
 
 	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
@@ -4867,7 +4984,8 @@ static int btintel_pcie_top_reset(struct btintel_pcie_data *data)
 	if (!intel->boot_addr)
 		return -EINVAL;
 	scoped_guard(spinlock, &data->irq_lock) {
-		if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+		if (r->wifi ||
+		    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
 		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 			return -ENODEV;
 		reinit_completion(&r->reply);
@@ -4889,9 +5007,6 @@ static int btintel_pcie_top_reset(struct btintel_pcie_data *data)
 	return err;
 }
 
-static void btintel_pcie_queue_reset(struct btintel_pcie_data *data,
-				     enum btintel_pcie_reset_type type);
-
 static int btintel_top_setup(struct hci_dev *hdev)
 {
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
@@ -4916,23 +5031,20 @@ static int btintel_top_setup(struct hci_dev *hdev)
 	return -ECANCELED;
 }
 
-static int btintel_pcie_setup(struct hci_dev *hdev)
+static int btintel_pcie_download(struct hci_dev *hdev)
 {
 	int err, fw_dl_retry = 0;
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
 	bool fips_crc_failed;
 
-	guard(mutex)(&data->top.setup);
-	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
-	    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
-		return -ENODEV;
-
 	/* hci_register_dev() only queues setup(), so it can run before
 	 * setup_hdev() returns. hdev is registered by now; publish it so RX
 	 * and the dump workers can use it.
 	 */
 	WRITE_ONCE(data->hdev, hdev);
 
+	if (READ_ONCE(data->top.wifi))
+		return -ECANCELED;
 	if (data->top.prepare)
 		return btintel_top_setup(hdev);
 
@@ -4940,7 +5052,7 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 
 	while ((err = btintel_pcie_setup_internal(hdev, &fips_crc_failed)) &&
 	       fw_dl_retry++ < 1) {
-		if (fips_crc_failed)
+		if (fips_crc_failed || READ_ONCE(data->top.wifi))
 			break;
 
 		bt_dev_err(hdev, "Firmware download retry count: %d",
@@ -4948,6 +5060,9 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_dump_debug_registers(hdev);
 		btintel_pcie_disable_interrupts(data);
 		btintel_pcie_synchronize_irqs(data);
+		btintel_top_drain(data);
+		if (READ_ONCE(data->top.wifi))
+			return -ECANCELED;
 		err = btintel_pcie_reset_bt(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to do shr reset: %d", err);
@@ -4957,6 +5072,9 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_reset_ia(data);
 		btintel_pcie_enable_interrupts(data);
 		btintel_pcie_config_msix(data);
+		btintel_top_replay(data);
+		if (READ_ONCE(data->top.wifi))
+			return -ECANCELED;
 		err = btintel_pcie_enable_bt(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to enable hardware: %d", err);
@@ -4965,6 +5083,8 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_start_rx(data);
 	}
 
+	if (READ_ONCE(data->top.wifi))
+		return -ECANCELED;
 	if (!err) {
 		/* Fatal error test mode: arm the post-setup injection before
 		 * SETUP_DONE so the rfkill work cannot inject a fault ahead of
@@ -4990,6 +5110,27 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 	return err;
 }
 
+static int btintel_pcie_setup(struct hci_dev *hdev)
+{
+	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+	int err;
+
+	guard(mutex)(&data->top.setup);
+	scoped_guard(spinlock, &data->irq_lock) {
+		if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+		    data->top.suspended ||
+		    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
+			return -ENODEV;
+		data->top.ready = false;
+	}
+
+	err = btintel_pcie_download(hdev);
+	guard(spinlock)(&data->irq_lock);
+	data->top.ready = true;
+	btintel_top_follow(data);
+	return data->top.wifi ? -ECANCELED : err;
+}
+
 static struct btintel_pcie_dev_recovery *
 btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 {
@@ -5419,6 +5560,19 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 	clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
 }
 
+/* The IRQ thread has stopped. Upgrade even a queued FLR to PLDR. */
+static enum btintel_pcie_reset_type
+btintel_top_action(struct btintel_pcie_data *data)
+{
+	guard(spinlock)(&data->irq_lock);
+	if (!data->top.wifi)
+		return data->reset_type;
+	/* Even a failed follower PLDR supersedes the bootloader handoff. */
+	data->top.prepare = false;
+	WRITE_ONCE(data->top.wifi, false);
+	return BTINTEL_PCIE_IOSF_PRR_PLDR;
+}
+
 static void btintel_pcie_reset_work(struct work_struct *wk)
 {
 	struct btintel_pcie_data *data =
@@ -5454,6 +5608,11 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	clear_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags);
 	bt_dev_dbg(data->hdev, "Release bluetooth interface");
 
+	/* Keep the binding pinned until the last mailbox word is read. */
+	btintel_top_drain(data);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		goto out;
+	data->reset_type = btintel_top_action(data);
 	if (data->reset_type == BTINTEL_PCIE_IOSF_PRR_PLDR)
 		err = btintel_pcie_perform_pldr(data);
 	else {
@@ -5463,8 +5622,10 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 			err = btintel_pcie_perform_pldr(data);
 	}
-	if (err)
+	if (err) {
 		btintel_pcie_reset_complete(data);
+		btintel_top_replay(data);
+	}
 
 out:
 	pci_dev_put(pdev);
@@ -5556,6 +5717,19 @@ static struct attribute *btintel_pcie_attrs[] = {
 
 ATTRIBUTE_GROUPS(btintel_pcie);
 
+static enum btintel_pcie_reset_type
+btintel_top_select(struct btintel_pcie_data *data, u8 code)
+{
+	u8 variant = INTEL_HW_VARIANT(data->dmp_hdr.cnvi_bt);
+
+	if (code != 0x13)
+		return BTINTEL_PCIE_IOSF_PRR_FLR;
+	if (variant >= BTINTEL_HWID_SCP2 && variant != BTINTEL_HWID_BZRIW &&
+	    data->pdev->subsystem_device == BTINTEL_PCIE_SUBSYSTEM_ID_PEP)
+		return BTINTEL_PCIE_TOP_PREPARE;
+	return BTINTEL_PCIE_IOSF_PRR_PLDR;
+}
+
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 {
 	struct btintel_pcie_dev_recovery *rec;
@@ -5573,10 +5747,9 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 	if (!rec)
 		return;
 
-	type = (code == 0x13) ? BTINTEL_PCIE_IOSF_PRR_PLDR
-			      : BTINTEL_PCIE_IOSF_PRR_FLR;
-
+	type = btintel_top_select(dev_data, code);
 	bt_dev_err(hdev, "Encountered exception err:0x%x triggering: %s", code,
+		   type == BTINTEL_PCIE_TOP_PREPARE ? "TOP" :
 		   type == BTINTEL_PCIE_IOSF_PRR_PLDR ? "PLDR" : "FLR");
 	retry_window = ktime_get_boottime_seconds() - rec->last_error;
 
@@ -5739,7 +5912,9 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	data->pdev = pdev;
 
 	data->top.prepare = btintel_top_claim(pdev);
+	data->top.ready = true;
 	mutex_init(&data->top.setup);
+	mutex_init(&data->top.gp1_lock);
 	mutex_init(&data->top.rx_lock);
 	init_completion(&data->top.reply);
 	spin_lock_init(&data->irq_lock);
@@ -5837,6 +6012,8 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	data->yoyo.hdev = data->hdev;
 	bt_dev_dbg(data->hdev, "cnvi: 0x%8.8x cnvr: 0x%8.8x", data->cnvi,
 		   data->cnvr);
+	scoped_guard(spinlock, &data->irq_lock)
+		btintel_top_follow(data);
 	return 0;
 
 exit_error:
@@ -6212,6 +6389,14 @@ static void btintel_pcie_yoyo_at_d3_entry(struct btintel_pcie_data *data)
 			    BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS);
 }
 
+static void btintel_top_resume(struct btintel_pcie_data *data)
+{
+	btintel_top_replay(data);
+	guard(spinlock)(&data->irq_lock);
+	data->top.suspended = false;
+	btintel_top_follow(data);
+}
+
 static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -6222,6 +6407,13 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	data = pci_get_drvdata(pdev);
 
+	scoped_guard(spinlock, &data->irq_lock) {
+		if (!data->top.ready || data->top.prepare || data->top.wifi ||
+		    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
+			return -EBUSY;
+		data->top.suspended = true;
+	}
+
 	/* S0ix (s2idle) uses D3_HOT; S3, freeze and hibernate use D3_COLD. */
 	if (mesg.event == PM_EVENT_SUSPEND &&
 	    pm_suspend_target_state == PM_SUSPEND_TO_IDLE)
@@ -6267,6 +6459,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 		btintel_pcie_unmask_hw_rfkill(data);
 		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
 		btintel_delayed_hw_rfkill(data, true);
+		btintel_top_resume(data);
 		bt_dev_err(data->hdev, "Failed to set dxstate:%u (%d)",
 			   dxstate, err);
 		return err;
@@ -6322,6 +6515,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	    (mesg.event == PM_EVENT_RESUME &&
 	     pm_suspend_target_state == PM_SUSPEND_MEM)) {
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		btintel_top_resume(data);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 		return 0;
 	}
@@ -6354,6 +6548,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 			btintel_pcie_yoyo_send_hcmds(data,
 						     BTINTEL_PCIE_TP_HOST_D3_END,
 						     false);
+		btintel_top_resume(data);
 		return err;
 	}
 
@@ -6364,6 +6559,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 
 	data->boot_stage_cache = btintel_pcie_rd_reg32(data,
 			BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+	btintel_top_resume(data);
 	if (btintel_pcie_in_error(data) ||
 			btintel_pcie_in_device_halt(data)) {
 		bt_dev_err(data->hdev, "Controller in error state for D0 entry");
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 09f4871da48a..1f465278eafd 100644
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
@@ -795,6 +796,10 @@ struct btintel_pcie_top {
 	bool prepare;
 	bool waiting;
 	bool fragment;
+	struct mutex gp1_lock;
+	bool wifi;
+	bool ready;
+	bool suspended;
 };
 
 /* struct btintel_pcie_data
-- 
2.56.1

