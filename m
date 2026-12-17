Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524221;
	b=3rf6VBxT6Um2QwfLD1JGktiAxJHUC+ujhhvmqDQmI6UGt/5DowuwWYDfNLG6cuIwic1r
	 ANgc3mfY3WP7fw6NCYOhFMgW9v4MGCP/AUqbwENNJaf/qMarHh+64ojR/dS5RQy+kzofA
	 fybSUdwdQITZG4E8xxM5+pG2UbO3bKz8tzvMqhl4HHMsntJkbdjhwdZrpKtZSQ3vRnA/R
	 MrGR1cVo0/WaCHLepCDIA6+XisUZGUAkR/LDkGc35sYkNYkb2m8l5vGXevRLIUZS6MmnK
	 uwkqVfV0/H9XRGCqcmn7AdQ6XJNDUibjeB9hh4g1lx4OE8bV39CdAB11QuQZ1gZjang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EDR9x+xj/irtwxNTCQSwd8jEdAcbFpYBXHh+bAp5Ohg=;
	b=DgaDvljQp+QkuIaYpcenUu2odQvCsnSFHnKaKs7AQOl0u/DbmhWsZaM2rNeJIuhXzkvh
	 4fdkUa7tPHzxDxdL1EZww2cE7BYDdGZxXmi8H1JrxZ3og8h2wdL/S03aPimmAGqK7gn/o
	 kns8OAxNsn6/6ud3UKdO9kP1BArJnss6LSbUgZw3neXLZRSiifiZba/sB6WKnnD/cLGsj
	 MT8SmI4Og0mG5xXOb38FpRu5xEbUovf08dke6ecqCCyZqe3mQ6MyEu4J5SRu04g4Psj7f
	 YTKXNDAQDa6oOQrMUI9wdAkAMHnoCz5NTtvONb2LaZr7zsTYhG9No9qVuMUDAyog3rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjixdmQw;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3391606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3391606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjixdmQw
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso274745e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524220; x=1798129020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EDR9x+xj/irtwxNTCQSwd8jEdAcbFpYBXHh+bAp5Ohg=;
        b=EjixdmQwRUxHa/GXYz4BJKOuENgzcdo6Xxu5RcUBL9b2OtTDOtyilJ6cSI75kUaDP0
         +E8ze2tQ+tYomLN3y0ayjtr8pir5LIdxgEl3EbdCb5vjjOZugjMwvWqlJ19Dgk+WyoHU
         BJtSslNbxlHUdkbjLojCwrupQ4KyoXjlJE16NHWx1Hwa1969p00REBd7olgTjZsX0Ga3
         +/9wJ1mdcVx0juWvNFPDE2pbJYZTbr40tHDIhYUNthXa2m2uIwO8Znu6E2JNNfJ8NvT8
         9yRIMF+mlkBI5qxWCjU0ESRHYxejdeRZPCFB9aSSsEioYN6uVvh/UBqHH6ar0d4Ll9QU
         f+Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524220; x=1798129020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EDR9x+xj/irtwxNTCQSwd8jEdAcbFpYBXHh+bAp5Ohg=;
        b=mOZKz/ByyitUPhfYZDGQ5pMwz0aMFgrPYUgOY6NtZ52euN6GMqr9urRsahWehitbji
         61l5/XUl7qzGYq3hB8yyCqh9PBiDqbbs3FQoOWHQFeVx07B8q3C2Z+xGcuXaanFASJ/8
         ABcvMpVMtYJNaz5jIozopJQ3Qp4BQzGaLrNBSQ831pXcg3LQJQlK2LlBd8xvHUfbSd0v
         0lAMtDOxhLmDlFf5JiUJSK9oQ624tPI5H4xhazdchvPWahDaRAtTgdRbrnfwHnNzTB0Q
         Lu5UKnWIcsUQSgd12Nm+48jsMI/7d+5LCNQ8AqIxDVyFsPWX2PTqdkCjE+jVZ8LSMpp/
         KW7Q==
X-Gm-Message-State: AB4q+uF4QY2QDzDsNsa4NrHWM7Q6BivpyXt7lNCJQluyzjmd2KaZkTGN
	mS+hl6rJ7cDLV2fXzRCVyCMpOBnuBEHv41hLtV5ff4BlMtIWLopZe+QgV/eYRya4ZZw=
X-Gm-Gg: AZFdTZeYigjeMXwEqhmHhklVWXPsoNPMmaKA2jrIRpIdq7zMI85soAmeQzL2MUAHazr
	iCRzIqvfeq6gmngsUHCXC6UJDCbsTWGEAo8VlS6sX9fOa3ZuhKMLSF9MdjyXSyJpV5SGstoZoZr
	5ncqSvD6sSgCJG731flVXlNLpziIBr2GXMX09gwgq1bkasvpI10sJdvRDDCh1ndPcsP0v/XjX3n
	f2pYDrGZ+D6bwLuS2D1In1edOjDs7KymFYERGtRCNz1VJ0Frxhch4L9j2nJLtzpKBvkHm3UNrOP
	EcGJEou1KEcDXhS9QCTl/RcHK4e2QiP3iYmzIe90OLsQ81AoM1bIeci52jXkNDl9Xkn/ao7JRgO
	2iGLjkVuUjGodden+DnWetX0Qe3x1f3VeZP8LtDlam/TVwTi1yXsTVs6szVVSJWV+A+VxcSVoeV
	d+MI6mQ56SGITZRa2H/5Cv377ZU4SoAYWrOO/zJk/7C1EM5NV1ZyHz9Q7UKJHIMXaXIgF61tIrz
	wo44EKYzg9gKpk6HaBK+hescDxQOAzzIuL2WJ/mJSB7i916uNlGU4bEUHlJEWemWRqkOCgY99dv
	3dQIUgkKpOffYdJKMaEO2L052KHDni3oetXu0ShGirISo0J/8rGravVxAIxWqzs6K1Ai/fJnZie
	keGEYZLUmsbcCiS4BaY6ScyjeGseddQHn2itwb61Jo5iZw2+cmfG7IGdGyTfPgmxekyUDJcCHQP
	er
X-Received: by 2002:a05:6122:e449:b0:5f0:12ff:aaf1 with SMTP id 71dfb90a1353d-5f1bfb4b7a6mr1125277e0c.10.1797524219455;
        Thu, 17 Dec 2026 08:16:59 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a18b5dc791sm1239406241.4.2026.12.17.08.16.58
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:16:58 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v3 2/4] Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
Date: Thu, 17 Dec 2026 11:16:45 -0500
Message-ID: <20261217161647.753254-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217161647.753254-1-luiz.dentz@gmail.com>
References: <20261217161647.753254-1-luiz.dentz@gmail.com>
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

Pass the next setup action across FLR. Wait for the first GP1 reply
and then boot stage zero on GP0. Bound the role-switch extension and
clear the request bit on all exits. Serialize removal notification with
arming the completion.

Drain ROM RX reposting before hardware reset or IRQ teardown. Reject
late reposts when the handshake has already ended. Fall back to PLDR
once on failure. Grant post-TOP credit at setup completion, including
an early exception that needs the additional recovery attempt.
Leave initiation disabled until the WiFi follower path is installed.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v3:
- Grant post-TOP credit at setup completion or for an early exception,
  rather than at the start of firmware download.

Changes in v2:
- Serialize completion arming with removal and drain ROM RX restart
  before reset. Split the timed wait from scratch register cleanup.
- Discard post-TOP credit when admitting a new reset.

v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 256 +++++++++++++++++++++++++++++--
 drivers/bluetooth/btintel_pcie.h |  11 ++
 2 files changed, 250 insertions(+), 17 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 71491d515b3d..865ca05eaece 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -81,9 +81,12 @@ enum btintel_phase {
 	RESET_SETUP,
 	RESET_IDLE,
 	RESET_FAILED,
+	TOP_WAIT,
 	RESET_FLR,
 	RESET_PLDR,
 	RESET_VENDOR,
+	TOP_PREPARE,
+	TOP_COMPLETE,
 };
 
 /* PCI device_lock serializes binding changes. Only history and the next
@@ -93,6 +96,8 @@ struct btintel_pcie_dev_recovery {
 	struct list_head list;
 	time64_t expires;
 	bool recovering;
+	enum btintel_phase next;
+	bool extra;
 	bool deferred;
 	char name[];
 };
@@ -113,6 +118,11 @@ struct btintel_reset {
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
@@ -138,6 +148,8 @@ static bool btintel_pcie_resetting(struct btintel_pcie_data *data)
 /* Wait for the firmware to answer the D3 entry (D3_START) dump doorbell */
 #define BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS	2000
 
+#define TOP_REPLY_MS		250
+#define TOP_ROLE_SWITCH_MS	5000
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
 #define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
@@ -715,13 +727,37 @@ static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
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
+	if (READ_ONCE(data->reset->phase) != TOP_WAIT)
+		return -ECANCELED;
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
@@ -743,7 +779,18 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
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
@@ -789,6 +836,9 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 		return -ETIME;
 	}
 
+	if (top_rom)
+		return btintel_pcie_restart_rx(data);
+
 	if (wait_on_alive) {
 		ret = wait_event_timeout(data->gp0_wait_q,
 			data->gp0_received ||
@@ -2613,6 +2663,48 @@ static int btintel_parse_mbox_tlv(struct btintel_pcie_data *data)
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
+static void btintel_top_mailbox(struct btintel_pcie_data *data)
+{
+	struct btintel_pcie_mbox *mb = &data->mbox;
+	struct btintel_reset *r = data->reset;
+	u32 status = mb->mbox_status;
+
+	/* MBOX2 may arrive in a later GP1 interrupt. */
+	if (status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1)
+		r->fragment = mb->mbox1 == BTINTEL_PCIE_TOP_SILENT_RESET;
+	if (!r->fragment || !(status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2))
+		return;
+	r->fragment = false;
+	btintel_top_reply(data, mb->mbox2);
+}
+
 static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 {
 	bool target_access = false;
@@ -2636,6 +2728,7 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 		if (target_access)
 			addr = data->mbox.mbox2;
 	}
+	btintel_top_mailbox(data);
 
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3) {
 		data->mbox.mbox3 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_3_REG);
@@ -2735,9 +2828,7 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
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
@@ -3434,6 +3525,10 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 			return;
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		WRITE_ONCE(data->reset->exception, true);
+		if (data->reset->phase == TOP_WAIT) {
+			complete(&data->reset->reply);
+			wake_up(&data->gp0_wait_q);
+		}
 	}
 
 	btintel_pcie_queue_hwexp(data);
@@ -4938,11 +5033,17 @@ static int btintel_pcie_request_reset(struct btintel_pcie_data *data,
 		return -ENODEV;
 	if (btintel_pcie_resetting(data))
 		return -ECANCELED;
-	if (limit && (rec->recovering || now < rec->expires))
-		return -ENOSPC;
+	if (limit && (rec->recovering || now < rec->expires)) {
+		if (!rec->extra)
+			return -ENOSPC;
+		if (action == TOP_PREPARE)
+			action = RESET_PLDR;
+	}
 	if (limit)
 		rec->expires = now + BTINTEL_PCIE_RESET_WINDOW_SECS;
+	/* Only a BT error and its TOP continuation own recovery. */
 	rec->recovering = limit;
+	rec->extra = false;
 	WRITE_ONCE(r->phase, action);
 	btintel_queue_reset(r);
 	return -ECANCELED;
@@ -4958,25 +5059,20 @@ static void btintel_pcie_reset(struct btintel_pcie_data *data,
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
@@ -5029,11 +5125,75 @@ static int btintel_pcie_download(struct hci_dev *hdev)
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
+static int btintel_top_wait(struct btintel_pcie_data *data)
+{
+	struct btintel_reset *r = data->reset;
+	unsigned long now, remaining;
+
+	if (!wait_for_completion_timeout(&r->reply,
+					 msecs_to_jiffies(TOP_REPLY_MS)))
+		return -ETIMEDOUT;
+
+	while (!btintel_top_finished(data)) {
+		scoped_guard(spinlock, &r->lock) {
+			now = jiffies;
+			if (time_after_eq(now, r->deadline))
+				return -ETIMEDOUT;
+			remaining = r->deadline - now;
+		}
+		wait_event_timeout(data->gp0_wait_q,
+				   btintel_top_finished(data), remaining);
+	}
+	return 0;
+}
+
+/* Remove wakes both waits and waits for setup to clear the scratch
+ * bit before resetting the controller. A later ACK cannot
+ * shorten a role switch and duplicate messages cannot renew the deadline.
+ */
+static int btintel_pcie_top_reset(struct btintel_pcie_data *data)
+{
+	struct btintel_data *intel = hci_get_priv(data->hdev);
+	struct btintel_reset *r = data->reset;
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
+	if (!err)
+		err = btintel_top_wait(data);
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
+	bool top, post_top;
 	int err;
 
 	/* The phase excludes suspend and reset. Use a separate mutex for
@@ -5047,12 +5207,47 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 			return -EBUSY;
 		clear_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
 		WRITE_ONCE(r->phase, RESET_SETUP);
+		top = rec->next == TOP_WAIT;
+		post_top = rec->next == TOP_COMPLETE;
+		if (top)
+			btintel_set_flag(hdev, INTEL_TOP_RESET);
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
+		err = btintel_pcie_request_reset(data, next, false);
+		rec->recovering = true;
+		return err;
+	}
 	WRITE_ONCE(r->phase, RESET_FAILED);
+	/* Grant the post-TOP retry only to a completed setup or its
+	 * early exception, never to an unrelated handoff.
+	 */
+	if (post_top && (!err || r->exception)) {
+		rec->expires = ktime_get_boottime_seconds() +
+			       BTINTEL_PCIE_RESET_WINDOW_SECS;
+		rec->extra = true;
+	}
 	if (r->exception) {
 		err = btintel_pcie_request_reset(data, RESET_PLDR, true);
 		if (err == -ECANCELED)
@@ -5079,8 +5274,15 @@ static void btintel_pcie_free_restart_list(void)
 	}
 }
 
+static void btintel_clear_handoff(struct btintel_pcie_dev_recovery *rec)
+{
+	rec->next = RESET_NEW;
+	rec->extra = false;
+}
+
 static void btintel_drop_intent(struct btintel_pcie_dev_recovery *rec)
 {
+	btintel_clear_handoff(rec);
 	rec->recovering = false;
 	rec->deferred = false;
 }
@@ -5360,7 +5562,9 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 	enable_delayed_work(&data->hw_rfkill_work);
 
 	guard(spinlock)(&r->lock);
+	/* A failed reset supersedes any handoff not yet taken by setup. */
 	r->history->recovering = false;
+	btintel_clear_handoff(r->history);
 
 	guard(spinlock)(&data->irq_lock);
 	latched = btintel_claim_hwexp(data);
@@ -5415,6 +5619,10 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	action = r->phase;
 	spin_unlock(&r->lock);
 
+	/* Drain any ROM repost that started before TOP_WAIT ended. */
+	mutex_lock(&r->rx_lock);
+	mutex_unlock(&r->rx_lock);
+
 	disable_work_sync(&data->user_dump_req_work);
 
 	btintel_pcie_mask_hw_rfkill(data);
@@ -5458,7 +5666,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		err = btintel_pcie_retry_flr(data);
 		if (err && err != -EAGAIN && err != -EBUSY &&
 		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
-		    READ_ONCE(r->exception)) {
+		    (READ_ONCE(r->exception) || action != RESET_FLR)) {
 			action = RESET_PLDR;
 			err = btintel_pcie_perform_pldr(data);
 		}
@@ -5478,6 +5686,12 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	 */
 	pdev = pci_dev_get(data->pdev);
 	r->owner = NULL;
+	if (action == TOP_PREPARE)
+		rec->next = TOP_WAIT;
+	else if (action == TOP_COMPLETE)
+		rec->next = TOP_COMPLETE;
+	else
+		rec->next = RESET_NEW;
 	mutex_unlock(&r->run);
 	err = device_reprobe(&pdev->dev);
 	device_lock(&pdev->dev);
@@ -5705,6 +5919,8 @@ static int btintel_pcie_bind(struct pci_dev *pdev,
 		return err;
 	data->reset->history = rec;
 	data->reset->owner = data;
+	init_completion(&data->reset->reply);
+	mutex_init(&data->reset->rx_lock);
 	mutex_init(&data->reset->run);
 	mutex_init(&data->reset->setup);
 	spin_lock_init(&data->reset->lock);
@@ -5852,12 +6068,16 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	 */
 	scoped_guard(spinlock, &data->dev_mem_lock)
 		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	scoped_guard(spinlock, &data->reset->lock)
+		complete(&data->reset->reply);
 	wake_up(&data->tx_wait_q);
 	wake_up(&data->gp0_wait_q);
 	scoped_guard(mutex, &data->reset->run)
 		data->reset->owner = NULL;
 	mutex_lock(&data->reset->setup);
 	mutex_unlock(&data->reset->setup);
+	mutex_lock(&data->reset->rx_lock);
+	mutex_unlock(&data->reset->rx_lock);
 
 	disable_work_sync(&data->user_dump_req_work);
 	disable_work_sync(&data->coredump_work);
@@ -6187,6 +6407,7 @@ static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 		return -EBUSY;
 	scoped_guard(spinlock, &r->lock) {
 		if (r->owner && r->phase != RESET_SETUP &&
+		    r->phase != TOP_WAIT &&
 		    !(hci_dev_test_flag(data->hdev, HCI_SETUP) &&
 		      work_busy(&data->hdev->power_on)))
 			r->suspended = true;
@@ -6202,6 +6423,7 @@ static int btintel_pcie_suspend_end(struct btintel_pcie_data *data, bool flr)
 	guard(spinlock)(&r->lock);
 	r->suspended = false;
 	if (flr) {
+		btintel_clear_handoff(r->history);
 		r->history->recovering = false;
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		if (r->phase != RESET_PLDR && r->phase != RESET_VENDOR)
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

