Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931907;
	b=SgtavBBfhuglim/TQ4Eih3/EXQ0uGyjk7O7Z3IqCApIy4KLaiqnnu/yokDWQekYG1Ud3
	 xq+KwhGbalz/M+ZERF4W1UcvSKndWfnpO+yW3+lPS7DNbMIz+fZe/sQ3hHK3Ycmtx5fuP
	 oSZX23/qwGIn1J0soROp7TRUQPp6YZU1aGttAzn6VOzoaJOpwzLdoVW7mYUJbltCjbu4/
	 sEn9ueyPwBtc5SGCfanY8IP2Tbju/aSMQRTtomH4Amzh9JWMaFOBqqxrgJ6IuCT9gmF/9
	 IdmH2DpmklIFAv9i4jPOmIc5p36CYEVSMGLipOsgLkbJvHFArDxf1TL0r9Zq83nuF3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tCGt0MnpEeQJymJAioy3B7IzYeKFU0MwABm1ObvHQlI=;
	b=RI0RX3Ap+AWrFOea6uF+EqjBc45vJ/k6TaTn/DlOB66yASgaKyynqK2mFosH8pI6EKuC
	 MsKNAj2OSjVhkqcflqBkMYS/CP93jeFClYNZZMqr5tuyPLZQGqzBZcLBwUusBN86lpuCm
	 /TlKPe6GzwMYRl1iaT30PDTKbBtbzJGjVDDeG5CKwcc3uC2Vw+IKb6Laxdzz2Mmv/ShXb
	 p0G2w3LQ3TR7RPVJpPIzGupXGJqpITtRhniVZE3gNhUunCRY2SsJShDO+PRk7D5GWB/g7
	 docvu7TH+Q3c/NE0AvzaOB5yOUxYiPAySK1WH1W4celueYiIJfXXXi4GRhXTyIwUfPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydv8y0m6;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDF2606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDF2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ydv8y0m6
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7cc91ddf447so100005137.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931905; x=1797536705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tCGt0MnpEeQJymJAioy3B7IzYeKFU0MwABm1ObvHQlI=;
        b=ydv8y0m6nTThEWJ3fi4I+HxvHOFF0s2kPq8QITjhjxtiiRVYI3MaV8rq88tRyC2KZW
         Ra9IM1xEHUY5Hjoqx8UxXEgVOXDB50oSXwDKN4aAnXRdyrZLiNDO49GNy10IBb75epM5
         p24oQYz66zszQkFPHLnkbgn/GFvzii9uQWuoeexRSIplzHl7o8j9Hts76SJzLx87nrBg
         3MLL44Zu2G9G6nl+zLcJfD2AI+fMPPcGZRvXtzBlTPOj7Cruq4PAD+QEjt4l8GzkggTr
         GO2fZ9Of0oXcm1jZKQtHENp1O7ivKnI6aduwyBR+VNDjxY7EB4Dm9uOTriYKc5ySgVwa
         aNrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931905; x=1797536705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tCGt0MnpEeQJymJAioy3B7IzYeKFU0MwABm1ObvHQlI=;
        b=Wsb5UiWx6VE2sMJ5Wn1ldin8qgg1lHdmXuen0UVa61lRiypAcPSzCsXuILU78Hfy/N
         pP6pNHFbiP5iLKh749NRcBRjVmLpD0vsQ2/BxQgqMWa88xYycsU94oYNTzaD/O/jIyp9
         XfDft/ln+/uGPFRsdVK88UHP1/rT80HjtnZ2AlSEF9UffSjhSVmNxGSo3ncfyft2IKMK
         hxtMaZBGrbu8pWNA4z593EroR805ydKIWsHBybYU2Sv8XJbC5j1gO1nPBX/NIh6ADKT4
         4dTN+Q9sLDixbd2gAqYh30Ub9SMbhuYWMgjtjwOUG1ZJYvqlBuuSK3bntAKBrVZ+tZXk
         TWqg==
X-Gm-Message-State: AB4q+uEWc5UyBK5FEs1Um8lYjO8+i4+NdNPDbY97oguknwlyLPwO9mA0
	vJzEtxS2ZVOYx0AzcBOyVt8bS2qEmkii+WXQqixLO8A5jvM5R9Nomy5/X9cZ2tTL
X-Gm-Gg: AZFdTZfXG3DZz4bZQ9qeyUnB5FROYTgqKfAGMY0X1YT5au3LYICYh1gFeJIOSZ6Dxuo
	ctBsU8A2n/yddDQUxpyBvk0oNzu4dLBIIsuDqCD5SMIz1ltQylu8ul4Ky6gBUWyme4KP6lG907a
	3GhCOW0PnMgTjbom2FuVv4brzDQdJ7A+CutITPi5lJBthTXJ65glx+2GVeGRRTNlGdNYfW5vx1T
	70+neOjUbO3ICT2DLLP0qztdAvwRvHqYYN+AWypREnmSGCgV9MpASgzuFyqOrmGy1qumoijZLuZ
	J03XayeqcPXMet7upG/oPONP2RvegjfQVT/PqnKMrn7+KN6vys9xHATKX6sbhjDvZ/0H/xw2YGP
	2EjsZ7GLOFrBUM4O89pB+EFDvCWVymyhHBhJNiRRiuJRzmU1Nv01+8IXNZX9BXVIlatv3YVdLbR
	KoCAoN5B/x/Xs8VSNr11bNLBKlcqOEHd/p/lhhwumo3CbM3Oup0E/SKrqP1ZVJYokTfAyNguss1
	isGOg35lqokBHg1RgvKxUS9S4v/Q3ft7jtTFOKL0FVYjaIfkfQ7ma5VJjBU67BWd024iVe6+wva
	TJyRinl1JhLhnhM+trjB7eRWW8C7kSOI19OHIJWXdrt06/g2OLw4iZ4OAYQ+bvxFdRwLmneUwci
	84m9lp3HVVvHe9BpUaUxKhX7maqcdIpwNFvgNTITpceiflC/ml2b6EYD5DwAdBxC7YEvKe5BxWJ
	aY
X-Received: by 2002:a05:6102:148d:b0:7db:2f58:6641 with SMTP id ada2fe7eead31-7db732d9bdbmr132013137.33.1796931904320;
        Thu, 10 Dec 2026 11:45:04 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d320770sm177352241.11.2026.12.10.11.45.03
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:45:03 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v10 2/2] Bluetooth: btintel_pcie: Add TOP silent reset support
Date: Thu, 10 Dec 2026 14:44:53 -0500
Message-ID: <20261210194453.3777417-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210194453.3777417-1-luiz.dentz@gmail.com>
References: <20261210194453.3777417-1-luiz.dentz@gmail.com>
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

Add TOP silent reset as a lighter alternative to PLDR on HW >= SCP2
(except BZRIW) with subsystem ID PEP; other devices keep using PLDR.

After the FLR reprobe, replay the Intel soft reset with the cached
boot_addr, wait for the GP1 mailbox event and boot stage 0, then request
a final FLR. Any failure falls back to PLDR.

A WiFi-initiated request is not rate limited and makes BT follow with
PLDR; BT stays halted until then. Reset requests are serialized against
setup() by reset_gate_lock, and GP1 is unmasked on all variants.

Also fix existing reset paths that the new flow depends on:
 - drop the pci_dev reference when disable_work_sync() cancels
   reset_work
 - check the result of btintel_pcie_perform_pldr()
 - use pci_dev_trylock() in acpi_reset_method() to avoid an ABBA
   deadlock with the PCI core
 - check device_is_bound(), under the device lock, after reprobing the
   BT device after both FLR and PLDR
 - avoid a duplicate recovery entry and take the list lock with irqsave
 - mask GP1 and flush mbox_work on the way into D3, and keep a queued
   reset from resetting the device or enabling its interrupts once
   suspend has started
 - release the dump guards and redeliver a hardware exception after a
   failed reset

Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
---
Changes in v10:
- Answer a target access mailbox again before setup completes, so the
  exception dump info sent during boot is not lost.
- Leave a half-seen TOP reset mbox1 to the GP1 handler instead of
  clearing it in the TOP flow, which could drop a split WiFi request.
- Take btintel_pcie_recovery_lock for the recovery window, as the TOP
  flow can update it from setup() concurrently with hw_error().
- Clear REC_TOP_RESET_DONE when the final FLR does not complete as one,
  and give a repeated 0x13 error the extra PLDR only after a completed
  TOP reset.
- Open the PLDR gate and claim setup()'s own PLDR in one reset_gate_lock
  section, and set SETUP_DONE only after the post-setup register writes
  and the WiFi request check.
- Do not set PLDR_RETRY when the first FLR of a TOP reset fails on an
  operational device.
- Release the halt and the recovery and redeliver a drained hardware
  exception before a failed reset enables the interrupts.
- Check device_is_bound() under the device lock, after PLDR as well.
- Keep a queued reset from resetting the device or enabling its
  interrupts once suspend has started; resume takes them up.

v9: https://lore.kernel.org/linux-bluetooth/20261210163235.4149575-1-chandrashekar.devegowda@intel.com/
v8: https://lore.kernel.org/linux-bluetooth/20261207143213.3804076-1-chandrashekar.devegowda@intel.com/
v7: https://lore.kernel.org/linux-bluetooth/20261119174014.3355314-1-chandrashekar.devegowda@intel.com/
v6: https://lore.kernel.org/linux-bluetooth/20261113052538.3030771-1-chandrashekar.devegowda@intel.com/
v5: https://lore.kernel.org/linux-bluetooth/20261111193103.2992252-1-chandrashekar.devegowda@intel.com/
v4: https://lore.kernel.org/linux-bluetooth/20261027151930.386971-1-chandrashekar.devegowda@intel.com/
v3: https://lore.kernel.org/linux-bluetooth/20261027054408.318002-1-chandrashekar.devegowda@intel.com/
v2: https://lore.kernel.org/linux-bluetooth/20261023094033.212251-1-chandrashekar.devegowda@intel.com/
v1: https://lore.kernel.org/linux-bluetooth/20261014114752.174669-1-chandrashekar.devegowda@intel.com/

 drivers/bluetooth/btintel_pcie.c | 1188 +++++++++++++++++++++++++++---
 drivers/bluetooth/btintel_pcie.h |   54 +-
 2 files changed, 1125 insertions(+), 117 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 2ed0cf459e1c..adc5206b9e46 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -77,6 +77,7 @@ MODULE_DEVICE_TABLE(pci, btintel_pcie_table);
 
 struct btintel_pcie_dev_recovery {
 	struct list_head list;
+	unsigned long flags;
 	u8 count;
 	time64_t last_error;
 	char name[];
@@ -102,6 +103,11 @@ struct btintel_pcie_dev_recovery {
 
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_FLR_MAX_RETRY	1
+#define BTINTEL_PCIE_TOP_RESET_INTERVAL_MS	250
+#define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
+#define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
+#define BTINTEL_PCIE_TOP_RESET_ROLE_SWITCH_MS	5000
+#define BTINTEL_PCIE_TOP_RESET_FALLBACK_MS	250
 
 /* Alive interrupt context */
 enum {
@@ -665,6 +671,19 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
+static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
+static int btintel_pcie_start_rx(struct btintel_pcie_data *data);
+static void btintel_pcie_synchronize_irqs(struct btintel_pcie_data *data);
+static struct btintel_pcie_dev_recovery *
+btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev);
+static bool btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type,
+				     bool gated, bool wifi);
+static int btintel_pcie_setup_exit(struct btintel_pcie_data *data,
+				   struct btintel_pcie_dev_recovery *rec,
+				   bool failed, bool need_pldr);
+static bool btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				       enum btintel_pcie_reset_type type);
 
 static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 				  struct sk_buff *skb, u32 pkt_type, u16 opcode)
@@ -673,6 +692,7 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	u16 tfd_index;
 	u32 old_ctxt;
 	bool wait_on_alive = false;
+	bool top_rom = false;
 	struct hci_dev *hdev = data->hdev;
 
 	struct txq *txq = &data->txq;
@@ -694,7 +714,20 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	wait_on_alive = (pkt_type == BTINTEL_PCIE_HCI_CMD_PKT &&
 		(opcode == BTINTEL_HCI_OP_RESET || opcode == HCI_OP_RESET));
 
-	if (wait_on_alive) {
+	/* After TOP reset the controller is in ROM; no alive interrupt follows */
+	if (wait_on_alive && test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+		u32 stage = btintel_pcie_rd_reg32(data,
+						  BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+
+		top_rom = (stage & BTINTEL_PCIE_CSR_BOOT_STAGE_ROM) &&
+			  !(stage & (BTINTEL_PCIE_CSR_BOOT_STAGE_IML |
+				     BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW));
+	}
+
+	if (top_rom) {
+		/* Set before the doorbell so GP0 never sees a transient context */
+		data->alive_intr_ctxt = BTINTEL_PCIE_FW_DL;
+	} else if (wait_on_alive) {
 		data->gp0_received = false;
 		old_ctxt = data->alive_intr_ctxt;
 		data->alive_intr_ctxt =
@@ -735,6 +768,17 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 		return -ETIME;
 	}
 
+	if (top_rom) {
+		/* No alive interrupt follows in ROM, so do what the GP0 alive
+		 * handler does for submit_rx. TX completion is flushed first;
+		 * no RX event can be in flight until start_rx() reposts the
+		 * buffers.
+		 */
+		btintel_pcie_synchronize_irqs(data);
+		btintel_pcie_reset_ia(data);
+		return btintel_pcie_start_rx(data);
+	}
+
 	if (wait_on_alive) {
 		ret = wait_event_timeout(data->gp0_wait_q,
 					 data->gp0_received,
@@ -2558,11 +2602,18 @@ static int btintel_parse_mbox_tlv(struct btintel_pcie_data *data)
 
 static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 {
+	ktime_t calltime, delta, rettime;
+	unsigned long long duration;
+	bool top_reset_mbox = false;
 	bool target_access = false;
+	bool mbox2_status;
 	u32 addr = 0, size = 0;
 
+	calltime = ktime_get();
+
 	/* Read the Mail box status and registers */
 	data->mbox.mbox_status = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_STATUS_REG);
+	mbox2_status = data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1) {
 		data->mbox.mbox1 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_1_REG);
 		if (data->mbox.mbox1 ==
@@ -2570,14 +2621,29 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 			if (data->log_mask & BTINTEL_PCIE_LOG_MBOX)
 				bt_dev_info(data->hdev,
 					    "mailbox for target access");
+			clear_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+				  &data->flags);
 			target_access = true;
+		} else if (data->mbox.mbox1 == BTINTEL_PCIE_TOP_SILENT_RESET) {
+			if (mbox2_status)
+				top_reset_mbox = true;
+			else
+				set_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+					&data->flags);
+		} else {
+			clear_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+				  &data->flags);
 		}
 	}
 
-	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2) {
-		data->mbox.mbox2 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_2_REG);
+	if (mbox2_status) {
+		data->mbox.mbox2 = btintel_pcie_rd_reg32(data,
+							 BTINTEL_PCIE_CSR_MBOX_2_REG);
 		if (target_access)
 			addr = data->mbox.mbox2;
+		if (test_and_clear_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+				       &data->flags))
+			top_reset_mbox = true;
 	}
 
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3) {
@@ -2607,10 +2673,107 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 				  &data->flags);
 	}
 
+	/* Handle SCU state change inline, just log it */
+	if ((data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1) &&
+	    data->mbox.mbox1 == BTINTEL_PCIE_CNVI_SCU_REG_MAIN_FSM_STICKY &&
+	    mbox2_status) {
+		if (data->mbox.mbox2 == BTINTEL_PCIE_SCU_CORE_IDLE_SET)
+			bt_dev_dbg(data->hdev, "TOP reset SCU CORE IDLE set");
+		if (data->mbox.mbox2 == BTINTEL_PCIE_SCU_CORE_IDLE_RESET)
+			bt_dev_dbg(data->hdev, "TOP reset SCU CORE IDLE reset");
+	}
+
+	/* Handle TOP silent reset mbox notification inline */
+	if (top_reset_mbox) {
+		u32 expires = BTINTEL_PCIE_TOP_RESET_INTERVAL_MS;
+		struct hci_dev *hdev = READ_ONCE(data->hdev);
+		struct btintel_pcie_dev_recovery *rec;
+		u32 reg;
+
+		rec = btintel_pcie_get_recovery(data->pdev,
+						hdev ? &hdev->dev : NULL);
+		if (!rec) {
+			bt_dev_err(hdev,
+				   "TOP reset: failed to get recovery data");
+			goto skip_top_reset;
+		}
+
+		switch (data->mbox.mbox2) {
+		case BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST:
+			bt_dev_info(hdev,
+				    "TOP reset request from WiFi, triggering PLDR");
+			/* A WiFi request is part of its own TOP reset flow and
+			 * must be answered, so it is not rate limited here.
+			 */
+			set_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				&rec->flags);
+			/* Order against the TOP_RESET and SETUP_DONE tests */
+			smp_mb__after_atomic();
+			if (!test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+				bt_dev_info(hdev,
+					    "BT is follower, triggering PLDR");
+				btintel_pcie_queue_reset(data,
+							 BTINTEL_PCIE_IOSF_PRR_PLDR,
+							 true, true);
+				goto skip_top_reset;
+			}
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED,
+				&rec->flags);
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_ACK:
+			bt_dev_info(hdev, "TOP reset ack from WiFi");
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_NACK:
+			bt_dev_info(hdev, "TOP reset NACK from WiFi");
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_REQ_ROLE_SWITCH:
+			bt_dev_info(hdev,
+				    "TOP reset WIFI_REQ_ROLE_SWITCH");
+			expires = BTINTEL_PCIE_TOP_RESET_ROLE_SWITCH_MS;
+			reg = btintel_pcie_rd_reg32(data,
+						    BTINTEL_PCIE_CSR_RESET_DEBUG_AD);
+			if (reg == BTINTEL_PCIE_TOP_RESET_DBG_RESET_REG)
+				bt_dev_dbg(hdev,
+					   "TOP reset initiated by WiFi");
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_NO_RESPONSE:
+			bt_dev_err(hdev, "TOP reset WIFI_NO_RESPONSE");
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+			break;
+		case BTINTEL_PCIE_TOP_RESET_WIFI_RESPONSE_INVALID:
+			bt_dev_err(hdev,
+				   "TOP reset WIFI_RESPONSE_INVALID");
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+			break;
+		default:
+			bt_dev_err(hdev,
+				   "TOP reset with undefined MBOX2 0x%8.8x",
+				   data->mbox.mbox2);
+			set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+			break;
+		}
+
+		/* A later event must not shorten an earlier role switch timeout */
+		expires = max(expires, READ_ONCE(data->top_reset_expires));
+		WRITE_ONCE(data->top_reset_expires, expires);
+		smp_mb__before_atomic(); /* Publish expires before the flag */
+		set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags);
+		bt_dev_info(hdev,
+			    "TOP reset timer expires in %u ms", expires);
+		wake_up(&data->gp0_wait_q);
+	}
+
+skip_top_reset:
 	/* Mailbox is read, ack to FW */
 	btintel_pcie_set_reg_bits(data,
 				  BTINTEL_PCIE_CSR_IPC_DOORBELL_VEC_REG,
 				  BTINTEL_PCIE_CSR_DOORBELL_MBOX_READ_CONFIRM);
+
+	rettime = ktime_get();
+	delta = ktime_sub(rettime, calltime);
+	duration = ktime_to_us(delta);
+	bt_dev_dbg(data->hdev, "Mailbox acked in %llu usecs", duration);
 }
 
 /* This function handles the MSI-X interrupt for gp0 cause (bit 0 in
@@ -2678,9 +2841,9 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
 		signal_waitq = true;
 		break;
 	case BTINTEL_PCIE_FW_DL:
-		/* Error case is already handled. Ideally control shall not
-		 * reach here
-		 */
+		/* Wake the TOP reset boot-stage wait */
+		if (test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags))
+			signal_waitq = true;
 		break;
 	case BTINTEL_PCIE_INTEL_HCI_RESET1:
 		if (btintel_pcie_in_op(data)) {
@@ -3282,6 +3445,8 @@ static void btintel_pcie_msix_fw_trigger_handler(struct btintel_pcie_data *data)
 
 static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 {
+	unsigned long flags;
+
 	bt_dev_err(data->hdev, "Received hw exception interrupt");
 
 	/* A halted core cannot answer a pending doorbell */
@@ -3291,9 +3456,18 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	 * set once on first HW exception and cleared only by re-probe
 	 * (data is reallocated), so it also serializes hwexp_work
 	 * scheduling without needing a separate bit.
+	 *
+	 * A WiFi halt is not an exception; take it over so that the exception
+	 * is handled and a failed PLDR leaves the core halted. This is decided
+	 * under reset_gate_lock, as reset_failed() releases that halt there.
 	 */
-	if (test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) &&
+	    !test_and_clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags)) {
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 		return;
+	}
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 
 	/* Queue companion coredump first so it is appended after hwexp_work
 	 * on the ordered @dump_workqueue (preserves the original
@@ -3302,6 +3476,10 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	btintel_pcie_queue_coredump(data, BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
 				    BTINTEL_PCIE_TP_FW_ASSERT);
 
+	/* Stays set if a reset drains the work first, so that reset_failed()
+	 * can deliver the exception
+	 */
+	set_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags);
 	queue_work(data->dump_workqueue, &data->hwexp_work);
 }
 
@@ -3347,7 +3525,7 @@ static void btintel_pcie_hwexp_worker(struct work_struct *work)
 					struct btintel_pcie_data, hwexp_work);
 
 	if (!data->hdev)
-		return;
+		goto out;
 
 	/* Unlike usb products, controller will not send hardware exception
 	 * event on exception. Instead controller writes the hardware event
@@ -3360,6 +3538,8 @@ static void btintel_pcie_hwexp_worker(struct work_struct *work)
 	 * is needed here.
 	 */
 	btintel_pcie_read_hwexp(data);
+out:
+	clear_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags);
 }
 
 static void btintel_pcie_fwtrigger_worker(struct work_struct *work)
@@ -3694,17 +3874,23 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 {
 	struct msix_entry *entry = dev_id;
 	struct btintel_pcie_data *data = btintel_pcie_get_data(entry);
-	u32 intr_fh, intr_hw, hw_mask;
+	u32 intr_fh, intr_hw, hw_mask, masked_gp1;
 
 	spin_lock(&data->irq_lock);
 	intr_fh = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES);
 	intr_hw = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES);
 	hw_mask = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK);
 
-	/* Clear causes registers to avoid being handling the same cause */
+	/* Clear causes registers to avoid being handling the same cause. A
+	 * masked GP1 stays latched, so that a request that arrives during
+	 * suspend is taken once it is unmasked.
+	 */
+	masked_gp1 = hw_mask & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
 	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES, intr_fh);
-	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES, intr_hw);
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+			      intr_hw & ~masked_gp1);
 	spin_unlock(&data->irq_lock);
+	intr_hw &= ~masked_gp1;
 
 	if (unlikely(!(intr_fh | intr_hw))) {
 		/* Ignore interrupt, inta == 0 */
@@ -3825,6 +4011,7 @@ static struct btintel_pcie_causes_list causes_list[] = {
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_0,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x00 },
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_1,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x01 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP0,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x20 },
+	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x21 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x22 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x23 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x25 },
@@ -4493,6 +4680,23 @@ static void btintel_pcie_mask_fwtrig(struct btintel_pcie_data *data)
 	spin_unlock(&data->irq_lock);
 }
 
+/* A mailbox cause that latches while masked is taken once it is unmasked */
+static void btintel_pcie_mask_gp1(struct btintel_pcie_data *data)
+{
+	spin_lock(&data->irq_lock);
+	btintel_pcie_set_reg_bits(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+				  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	spin_unlock(&data->irq_lock);
+}
+
+static void btintel_pcie_unmask_gp1(struct btintel_pcie_data *data)
+{
+	spin_lock(&data->irq_lock);
+	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+				  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	spin_unlock(&data->irq_lock);
+}
+
 static void btintel_pcie_unmask_fwtrig(struct btintel_pcie_data *data)
 {
 	spin_lock(&data->irq_lock);
@@ -4722,11 +4926,180 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 	return err;
 }
 
+static bool btintel_pcie_top_reset_done(struct btintel_pcie_data *data,
+					struct btintel_pcie_dev_recovery *rec)
+{
+	return !btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG) ||
+	       test_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+}
+
+static int btintel_pcie_do_top_reset(struct btintel_pcie_data *data,
+				     struct hci_dev *hdev)
+{
+	struct btintel_data *intel_data = hci_get_priv(hdev);
+	enum btintel_pcie_reset_type reset_type;
+	struct btintel_pcie_dev_recovery *rec;
+	u32 expires, latest;
+	long ret;
+	bool failed, wifi_pending;
+	u32 reg;
+	int err;
+
+	rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+	if (!rec) {
+		bt_dev_err(hdev, "TOP reset: no recovery data; doing PLDR");
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	/* Set scratch register to indicate TOP silent reset to FW */
+	btintel_pcie_set_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+				  BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET);
+
+	/* Clear mbox flag before sending reset to avoid race with ISR */
+	clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags);
+	clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+	/* An old timeout must not extend this flow. A half-seen mbox1 is left
+	 * to the GP1 handler, which drops it on any other mbox1: clearing it
+	 * here could split a WiFi request whose mbox2 is still to come.
+	 */
+	WRITE_ONCE(data->top_reset_expires, 0);
+
+	if (test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags)) {
+		bt_dev_info(hdev, "TOP reset: WiFi PLDR pending; doing PLDR");
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	if (!intel_data->boot_addr) {
+		bt_dev_err(hdev, "TOP reset: no boot address; doing PLDR");
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	err = btintel_send_intel_reset(hdev, intel_data->boot_addr);
+	if (err) {
+		bt_dev_err(hdev, "Intel Soft Reset failed (%d)", err);
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	/* First wait: wait for initial mbox event from FW */
+	ret = wait_event_timeout(data->gp0_wait_q,
+				 test_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags),
+				 msecs_to_jiffies(BTINTEL_PCIE_TOP_RESET_FALLBACK_MS));
+
+	if (!ret) {
+		bt_dev_warn(hdev,
+			    "TOP reset: no mbox received within %u ms; doing PLDR",
+			    BTINTEL_PCIE_TOP_RESET_FALLBACK_MS);
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	/* Second wait: mbox received, wait for boot_stage == 0 using the
+	 * timeout determined by the GP1 handler based on mbox2.
+	 */
+	smp_rmb(); /* Pairs with smp_mb__before_atomic() in the GP1 handler */
+	expires = READ_ONCE(data->top_reset_expires);
+	ret = wait_event_timeout(data->gp0_wait_q,
+				 btintel_pcie_top_reset_done(data, rec),
+				 msecs_to_jiffies(expires));
+	latest = READ_ONCE(data->top_reset_expires);
+	if (!ret && latest > expires)
+		ret = wait_event_timeout(data->gp0_wait_q,
+					 btintel_pcie_top_reset_done(data, rec),
+					 msecs_to_jiffies(latest - expires));
+
+	reg = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+	bt_dev_info(hdev, "After side band reset boot-stage: 0x%8.8x", reg);
+
+	failed = test_and_clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED,
+				    &rec->flags) ||
+		 test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags);
+	if ((!ret && reg != 0) || failed) {
+		bt_dev_warn(hdev,
+			    "TOP reset failed (boot_stage:0x%08x), triggering PLDR",
+			    reg);
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+	} else {
+		reset_type = BTINTEL_PCIE_IOSF_PRR_FLR;
+	}
+
+done:
+	if (rec)
+		clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags);
+	btintel_clear_flag(hdev, INTEL_TOP_RESET);
+	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+				  BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET);
+
+	wifi_pending = rec &&
+		       test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags);
+	if (wifi_pending)
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+
+	if (!btintel_pcie_queue_reset(data, reset_type, false, wifi_pending)) {
+		/* No reprobe will follow; let a PLDR request through. Open the
+		 * gate before dropping TOP_RESET so that a GP1 request cannot
+		 * see both clear.
+		 */
+		set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+		smp_mb__after_atomic(); /* Pairs with GP1 handler */
+		clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		return -EIO;
+	}
+
+	/* The TOP flow can outlast the recovery window; restart it so that
+	 * an error right after the final FLR escalates to PLDR.
+	 */
+	if (reset_type == BTINTEL_PCIE_IOSF_PRR_FLR) {
+		unsigned long flags;
+
+		spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+		rec->last_error = ktime_get_boottime_seconds();
+		spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
+		set_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
+	}
+
+	/* Fail the open; reset_work reprobes the device */
+	return -ECANCELED;
+}
+
 static int btintel_pcie_setup(struct hci_dev *hdev)
 {
-	int err, fw_dl_retry = 0;
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
-	bool fips_crc_failed;
+	struct btintel_pcie_dev_recovery *rec;
+	int err, fw_dl_retry = 0;
+	bool pldr_retry = false, fips_crc_failed, reset_queued;
+	unsigned long flags;
+
+	/* Either a reset is queued, or the gates are closed before any async
+	 * requester can queue one; queue_reset() tests them under the same
+	 * lock. SETUP_DONE is cleared as well, as setup() can run again on
+	 * this device after an open failed without a reprobe. A queued reset
+	 * reprobes the device and consumes the TOP reset intent kept in
+	 * rec->flags, so leave it for the reprobed instance and keep the
+	 * gates as they are.
+	 */
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	reset_queued = test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	if (!reset_queued) {
+		clear_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+		clear_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags);
+		pldr_retry = test_and_clear_bit(BTINTEL_PCIE_PLDR_RETRY,
+						&data->flags);
+	}
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+	if (reset_queued)
+		return -ECANCELED;
+
+	/* Restore TOP reset intent saved across device_reprobe() */
+	rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+	if (rec && test_and_clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				      &rec->flags)) {
+		set_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
+	}
 
 	/* hci_register_dev() only queues setup(), so it can run before
 	 * setup_hdev() returns. hdev is registered by now; publish it so RX
@@ -4738,7 +5111,14 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 
 	while ((err = btintel_pcie_setup_internal(hdev, &fips_crc_failed)) &&
 	       fw_dl_retry++ < 1) {
-		if (fips_crc_failed)
+		/* -ENODEV comes from send_frame() when the core is halted or
+		 * a reset is in flight; the reset owns the recovery, so do not
+		 * race it with a firmware download retry.
+		 */
+		if (err == -ENODEV || fips_crc_failed || pldr_retry ||
+		    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) ||
+		    (rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				     &rec->flags)))
 			break;
 
 		bt_dev_err(hdev, "Firmware download retry count: %d",
@@ -4763,47 +5143,89 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_start_rx(data);
 	}
 
-	if (!err) {
-		/* Fatal error test mode: arm the post-setup injection before
-		 * SETUP_DONE so the rfkill work cannot inject a fault ahead of
-		 * it.
-		 */
-		if (btintel_pcie_fatal_err_testmode_active(data))
-			set_bit(BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING, &data->flags);
-		set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
-		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
-		btintel_pcie_unmask_hw_rfkill(data);
-		btintel_delayed_hw_rfkill(data, true);
+	/* btintel_boot() drops INTEL_TOP_RESET when it stops for the TOP flow */
+	if (err == -ECANCELED && test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) &&
+	    !btintel_test_flag(hdev, INTEL_TOP_RESET))
+		return btintel_pcie_do_top_reset(data, hdev);
+
+	if (err) {
+		bool need_pldr = pldr_retry ||
+				 test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		int ret;
+
+		/* The first lookup can fail; look again before the gate opens */
+		if (!rec)
+			rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+		ret = btintel_pcie_setup_exit(data, rec, true, need_pldr);
+		if (ret == -ECANCELED) {
+			bt_dev_err(hdev, "Setup failed (%d), doing PLDR", err);
+			return ret;
+		}
+		if (ret) {
+			/* No reprobe will follow; a later reset must be PLDR */
+			set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+			clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+			btintel_clear_flag(hdev, INTEL_TOP_RESET);
+		}
+		return err;
+	}
 
-		/* Once per setup, before the HCI init reset, as on Windows */
-		btintel_pcie_yoyo_handle_timepoint(data,
-						   BTINTEL_PCIE_TP_AFTER_ALIVE);
+	/* Fatal error test mode: arm the post-setup injection before SETUP_DONE
+	 * so the rfkill work cannot inject a fault ahead of it.
+	 */
+	if (btintel_pcie_fatal_err_testmode_active(data))
+		set_bit(BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING, &data->flags);
+	clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+	btintel_clear_flag(hdev, INTEL_TOP_RESET);
+	smp_mb__after_atomic(); /* Pairs with GP1 handler */
 
-		/* A power-off resume reaches the device through FLR and setup,
-		 * so D3_END commands are sent here as well as on resume.
-		 */
-		btintel_pcie_yoyo_send_hcmds(data, BTINTEL_PCIE_TP_HOST_D3_END,
-					     true);
+	/* Finish the hardware setup before SETUP_DONE admits async resets */
+	set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
+	btintel_pcie_unmask_hw_rfkill(data);
+
+	/* Once per setup, before the HCI init reset, as on Windows */
+	btintel_pcie_yoyo_handle_timepoint(data, BTINTEL_PCIE_TP_AFTER_ALIVE);
+
+	/* A power-off resume reaches the device through FLR and setup, so
+	 * D3_END commands are sent here as well as on resume.
+	 */
+	btintel_pcie_yoyo_send_hcmds(data, BTINTEL_PCIE_TP_HOST_D3_END, true);
+
+	if (!rec)
+		rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+	err = btintel_pcie_setup_exit(data, rec, false, false);
+	if (err) {
+		if (err != -ECANCELED) {
+			/* No reprobe will follow; a later reset must be PLDR */
+			set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+		}
+		return -ECANCELED;
 	}
-	return err;
+
+	/* The rfkill work needs SETUP_DONE */
+	btintel_delayed_hw_rfkill(data, true);
+
+	return 0;
 }
 
 static struct btintel_pcie_dev_recovery *
 btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 {
+	struct hci_dev *hdev = dev ? to_hci_dev(dev) : NULL;
 	struct btintel_pcie_dev_recovery *tmp, *data = NULL;
 	const char *name = pci_name(pdev);
 	const size_t name_len = strlen(name) + 1;
-	struct hci_dev *hdev = to_hci_dev(dev);
+	unsigned long flags;
 
-	spin_lock(&btintel_pcie_recovery_lock);
+	/* Also called from the GP1 irq thread */
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
 	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
 		if (strcmp(tmp->name, name))
 			continue;
 		data = tmp;
 		break;
 	}
-	spin_unlock(&btintel_pcie_recovery_lock);
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 
 	if (data) {
 		bt_dev_dbg(hdev, "Found restart data for BDF: %s", data->name);
@@ -4815,9 +5237,17 @@ btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 		return NULL;
 
 	strscpy(data->name, name, name_len);
-	spin_lock(&btintel_pcie_recovery_lock);
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	/* Recheck: another caller may have added this BDF meanwhile */
+	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
+		if (strcmp(tmp->name, name))
+			continue;
+		spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
+		kfree(data);
+		return tmp;
+	}
 	list_add_tail(&data->list, &btintel_pcie_recovery_list);
-	spin_unlock(&btintel_pcie_recovery_lock);
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 
 	return data;
 }
@@ -4834,30 +5264,32 @@ static void btintel_pcie_free_restart_list(void)
 }
 
 static void btintel_pcie_inc_recovery_count(struct pci_dev *pdev,
-					    struct device *dev)
+					    struct device *dev, time64_t now)
 {
 	struct btintel_pcie_dev_recovery *data;
-	time64_t retry_window;
+	unsigned long flags;
 
 	data = btintel_pcie_get_recovery(pdev, dev);
 	if (!data)
 		return;
 
-	retry_window = ktime_get_boottime_seconds() - data->last_error;
-	if (data->count == 0) {
-		data->last_error = ktime_get_boottime_seconds();
-		data->count++;
-	} else if (retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
-		   data->count <= BTINTEL_PCIE_FLR_MAX_RETRY) {
+	/* An attempt after the window expired opens a new window, so that
+	 * hw_error() can see it as the previous attempt.
+	 */
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	if (data->count == 0 ||
+	    now - data->last_error >= BTINTEL_PCIE_RESET_WINDOW_SECS) {
+		data->last_error = now;
+		data->count = 1;
+	} else if (data->count <= BTINTEL_PCIE_FLR_MAX_RETRY) {
 		data->count++;
-	} else if (retry_window > BTINTEL_PCIE_RESET_WINDOW_SECS) {
-		data->last_error = 0;
-		data->count = 0;
 	}
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 }
 
 #ifdef CONFIG_ACPI
-static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
+static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
+					  struct pci_dev *wifi)
 {
 	union acpi_object *obj, argv4;
 	acpi_handle handle;
@@ -4888,6 +5320,37 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
 		return -ENODEV;
 	}
 
+	/* Unbind may hold the device lock while waiting for reset_work. */
+	if (!pci_dev_trylock(data->pdev))
+		return -EAGAIN;
+
+	/* Tested under the device lock that suspend holds */
+	if (test_bit(BTINTEL_PCIE_SUSPENDED, &data->flags)) {
+		pci_dev_unlock(data->pdev);
+		return -EAGAIN;
+	}
+
+	if (wifi) {
+		int i = 0;
+
+		pci_dev_unlock(data->pdev);
+		device_release_driver(&wifi->dev);
+		/* Brief PM contention should not cost another WiFi unbind and
+		 * reprobe cycle on every retry of the caller, so a failure
+		 * here is not reported as busy.
+		 */
+		while (!pci_dev_trylock(data->pdev)) {
+			if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+			    i++ >= BTINTEL_PCIE_RESET_BUSY_RETRIES) {
+				if (device_reprobe(&wifi->dev))
+					BT_ERR("WiFi reprobe failed for BDF:%s",
+					       pci_name(wifi));
+				return -EBUSY;
+			}
+			msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
+		}
+	}
+
 	argv4.buffer.type = ACPI_TYPE_BUFFER;
 	argv4.buffer.length = sizeof(mode);
 	argv4.buffer.pointer = (void *)&mode;
@@ -4896,29 +5359,57 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
 				BTINTEL_PCIE_DSM_DYNAMIC_PLDR, &argv4);
 	if (!obj) {
 		bt_dev_err(data->hdev, "Failed to call dsm to set reset method");
-		return -EIO;
+		ret = -EIO;
+		goto out_unlock;
 	}
 	ACPI_FREE(obj);
 
-	pci_dev_lock(data->pdev);
 	pci_save_state(data->pdev);
 	ret = btintel_acpi_reset_method(hdev);
 	if (ret)
 		bt_dev_err(data->hdev, "ACPI _PRR reset failed (%d), PLDR incomplete",
 			   ret);
 	pci_restore_state(data->pdev);
+out_unlock:
 	pci_dev_unlock(data->pdev);
+	if (wifi && device_reprobe(&wifi->dev))
+		BT_ERR("WiFi reprobe failed for BDF:%s", pci_name(wifi));
 	return ret;
 }
 #else
-static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
+static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
+					  struct pci_dev *wifi)
 {
 	bt_dev_err(data->hdev, "No support for ACPI, cold boot");
 	return -EOPNOTSUPP;
 }
 #endif
 
-static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
+/* A failed probe leaves the device unbound without necessarily making
+ * device_reprobe() fail, so check the binding as well. device_is_bound()
+ * needs the device lock, which device_reprobe() has already released.
+ */
+static int btintel_pcie_reprobe(struct pci_dev *pdev)
+{
+	bool bound;
+	int err;
+
+	err = device_reprobe(&pdev->dev);
+	if (!err) {
+		device_lock(&pdev->dev);
+		bound = device_is_bound(&pdev->dev);
+		device_unlock(&pdev->dev);
+		if (!bound)
+			err = -ENODEV;
+	}
+
+	if (err)
+		BT_ERR("BT reprobe failed for BDF:%s (%d)", pci_name(pdev), err);
+
+	return err;
+}
+
+static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 {
 	struct pci_dev *pdev = data->pdev;
 	struct pci_dev *wifi = NULL;
@@ -4939,7 +5430,7 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 
 	bus = pdev->bus;
 	if (!bus)
-		return;
+		return -ENODEV;
 
 	list_for_each_entry(tmp, &bus->devices, bus_list) {
 		if (pci_match_id(wifi_device_ids, tmp)) {
@@ -4948,9 +5439,6 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 		}
 	}
 
-	if (wifi)
-		device_release_driver(&wifi->dev);
-
 	/* Wi-Fi is fully unbound before the reset and fully reprobed after
 	 * the normal PCI probe path handles all state setup from scratch.
 	 * BT needs pci_save_state()/pci_restore_state() because the BT driver
@@ -4958,18 +5446,24 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 	 * The PCI device needs to remain minimally functional so that
 	 * device_reprobe(&pdev->dev) can work afterward
 	 */
-	ret = btintel_pcie_acpi_reset_method(data);
+	ret = btintel_pcie_acpi_reset_method(data, wifi);
 
-	if (wifi) {
-		if (device_reprobe(&wifi->dev))
-			BT_ERR("WiFi reprobe failed for BDF:%s", pci_name(wifi));
+	if (wifi)
 		pci_dev_put(wifi);
-	}
 
 	if (!ret) {
-		if (device_reprobe(&pdev->dev))
-			BT_ERR("BT reprobe failed for BDF:%s", pci_name(pdev));
+		struct btintel_pcie_dev_recovery *rec;
+
+		/* This PLDR also reset WiFi; do not replay its request */
+		rec = btintel_pcie_get_recovery(pdev, &data->hdev->dev);
+		if (rec)
+			clear_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				  &rec->flags);
+
+		btintel_pcie_reprobe(pdev);
 	}
+
+	return ret;
 }
 
 /*
@@ -4984,33 +5478,153 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
 	struct pci_dev *pdev = data->pdev;
 	int err;
 
-	/* pci_try_reset_function() avoids the device_lock ABBA against
+	/* Only trylock the device to avoid the device_lock ABBA against
 	 * btintel_pcie_remove(): .remove() runs with device_lock held and
 	 * then waits for this work via disable_work_sync(); the blocking
 	 * pci_reset_function() would deadlock by trying to re-acquire
 	 * device_lock here.
 	 */
-	err = pci_try_reset_function(pdev);
+	if (!pci_dev_trylock(pdev))
+		return -EAGAIN;
+
+	/* Tested under the device lock that suspend holds, so that the reset
+	 * cannot run on a device that suspend put into D3.
+	 */
+	if (test_bit(BTINTEL_PCIE_SUSPENDED, &data->flags))
+		err = -EAGAIN;
+	else
+		err = pci_reset_function_locked(pdev);
+	pci_dev_unlock(pdev);
 	if (err) {
-		BT_ERR("Failed resetting the pcie device (%d)", err);
+		/* Busy is retried by the caller */
+		if (err != -EAGAIN)
+			BT_ERR("Failed resetting the pcie device (%d)", err);
 		return err;
 	}
 
 	/* device_reprobe() always detaches the driver first (running
-	 * .remove(), which frees 'data'); any re-probe failure leaves the
-	 * device unbound but 'data' is already gone, so just log it.
+	 * .remove(), which frees 'data'), so only the result is used.
 	 */
-	if (device_reprobe(&pdev->dev))
-		BT_ERR("BT reprobe failed for BDF:%s", pci_name(pdev));
+	if (btintel_pcie_reprobe(pdev)) {
+		struct btintel_pcie_dev_recovery *rec;
+
+		/* No setup() will consume the TOP reset intent */
+		rec = btintel_pcie_get_recovery(pdev, NULL);
+		if (rec)
+			clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				  &rec->flags);
+	}
 
 	return 0;
 }
 
+/* No reprobe will follow a failed reset; undo the reset state */
+static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
+{
+	struct btintel_pcie_dev_recovery *rec;
+	unsigned long flags;
+
+	rec = btintel_pcie_get_recovery(data->pdev, &data->hdev->dev);
+
+	/* SETUP_DONE is not set during a TOP reset reprobe or after a setup
+	 * that handed over to a PLDR; allow a PLDR retry so that later reset
+	 * requests are not rejected. A device that completed setup keeps its
+	 * requested reset type, also when the failed reset was the first FLR
+	 * of a TOP reset: PLDR_RETRY would escalate every later request to a
+	 * PLDR that may never work, such as without _PRR.
+	 */
+	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+		set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+	if (rec) {
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING, &rec->flags);
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
+	}
+	clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+	btintel_clear_flag(data->hdev, INTEL_TOP_RESET);
+	/* reset_work() cancelled the dump workers that had not started, and
+	 * their guards are released only by the worker. Nothing runs them
+	 * yet, and a requester that fails to queue releases its own guard, so
+	 * drop them before the works are enabled.
+	 */
+	clear_bit(BTINTEL_PCIE_COREDUMP_INPROGRESS, &data->flags);
+	clear_bit(BTINTEL_PCIE_FWTRIGGER_DUMP_INPROGRESS, &data->flags);
+	clear_bit(BTINTEL_PCIE_MAIL_BOX_INTR, &data->flags);
+	enable_work(&data->user_dump_req_work);
+	enable_work(&data->coredump_work);
+	enable_work(&data->hwexp_work);
+	enable_work(&data->fwtrigger_work);
+	enable_work(&data->mbox_work);
+	enable_delayed_work(&data->user_dump_work);
+	enable_delayed_work(&data->hw_rfkill_work);
+
+	/* Interrupts are still disabled, so nothing can halt the core, claim a
+	 * recovery or raise a hardware exception until the state below is
+	 * settled. The halt only kept the device quiet for a PLDR that did not
+	 * happen; release it together with the recovery, under the lock that
+	 * queues the halt.
+	 */
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (test_and_clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags))
+		clear_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	/* A hardware exception whose delivery the reset drained */
+	if (test_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags)) {
+		btintel_pcie_queue_coredump(data,
+					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
+					    BTINTEL_PCIE_TP_FW_ASSERT);
+		queue_work(data->dump_workqueue, &data->hwexp_work);
+	}
+
+	/* A device on its way into or in D3 gets its interrupts back on
+	 * resume. Decided under the lock that suspend and resume take, so
+	 * that suspend masks the interrupts after they are enabled here.
+	 */
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (test_bit(BTINTEL_PCIE_SUSPENDED, &data->flags))
+		set_bit(BTINTEL_PCIE_IRQS_DEFERRED, &data->flags);
+	else
+		btintel_pcie_enable_interrupts(data);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	/* reset_work took the request this PLDR was for, so a request still
+	 * pending here arrived after that and needs a PLDR of its own. During
+	 * suspend it would only fail again; resume queues it instead.
+	 */
+	if (rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags) &&
+	    !test_bit(BTINTEL_PCIE_SUSPENDED, &data->flags))
+		btintel_pcie_queue_reset(data, BTINTEL_PCIE_IOSF_PRR_PLDR, true,
+					 true);
+}
+
+/* The reset helpers only trylock the device to stay clear of remove(), so
+ * ride out brief PM or probe contention instead of giving up, unless remove()
+ * is the one holding the lock and waiting for this work, or the device is
+ * suspending. On success the
+ * device is reprobed and 'data' is gone, so only the result is used.
+ */
+static int btintel_pcie_reset_retry_busy(struct btintel_pcie_data *data,
+					 int (*reset)(struct btintel_pcie_data *))
+{
+	int err, i = 0;
+
+	while ((err = reset(data)) == -EAGAIN &&
+	       !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
+	       !test_bit(BTINTEL_PCIE_SUSPENDED, &data->flags) &&
+	       i++ < BTINTEL_PCIE_RESET_BUSY_RETRIES)
+		msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
+
+	return err;
+}
+
 static void btintel_pcie_reset_work(struct work_struct *wk)
 {
 	struct btintel_pcie_data *data =
 		container_of(wk, struct btintel_pcie_data, reset_work);
+	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = data->pdev;
+	int err;
 
 	pci_lock_rescan_remove();
 
@@ -5040,10 +5654,26 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	clear_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags);
 	bt_dev_dbg(data->hdev, "Release bluetooth interface");
 
+	rec = btintel_pcie_get_recovery(pdev,
+					data->hdev ? &data->hdev->dev : NULL);
+	/* Take the WiFi request this PLDR is for: it is not replayed on every
+	 * later setup(), and one that arrives from here on stays pending for a
+	 * PLDR of its own.
+	 */
+	if (rec && test_and_clear_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				      &rec->flags)) {
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING, &rec->flags);
+		data->reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+	}
+
+	/* Only a final FLR completes a TOP reset */
+	if (rec && data->reset_type == BTINTEL_PCIE_IOSF_PRR_PLDR)
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
+
 	/* Both reset paths follow the same contract: on success they
 	 * destroy 'data' via device_reprobe() (a fresh probe re-INIT_WORKs
 	 * the dump workers with disable count 0), so enable_work() must
-	 * NOT be called on the success path. Only the FLR path can fail
+	 * NOT be called on the success path. Either reset can fail
 	 * with 'data' still alive, in which case we balance the
 	 * disable_work_sync() calls above so a later successful reset is
 	 * not permanently blocked.
@@ -5053,18 +5683,30 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	 * or removed from the bus list while this code runs.
 	 */
 	if (data->reset_type == BTINTEL_PCIE_IOSF_PRR_PLDR) {
-		btintel_pcie_perform_pldr(data);
+		if (btintel_pcie_reset_retry_busy(data, btintel_pcie_perform_pldr))
+			btintel_pcie_reset_failed(data);
 		goto out;
 	}
 
-	if (btintel_pcie_perform_flr(data)) {
-		enable_work(&data->user_dump_req_work);
-		enable_work(&data->coredump_work);
-		enable_work(&data->hwexp_work);
-		enable_work(&data->fwtrigger_work);
-		enable_work(&data->mbox_work);
-		enable_delayed_work(&data->user_dump_work);
-		enable_delayed_work(&data->hw_rfkill_work);
+	err = btintel_pcie_reset_retry_busy(data, btintel_pcie_perform_flr);
+	if (err) {
+		if (err != -EAGAIN &&
+		    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+			bt_dev_warn(data->hdev,
+				    "FLR failure after TOP silent reset, falling back to PLDR");
+			data->reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+			if (rec) {
+				clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+					  &rec->flags);
+				clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE,
+					  &rec->flags);
+			}
+			if (!btintel_pcie_reset_retry_busy(data,
+							   btintel_pcie_perform_pldr))
+				goto out;
+		}
+
+		btintel_pcie_reset_failed(data);
 	}
 
 out:
@@ -5072,6 +5714,70 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	pci_unlock_rescan_remove();
 }
 
+/* Before setup completes, only a PLDR is accepted: as a retry of a failed
+ * PLDR, or after a failed setup.
+ */
+static bool btintel_pcie_retry_gate_open(struct btintel_pcie_data *data,
+					 enum btintel_pcie_reset_type type)
+{
+	return type == BTINTEL_PCIE_IOSF_PRR_PLDR &&
+	       (test_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags) ||
+		test_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags));
+}
+
+/* Called with reset_gate_lock held, after RECOVERY_IN_PROGRESS was claimed */
+static bool btintel_pcie_claim_halt(struct btintel_pcie_data *data, bool wifi)
+{
+	if (wifi && !test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
+		set_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags);
+		return true;
+	}
+
+	return false;
+}
+
+/* Called once RECOVERY_IN_PROGRESS is owned by the caller */
+static bool btintel_pcie_schedule_reset(struct btintel_pcie_data *data,
+					enum btintel_pcie_reset_type type,
+					bool halted)
+{
+	struct btintel_pcie_dev_recovery *rec = NULL;
+	unsigned long flags;
+
+	if (type == BTINTEL_PCIE_IOSF_TOP_RESET) {
+		rec = btintel_pcie_get_recovery(data->pdev, &data->hdev->dev);
+		if (!rec) {
+			clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+				  &data->flags);
+			return false;
+		}
+
+		set_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		set_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING, &rec->flags);
+	}
+
+	data->reset_type = type;
+
+	pci_dev_get(data->pdev);
+	if (!schedule_work(&data->reset_work)) {
+		pci_dev_put(data->pdev);
+		if (type == BTINTEL_PCIE_IOSF_TOP_RESET) {
+			clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+			clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				  &rec->flags);
+		}
+		spin_lock_irqsave(&data->reset_gate_lock, flags);
+		if (halted &&
+		    test_and_clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags))
+			clear_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return false;
+	}
+
+	return true;
+}
+
 /* Schedule a device reset of the requested type.
  *
  * BTINTEL_PCIE_RECOVERY_IN_PROGRESS serializes all reset requesters
@@ -5089,24 +5795,127 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
  *     in-flight one (whose recovery will reinitialize the device
  *     regardless of the dropped trigger's variant).
  *
- * The bit is cleared only by .remove() / re-probe via fresh devm
- * allocation, which is the intended one-shot semantics: a reset
- * tears down and re-probes 'data', so there is no "in-flight"
- * reset to follow up after device_reprobe() succeeds.
+ * An asynchronous requester passes 'gated': under the lock it is admitted
+ * only if setup has completed or the retry gate is open. setup() closes
+ * the gate and clears SETUP_DONE under the same lock: either the requester
+ * owns the bit first and setup() returns, or setup() runs first and the
+ * requester backs out. Exactly one of them proceeds, so reset_work never
+ * runs alongside setup(), also when setup() runs again on the same device
+ * after a failed open.
+ *
+ * Successful resets tear down and re-probe 'data'. On failure,
+ * reset_failed() releases the bit after restoring the recovery state.
  */
-static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
-				       enum btintel_pcie_reset_type type)
+/* A WiFi requested PLDR keeps the core quiet until it runs, in the way of a
+ * hardware exception, but unlike one it is released by reset_failed() if the
+ * PLDR does not happen. @wifi halts the core when the reset is queued, in the
+ * same critical section that claims the recovery, so that reset_failed()
+ * either sees the halt or finds a recovery that it can still release.
+ * WIFI_HALT records that this path set CORE_HALTED.
+ */
+static bool btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type,
+				     bool gated, bool wifi)
 {
-	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
-		return;
+	bool halted;
+	unsigned long flags;
 
-	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
-		return;
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	/* Any failure during or after a TOP silent reset, and any request after
+	 * a failed setup, falls back to PLDR. Decide it here, under the lock
+	 * that setup() takes, so that the gates are tested as they are
+	 * observed.
+	 */
+	if (gated &&
+	    (test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) ||
+	     test_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags) ||
+	     test_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags)))
+		type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+
+	/* Test the gate first so the bit is never set just to be cleared */
+	if (gated && !test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) &&
+	    !btintel_pcie_retry_gate_open(data, type)) {
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return false;
+	}
 
-	data->reset_type = type;
+	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags)) {
+		/* The recovery in flight turns into the PLDR this request is
+		 * for; keep the core quiet for it. reset_failed() releases the
+		 * halt under this lock together with the recovery.
+		 */
+		if (wifi &&
+		    !test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+			set_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags);
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return false;
+	}
+	halted = btintel_pcie_claim_halt(data, wifi);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 
-	pci_dev_get(data->pdev);
-	schedule_work(&data->reset_work);
+	return btintel_pcie_schedule_reset(data, type, halted);
+}
+
+/* Publish the result of setup() to the reset requesters and, in the same
+ * critical section, claim the PLDR that setup() hands over to: for
+ * @need_pldr, or for a WiFi request that is pending. A requester either
+ * queued its reset before, and setup() finds it in progress, or it sees the
+ * gate as left here and is coalesced into the PLDR claimed here. SETUP_DONE
+ * is only set when no PLDR follows, so no reset runs alongside the end of a
+ * successful setup().
+ *
+ * Returns 0 if no reset follows, -ECANCELED if a reset was queued or is in
+ * flight, and -EIO if the PLDR could not be queued.
+ */
+static int btintel_pcie_setup_exit(struct btintel_pcie_data *data,
+				   struct btintel_pcie_dev_recovery *rec,
+				   bool failed, bool need_pldr)
+{
+	unsigned long flags;
+	bool wifi, halted;
+
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	wifi = rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags);
+	if (failed || wifi) {
+		/* SETUP_FAILED rather than PLDR_RETRY, which the next setup()
+		 * would take as a failed PLDR and skip its firmware retry.
+		 */
+		clear_bit(BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING,
+			  &data->flags);
+		set_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags);
+	} else {
+		set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+	}
+
+	if (!need_pldr && !wifi) {
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return 0;
+	}
+
+	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags)) {
+		/* A requester queued a reset first; it owns the recovery */
+		btintel_pcie_claim_halt(data, wifi);
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return -ECANCELED;
+	}
+	halted = btintel_pcie_claim_halt(data, wifi);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	if (!btintel_pcie_schedule_reset(data, BTINTEL_PCIE_IOSF_PRR_PLDR,
+					 halted))
+		return -EIO;
+
+	return -ECANCELED;
+}
+
+static bool btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				       enum btintel_pcie_reset_type type)
+{
+	/* Resets are allowed after setup completes, as retries of a failed
+	 * PLDR, or as a PLDR after a failed setup. queue_reset() decides, and
+	 * escalates the type, under the lock that setup() takes on entry.
+	 */
+	return btintel_pcie_queue_reset(data, type, true, false);
 }
 
 static void btintel_pcie_hci_reset(struct hci_dev *hdev)
@@ -5153,13 +5962,51 @@ static struct attribute *btintel_pcie_attrs[] = {
 
 ATTRIBUTE_GROUPS(btintel_pcie);
 
+static const char *btintel_pcie_resettype_to_str(u8 reset_type)
+{
+	switch (reset_type) {
+	case BTINTEL_PCIE_IOSF_PRR_FLR:
+		return "FLR";
+	case BTINTEL_PCIE_IOSF_PRR_PLDR:
+		return "PLDR";
+	case BTINTEL_PCIE_IOSF_TOP_RESET:
+		return "TOP_RESET";
+	default:
+		return "UNKNOWN";
+	}
+}
+
+static bool btintel_pcie_top_reset_supported(struct btintel_pcie_data *data)
+{
+	struct btintel_data *cnvi_data = hci_get_priv(data->hdev);
+	u8 hw_variant = INTEL_HW_VARIANT(cnvi_data->cnvi_bt);
+
+	/* cnvi_bt stays 0 until the firmware download preparation has run;
+	 * an unknown variant is treated as unsupported and uses PLDR.
+	 */
+	if (hw_variant >= BTINTEL_HWID_SCP2 &&
+	    hw_variant != BTINTEL_HWID_BZRIW &&
+	    data->pdev->subsystem_device == BTINTEL_PCIE_SUBSYSTEM_ID_PEP) {
+		bt_dev_info(data->hdev, "HW variant 0x%02x supports top-reset",
+			    hw_variant);
+		return true;
+	}
+
+	bt_dev_dbg(data->hdev,
+		   "HW variant 0x%02x does not support top-reset", hw_variant);
+	return false;
+}
+
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 {
-	struct btintel_pcie_dev_recovery *rec;
 	struct btintel_pcie_data *dev_data = hci_get_drvdata(hdev);
+	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = dev_data->pdev;
 	enum btintel_pcie_reset_type type;
-	time64_t retry_window;
+	time64_t now, last_error, retry_window;
+	unsigned long flags;
+	bool top_reset;
+	int count, max_retry = BTINTEL_PCIE_FLR_MAX_RETRY;
 
 	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &dev_data->flags))
 		return;
@@ -5170,25 +6017,55 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 	if (!rec)
 		return;
 
-	type = (code == 0x13) ? BTINTEL_PCIE_IOSF_PRR_PLDR
-			      : BTINTEL_PCIE_IOSF_PRR_FLR;
+	top_reset = code == 0x13 && btintel_pcie_top_reset_supported(dev_data);
+	/* Share the timestamp with inc_recovery_count() so both agree on the
+	 * window.
+	 */
+	now = ktime_get_boottime_seconds();
+	/* do_top_reset() can update the window from setup() concurrently */
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	last_error = rec->last_error;
+	count = rec->count;
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
+	retry_window = now - last_error;
+
+	if (code != 0x13) {
+		type = BTINTEL_PCIE_IOSF_PRR_FLR;
+		/* The TOP reset is no more than one recovery of its own; do
+		 * not let it use up the budget of a different error.
+		 */
+		if (test_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags))
+			max_retry++;
+	} else if (top_reset && !(retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
+				  count)) {
+		type = BTINTEL_PCIE_IOSF_TOP_RESET;
+	} else {
+		type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		/* A repeated error right after a completed TOP reset gets one
+		 * PLDR; not one that already fell back to PLDR.
+		 */
+		if (top_reset &&
+		    test_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags))
+			max_retry++;
+	}
 
 	bt_dev_err(hdev, "Encountered exception err:0x%x triggering: %s", code,
-		   type == BTINTEL_PCIE_IOSF_PRR_PLDR ? "PLDR" : "FLR");
-	retry_window = ktime_get_boottime_seconds() - rec->last_error;
+		   btintel_pcie_resettype_to_str(type));
 
 	if (retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
-	    rec->count >= BTINTEL_PCIE_FLR_MAX_RETRY) {
+	    count >= max_retry) {
 		bt_dev_err(hdev, "Exhausted maximum: %d recovery attempts: %d",
-			   BTINTEL_PCIE_FLR_MAX_RETRY, rec->count);
+			   max_retry, count);
 		bt_dev_dbg(hdev, "Boot time: %lld seconds",
 			   ktime_get_boottime_seconds());
-		bt_dev_dbg(hdev, "last error at: %lld seconds",
-			   rec->last_error);
+		bt_dev_dbg(hdev, "last error at: %lld seconds", last_error);
 		return;
 	}
-	btintel_pcie_inc_recovery_count(pdev, &hdev->dev);
-	btintel_pcie_request_reset(dev_data, type);
+
+	if (btintel_pcie_request_reset(dev_data, type)) {
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
+		btintel_pcie_inc_recovery_count(pdev, &hdev->dev, now);
+	}
 }
 
 static bool btintel_pcie_wakeup(struct hci_dev *hdev)
@@ -5340,6 +6217,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	spin_lock_init(&data->ipc_lock);
 	spin_lock_init(&data->dev_mem_lock);
 	mutex_init(&data->mac_access_lock);
+	spin_lock_init(&data->reset_gate_lock);
 	mutex_init(&data->rfkill_doorbell_lock);
 
 	init_waitqueue_head(&data->gp0_wait_q);
@@ -5453,6 +6331,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 
 static void btintel_pcie_remove(struct pci_dev *pdev)
 {
+	struct btintel_pcie_dev_recovery *rec;
 	struct btintel_pcie_data *data;
 
 	data = pci_get_drvdata(pdev);
@@ -5477,9 +6356,28 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	 * within the reset work itself (PLDR device_reprobe path) to avoid
 	 * deadlock. current_work() returns the work_struct of the caller if
 	 * we are in a workqueue context.
+	 *
+	 * If a queued reset_work is cancelled before it runs, release the
+	 * pci_dev reference that it owned. The TOP reset intent is dropped
+	 * either way, as no setup() will run to consume it.
 	 */
-	if (current_work() != &data->reset_work)
-		disable_work_sync(&data->reset_work);
+	if (current_work() != &data->reset_work) {
+		/* Tell a running reset_work to stop retrying the device lock
+		 * that remove() holds.
+		 */
+		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+		if (disable_work_sync(&data->reset_work))
+			pci_dev_put(pdev);
+
+		rec = btintel_pcie_get_recovery(pdev,
+						data->hdev ? &data->hdev->dev : NULL);
+		if (rec) {
+			clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				  &rec->flags);
+			clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE,
+				  &rec->flags);
+		}
+	}
 
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_synchronize_irqs(data);
@@ -5791,6 +6689,42 @@ static void btintel_pcie_yoyo_at_d3_entry(struct btintel_pcie_data *data)
 			    BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS);
 }
 
+/* Interrupts that a reset failing during suspend left disabled, and a WiFi
+ * request that it left pending, are taken up when the device leaves suspend.
+ */
+static void btintel_pcie_set_suspended(struct btintel_pcie_data *data,
+				       bool suspended)
+{
+	struct btintel_pcie_dev_recovery *rec;
+	bool deferred = false;
+	unsigned long flags;
+
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (suspended) {
+		set_bit(BTINTEL_PCIE_SUSPENDED, &data->flags);
+	} else {
+		clear_bit(BTINTEL_PCIE_SUSPENDED, &data->flags);
+		deferred = test_and_clear_bit(BTINTEL_PCIE_IRQS_DEFERRED,
+					      &data->flags);
+	}
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	if (!deferred)
+		return;
+
+	/* Resume unmasks the causes that suspend masked once it is ready */
+	btintel_pcie_enable_interrupts(data);
+	btintel_pcie_mask_hw_rfkill(data);
+	btintel_pcie_mask_fwtrig(data);
+	btintel_pcie_mask_gp1(data);
+
+	/* A WiFi request that a failed reset left for resume */
+	rec = btintel_pcie_get_recovery(data->pdev, &data->hdev->dev);
+	if (rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags))
+		btintel_pcie_queue_reset(data, BTINTEL_PCIE_IOSF_PRR_PLDR, true,
+					 true);
+}
+
 static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -5815,8 +6749,15 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	if (dxstate == BTINTEL_PCIE_STATE_D3_COLD)
 		btintel_pcie_yoyo_at_d3_entry(data);
 
+	/* Stop a reset that is queued or retrying from touching the device
+	 * from here on, and keep a failed one from enabling the interrupts
+	 * masked below.
+	 */
+	btintel_pcie_set_suspended(data, true);
+
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_mask_fwtrig(data);
+	btintel_pcie_mask_gp1(data);
 	btintel_pcie_synchronize_irqs(data);
 	cancel_delayed_work_sync(&data->hw_rfkill_work);
 
@@ -5829,6 +6770,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	cancel_delayed_work_sync(&data->user_dump_work);
 	flush_work(&data->fwtrigger_work);
 	flush_work(&data->coredump_work);
+	flush_work(&data->mbox_work);
 
 	if (data->log_mask & BTINTEL_PCIE_LOG_SX)
 		bt_dev_info(data->hdev,
@@ -5842,7 +6784,9 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	err = btintel_pcie_set_dxstate(data, dxstate);
 
 	if (err) {
+		btintel_pcie_set_suspended(data, false);
 		btintel_pcie_unmask_fwtrig(data);
+		btintel_pcie_unmask_gp1(data);
 		btintel_pcie_unmask_hw_rfkill(data);
 		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
 		btintel_delayed_hw_rfkill(data, true);
@@ -5878,6 +6822,21 @@ static int btintel_pcie_freeze(struct device *dev)
 	return btintel_pcie_suspend_late(dev, PMSG_FREEZE);
 }
 
+/* Halt the core for a reset requested on the way out of suspend. A WiFi halt
+ * is taken over, so that a failed PLDR leaves the core halted, as with a
+ * hardware exception. This is decided under reset_gate_lock, as
+ * btintel_pcie_reset_failed() releases that halt there.
+ */
+static void btintel_pcie_halt_core(struct btintel_pcie_data *data)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+}
+
 static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -5894,13 +6853,17 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 
 	start = ktime_get();
 
+	btintel_pcie_set_suspended(data, false);
+
 	/* S3 and S4 may cut power, erasing the firmware. Force FLR to recover
 	 * instead of a normal D0 transition.
 	 */
 	if (mesg.event == PM_EVENT_RESTORE ||
 	    (mesg.event == PM_EVENT_RESUME &&
 	     pm_suspend_target_state == PM_SUSPEND_MEM)) {
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		/* A failed reset keeps the device, so GP1 must not stay masked */
+		btintel_pcie_unmask_gp1(data);
+		btintel_pcie_halt_core(data);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 		return 0;
 	}
@@ -5912,6 +6875,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	 * a later recovery does not leave it masked.
 	 */
 	btintel_pcie_unmask_fwtrig(data);
+	btintel_pcie_unmask_gp1(data);
 
 	if (err) {
 		bt_dev_err(data->hdev, "Failed to set D0 state (%d)", err);
@@ -5949,7 +6913,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 		btintel_pcie_queue_coredump(data,
 					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
 					    BTINTEL_PCIE_TP_FW_ASSERT);
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		btintel_pcie_halt_core(data);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 	}
 	return err;
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index f4e804e133b7..6de4870d5bb7 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -12,6 +12,7 @@
 #define BTINTEL_PCIE_CSR_BASE			(0x000)
 #define BTINTEL_PCIE_CSR_FUNC_CTRL_REG		(BTINTEL_PCIE_CSR_BASE + 0x024)
 #define BTINTEL_PCIE_CSR_HW_REV_REG		(BTINTEL_PCIE_CSR_BASE + 0x028)
+#define BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR	(BTINTEL_PCIE_CSR_BASE + 0x02C)
 #define BTINTEL_PCIE_CSR_RF_ID_REG		(BTINTEL_PCIE_CSR_BASE + 0x09C)
 #define BTINTEL_PCIE_CSR_BOOT_STAGE_REG		(BTINTEL_PCIE_CSR_BASE + 0x108)
 #define BTINTEL_PCIE_CSR_IPC_CONTROL_REG	(BTINTEL_PCIE_CSR_BASE + 0x10C)
@@ -26,6 +27,7 @@
 #define BTINTEL_PCIE_CSR_MBOX_3_REG		(BTINTEL_PCIE_CSR_BASE + 0x178)
 #define BTINTEL_PCIE_CSR_MBOX_4_REG		(BTINTEL_PCIE_CSR_BASE + 0x17C)
 #define BTINTEL_PCIE_CSR_MBOX_STATUS_REG	(BTINTEL_PCIE_CSR_BASE + 0x180)
+#define BTINTEL_PCIE_CSR_RESET_DEBUG_AD	(BTINTEL_PCIE_CSR_BASE + 0x220)
 #define BTINTEL_PCIE_PRPH_DEV_ADDR_REG		(BTINTEL_PCIE_CSR_BASE + 0x440)
 #define BTINTEL_PCIE_PRPH_DEV_WR_REG		(BTINTEL_PCIE_CSR_BASE + 0x454)
 #define BTINTEL_PCIE_PRPH_DEV_RD_REG		(BTINTEL_PCIE_CSR_BASE + 0x458)
@@ -148,6 +150,13 @@
 #define BTINTEL_PCIE_PAGING_NUM_PAGES		256
 #define BTINTEL_PCIE_PAGING_PAGE_SIZE		(4 * 1024)
 
+#define BTINTEL_PCIE_SUBSYSTEM_ID_PEP	0x0012
+
+#define BTINTEL_PCIE_TOP_RESET_DBG_RESET_REG		0x0AAAFFFF
+#define BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET	BIT(9)
+#define BTINTEL_PCIE_SCU_CORE_IDLE_SET			0x0000000F
+#define BTINTEL_PCIE_SCU_CORE_IDLE_RESET		0x0000000E
+
 /* Causes for the FH register interrupts */
 enum msix_fh_int_causes {
 	BTINTEL_PCIE_MSIX_FH_INT_CAUSES_0	= BIT(0),	/* cause 0 */
@@ -186,6 +195,26 @@ enum {
 	BTINTEL_PCIE_SETUP_DONE,
 	BTINTEL_PCIE_MAIL_BOX_INTR,
 	BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING,
+	BTINTEL_PCIE_TOP_RESET,
+	BTINTEL_PCIE_PLDR_RETRY,
+	BTINTEL_PCIE_SETUP_FAILED,
+	BTINTEL_PCIE_WIFI_HALT,
+	BTINTEL_PCIE_REMOVING,
+	BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+	BTINTEL_PCIE_HWEXP_PENDING,
+	BTINTEL_PCIE_SUSPENDED,
+	BTINTEL_PCIE_IRQS_DEFERRED,
+};
+
+/* Bit numbers for struct btintel_pcie_dev_recovery::flags, which outlives
+ * the device data across a reprobe
+ */
+enum {
+	BTINTEL_PCIE_REC_MBOX_TOP_RESET,
+	BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED,
+	BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+	BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+	BTINTEL_PCIE_REC_TOP_RESET_DONE,
 };
 
 enum btintel_pcie_tlv_type {
@@ -215,14 +244,25 @@ enum msix_mbox_int_causes {
 enum btintel_pcie_reset_type {
 	BTINTEL_PCIE_IOSF_PRR_FLR = 0,
 	BTINTEL_PCIE_IOSF_PRR_PLDR = 1,
+	BTINTEL_PCIE_IOSF_TOP_RESET = 2,
 };
 
-enum btintel_pcie_mbox_msg {
+enum btintel_pcie_mbox1_msg {
 	BTINTEL_PCIE_NO_USE = 0,
-	BTINTEL_PCIE_TOP_SILENT_RESET,
-	BTINTEL_PCIE_SB_AUDIO_DEVICE_REPORT,
-	BTINTEL_PCIE_BUILD_SPECIFIC_RESOURCES_MAPPING,
-	BTINTEL_PCIE_LAST_MESSAGE = 4095
+	BTINTEL_PCIE_TOP_SILENT_RESET = 1,
+	BTINTEL_PCIE_SB_AUDIO_DEVICE_REPORT = 2,
+	BTINTEL_PCIE_BUILD_SPECIFIC_RESOURCES_MAPPING = 3,
+	BTINTEL_PCIE_CNVI_SCU_REG_MAIN_FSM_STICKY = 0xC08,
+	BTINTEL_PCIE_LAST_MESSAGE = 0xFFF,
+};
+
+enum btintel_pcie_mbox2_msg {
+	BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST = 257, /* 0x101 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_ACK = 513, /* 0x201 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_NACK = 514, /* 0x202 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_REQ_ROLE_SWITCH = 515, /* 0x203 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_NO_RESPONSE = 771, /* 0x303 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_RESPONSE_INVALID = 4095, /* 0xFFF */
 };
 
 #define BTINTEL_PCIE_MSIX_NON_AUTO_CLEAR_CAUSE	BIT(7)
@@ -779,6 +819,7 @@ struct btintel_pcie_page_table {
  * @irq_lock: spinlock for MSI-X
  * @hci_rx_lock: spinlock for HCI RX flow
  * @ipc_lock: protects IPC control writes and the rfkill wait state
+ * @reset_gate_lock: orders reset requests against the setup() entry
  * @base_addr: pci base address (from BAR)
  * @msix_entries: array of MSI-X entries
  * @msix_enabled: true if MSI-X is enabled;
@@ -842,6 +883,8 @@ struct btintel_pcie_data {
 	 * with the target accesses done under it. Held across sleeping calls.
 	 */
 	struct mutex	mac_access_lock;
+	/* lock to order reset requests against the setup() entry */
+	spinlock_t	reset_gate_lock;
 
 	void __iomem	*base_addr;
 
@@ -915,6 +958,7 @@ struct btintel_pcie_data {
 	atomic64_t	last_dump_jiffies64;
 
 	bool		pcie_alloc_init;
+	u32			top_reset_expires;
 };
 
 static inline u32 btintel_pcie_rd_reg32(struct btintel_pcie_data *data,
-- 
2.56.1

