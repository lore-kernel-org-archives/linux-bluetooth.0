Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474818;
	b=tCh5i40n6LR37AqSNRuSO8xaEpKFI8qlPZ3uceVNWNt4PIn9ETqJAf+PdaAwMJFy17Gs
	 SAUsJ63C6FM+Hw843yM/5uSHRHFA26jkQ8KmqHXnpLhZ8zsD23m+SC6xZpurvIBZEPw5R
	 p+SPrmTRV1zBqxIi379R7pdpHPNEDY+QQwKxhgyd6CCkNPZP4EA9g2QOjOncmjusUCdgn
	 e4KrT7OYSrjIo6KBTDT0qu2WJmM8dluVgUbtxkGO2Xtw2V+7hAAi55+RBlhQJsCT2IHi3
	 V8UW2+Qug/hAfVXo3SqJZTrI1fSoxZULGxs7LoZi8iIk5WT+DyAy8gQrdXRv7u+A2sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Bhy/Z3+tZS4VAVfqEyDha7lNO72W3kJFKXtGGIjgsQ=;
	b=3OZjzmCZUPIdI0UYOD97bYBcsctGxVUSNFTYSLGqnVvmNmUGrDit00XLO8DjlpzzrCPd
	 36aLfbbSccjUsT/qmFCbepbfsHIkADaep0KcsttRPoy1is6lVRMTfQWXCNKWJmVEWIEB6
	 pydiwHZJi+/Jq0sEREg2dg/sa1uFpGMfY1XJW0bWnW5bhanJ9kduvuh1n1DadXG4xLcas
	 7ZaDOWoNj990WCMkVyJYSwWopYZZoohglULVfwAW10NnqaB/N3SIMvHLoitqOSC6dznr4
	 3o67UBBR4rSwoRFZQewJPz/6z7a9pP9JSxKfxrIsbKP4sbtlZFWmN3WfdrRt/KkJ6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdz8xq9x;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB01E606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 02:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB01E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdz8xq9x
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db2122e74dso120203137.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 18:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474817; x=1798079617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3Bhy/Z3+tZS4VAVfqEyDha7lNO72W3kJFKXtGGIjgsQ=;
        b=Pdz8xq9x5Ao99pDeNqv0HjVm7GywuUscEgW586rNsit0vvML99ldcpRaync+bZXzmA
         wL2nZ1byGsttFVWHFYMG5Ja/vAVXpwPZ0ZEDIn9GxyE+6lGht+P+asUazPWXUscv+pFs
         nLVRzW344Juo2Dpdl8gpJ/mdI8UbzZTWrO1Sm6awWn9ccCmpuKL78oi8kiNXP5RDd8kJ
         iw9dKkGxyYd7MNbvvXr+ATU4gFH8W6JWVvf2Cmd6qEuxCx9pgt6kFaAOJdyDSqj86Hbb
         kYHfI83mOD3FgD6/NFfhAEZrgH9wyTeqsHXDYak4JY9sx2ypiL3rHMI1gWcxjOHAmge+
         5FcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474817; x=1798079617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3Bhy/Z3+tZS4VAVfqEyDha7lNO72W3kJFKXtGGIjgsQ=;
        b=ldkoGjSMYXaxug6OaquqDJTDPUnRbFHj7B08yvcQqNj0M6EPJixM3Nl9AOMCgwOvRr
         84pZp0a6SmJTJCnc5uIfNptRYZqmyM8llFPlmPrn2SwrZ4aq/L8AQrAPXYob9+kNpjTX
         vXiupALUIHbMmAh2vIRGYYfMy5SUGSmR3X9s9NsCml4D+MMmVBQYq3B/P/fch/GqbKkQ
         d9jGCa7QBn17GJwvkCX9KSDN7fpf3IID6FHPfdsrPR9q67YIsKwWc+hLrYKHjuH+fhE1
         ZDM07gVXrjz3891U3BS6vlsJDkRM0WkkZZ8lPeIQgzzHqVqGholbFeetTL1czjdoPWni
         s6cg==
X-Gm-Message-State: AB4q+uFxmH02AUXheGsvPcez8cAG9Pl/yYLE69sMaretNrJp2zRmc9yy
	QxYMpLUXdKdgco17zHvQe/VU4JHrB0Pf/GDTSLCEdzzzzOcnYsm9/nH7dCEnPi9l+rs=
X-Gm-Gg: AZFdTZdGAp2iaAIMM/8C2FxuP+qMX7xNHYDIHtncrrQhqjd1bVOklUaFIXZowSobSM1
	IYCDiXglOIVyRXkFXnARxlZRMyTXmEb4RirT58JC7d6gryLkd/sTjufRJO8yF0aw8MePYzIgCUn
	n4xZPY8p5i8bcY5y3R0rqSmo3mSwL5xnhrKmMvXtC5MK/1PagVZm5vi8iwo7ieWcMuR/829Rl45
	V9m9dKp3oaFbUonotar299fT8ok5ZcI2nznKBgUWQb/TcUqSTz0K2kBbjs2Wqlz08ShZ0O8E+GY
	kroVIRK7EM6Bl72GBMfL9R31Fhrm90G6R81gfoBMImDusEXKyOiEIucSce+zHp5szV56P4Pco7b
	62bmuOkveqjcwke2v6IaOQlEom7aDXM2rCkVQMW/k1+yXlhjkJIsteE939zFrnIHoLaw0MV4WKh
	G1NrJVbz+Iz/Pe/nCaA/HN2h0VgvOI6ftdVjWnCC6SKBtOEfV67sgj85CCcHwDHgQPnOERYJBLE
	CTI4YDAKRO1zSeIaKaT/WaZGL5l7JFcvUKpgZqKj/0ysrTtsdzqMNLzzMnf/ODtT3UrdENfUOPT
	H8HLAnHz8GEUwyDLbMHSFNjWJWTUobXhzWUr8ni4m9tMis4A5LHqFh/uTmC7FNzjnVCVEVNQQSs
	hJx+cslCTpQuD5RHehIURkmgBkD2ZoZN9/mHxAqhcNXtPS2QncTPkyzNAQEcdg/mWVvAucdGSgA
	JM2BEtg+RM9t8uObREDXGg6g==
X-Received: by 2002:a05:6102:1606:b0:7db:1bef:f801 with SMTP id ada2fe7eead31-7dd6c3a5fb2mr107227137.9.1797474816513;
        Wed, 16 Dec 2026 18:33:36 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc052e12dsm2242395137.2.2026.12.16.18.33.35
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:33:36 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 3/5] Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
Date: Wed, 16 Dec 2026 21:33:19 -0500
Message-ID: <20261217023321.504760-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217023321.504760-1-luiz.dentz@gmail.com>
References: <20261217023321.504760-1-luiz.dentz@gmail.com>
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
once on failure and let only the next reset use post-TOP credit.
Leave initiation disabled until the WiFi follower path is installed.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v2:
- Serialize completion arming with removal and drain ROM RX restart
  before reset. Split the timed wait from scratch register cleanup.
- Discard post-TOP credit when admitting a new reset.

v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 252 ++++++++++++++++++++++++++++---
 drivers/bluetooth/btintel_pcie.h |  11 ++
 2 files changed, 246 insertions(+), 17 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index f15f19e6acdf..7f641b093fb7 100644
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
@@ -111,6 +116,11 @@ struct btintel_reset {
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
@@ -136,6 +146,8 @@ static bool btintel_pcie_resetting(struct btintel_pcie_data *data)
 /* Wait for the firmware to answer the D3 entry (D3_START) dump doorbell */
 #define BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS	2000
 
+#define TOP_REPLY_MS		250
+#define TOP_ROLE_SWITCH_MS	5000
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
 #define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
@@ -713,13 +725,37 @@ static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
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
@@ -741,7 +777,18 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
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
@@ -787,6 +834,9 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 		return -ETIME;
 	}
 
+	if (top_rom)
+		return btintel_pcie_restart_rx(data);
+
 	if (wait_on_alive) {
 		ret = wait_event_timeout(data->gp0_wait_q,
 			data->gp0_received ||
@@ -2611,6 +2661,48 @@ static int btintel_parse_mbox_tlv(struct btintel_pcie_data *data)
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
@@ -2634,6 +2726,7 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 		if (target_access)
 			addr = data->mbox.mbox2;
 	}
+	btintel_top_mailbox(data);
 
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3) {
 		data->mbox.mbox3 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_3_REG);
@@ -2733,9 +2826,7 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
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
@@ -3432,6 +3523,10 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 			return;
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		WRITE_ONCE(data->reset->exception, true);
+		if (data->reset->phase == TOP_WAIT) {
+			complete(&data->reset->reply);
+			wake_up(&data->gp0_wait_q);
+		}
 	}
 
 	btintel_pcie_queue_hwexp(data);
@@ -4928,11 +5023,17 @@ static int btintel_pcie_request_reset(struct btintel_pcie_data *data,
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
@@ -4948,25 +5049,20 @@ static void btintel_pcie_reset(struct btintel_pcie_data *data,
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
@@ -5019,11 +5115,75 @@ static int btintel_pcie_download(struct hci_dev *hdev)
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
+/* setup holds run, so remove wakes both waits and waits for the scratch
+ * bit to be cleared before resetting the controller. A later ACK cannot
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
+	bool top;
 	int err;
 
 	/* HCI holds req_lock. Never wait for a reset draining rfkill
@@ -5038,11 +5198,42 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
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
+		err = btintel_pcie_request_reset(data, next, false);
+		rec->recovering = true;
+		return err;
+	}
 	WRITE_ONCE(r->phase, RESET_FAILED);
 	if (r->exception)
 		return btintel_pcie_request_reset(data, RESET_PLDR, true);
@@ -5067,8 +5258,15 @@ static void btintel_pcie_free_restart_list(void)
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
@@ -5348,7 +5546,9 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 	enable_delayed_work(&data->hw_rfkill_work);
 
 	guard(spinlock)(&r->lock);
+	/* A failed reset supersedes any handoff not yet taken by setup. */
 	r->history->recovering = false;
+	btintel_clear_handoff(r->history);
 
 	guard(spinlock)(&data->irq_lock);
 	latched = btintel_claim_hwexp(data);
@@ -5403,6 +5603,10 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	action = r->phase;
 	spin_unlock(&r->lock);
 
+	/* Drain any ROM repost that started before TOP_WAIT ended. */
+	mutex_lock(&r->rx_lock);
+	mutex_unlock(&r->rx_lock);
+
 	disable_work_sync(&data->user_dump_req_work);
 
 	btintel_pcie_mask_hw_rfkill(data);
@@ -5446,7 +5650,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		err = btintel_pcie_retry_flr(data);
 		if (err && err != -EAGAIN && err != -EBUSY &&
 		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
-		    READ_ONCE(r->exception)) {
+		    (READ_ONCE(r->exception) || action != RESET_FLR)) {
 			action = RESET_PLDR;
 			err = btintel_pcie_perform_pldr(data);
 		}
@@ -5464,6 +5668,12 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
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
@@ -5691,6 +5901,8 @@ static int btintel_pcie_bind(struct pci_dev *pdev,
 		return err;
 	data->reset->history = rec;
 	data->reset->owner = data;
+	init_completion(&data->reset->reply);
+	mutex_init(&data->reset->rx_lock);
 	mutex_init(&data->reset->run);
 	spin_lock_init(&data->reset->lock);
 	INIT_WORK(&data->reset->work, btintel_pcie_reset_work);
@@ -5837,10 +6049,14 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	 */
 	scoped_guard(spinlock, &data->dev_mem_lock)
 		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	scoped_guard(spinlock, &data->reset->lock)
+		complete(&data->reset->reply);
 	wake_up(&data->tx_wait_q);
 	wake_up(&data->gp0_wait_q);
 	scoped_guard(mutex, &data->reset->run)
 		data->reset->owner = NULL;
+	mutex_lock(&data->reset->rx_lock);
+	mutex_unlock(&data->reset->rx_lock);
 
 	disable_work_sync(&data->user_dump_req_work);
 	disable_work_sync(&data->coredump_work);
@@ -6170,6 +6386,7 @@ static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 		return -EBUSY;
 	scoped_guard(spinlock, &r->lock) {
 		if (r->owner && r->phase != RESET_SETUP &&
+		    r->phase != TOP_WAIT &&
 		    !(hci_dev_test_flag(data->hdev, HCI_SETUP) &&
 		      work_busy(&data->hdev->power_on)))
 			r->suspended = true;
@@ -6185,6 +6402,7 @@ static int btintel_pcie_suspend_end(struct btintel_pcie_data *data, bool flr)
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

