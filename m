Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451841;
	b=sXm8ZYz+MnnEko/D/EdUD3nzphhXg3JgFS/bvKuA+9HzOewHyCsi9plWFOmLF2JZM/4J
	 rNjkQcbTKW5IqAntr5G7PCR9xBCA/aGAcLf48XaqVJ2f07GAPxHgLwWLQ0dStWeiYeAHW
	 eJO480Rp4Uor1kL/eGRimbR4ui8vnSnO5xL0x84e68hIUJFe9w7BL+qEGcVAiMbqOMnV7
	 FYXWnayd6bY0ksbyHpYGmWN+VsGVQsBmNZSmJy23FVUlJLsXkHUKgByWSMyznPeGotGo7
	 1UzdRfpZb2PwK3w9iEpf4tWj7WsQm4cSTLTGRYy0m6yYzYPpmrkzmWz6MujdrhwajNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JklAnB2fpJoTbr90+eGikJvbBwH7Y6qbxpNIL8sGhdo=;
	b=UMp5jieN18hGPOJnuVayafsiPT4pxO+KfkOgAIOdoeg0zLMuKyM5pPyBnbQZIX8FOve+
	 tFmlwBgbLGMXu3G0cyI9f816xCuRyDwYP5QeCPn5tP5g8RteweElHvVerYrrKmpvk1iP4
	 X3WN3SJQoFjRC0KSuitVWf86TqnkeewLesehlGqoDwsDR22wAev5TZK3KAjtJZLSXoXQx
	 27xeSngo9uMnzSI32J2TnZnd3CaF+7LaXsY3KD8/mhUyr4iMRdsnCRSA329XeN1Q2CqfN
	 ZrgQuk9O31+q3UQp1Emo+hyRHSuNXvK809jQlbz2d1J9RDRj4JzZ9GVwN0BM9fzIGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOXsF0fB;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6A3606A68C
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 20:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6A3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOXsF0fB
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0389a4086so1287744e0c.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 12:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451839; x=1798056639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JklAnB2fpJoTbr90+eGikJvbBwH7Y6qbxpNIL8sGhdo=;
        b=nOXsF0fBuA9+Jxq7DhG42qk3wLjd/1JLRXvCru6O37NhkkL0WhKY5Rdof8uF4AHTaQ
         mTTJDi3gC0EH+cg1kqPCuqdoLOvaf1EqnOcPQPfvnsEOTtm5EnvKYklSaHKQbzHOB5kI
         PSNx0GSUfqlxAEqB94pIVEy7ZmTTkP9KI+K6nPefbhQJ45KjB/eWOetw5r/+6Rqs4xQu
         w8eRsI8eC0wMp302IfDirzyoFyx7KCfEi68yI/tE38YgMhXgCvcQhxkD0h4dDPZS1Ajp
         E/wL7a6vBs2HyTvUsuK6nAnBfViCcCiu7xxO1r9NQaYXiN6ZdQlr09cLZ5I6soAvPVqH
         dDnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451839; x=1798056639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JklAnB2fpJoTbr90+eGikJvbBwH7Y6qbxpNIL8sGhdo=;
        b=eYDS6w9kB3EBOIm3Tx2JtMldwssyMKkLTjwoOKwXrhI+MY0vGPZW67Ru+NAfgyQOZM
         JEQQtbTuaKHfQ9aqN2tccccTWmCvK+0Gc5Mn/wcmXMWYNLtLtxT3Q1VYzQSbyPGvFWm4
         OBXZgEJ1P0hmXHVymmj1UrW0bw0K/dweFg8Tk4lcgbZ8Q8+IJOUC0fpeGExb5npKxYzm
         AkdSHkOwYwrRMcZhABD/oi8z9NJPumRxzhOEYrE+kVLUTf1Pu9qk5G4jp2nhyhbig10S
         3Pzz0C/YVOgzXTfKflKM4GnPTIIoWaO9kmE9e33mq6syGMd8fcOzdaMAM2ou8wBHmo7C
         9Tdg==
X-Gm-Message-State: AB4q+uH6ktq6LJZq4mnAzz/NnARGb1nkEcdYt3ZvxyIEKaihyO00NeFY
	ApIOu6VtPoLZw1cq5B0BxMlwDw70YvjRhQ0u49up3GkFcZdj48WaNStSWLaMw0pc
X-Gm-Gg: AZFdTZfThrqKShCvmkRIfligpRsC0cEG/Z+QomNitrymeRnpUgdOX0yL+R9j6gVLAvI
	YLi8xOIEm0ZRM4xt/Kra2yfp2dsVwor2Z+n7VYirXPhMPTXMYXImtMNg9zZCraW/smKzGjmPWe4
	XZkcvGzByVCAzdPJmRqRhqlBMj90NdRCIQ3mN+jc0d2aQ/wvt+Lr78la33Xmy3barW+u5VDniww
	TJA4ASzYOGYskEMicts8LXVmdMp+bp728Yo2j7NGv2orOfPV8r8pAsNNfVOrNM5pG9Aq0kv9f6Y
	HEr9qj4WZUeQ+Dbl17r0nbBObBR5ns0QBS7/o5OspOe4Z4KmleXD8myXobLFt784BFnivhH7pMr
	3wPGPs8Ka9uwRtAxHn7pkwALUmUDumDwK+5bybNb4mH6XZr55XQEONHArDxim7b1dKpecTMp8Oy
	ZUXOEl582oKgjDhyz1869wjD/9H7C+JRF6jfa71c08cu/A2kPjzZ40dzqmnGKM4TcFjUpFk4hQa
	OzedXFU29en/d1NSs+CI8az5TYghTBxf4FhhBt36z5iOkhk9t8zS94ftkgT46Rpl6WsoafVYXxF
	xfxNNkbcxa8eVP97OzuIDXXYwVK8QBVjdHuGxm9F/fFahRAMf37AMIIStaurUq3BbWJ3o+Sp4Lh
	2Vkc4AQ3puorJAi7lCwB4EoxqpBg7CPpwuDGPDFu0XY9rGDwUcM6R9xx7f03uJNU81WQc1k6jGE
	OEag==
X-Received: by 2002:a05:6122:bc4:b0:5f0:4596:8a26 with SMTP id 71dfb90a1353d-5f1ab67d973mr2208988e0c.13.1797451839116;
        Wed, 16 Dec 2026 12:10:39 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b4ca7bbasm626841e0c.9.2026.12.16.12.10.38
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:10:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1 4/6] Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
Date: Wed, 16 Dec 2026 15:10:24 -0500
Message-ID: <20261216201026.345685-5-luiz.dentz@gmail.com>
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

Hand off the next setup action across FLR, not the mailbox or wait
objects. Use a completion for the first GP1 response, then wait for
boot stage zero on GP0 with a bounded role-switch extension. Serialize
ROM RX restart with vector teardown and always clear the scratch bit.

On failure select PLDR once. Preserve intent on deferred probe but
clear it on terminal failure or external removal. Leave initiation
disabled until the WiFi follower path is installed.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 drivers/bluetooth/btintel_pcie.c | 342 ++++++++++++++++++++++++-------
 drivers/bluetooth/btintel_pcie.h |  11 +
 2 files changed, 281 insertions(+), 72 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 91b95df2f23a..86bc3c622d16 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -81,8 +81,11 @@ enum btintel_phase {
 	RESET_SETUP,
 	RESET_IDLE,
 	RESET_FAILED,
+	TOP_WAIT,
 	RESET_FLR,
 	RESET_PLDR,
+	TOP_PREPARE,
+	TOP_COMPLETE,
 };
 
 /* PCI device_lock serializes binding changes. Only history and the next
@@ -92,6 +95,9 @@ struct btintel_pcie_dev_recovery {
 	struct list_head list;
 	time64_t expires;
 	bool recovering;
+	enum btintel_phase next;
+	bool extra;
+	bool deferred;
 	char name[];
 };
 
@@ -109,6 +115,11 @@ struct btintel_reset {
 	enum btintel_phase phase;
 	bool suspended;
 	bool exception;
+	struct completion reply;
+	unsigned long deadline;
+	enum { TOP_PENDING, TOP_ACK, TOP_SWITCH, TOP_NACK } response;
+	struct mutex rx_lock;
+	bool fragment;
 };
 
 static bool btintel_pcie_resetting(struct btintel_pcie_data *data)
@@ -134,6 +145,8 @@ static bool btintel_pcie_resetting(struct btintel_pcie_data *data)
 /* Wait for the firmware to answer the D3 entry (D3_START) dump doorbell */
 #define BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS	2000
 
+#define TOP_REPLY_MS		250
+#define TOP_ROLE_SWITCH_MS	5000
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
 #define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
@@ -711,13 +724,35 @@ static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
 static void btintel_pcie_reset_work(struct work_struct *wk);
 
+static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
+static int btintel_pcie_start_rx(struct btintel_pcie_data *data);
+
+/* In ROM there is no GP0 alive interrupt to restart RX. Exclude the
+ * single MSI-X thread until the last buffer is posted, and pin the vector
+ * against removal. cmd_work cannot take run while setup waits for it.
+ */
+static int btintel_pcie_restart_rx(struct btintel_pcie_data *data)
+{
+	int irq, err;
+
+	guard(mutex)(&data->reset->rx_lock);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		return -ENODEV;
+	irq = data->msix_entries[0].vector;
+	disable_irq(irq);
+	btintel_pcie_reset_ia(data);
+	err = btintel_pcie_start_rx(data);
+	enable_irq(irq);
+	return err;
+}
+
 static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 				  struct sk_buff *skb, u32 pkt_type, u16 opcode)
 {
 	int ret;
 	u16 tfd_index;
 	u32 old_ctxt;
-	bool wait_on_alive = false;
+	bool wait_on_alive = false, top_rom = false;
 	struct hci_dev *hdev = data->hdev;
 
 	struct txq *txq = &data->txq;
@@ -739,7 +774,18 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	wait_on_alive = (pkt_type == BTINTEL_PCIE_HCI_CMD_PKT &&
 		(opcode == BTINTEL_HCI_OP_RESET || opcode == HCI_OP_RESET));
 
-	if (wait_on_alive) {
+	if (wait_on_alive && READ_ONCE(data->reset->phase) == TOP_WAIT) {
+		u32 stage;
+
+		stage = btintel_pcie_rd_reg32(data,
+					      BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+		top_rom = (stage & BTINTEL_PCIE_CSR_BOOT_STAGE_ROM) &&
+			  !(stage & (BTINTEL_PCIE_CSR_BOOT_STAGE_IML |
+				     BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW));
+	}
+	if (top_rom) {
+		data->alive_intr_ctxt = BTINTEL_PCIE_FW_DL;
+	} else if (wait_on_alive) {
 		data->gp0_received = false;
 		old_ctxt = data->alive_intr_ctxt;
 		data->alive_intr_ctxt =
@@ -785,6 +831,9 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 		return -ETIME;
 	}
 
+	if (top_rom)
+		return btintel_pcie_restart_rx(data);
+
 	if (wait_on_alive) {
 		ret = wait_event_timeout(data->gp0_wait_q,
 			data->gp0_received ||
@@ -2609,6 +2658,33 @@ static int btintel_parse_mbox_tlv(struct btintel_pcie_data *data)
 	return err;
 }
 
+/* GP1 completes the mailbox wait. GP0 still owns boot stage changes. */
+static void btintel_top_reply(struct btintel_pcie_data *data, u32 msg)
+{
+	struct btintel_reset *r = data->reset;
+
+	guard(spinlock)(&r->lock);
+	if (r->phase != TOP_WAIT)
+		return;
+	if (r->response == TOP_NACK)
+		return;
+	if (msg == BTINTEL_PCIE_TOP_RESET_WIFI_REQ_ROLE_SWITCH) {
+		if (r->response != TOP_SWITCH)
+			r->deadline = jiffies +
+				msecs_to_jiffies(TOP_ROLE_SWITCH_MS);
+		WRITE_ONCE(r->response, TOP_SWITCH);
+	} else if (msg == BTINTEL_PCIE_TOP_RESET_WIFI_ACK) {
+		if (r->response == TOP_PENDING) {
+			r->deadline = jiffies + msecs_to_jiffies(TOP_REPLY_MS);
+			WRITE_ONCE(r->response, TOP_ACK);
+		}
+	} else {
+		WRITE_ONCE(r->response, TOP_NACK);
+	}
+	complete(&r->reply);
+	wake_up(&data->gp0_wait_q);
+}
+
 static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 {
 	bool target_access = false;
@@ -2618,6 +2694,9 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 	data->mbox.mbox_status = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_STATUS_REG);
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1) {
 		data->mbox.mbox1 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_1_REG);
+		/* The single GP1 thread owns split MBOX1/MBOX2 messages. */
+		data->reset->fragment = data->mbox.mbox1 ==
+					BTINTEL_PCIE_TOP_SILENT_RESET;
 		if (data->mbox.mbox1 ==
 		    BTINTEL_PCIE_BUILD_SPECIFIC_RESOURCES_MAPPING) {
 			if (data->log_mask & BTINTEL_PCIE_LOG_MBOX)
@@ -2631,6 +2710,10 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 		data->mbox.mbox2 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_2_REG);
 		if (target_access)
 			addr = data->mbox.mbox2;
+		if (data->reset->fragment) {
+			data->reset->fragment = false;
+			btintel_top_reply(data, data->mbox.mbox2);
+		}
 	}
 
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3) {
@@ -2731,9 +2814,7 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
 		signal_waitq = true;
 		break;
 	case BTINTEL_PCIE_FW_DL:
-		/* Error case is already handled. Ideally control shall not
-		 * reach here
-		 */
+		signal_waitq = READ_ONCE(data->reset->phase) == TOP_WAIT;
 		break;
 	case BTINTEL_PCIE_INTEL_HCI_RESET1:
 		if (btintel_pcie_in_op(data)) {
@@ -3430,6 +3511,10 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 			return;
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		WRITE_ONCE(data->reset->exception, true);
+		if (data->reset->phase == TOP_WAIT) {
+			complete(&data->reset->reply);
+			wake_up(&data->gp0_wait_q);
+		}
 	}
 
 	btintel_pcie_queue_hwexp(data);
@@ -4926,10 +5011,16 @@ static int btintel_pcie_request_reset(struct btintel_pcie_data *data,
 		return -ENODEV;
 	if (btintel_pcie_resetting(data))
 		return -ECANCELED;
-	if (limit && (rec->recovering || now < rec->expires))
-		return -ENOSPC;
-	if (limit)
+	if (limit && (rec->recovering || now < rec->expires)) {
+		if (!rec->extra)
+			return -ENOSPC;
+		if (action == TOP_PREPARE)
+			action = RESET_PLDR;
+	}
+	if (limit) {
 		rec->expires = now + BTINTEL_PCIE_RESET_WINDOW_SECS;
+		rec->extra = false;
+	}
 	WRITE_ONCE(r->phase, action);
 	btintel_queue_reset(r);
 	return -ECANCELED;
@@ -4945,25 +5036,20 @@ static void btintel_pcie_reset(struct btintel_pcie_data *data,
 		btintel_pcie_request_reset(data, action, limit);
 }
 
-static int btintel_pcie_download(struct hci_dev *hdev)
+static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 {
 	int err, fw_dl_retry = 0;
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
 	bool fips_crc_failed;
 
-	/* hci_register_dev() only queues setup(), so it can run before
-	 * setup_hdev() returns. hdev is registered by now; publish it so RX
-	 * and the dump workers can use it.
-	 */
-	WRITE_ONCE(data->hdev, hdev);
-
 	btintel_pcie_fatal_err_load(data);
 
 	while ((err = btintel_pcie_setup_internal(hdev, &fips_crc_failed)) &&
 	       fw_dl_retry++ < 1) {
 		if (fips_crc_failed || err == -ENODEV ||
 		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
-		    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+		    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+		    top)
 			break;
 
 		bt_dev_err(hdev, "Firmware download retry count: %d",
@@ -5016,27 +5102,116 @@ static int btintel_pcie_download(struct hci_dev *hdev)
 	return err;
 }
 
+static bool btintel_top_finished(struct btintel_pcie_data *data)
+{
+	struct btintel_reset *r = data->reset;
+
+	return test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+	       READ_ONCE(r->exception) || READ_ONCE(r->response) == TOP_NACK ||
+	       !btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+}
+
+/* setup holds run, so remove wakes both waits and waits for the scratch
+ * bit to be cleared before resetting the controller. A later ACK cannot
+ * shorten a role switch and duplicate messages cannot renew the deadline.
+ */
+static int btintel_pcie_top_reset(struct btintel_pcie_data *data)
+{
+	struct btintel_data *intel = hci_get_priv(data->hdev);
+	struct btintel_reset *r = data->reset;
+	unsigned long now, remaining;
+	int err;
+
+	if (!intel->boot_addr)
+		return -EINVAL;
+	scoped_guard(spinlock, &r->lock) {
+		if (r->exception ||
+		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+			return -ENODEV;
+		reinit_completion(&r->reply);
+		r->response = TOP_PENDING;
+		WRITE_ONCE(r->phase, TOP_WAIT);
+	}
+	btintel_pcie_set_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+				  BTINTEL_PCIE_TOP_SILENT_REQUEST);
+	err = btintel_send_intel_reset(data->hdev, intel->boot_addr);
+	if (err)
+		goto out;
+	if (!wait_for_completion_timeout(&r->reply,
+					 msecs_to_jiffies(TOP_REPLY_MS))) {
+		err = -ETIMEDOUT;
+		goto out;
+	}
+
+	while (!btintel_top_finished(data)) {
+		scoped_guard(spinlock, &r->lock) {
+			now = jiffies;
+			if (time_after_eq(now, r->deadline)) {
+				err = -ETIMEDOUT;
+				goto out;
+			}
+			remaining = r->deadline - now;
+		}
+		wait_event_timeout(data->gp0_wait_q,
+				   btintel_top_finished(data), remaining);
+	}
+out:
+	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+				  BTINTEL_PCIE_TOP_SILENT_REQUEST);
+	guard(spinlock)(&r->lock);
+	WRITE_ONCE(r->phase, RESET_SETUP);
+	return r->response == TOP_NACK || r->exception ? -EIO : err;
+}
+
 static int btintel_pcie_setup(struct hci_dev *hdev)
 {
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
 	struct btintel_reset *r = data->reset;
 	struct btintel_pcie_dev_recovery *rec = r->history;
+	bool top;
 	int err;
 
 	guard(mutex)(&r->run);
-	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
-		return -ENODEV;
 	scoped_guard(spinlock, &r->lock) {
 		if (r->suspended || btintel_pcie_resetting(data) ||
 		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 			return -EBUSY;
 		clear_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
 		WRITE_ONCE(r->phase, RESET_SETUP);
+		top = rec->next == TOP_WAIT;
+		if (top) {
+			btintel_set_flag(hdev, INTEL_TOP_RESET);
+		} else if (rec->next == TOP_COMPLETE) {
+			rec->expires = ktime_get_boottime_seconds() +
+				       BTINTEL_PCIE_RESET_WINDOW_SECS;
+			rec->extra = true;
+		}
+		rec->next = RESET_NEW;
 	}
 
-	err = btintel_pcie_download(hdev);
+	/* power_on can run before hci_register_dev() returns, including
+	 * when a pending WiFi request skips firmware download altogether.
+	 */
+	WRITE_ONCE(data->hdev, hdev);
+	err = btintel_pcie_download(hdev, top);
+	if (top) {
+		if (err == -ECANCELED &&
+		    !btintel_test_flag(hdev, INTEL_TOP_RESET))
+			err = btintel_pcie_top_reset(data);
+		else
+			err = -EIO;
+		btintel_clear_flag(hdev, INTEL_TOP_RESET);
+	}
 
 	guard(spinlock)(&r->lock);
+	if (top) {
+		enum btintel_phase next = RESET_PLDR;
+
+		if (!r->exception && !err)
+			next = TOP_COMPLETE;
+		WRITE_ONCE(r->phase, RESET_FAILED);
+		return btintel_pcie_request_reset(data, next, false);
+	}
 	WRITE_ONCE(r->phase, RESET_FAILED);
 	if (r->exception)
 		return btintel_pcie_request_reset(data, RESET_PLDR, true);
@@ -5061,44 +5236,12 @@ static void btintel_pcie_free_restart_list(void)
 	}
 }
 
-/* A failed probe leaves the device unbound without necessarily making
- * device_reprobe() fail, so check the binding as well. device_is_bound()
- * needs the device lock, which device_reprobe() has already released.
- */
-static int btintel_pcie_check_binding(struct pci_dev *pdev, const char *name,
-				      int err)
+static void btintel_drop_intent(struct btintel_pcie_dev_recovery *rec)
 {
-	bool bound;
-
-	/* device_attach() returns 1 on success. */
-	if (err > 0)
-		return 0;
-	/* Probing is deferred during system sleep transitions; the PM core
-	 * probes the device once they complete.
-	 */
-	if (err == -EPROBE_DEFER) {
-		BT_DBG("%s reprobe deferred for BDF:%s", name, pci_name(pdev));
-		return 0;
-	}
-	if (!err) {
-		device_lock(&pdev->dev);
-		bound = device_is_bound(&pdev->dev);
-		device_unlock(&pdev->dev);
-		if (!bound)
-			err = -ENODEV;
-	}
-
-	if (err)
-		BT_ERR("%s reprobe failed for BDF:%s (%d)", name,
-		       pci_name(pdev), err);
-
-	return err;
-}
-
-static int btintel_pcie_reprobe(struct pci_dev *pdev, const char *name)
-{
-	return btintel_pcie_check_binding(pdev, name,
-					  device_reprobe(&pdev->dev));
+	rec->next = RESET_NEW;
+	rec->recovering = false;
+	rec->extra = false;
+	rec->deferred = false;
 }
 
 #ifdef CONFIG_ACPI
@@ -5239,9 +5382,13 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
 	if (wifi)
 		device_unlock(&wifi->dev);
 	/* Do not detach a new driver that raced the restore. */
-	if (detached)
-		btintel_pcie_check_binding(wifi, "WiFi",
-					   device_attach(&wifi->dev));
+	if (detached) {
+		int bound = device_attach(&wifi->dev);
+
+		if (bound <= 0 && bound != -EPROBE_DEFER)
+			pci_warn(wifi, "WiFi driver not restored (%d)\n",
+				 bound ?: -ENODEV);
+	}
 	return ret;
 }
 #else
@@ -5301,13 +5448,24 @@ static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 /* FLR may have reset the controller before timing out. Neither the
  * cached boot stage nor SETUP_DONE tells us whether firmware survived.
  */
-static bool btintel_pcie_opfw_ready(struct btintel_pcie_data *data)
+static bool btintel_pcie_stage_ready(struct btintel_pcie_data *data)
 {
+	u32 expected = BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW;
 	u32 stage;
 
+	/* Before setup completes, ROM and IML can still accept firmware
+	 * downloads and mailbox requests. Neither is a valid substitute
+	 * for operational firmware after setup.
+	 */
+	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+		expected |= BTINTEL_PCIE_CSR_BOOT_STAGE_ROM |
+			    BTINTEL_PCIE_CSR_BOOT_STAGE_IML;
+
 	stage = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
-	return stage != U32_MAX && (stage & BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW) &&
+	return stage != U32_MAX && (stage & expected) &&
 	       !(stage & (BTINTEL_PCIE_CSR_BOOT_STAGE_D3_STATE_READY |
+			  BTINTEL_PCIE_CSR_BOOT_STAGE_ROM_LOCKDOWN |
+			  BTINTEL_PCIE_CSR_BOOT_STAGE_IML_LOCKDOWN |
 			  BTINTEL_PCIE_CSR_BOOT_STAGE_ABORT_HANDLER |
 			  BTINTEL_PCIE_CSR_BOOT_STAGE_DEVICE_HALTED));
 }
@@ -5343,6 +5501,10 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 	enable_delayed_work(&data->hw_rfkill_work);
 
 	guard(spinlock)(&r->lock);
+	/* A failed reset supersedes any handoff not yet taken by setup. */
+	r->history->next = RESET_NEW;
+	r->history->extra = false;
+
 	guard(spinlock)(&data->irq_lock);
 	/* A timeout reset can mask the only notification of an exception.
 	 * Claim it once even when the halted core must stay masked.
@@ -5357,7 +5519,7 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
 				      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP);
 	}
-	if (r->exception || !btintel_pcie_opfw_ready(data))
+	if (r->exception || !btintel_pcie_stage_ready(data))
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 
 	if (!test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
@@ -5443,7 +5605,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		err = btintel_pcie_retry_flr(data);
 		if (err && err != -EAGAIN && err != -EBUSY &&
 		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
-		    READ_ONCE(r->exception)) {
+		    (READ_ONCE(r->exception) || action != RESET_FLR)) {
 			action = RESET_PLDR;
 			err = btintel_pcie_perform_pldr(data);
 		}
@@ -5460,8 +5622,21 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	pdev = pci_dev_get(data->pdev);
 	r->owner = NULL;
 	rec->recovering = true;
+	if (action == TOP_PREPARE)
+		rec->next = TOP_WAIT;
+	else if (action == TOP_COMPLETE)
+		rec->next = TOP_COMPLETE;
+	else
+		rec->next = RESET_NEW;
 	mutex_unlock(&r->run);
-	btintel_pcie_reprobe(pdev, "BT");
+	err = device_reprobe(&pdev->dev);
+	device_lock(&pdev->dev);
+	if (err != -EPROBE_DEFER && !device_is_bound(&pdev->dev) &&
+	    !rec->deferred) {
+		btintel_drop_intent(rec);
+		pci_err(pdev, "BT reprobe failed (%d)\n", err ?: -ENODEV);
+	}
+	device_unlock(&pdev->dev);
 	pci_dev_put(pdev);
 	goto out;
 
@@ -5655,8 +5830,8 @@ static int btintel_pcie_setup_hdev(struct btintel_pcie_data *data)
 	return 0;
 }
 
-static int btintel_pcie_probe(struct pci_dev *pdev,
-			      const struct pci_device_id *ent)
+static int btintel_pcie_bind(struct pci_dev *pdev,
+			     struct btintel_pcie_dev_recovery *rec)
 {
 	int err;
 	bool pcie_configured = false;
@@ -5678,10 +5853,10 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 				       data->reset);
 	if (err)
 		return err;
-	data->reset->history = btintel_history(pdev);
-	if (!data->reset->history)
-		return -ENOMEM;
+	data->reset->history = rec;
 	data->reset->owner = data;
+	init_completion(&data->reset->reply);
+	mutex_init(&data->reset->rx_lock);
 	mutex_init(&data->reset->run);
 	spin_lock_init(&data->reset->lock);
 	INIT_WORK(&data->reset->work, btintel_pcie_reset_work);
@@ -5796,6 +5971,23 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	return err;
 }
 
+static int btintel_pcie_probe(struct pci_dev *pdev,
+			      const struct pci_device_id *ent)
+{
+	struct btintel_pcie_dev_recovery *rec = btintel_history(pdev);
+	int err;
+
+	if (!rec)
+		return -ENOMEM;
+	rec->deferred = false;
+	err = btintel_pcie_bind(pdev, rec);
+	if (err == -EPROBE_DEFER)
+		rec->deferred = true;
+	else if (err)
+		btintel_drop_intent(rec);
+	return err;
+}
+
 static void btintel_pcie_remove(struct pci_dev *pdev)
 {
 	struct btintel_pcie_data *data;
@@ -5811,10 +6003,13 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	 */
 	scoped_guard(spinlock, &data->dev_mem_lock)
 		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	complete(&data->reset->reply);
 	wake_up(&data->tx_wait_q);
 	wake_up(&data->gp0_wait_q);
 	scoped_guard(mutex, &data->reset->run)
 		data->reset->owner = NULL;
+	mutex_lock(&data->reset->rx_lock);
+	mutex_unlock(&data->reset->rx_lock);
 
 	disable_work_sync(&data->user_dump_req_work);
 	disable_work_sync(&data->coredump_work);
@@ -5845,7 +6040,7 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 
 	btintel_pcie_release_hdev(data);
 	if (current_work() != &data->reset->work)
-		data->reset->history->recovering = false;
+		btintel_drop_intent(data->reset->history);
 
 	/* Cleanup YoYo debug framework */
 	btintel_pcie_yoyo_cleanup(&data->yoyo);
@@ -6144,6 +6339,7 @@ static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 		return -EBUSY;
 	scoped_guard(spinlock, &r->lock) {
 		if (r->owner && r->phase != RESET_SETUP &&
+		    r->phase != TOP_WAIT &&
 		    !(hci_dev_test_flag(data->hdev, HCI_SETUP) &&
 		      work_busy(&data->hdev->power_on)))
 			r->suspended = true;
@@ -6159,6 +6355,8 @@ static int btintel_pcie_suspend_end(struct btintel_pcie_data *data, bool flr)
 	guard(spinlock)(&r->lock);
 	r->suspended = false;
 	if (flr) {
+		r->history->next = RESET_NEW;
+		r->history->extra = false;
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		if (r->phase != RESET_PLDR)
 			WRITE_ONCE(r->phase, RESET_FLR);
@@ -6232,7 +6430,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 		 */
 		if (!test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) &&
 		    !btintel_pcie_resetting(data) &&
-		    btintel_pcie_opfw_ready(data)) {
+		    btintel_pcie_stage_ready(data)) {
 			btintel_pcie_unmask_async(data);
 			if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags)) {
 				btintel_pcie_unmask_hw_rfkill(data);
@@ -6332,7 +6530,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	 * operational mode
 	 */
 
-	if (!btintel_pcie_opfw_ready(data)) {
+	if (!btintel_pcie_stage_ready(data)) {
 		bt_dev_err(data->hdev, "Controller in error state for D0 entry");
 		btintel_pcie_queue_coredump(data,
 					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 0ff14b6c4f60..1e3818ff1095 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -12,6 +12,8 @@
 #define BTINTEL_PCIE_CSR_BASE			(0x000)
 #define BTINTEL_PCIE_CSR_FUNC_CTRL_REG		(BTINTEL_PCIE_CSR_BASE + 0x024)
 #define BTINTEL_PCIE_CSR_HW_REV_REG		(BTINTEL_PCIE_CSR_BASE + 0x028)
+#define BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR	(BTINTEL_PCIE_CSR_BASE + 0x02C)
+#define BTINTEL_PCIE_TOP_SILENT_REQUEST		BIT(9)
 #define BTINTEL_PCIE_CSR_RF_ID_REG		(BTINTEL_PCIE_CSR_BASE + 0x09C)
 #define BTINTEL_PCIE_CSR_BOOT_STAGE_REG		(BTINTEL_PCIE_CSR_BASE + 0x108)
 #define BTINTEL_PCIE_CSR_IPC_CONTROL_REG	(BTINTEL_PCIE_CSR_BASE + 0x10C)
@@ -220,6 +222,15 @@ enum btintel_pcie_mbox_msg {
 	BTINTEL_PCIE_LAST_MESSAGE = 4095
 };
 
+enum btintel_pcie_mbox2_msg {
+	BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST = 257, /* 0x101 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_ACK = 513, /* 0x201 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_NACK = 514, /* 0x202 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_REQ_ROLE_SWITCH = 515, /* 0x203 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_NO_RESPONSE = 771, /* 0x303 */
+	BTINTEL_PCIE_TOP_RESET_WIFI_RESPONSE_INVALID = 4095, /* 0xFFF */
+};
+
 #define BTINTEL_PCIE_MSIX_NON_AUTO_CLEAR_CAUSE	BIT(7)
 
 /* Minimum and Maximum number of MSI-X Vector
-- 
2.56.1

