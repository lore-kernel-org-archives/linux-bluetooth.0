Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528879;
	b=QAiCgSkMlOnfyI9CCo4mYof6xyiHKgIB0+BJ7RChGJOBIhjN0v9YuMUoU9ltf6D1Mw93
	 iFFNChf4KxK6ecl6n6QNbghYNrfyaBtEI56qjPFDeUXDw1/DLhSkha3VfIZQDMOnFFkkq
	 TEs3bgvayg1aMBTwJPY3z/fOdLCOeSKv2iq6EaTZT+nykm6/HzLJ2HCKQjxl/+nLyLBkP
	 Wzw2uN8lcSxz8MlHOe9AI5aZIRm+Yv99bAx3/7dcWoewofACz0CrLPTAYLyqa88s7be3J
	 hVGWJbOGLJXx0sPrHOmMVMaOIKoUp15adfFq24/6DFsMVVc2pEL7FTvBEAScUQfjK+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/FZhHR9KfwgiYHL3Dzh1N95ULwmGlHiQIFAWEUpC7Ng=;
	b=aX/cYkZ1Fkc4eMckBmSbI2nbfib+LjnJCmRLK+rYT72Z/w73Q8pH4y1RyT9sSt6l70aB
	 jdWuXyt/uIeWu1rtvo2be8G94SOIleUBegP4nQ8lSjvTYFaux1xUOlCU5dRdiG6ZaNXXU
	 LAcA9HjVd7WknJ8gKEh5YbZhzH5PaHJqg7QfoVdsqHbKRTbEIg5CxgN98M88WwBZ3mYow
	 nHuLkub9yjVsIcvUVNH5Vizza84SGhkxl8CFQuK7G5a0EMInjvoI8dHxvbyUZyulEaI7y
	 5IbpZolMX4Fn9anIX4snaTzF69WUj9Kt2ayo593BLj85yAvng+A1Rf1cIT43i39u+Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cym0ACVn;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE6A606A337
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE6A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cym0ACVn
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so317963137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528873; x=1798133673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/FZhHR9KfwgiYHL3Dzh1N95ULwmGlHiQIFAWEUpC7Ng=;
        b=cym0ACVnh6j9kNtW7QiaG6hpHgJlppmV8ioRzE2VeY/7SbumP9ixE84kNE698o9MEm
         ztHzBxihCo2RzU2jTVmN0z7CDVLDN7IW3rEsEmNB4IKliovnhz2gvytsh4cYO5UnY+Hv
         gnUx5Tzuv4dzxn7mORTqEJEJJ/6c7ZdtCooqGKafzBnL0jiE0HA7j7tZi8JwugkubFMt
         PcFy0KqC6R+4Pw2ZcAWV1u2QtbFXTec30BaQjrRiP+vmg9QOxpj3ShbxWkIluVRpDGUz
         zBYfCywoDuTndaDMqUzuK2M8tFK3Nlvy2VTDLEdVMtmmobv20SJ+tV/Gi8AZ4OaYNu2A
         MA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528873; x=1798133673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/FZhHR9KfwgiYHL3Dzh1N95ULwmGlHiQIFAWEUpC7Ng=;
        b=v8Mx2tAKIZTn3ocJ8YGhGkGhkzcKVXaNmVVkBML25ARN2Fa737NFDbLscP+wUhd/7F
         dUsHlt4WlaRuWDg+XR/YQHdTJTB7FH832r5mQ42N0T5qhz448Xbm3ePG5cB2pAEbp2oj
         m9lWKkCnbeu2nH31kz6kyl3vkK3/vPLYAByeuouQGv7jvzFGOnZcmrcgK65q7sALlnrZ
         uXl1VZzwOTXCERS1lViQY/wtD3nQLMi6zRUWLWpEd6JM43g+cOgLLNKjUloH3qJgslXs
         hZdXtbxoGk9qr6r3FgfugVYOB+u40Z0h1zH6/3uXDL0OCRmmR1aLgz4DdFCaGU+6qAiT
         JT+w==
X-Gm-Message-State: AB4q+uHnmmF96SNEb/ud03SEK5JJboUdm8yCI8Ei11R4AEWxgxYF5SSN
	juonBGi7ex4b1eGZ4bqAur5abyzgqPbQWoHj8Qb/840QBptkjTC9AOxJIrVd1Y3MBX4=
X-Gm-Gg: AZFdTZdcdHMkezrrnwmgWcFS7toC9M67tfltfAYynWiYOmvQRwie/Y2K3Ku2474gO+L
	K4mDiKAjJgyPEfRFl0cdTiSwaR3ksHcDZHaq2BDsLeqThTATKEtTV5X0miEP9XHH3wcPb64+Yq6
	tlUhAv9PUKYQI8O5w5yjRXiUU/LjZSBxX6I149eO7QU+TIBahMAIz7K6f3tLzVFleQvVEVs7Bdb
	GIQVk6UUCFASLtBalXHXcuOtZBWW+kbl9xlRYlih41El+Tv2wNegibpnlxDLKkARUVZj8/YASLt
	m54Anz0iCibNDGhbFdUUf+r20fp4V5OV5alzX6BIj9HYOnzO1p6il8O+T9Jnjc6GpHSoXXG3PT9
	4NFbuL5hPBBytukUB0eVZOHac8u6x+9uT547lSMrPBTs+ZAKxytGBllYEQaNAwmEVi/uNFNqCXj
	Tx7XZzOE9p7h/ZJavMN7zDii/5tSWnQe50wo1WSWgdw69L5miZhYBedm+Azj8iH5KyuQ5bWWuU0
	tvUnbJ/wyIhpQy/azumnp1Xcyjuvudo6vH8DoVQNWzxg2VurMYgq4g/hhJ882p9NLrZO8AU30Mn
	oPpxvKmxE92GPLWEUd0CuQN5PHWozCOiMzpvF3LmKc5LXNgYOFOtB4CuUBFQFy2b47QTq/ztsR5
	jKg+rPRzUBp293Gm9V4fq1KS/9+7K4TITWKJv42Ei/va9xCtSa2aN4WYsI4hw5O5qgZwzbTN+6u
	Qu
X-Received: by 2002:a05:6102:4b03:b0:7cf:61e7:e789 with SMTP id ada2fe7eead31-7dd6c1ea15fmr1321703137.24.1797528873215;
        Thu, 17 Dec 2026 09:34:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a16ff5a32dsm3346216241.0.2026.12.17.09.34.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:34:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 2/4] Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
Date: Thu, 17 Dec 2026 12:34:19 -0500
Message-ID: <20261217173421.918633-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173421.918633-1-luiz.dentz@gmail.com>
References: <20261217173421.918633-1-luiz.dentz@gmail.com>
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
Changes in v4:
- No changes to the TOP handshake.

Changes in v3:
- Grant post-TOP credit at setup completion or for an early exception,
  rather than at the start of firmware download.

Changes in v2:
- Serialize completion arming with removal and drain ROM RX restart
  before reset. Split the timed wait from scratch register cleanup.
- Discard post-TOP credit when admitting a new reset.

v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 256 +++++++++++++++++++++++++++++--
 drivers/bluetooth/btintel_pcie.h |  11 ++
 2 files changed, 250 insertions(+), 17 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 0abf2eed92d9..db288eb95be0 100644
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
 	enum { HWEXP_NONE, HWEXP_PENDING, HWEXP_CONSUMED } exception;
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
 		WRITE_ONCE(data->reset->exception, HWEXP_PENDING);
+		if (data->reset->phase == TOP_WAIT) {
+			complete(&data->reset->reply);
+			wake_up(&data->gp0_wait_q);
+		}
 	}
 
 	btintel_pcie_queue_hwexp(data);
@@ -4945,11 +5040,17 @@ static int btintel_pcie_request_reset(struct btintel_pcie_data *data,
 		return -ENOSPC;
 	if (r->exception == HWEXP_PENDING)
 		WRITE_ONCE(r->exception, HWEXP_CONSUMED);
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
@@ -4965,25 +5066,20 @@ static void btintel_pcie_reset(struct btintel_pcie_data *data,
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
@@ -5036,11 +5132,75 @@ static int btintel_pcie_download(struct hci_dev *hdev)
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
@@ -5054,12 +5214,47 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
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
@@ -5086,8 +5281,15 @@ static void btintel_pcie_free_restart_list(void)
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
@@ -5367,7 +5569,9 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 	enable_delayed_work(&data->hw_rfkill_work);
 
 	guard(spinlock)(&r->lock);
+	/* A failed reset supersedes any handoff not yet taken by setup. */
 	r->history->recovering = false;
+	btintel_clear_handoff(r->history);
 
 	guard(spinlock)(&data->irq_lock);
 	latched = btintel_claim_hwexp(data);
@@ -5422,6 +5626,10 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	action = r->phase;
 	spin_unlock(&r->lock);
 
+	/* Drain any ROM repost that started before TOP_WAIT ended. */
+	mutex_lock(&r->rx_lock);
+	mutex_unlock(&r->rx_lock);
+
 	disable_work_sync(&data->user_dump_req_work);
 
 	btintel_pcie_mask_hw_rfkill(data);
@@ -5465,7 +5673,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		err = btintel_pcie_retry_flr(data);
 		if (err && err != -EAGAIN && err != -EBUSY &&
 		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
-		    READ_ONCE(r->exception)) {
+		    (READ_ONCE(r->exception) || action != RESET_FLR)) {
 			action = RESET_PLDR;
 			err = btintel_pcie_perform_pldr(data);
 		}
@@ -5485,6 +5693,12 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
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
@@ -5712,6 +5926,8 @@ static int btintel_pcie_bind(struct pci_dev *pdev,
 		return err;
 	data->reset->history = rec;
 	data->reset->owner = data;
+	init_completion(&data->reset->reply);
+	mutex_init(&data->reset->rx_lock);
 	mutex_init(&data->reset->run);
 	mutex_init(&data->reset->setup);
 	spin_lock_init(&data->reset->lock);
@@ -5859,12 +6075,16 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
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
@@ -6198,6 +6418,7 @@ static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 		return -EBUSY;
 	scoped_guard(spinlock, &r->lock) {
 		if (r->owner && r->phase != RESET_SETUP &&
+		    r->phase != TOP_WAIT &&
 		    !(hci_dev_test_flag(data->hdev, HCI_SETUP) &&
 		      work_busy(&data->hdev->power_on)))
 			r->suspended = true;
@@ -6213,6 +6434,7 @@ static int btintel_pcie_suspend_end(struct btintel_pcie_data *data, bool flr)
 	guard(spinlock)(&r->lock);
 	r->suspended = false;
 	if (flr) {
+		btintel_clear_handoff(r->history);
 		r->history->recovering = false;
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		/* Power loss supersedes an optional vendor_reset request. */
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

