Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545829;
	b=aH+8X796wzBmCxGcWcDab/+aUWJC9qj3AqJWLgAusr6K9GaTKwkwGtPe9452ctJXt9Tp
	 +HEl+teArN28sGO2rOiQPWGGnDZpUqjhLXmfnXvZ3E0u9BZEZkAwcHASWvrlfrAwugHP0
	 pi6Lm5D0AuYaDy7ll2MVQqyGt7nAt+Ru0e2pI4esiIL+ymrl2xKBeVJOmeY0vIz2wOPHf
	 9dq1iLWsR+lYQa71pANB4uIS/bH41c7/6TXR+msBfpaBQRPHESIyr3C19o7/RbsmyjuLS
	 9CyvNuOpPt95Vmz5QzeeNyA96Z/MrSOSpFioqBJD++w/SKW4uDQi96dJi2BFhKJY2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CAi4qCBMgf3cC6mgG/EWhnpOwsgKelaQRcZFKi0jZEA=;
	b=PRa4MqFqbsEqFG+LPgokwtYvw3T6iBoBkOK6v22m5Eyo3rGtL+oSU0JZzXXZEV+BDkn9
	 fViBlwsbfbwsJMrWs1rIkfpmJJ0sM/sNLhr7f64+eegIBuUDnYJ06C9yb66VBBw6mF5Gt
	 fBocimzL3i4IdQB/oKqkdriLx0Kjl2sdJ6p07xJCDkzPfPK72ESFidt4b/ulxGoMjhLwd
	 PSWNpSJUqZfoNVSsJQQvxIRrixdRarNvsPvtcPygXUUbKBE848tBwAOFd6G8ZTBpdE+zB
	 QXC7xJWRZurooctlP3yAtTP7ARAjjooYoLO18denOkfYY/kHDJzbYMdZsu/Q6SdA9Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZfLtJP6;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2266606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 22:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2266606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZfLtJP6
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-99e145569c6so287179241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545828; x=1798150628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CAi4qCBMgf3cC6mgG/EWhnpOwsgKelaQRcZFKi0jZEA=;
        b=wZfLtJP6Otim8A15Su5FdOz9ySFPcG+KV6qQtOc/wefeWPsKAjCB1Z06ukAgCj/tAk
         ruu/YkzCVxOKDbWGLnE/WsOsh4sbX2qZTZSTwKssJVB7xRt2T/ZWvR7Re8hcqO756e3z
         DEGGIEMGBIJU7HRy9NQaxuq+0+MfgYMq8AI9drKWRqeDyKv8yX3DmMuPjq32dYbySWlO
         mv1vzk//Ceb9JJv5vyurpb/Ar91F/JRqdwZHCkctEEMEq6tkmi6+2jq/tSVU1OFrB6Kz
         e9iJP51LLiDlGBW7+5LPkArsn1d9Ue//376IGjrRdBIFx68JfypvSHrj13z+YDGhGpir
         3dLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545828; x=1798150628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CAi4qCBMgf3cC6mgG/EWhnpOwsgKelaQRcZFKi0jZEA=;
        b=1iZSBphMNep27AS9SvI9AAAaoJil5wruIqFOzyy0mzkTeNnMnYGVIPsAovWG/aYIZL
         OBj29xFEE+fA0XGl5v/bTR2S4OeR8jZF6NHCPDmiq1GMJgb2y4sTCQJPSc71f1hjYuyp
         K8ZLeeI16aCIqfQUfXpa6gCTKwOg9Bd/WEaomb7TAOrwMxBUZra/P1zDd4MfKlYrffBa
         Bs4Eq5HgA9G5SjrQV/6S3BVbYdPmlbe73iECriaccjkJ3jwS086ZHd8MdxfTHm1P/IWu
         wdGH7ufNlg2x/kw3wn67euwHUXu88/F0NDOYoaXS0s0jBaMzecWdHZgLDitEprooXL6o
         +Cyg==
X-Gm-Message-State: AB4q+uHqZQ6k8wBkfdqx3Wtsv6ucWUON5/AOXSqBmBeeT1t+J+pZHf7G
	Ja/RF///cZdwRRSk6ZqneUdlsiM2Dc0Jrph0QHDUZ1jJcl2eXanYKkdohaqp5p5O
X-Gm-Gg: AZFdTZdNXXnL7bdTwqis2CyRg8ikSXjP2/9b0gmvW+VT8hkiTLrh8SQEcdh7mY6Tbue
	ylb8HUdIQxb4HUF1IZ2liEA/G4ypLZwVtPc3tC1TVsL5Ubx5LcKaAtHl+k7c3v0K+WVFIiNjgMm
	95+xoD8c7h7KfX7gx+WQktElTU9ACDlwPKBBI6eUUdv60DBazUGGj/bRajIW2i2taQeqHN5bOfB
	DlTzBVK6DrGwbZ5DKvsJkYxtSbIYCLia3w6jGV4ddJlbFNcnzy2TlPHrywHPDD7kxN6cgcJ/4y2
	K3n1zwLzWD/8x/zQIibsS/jJqQtvi0RDzPYEsAw0eUWoFmdvOSnnoP80AlKvcrEGBNvhJkHd1Ah
	0YgDB3FAUppJDg2TaB65Xo/MlY5SsEkTT1T2EKeta31z2FTG6RiWb+0EIPZxBOEpzlH26kDPXFE
	VOOKH7++PUrMOB/f6FFC8/hgAaMraaGtZkfdtANpcmoCEhNQ5MkQclY6CWqzw1DePlUXMLQwZ7w
	6KOgonLeiLQtV4dpcQM48INjADR5ow+BpTW26rSmqQ3oRQi4xMiXEC1Yu5QcDTuS6mkgsCvb7Ps
	jsG1y+c0USIOtZymyrFxMmmvIsEkRt7AWwN3e2xIFpDX8F7nlH76hSoq8Qwtjh9OBaiaqLcYNyX
	Qg44soSJK/4nISoM6Mc9d+/9a0AI/ZWoA0rFOHBHaA8nmqLPTaamV1Bzn2HpCLE4CjV9V6kRXMK
	GG
X-Received: by 2002:a05:6102:41a5:b0:7db:c46:20e2 with SMTP id ada2fe7eead31-7dd7cfbbb37mr113152137.21.1797545827570;
        Thu, 17 Dec 2026 14:17:07 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc075fd2bsm3202108137.3.2026.12.17.14.17.06
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:17:06 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v6 1/2] Bluetooth: btintel_pcie: Implement the TOP silent reset handshake
Date: Thu, 17 Dec 2026 17:16:58 -0500
Message-ID: <20261217221659.1192561-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217221659.1192561-1-luiz.dentz@gmail.com>
References: <20261217221659.1192561-1-luiz.dentz@gmail.com>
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
clear the request bit on all exits. Use a single completion per binding
and serialize exception and removal notifications with arming the wait.

Drain command work before clearing the scratch bit or resetting the
controller, including on interrupted sends. Clear the MSFT opcode and
invalid address quirk on this temporary binding so the HCI core does
not issue more initialization commands after setup is cancelled.

Keep both FLRs in the same recovery attempt. Only the worker's
synchronous reprobe can claim the handoff. Fall back to PLDR once on
failure. Leave initiation disabled until the next patch.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v6:
- Drain command work before clearing the scratch bit and before
  resetting the device. Drop the separate ROM RX mutex.
- Clear the MSFT opcode and invalid address quirk on the temporary
  binding to prevent further HCI initialization after cancellation.
- Initialize the reply completion once. Serialize HWEXP notification
  with arming the wait and document role-switch semantics.

Changes in v5:
- Use the existing per-BDF history to identify the first FLR's reprobe.
  Only its probe can claim the bootloader handoff. Drop the additional
  post-TOP recovery credit and retain the existing hardware error limit.
- Queue continuation from setup without opening that path to unrelated
  reset requests. Use the existing worker for both FLRs and fallback.

Changes in v4:
- No changes to the TOP handshake.

Changes in v3:
- Grant post-TOP credit at setup completion or for an early exception,
  rather than at the start of firmware download.

Changes in v2:
- Serialize completion arming with removal and drain ROM RX restart
  before reset. Split the timed wait from scratch register cleanup.
- Discard post-TOP credit when admitting a new reset.

v5: https://lore.kernel.org/linux-bluetooth/20261217204451.1120604-1-luiz.dentz@gmail.com/
v4: https://lore.kernel.org/linux-bluetooth/20261217173421.918633-1-luiz.dentz@gmail.com/
v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 285 +++++++++++++++++++++++++++++--
 drivers/bluetooth/btintel_pcie.h |  24 +++
 2 files changed, 293 insertions(+), 16 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index aaec2dc650c8..05e6e8c0403b 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -79,6 +79,7 @@ struct btintel_pcie_dev_recovery {
 	struct list_head list;
 	u8 count;
 	time64_t last_error;
+	struct task_struct *top_owner;
 	char name[];
 };
 
@@ -100,6 +101,8 @@ struct btintel_pcie_dev_recovery {
 /* Wait for the firmware to answer the D3 entry (D3_START) dump doorbell */
 #define BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS	2000
 
+#define TOP_REPLY_MS		250
+#define TOP_ROLE_SWITCH_MS	5000
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_FLR_MAX_RETRY	1
 #define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
@@ -669,13 +672,36 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
 
+static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
+static int btintel_pcie_start_rx(struct btintel_pcie_data *data);
+
+/* In ROM there is no GP0 alive interrupt to restart RX. Exclude the
+ * single MSI-X thread until the last buffer is posted. Setup drains
+ * cmd_work before allowing removal to free the vector.
+ */
+static int btintel_pcie_restart_rx(struct btintel_pcie_data *data)
+{
+	int irq, err;
+
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		return -ENODEV;
+	if (!READ_ONCE(data->top.waiting))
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
@@ -697,7 +723,18 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	wait_on_alive = (pkt_type == BTINTEL_PCIE_HCI_CMD_PKT &&
 		(opcode == BTINTEL_HCI_OP_RESET || opcode == HCI_OP_RESET));
 
-	if (wait_on_alive) {
+	if (wait_on_alive && READ_ONCE(data->top.waiting)) {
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
@@ -738,6 +775,9 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 		return -ETIME;
 	}
 
+	if (top_rom)
+		return btintel_pcie_restart_rx(data);
+
 	if (wait_on_alive) {
 		ret = wait_event_timeout(data->gp0_wait_q,
 					 data->gp0_received,
@@ -2559,6 +2599,53 @@ static int btintel_parse_mbox_tlv(struct btintel_pcie_data *data)
 	return err;
 }
 
+/* While a Bluetooth-initiated TOP reset is in progress, WiFi must not
+ * receive a second TOP reset request. A role switch is a reply to the
+ * current request, not the start of another reset.
+ *
+ * GP1 carries the reply. GP0 signals boot stage changes.
+ */
+static void btintel_top_reply(struct btintel_pcie_data *data, u32 msg)
+{
+	struct btintel_pcie_top *r = &data->top;
+
+	guard(spinlock)(&data->irq_lock);
+	if (!r->waiting)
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
+	struct btintel_pcie_top *r = &data->top;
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
@@ -2583,6 +2670,8 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
 			addr = data->mbox.mbox2;
 	}
 
+	btintel_top_mailbox(data);
+
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3) {
 		data->mbox.mbox3 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_3_REG);
 		if (target_access)
@@ -2681,9 +2770,7 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
 		signal_waitq = true;
 		break;
 	case BTINTEL_PCIE_FW_DL:
-		/* Error case is already handled. Ideally control shall not
-		 * reach here
-		 */
+		signal_waitq = READ_ONCE(data->top.waiting);
 		break;
 	case BTINTEL_PCIE_INTEL_HCI_RESET1:
 		if (btintel_pcie_in_op(data)) {
@@ -3298,6 +3385,13 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	if (test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return;
 
+	scoped_guard(spinlock, &data->irq_lock) {
+		if (data->top.waiting) {
+			complete(&data->top.reply);
+			wake_up(&data->gp0_wait_q);
+		}
+	}
+
 	/* Queue companion coredump first so it is appended after hwexp_work
 	 * on the ordered @dump_workqueue (preserves the original
 	 * coredump-then-hwexp ordering).
@@ -4360,7 +4454,8 @@ static int btintel_pcie_send_frame(struct hci_dev *hdev,
 	int ret;
 	u32 type;
 
-	if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return -ENODEV;
 
 	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
@@ -4734,18 +4829,128 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 	return err;
 }
 
+static bool btintel_top_finished(struct btintel_pcie_data *data)
+{
+	struct btintel_pcie_top *r = &data->top;
+
+	return test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+	       test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+	       READ_ONCE(r->response) == TOP_NACK ||
+	       !btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+}
+
+static int btintel_top_wait(struct btintel_pcie_data *data)
+{
+	struct btintel_pcie_top *r = &data->top;
+	unsigned long now, remaining;
+
+	if (!wait_for_completion_timeout(&r->reply,
+					 msecs_to_jiffies(TOP_REPLY_MS)))
+		return -ETIMEDOUT;
+
+	while (!btintel_top_finished(data)) {
+		scoped_guard(spinlock, &data->irq_lock) {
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
+	struct btintel_pcie_top *r = &data->top;
+	int err;
+
+	if (!intel->boot_addr)
+		return -EINVAL;
+	scoped_guard(spinlock, &data->irq_lock) {
+		if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+			return -ENODEV;
+		/* Only the first setup of this binding can request TOP. */
+		r->response = TOP_PENDING;
+		WRITE_ONCE(r->waiting, true);
+	}
+	btintel_pcie_set_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+				  BTINTEL_PCIE_TOP_SILENT_REQUEST);
+	err = btintel_send_intel_reset(data->hdev, intel->boot_addr);
+	/* An interrupted command can still be posting RX buffers in ROM. */
+	flush_work(&data->hdev->cmd_work);
+	if (!err)
+		err = btintel_top_wait(data);
+	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+				  BTINTEL_PCIE_TOP_SILENT_REQUEST);
+	guard(spinlock)(&data->irq_lock);
+	WRITE_ONCE(r->waiting, false);
+	if (r->response == TOP_NACK ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+		return -EIO;
+	return err;
+}
+
+static void btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type);
+
+static int btintel_top_setup(struct hci_dev *hdev)
+{
+	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+	bool fips_crc_failed;
+	int err;
+
+	btintel_set_flag(hdev, INTEL_TOP_RESET);
+	err = btintel_pcie_setup_internal(hdev, &fips_crc_failed);
+	flush_work(&hdev->cmd_work);
+	if (err == -ECANCELED && !btintel_test_flag(hdev, INTEL_TOP_RESET))
+		err = btintel_pcie_top_reset(data);
+	else
+		err = -EIO;
+	btintel_clear_flag(hdev, INTEL_TOP_RESET);
+
+	/* This temporary binding must not issue MSFT or unconfigured init
+	 * commands after setup returns. Reprobe discovers both settings anew.
+	 */
+	hci_set_msft_opcode(hdev, HCI_OP_NOP);
+	hci_clear_quirk(hdev, HCI_QUIRK_INVALID_BDADDR);
+
+	guard(spinlock)(&data->irq_lock);
+	data->top.prepare = false;
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		return -ENODEV;
+	btintel_pcie_queue_reset(data, err ? BTINTEL_PCIE_IOSF_PRR_PLDR :
+				 BTINTEL_PCIE_TOP_COMPLETE);
+	return -ECANCELED;
+}
+
 static int btintel_pcie_setup(struct hci_dev *hdev)
 {
 	int err, fw_dl_retry = 0;
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
 	bool fips_crc_failed;
 
+	guard(mutex)(&data->top.setup);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
+		return -ENODEV;
+
 	/* hci_register_dev() only queues setup(), so it can run before
 	 * setup_hdev() returns. hdev is registered by now; publish it so RX
 	 * and the dump workers can use it.
 	 */
 	WRITE_ONCE(data->hdev, hdev);
 
+	if (data->top.prepare)
+		return btintel_top_setup(hdev);
+
 	btintel_pcie_fatal_err_load(data);
 
 	while ((err = btintel_pcie_setup_internal(hdev, &fips_crc_failed)) &&
@@ -5108,6 +5313,24 @@ static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 	return ret;
 }
 
+/* Only the synchronous reprobe by this worker may consume the handoff.
+ * A failed probe must not turn a later bind into a TOP request.
+ */
+static bool btintel_top_claim(struct pci_dev *pdev)
+{
+	struct btintel_pcie_dev_recovery *rec;
+
+	guard(spinlock)(&btintel_pcie_recovery_lock);
+	list_for_each_entry(rec, &btintel_pcie_recovery_list, list) {
+		if (rec->top_owner == current &&
+		    !strcmp(rec->name, pci_name(pdev))) {
+			rec->top_owner = NULL;
+			return true;
+		}
+	}
+	return false;
+}
+
 /*
  * Issue a Function Level Reset and hand teardown/re-init off to the PCI
  * core via device_reprobe(), mirroring the PLDR path's contract.
@@ -5117,6 +5340,7 @@ static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
  */
 static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
 {
+	struct btintel_pcie_dev_recovery *rec = NULL;
 	struct pci_dev *pdev = data->pdev;
 	int err;
 
@@ -5134,10 +5358,22 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
 		return err;
 	}
 
+	if (data->reset_type == BTINTEL_PCIE_TOP_PREPARE) {
+		rec = btintel_pcie_get_recovery(pdev, &data->hdev->dev);
+		if (rec) {
+			guard(spinlock)(&btintel_pcie_recovery_lock);
+			rec->top_owner = current;
+		}
+	}
+
 	/* device_reprobe() always detaches the driver first (running
 	 * .remove(), which frees 'data'), so only the result is used.
 	 */
 	btintel_pcie_reprobe(pdev, "BT");
+	if (rec) {
+		guard(spinlock)(&btintel_pcie_recovery_lock);
+		rec->top_owner = NULL;
+	}
 
 	return 0;
 }
@@ -5235,8 +5471,13 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 
 	if (data->reset_type == BTINTEL_PCIE_IOSF_PRR_PLDR)
 		err = btintel_pcie_perform_pldr(data);
-	else
+	else {
 		err = btintel_pcie_retry_flr(data);
+		if (err && (data->reset_type == BTINTEL_PCIE_TOP_PREPARE ||
+			    data->reset_type == BTINTEL_PCIE_TOP_COMPLETE) &&
+		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+			err = btintel_pcie_perform_pldr(data);
+	}
 	if (err)
 		btintel_pcie_reset_complete(data);
 
@@ -5264,12 +5505,9 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
  *
  * A failed reset releases the claim after restoring the workers.
  */
-static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
-				       enum btintel_pcie_reset_type type)
+static void btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type)
 {
-	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
-		return;
-
 	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
 		return;
 
@@ -5282,6 +5520,13 @@ static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
 	}
 }
 
+static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				       enum btintel_pcie_reset_type type)
+{
+	if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+		btintel_pcie_queue_reset(data, type);
+}
+
 static void btintel_pcie_hci_reset(struct hci_dev *hdev)
 {
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
@@ -5508,6 +5753,9 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 
 	data->pdev = pdev;
 
+	data->top.prepare = btintel_top_claim(pdev);
+	mutex_init(&data->top.setup);
+	init_completion(&data->top.reply);
 	spin_lock_init(&data->irq_lock);
 	spin_lock_init(&data->hci_rx_lock);
 	spin_lock_init(&data->ipc_lock);
@@ -5634,6 +5882,15 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 		return;
 	}
 
+	scoped_guard(spinlock, &data->irq_lock) {
+		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+		complete(&data->top.reply);
+		wake_up(&data->gp0_wait_q);
+	}
+	/* Let setup clear the scratch bit before tearing down IRQs. */
+	mutex_lock(&data->top.setup);
+	mutex_unlock(&data->top.setup);
+
 	/* Permanently block all dump triggers and drain the workers before
 	 * tearing down. Must run before disable_work_sync(&reset_work) so
 	 * the disable counters stay >= 1 even after reset_work()'s
@@ -5655,10 +5912,6 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	 * pci_dev reference that it owned.
 	 */
 	if (current_work() != &data->reset_work) {
-		/* Tell a running reset_work to stop retrying the device lock
-		 * that remove() holds.
-		 */
-		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
 		if (disable_work_sync(&data->reset_work))
 			pci_dev_put(pdev);
 	}
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index f648182006e9..c3879b80f749 100644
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
@@ -216,6 +218,8 @@ enum msix_mbox_int_causes {
 enum btintel_pcie_reset_type {
 	BTINTEL_PCIE_IOSF_PRR_FLR = 0,
 	BTINTEL_PCIE_IOSF_PRR_PLDR = 1,
+	BTINTEL_PCIE_TOP_PREPARE,
+	BTINTEL_PCIE_TOP_COMPLETE,
 };
 
 enum btintel_pcie_mbox_msg {
@@ -226,6 +230,15 @@ enum btintel_pcie_mbox_msg {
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
@@ -773,6 +786,16 @@ struct btintel_pcie_page_table {
 	} pages[BTINTEL_PCIE_PAGING_NUM_PAGES];
 } __packed;
 
+struct btintel_pcie_top {
+	struct mutex setup;
+	struct completion reply;
+	unsigned long deadline;
+	enum { TOP_PENDING, TOP_ACK, TOP_SWITCH, TOP_NACK } response;
+	bool prepare;
+	bool waiting;
+	bool fragment;
+};
+
 /* struct btintel_pcie_data
  * @pdev: pci device
  * @hdev: hdev device
@@ -825,6 +848,7 @@ struct btintel_pcie_page_table {
  * @user_dump_wait_q: Woken when the pending doorbell request is consumed
  */
 struct btintel_pcie_data {
+	struct btintel_pcie_top top;
 	struct pci_dev	*pdev;
 	struct hci_dev	*hdev;
 
-- 
2.56.1

