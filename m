Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436755;
	b=fk/ZDs9vhDQS6mYFCU57VfIAmTdV+lEee2SkPxOahUAO3BVR2rWk8RlqkgVHCfdoNuaU
	 pSMAwuwi/ICVXf5CIVXAhvPDHR27LRDweY1bYFbvVSVX9yJDQ1e94E8YHGdFJIyVd6/fw
	 Si2Pc4sOBIayj4xCQS8e51dV5fHhHCAAOr3+i6b0l1dfp5w87SQCnjRcYo6rn9FqREgdR
	 tC71k1Pyp/Iklxp3PhTIjHLtV6LSXq4Qmokxqd2PkbaMigEzo/vHCmwhZImD5l2tWaGsl
	 P5X8ugUsEwlOIGZo7gbN0uhpd2R1cdkn5AcAtQYz88C3rMClYaFyScMMeMjy/rKSGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3msIwc5bnIWv8VvbAphf3tLza0LBgQzDyXCbH2MDmxw=;
	b=kOkb0GGdL92tUEHaIyFUo7CEbQRy/pmGKMtkNRvtCWi5fbBn6MHRQoHedMXwGJPN/no+
	 lN9dShwUdZHIPc59m/zj8FyRRXunm0AXoeSC/GNHIudpzxend52c4ZHuUBAQkiDI4Sn/I
	 isxQd7CS9FN6cUcZpVzx3ecqkj5YgiI5gIRPGVqCjkXB0Qky6DX6MCj0MiNIdQ12hlFTe
	 6kPL0fIAvll0JC43R+Iiqy9U80HLwjXkRmErNKLRKyL00O5stCk3SXsijdJrhSAaWu7YK
	 B701/DR60Lm6VnXqYSq4aHpeeAgHW2oLFDxUXZTYOQ2O9+zPiTyKhSz7VVha75s86zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iGtpCU/K";
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE05606A321
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE05606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGtpCU/K
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso553876137.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436752; x=1798041552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3msIwc5bnIWv8VvbAphf3tLza0LBgQzDyXCbH2MDmxw=;
        b=iGtpCU/KmwgTLsplV44NaFj7td4NCwnLId3FEgyrSWWLupD3CKeiokB/IN43bvzBIJ
         2jf8gc0W8hh9Qs84jv56gNs6UNw663lwkb3exPpJt7vHB8ydqA/MdmUdFXrTjm3kD5wi
         zCBtS3uQi4DVTDfM441BpTMV9feEJc+878/o5+udnKrhayOkwaDpUAMYOskVFrvh0U2p
         1h2XD75Xo2Mngo4xEnst/mdlLo0DQiyhRMuIuYP2jMRp9sY5YgUvxceh3e8Bhq9bhRxW
         hRAe6zTnsuw5Dfn6tF/dMU/kfVVnWEnCC8R8q2fhkn8vHDHsk5thhbv4rZFshVBn2GDR
         JkQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436752; x=1798041552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3msIwc5bnIWv8VvbAphf3tLza0LBgQzDyXCbH2MDmxw=;
        b=BIlEhH/5FcLWrtlywneDjP120ZEnli5cFrLuYg2gYRKBNROzo7wL6hDFNQTSUzKYs5
         OP3BgFd6ZrVEA94NbWD5aqQsja/+zt1k1wXS47cITE53L8CX6u/9QwZ9BFvtx/N+o0O7
         gaoE/OYSvaAaD2Q74umLi9+DfTcFYyPaYMqBvCk+nEJXF7w2gq+PLJXNXdMUi++Ay+v9
         v153aI3BGrgE22/h1Rpjyn05zSd+pLg/8jr1smMH29lQ7L2+RQ5aIkL1lSZEghpkNDNq
         xZs6Tx4cuYzbFjLicFZ5jCzz8wOVfU+krmqqgjTPgEs3nSiphb+qwkWxtGA9lT1sqP0k
         NVDQ==
X-Gm-Message-State: AB4q+uHLl+9t1g+QXwe9ApDlxl1rC358byOko/mowEh7x51AOhD1FRKW
	z60B19bpxhltgrswubE14qjvxZ5AX5fNGy+qX7IK4zWbs9IiSD04KZ1kN+ycIn2u
X-Gm-Gg: AZFdTZdpsVs3RHgrxlutTjHAT5AxXhRhaCQrLsVrbVEHPLMkwI3D0/HAdaJhvCBPBH9
	usasmdCPuy/X1fxumzG03bcV4YxaQTWTNVBYhZBdT/LoFkFNYHaKZIFklrTPjg0bjKJbIiYFLJb
	a71bGiULT3TFPTvNAyXwc44Sb+0EG+MPOYJ0i+BcHMg3yojBaFBvhXpewfI8usXKVkaI1wxwUd1
	gZlYBXcC+mnO1AMtMasGviBx0n2ejlUiftROvG2EML+aQfVnWw11eLLaA2pVFbypyMlbAurgv3F
	styZulRvFEDkOEX9ODG0QCFLgyShG11+9Q0tw2Cw3tJerxKRsBpSCdbPrgAp+LAaQ3gjDm81YLH
	K/FTTMQyTfJJalg9eMMI6olymfTOWwdcKOjcXk/C4+/n8KjB01N1+ERB7hO1iNpn0mzNDfEYvEc
	iqrzeCyVyCBvXHjpF8bsCfJzv+DQOUIF6Ix4M67pXVDudzaBTD2ljw+GjGmcdBY8iiqS5vfSlB5
	s7pg3RuRytOP0vcsjIkGYl5skp4jlFlujYHlPg2XNMgK/4dtrQaYwUjs9m/8RX4SlPaQG/zNyDG
	OIW/Ft2jF1jet3A2W4mvKezlI0xYjsA/vtAI2lkdUTc6AICSvw5eeqlpuic+1+Oh9wn/UtevYSp
	zXPnBhGdFKsjXHYMSVGPQM8bdGdsoR4OtbDbVwv6FymMsIoBPgwEbYDvV9FBg+x/WkkYwlGuF4+
	WK
X-Received: by 2002:a05:6102:8504:20b0:7db:1828:d62d with SMTP id ada2fe7eead31-7dbd021e0d7mr1144737137.9.1797436751498;
        Wed, 16 Dec 2026 07:59:11 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a18a9fe419sm243074241.6.2026.12.16.07.59.10
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:10 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v27 4/4] Bluetooth: btintel_pcie: Add TOP silent reset support
Date: Wed, 16 Dec 2026 10:58:58 -0500
Message-ID: <20261216155858.102529-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155858.102529-1-luiz.dentz@gmail.com>
References: <20261216155858.102529-1-luiz.dentz@gmail.com>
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
setup() by reset_gate_lock, and GP1 is unmasked on all variants, so mask
it and flush mbox_work on the way into D3.

Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v27:
- Accept healthy ROM and IML stages before setup completes so a failed
  WiFi reset does not prevent the next firmware download.
- Restore GP1 and FWTRIG after failed suspend in those stages. Keep
  rfkill masked until operational firmware is ready.
- OpenCode assisted with these changes following Sashiko review.

v26: https://lore.kernel.org/linux-bluetooth/20261216142226.12473-1-luiz.dentz@gmail.com/
v25: https://lore.kernel.org/linux-bluetooth/20261215195951.1784582-1-luiz.dentz@gmail.com/
v24: https://lore.kernel.org/linux-bluetooth/20261215182458.1743156-1-luiz.dentz@gmail.com/
v23: https://lore.kernel.org/linux-bluetooth/20261215175812.1677267-1-luiz.dentz@gmail.com/
v22: https://lore.kernel.org/linux-bluetooth/20261215145826.1632858-1-luiz.dentz@gmail.com/
v21: https://lore.kernel.org/linux-bluetooth/20261214212231.1399584-1-luiz.dentz@gmail.com/
v20: https://lore.kernel.org/linux-bluetooth/20261214203457.1348942-1-luiz.dentz@gmail.com/
v19: https://lore.kernel.org/linux-bluetooth/20261214194728.1197352-1-luiz.dentz@gmail.com/
v18: https://lore.kernel.org/linux-bluetooth/20261214190710.1154296-1-luiz.dentz@gmail.com/
v17: https://lore.kernel.org/linux-bluetooth/20261214181413.1116836-1-luiz.dentz@gmail.com/
v16: https://lore.kernel.org/linux-bluetooth/20261214170657.1024896-1-luiz.dentz@gmail.com/
v15: https://lore.kernel.org/linux-bluetooth/20261214160401.927726-1-luiz.dentz@gmail.com/
v14: https://lore.kernel.org/linux-bluetooth/20261214151932.893281-1-luiz.dentz@gmail.com/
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

 drivers/bluetooth/btintel_pcie.c | 1389 ++++++++++++++++++++++++++----
 drivers/bluetooth/btintel_pcie.h |   59 +-
 2 files changed, 1268 insertions(+), 180 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 69d0af556578..04611582b5c1 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -77,6 +77,7 @@ MODULE_DEVICE_TABLE(pci, btintel_pcie_table);
 
 struct btintel_pcie_dev_recovery {
 	struct list_head list;
+	unsigned long flags;
 	u8 count;
 	time64_t last_error;
 	char name[];
@@ -102,8 +103,11 @@ struct btintel_pcie_dev_recovery {
 
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_FLR_MAX_RETRY	1
+#define BTINTEL_PCIE_TOP_RESET_INTERVAL_MS	250
 #define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
 #define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
+#define BTINTEL_PCIE_TOP_RESET_ROLE_SWITCH_MS	5000
+#define BTINTEL_PCIE_TOP_RESET_FALLBACK_MS	250
 
 /* Alive interrupt context */
 enum {
@@ -542,14 +546,21 @@ static struct btintel_pcie_data *btintel_pcie_get_data(struct msix_entry *entry)
 /* Set the doorbell for TXQ to notify the device that @index (actually index-1)
  * of the TFD is updated and ready to transmit.
  */
-static void btintel_pcie_set_tx_db(struct btintel_pcie_data *data, u16 index)
+static int btintel_pcie_set_tx_db(struct btintel_pcie_data *data, u16 index)
 {
 	u32 val;
 
 	val = index;
 	val |= (BTINTEL_PCIE_TX_DB_VEC << 16);
 
-	btintel_pcie_wr_wrptr(data, val);
+	/* Serialize the last TX doorbell with remove() using the same
+	 * lock as the other write pointer accesses.
+	 */
+	guard(spinlock)(&data->dev_mem_lock);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		return -ENODEV;
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_HBUS_TARG_WRPTR, val);
+	return 0;
 }
 
 /* Copy the data to next(@tfd_index) data buffer and update the TFD(transfer
@@ -669,6 +680,43 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
+static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
+static int btintel_pcie_start_rx(struct btintel_pcie_data *data);
+static struct btintel_pcie_dev_recovery *
+btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev);
+static struct btintel_pcie_dev_recovery *
+btintel_pcie_find_recovery(struct pci_dev *pdev);
+static bool btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type,
+				     bool gated, bool wifi);
+static int btintel_pcie_setup_exit(struct btintel_pcie_data *data,
+				   struct btintel_pcie_dev_recovery *rec,
+				   bool failed, bool need_pldr);
+static bool btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				       enum btintel_pcie_reset_type type);
+
+/* remove() waits for any caller here before it turns the interrupts off */
+static int btintel_pcie_restart_rx(struct btintel_pcie_data *data)
+{
+	int err = -ENODEV;
+	int i;
+
+	mutex_lock(&data->irq_hold_lock);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		goto unlock;
+
+	for (i = 0; i < data->alloc_vecs; i++)
+		disable_irq(data->msix_entries[i].vector);
+
+	btintel_pcie_reset_ia(data);
+	err = btintel_pcie_start_rx(data);
+
+	for (i = 0; i < data->alloc_vecs; i++)
+		enable_irq(data->msix_entries[i].vector);
+unlock:
+	mutex_unlock(&data->irq_hold_lock);
+	return err;
+}
 
 static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 				  struct sk_buff *skb, u32 pkt_type, u16 opcode)
@@ -677,6 +725,7 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	u16 tfd_index;
 	u32 old_ctxt;
 	bool wait_on_alive = false;
+	bool top_rom = false;
 	struct hci_dev *hdev = data->hdev;
 
 	struct txq *txq = &data->txq;
@@ -698,7 +747,26 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	wait_on_alive = (pkt_type == BTINTEL_PCIE_HCI_CMD_PKT &&
 		(opcode == BTINTEL_HCI_OP_RESET || opcode == HCI_OP_RESET));
 
-	if (wait_on_alive) {
+	/* After TOP reset the controller is in ROM; no alive interrupt
+	 * follows
+	 */
+	if (wait_on_alive && test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+		u32 stage;
+
+		stage = btintel_pcie_rd_reg32(data,
+					      BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+
+		top_rom = (stage & BTINTEL_PCIE_CSR_BOOT_STAGE_ROM) &&
+			  !(stage & (BTINTEL_PCIE_CSR_BOOT_STAGE_IML |
+				     BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW));
+	}
+
+	if (top_rom) {
+		/* Set before the doorbell so GP0 never sees a transient
+		 * context
+		 */
+		data->alive_intr_ctxt = BTINTEL_PCIE_FW_DL;
+	} else if (wait_on_alive) {
 		data->gp0_received = false;
 		old_ctxt = data->alive_intr_ctxt;
 		data->alive_intr_ctxt =
@@ -726,12 +794,17 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	/* Arm wait event condition */
 	data->tx_wait_done = false;
 
-	/* Set the doorbell to notify the device */
-	btintel_pcie_set_tx_db(data, tfd_index);
+	ret = btintel_pcie_set_tx_db(data, tfd_index);
+	if (ret)
+		return ret;
 
 	/* Wait for the complete interrupt - URBD0 */
-	ret = wait_event_timeout(data->tx_wait_q, data->tx_wait_done,
-				 msecs_to_jiffies(BTINTEL_PCIE_TX_WAIT_TIMEOUT_MS));
+	ret = wait_event_timeout(data->tx_wait_q,
+			data->tx_wait_done ||
+			test_bit(BTINTEL_PCIE_REMOVING, &data->flags),
+			msecs_to_jiffies(BTINTEL_PCIE_TX_WAIT_TIMEOUT_MS));
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		return -ENODEV;
 	if (!ret) {
 		bt_dev_err(data->hdev, "Timeout (%u ms) on tx completion",
 			   BTINTEL_PCIE_TX_WAIT_TIMEOUT_MS);
@@ -739,10 +812,23 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 		return -ETIME;
 	}
 
+	if (top_rom) {
+		/* No alive interrupt follows in ROM, so do what the GP0 alive
+		 * handler does for submit_rx. That runs in the interrupt
+		 * handler, so keep the handlers off here as well: an RX
+		 * interrupt for the first reposted buffer must not run
+		 * submit_rx() alongside start_rx().
+		 */
+		return btintel_pcie_restart_rx(data);
+	}
+
 	if (wait_on_alive) {
 		ret = wait_event_timeout(data->gp0_wait_q,
-					 data->gp0_received,
-					 msecs_to_jiffies(BTINTEL_DEFAULT_INTR_TIMEOUT_MS));
+			data->gp0_received ||
+			test_bit(BTINTEL_PCIE_REMOVING, &data->flags),
+			msecs_to_jiffies(BTINTEL_DEFAULT_INTR_TIMEOUT_MS));
+		if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+			return -ENODEV;
 		if (!ret) {
 			hdev->stat.err_tx++;
 			bt_dev_err(hdev, "Timeout (%u ms)  on alive interrupt, alive context: %s",
@@ -2560,13 +2646,93 @@ static int btintel_parse_mbox_tlv(struct btintel_pcie_data *data)
 	return err;
 }
 
+/* Take a TOP silent reset mailbox notification from the GP1 handler */
+static void btintel_pcie_gp1_top_reset(struct btintel_pcie_data *data)
+{
+	u32 expires = BTINTEL_PCIE_TOP_RESET_INTERVAL_MS;
+	struct hci_dev *hdev = READ_ONCE(data->hdev);
+	struct btintel_pcie_dev_recovery *rec;
+	u32 reg;
+
+	rec = btintel_pcie_get_recovery(data->pdev, hdev ? &hdev->dev : NULL);
+	if (!rec) {
+		bt_dev_err(hdev, "TOP reset: failed to get recovery data");
+		return;
+	}
+
+	switch (data->mbox.mbox2) {
+	case BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST:
+		bt_dev_info(hdev,
+			    "TOP reset request from WiFi, triggering PLDR");
+		/* A WiFi request is part of its own TOP reset flow and must be
+		 * answered, so it is not rate limited here.
+		 */
+		set_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags);
+		/* Order against the TOP_RESET and SETUP_DONE tests */
+		smp_mb__after_atomic();
+		if (!test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+			bt_dev_info(hdev, "BT is follower, triggering PLDR");
+			btintel_pcie_queue_reset(data,
+						 BTINTEL_PCIE_IOSF_PRR_PLDR,
+						 true, true);
+			return;
+		}
+		set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+		break;
+	case BTINTEL_PCIE_TOP_RESET_WIFI_ACK:
+		bt_dev_info(hdev, "TOP reset ack from WiFi");
+		break;
+	case BTINTEL_PCIE_TOP_RESET_WIFI_NACK:
+		bt_dev_info(hdev, "TOP reset NACK from WiFi");
+		set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+		break;
+	case BTINTEL_PCIE_TOP_RESET_WIFI_REQ_ROLE_SWITCH:
+		bt_dev_info(hdev, "TOP reset WIFI_REQ_ROLE_SWITCH");
+		expires = BTINTEL_PCIE_TOP_RESET_ROLE_SWITCH_MS;
+		reg = btintel_pcie_rd_reg32(data,
+					    BTINTEL_PCIE_CSR_RESET_DEBUG_AD);
+		if (reg == BTINTEL_PCIE_TOP_RESET_DBG_RESET_REG)
+			bt_dev_dbg(hdev, "TOP reset initiated by WiFi");
+		break;
+	case BTINTEL_PCIE_TOP_RESET_WIFI_NO_RESPONSE:
+		bt_dev_err(hdev, "TOP reset WIFI_NO_RESPONSE");
+		set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+		break;
+	case BTINTEL_PCIE_TOP_RESET_WIFI_RESPONSE_INVALID:
+		bt_dev_err(hdev, "TOP reset WIFI_RESPONSE_INVALID");
+		set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+		break;
+	default:
+		bt_dev_err(hdev, "TOP reset with undefined MBOX2 0x%8.8x",
+			   data->mbox.mbox2);
+		set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+		break;
+	}
+
+	/* A later event must not shorten an earlier role switch timeout */
+	expires = max(expires, READ_ONCE(data->top_reset_expires));
+	WRITE_ONCE(data->top_reset_expires, expires);
+	smp_mb__before_atomic(); /* Publish expires before the flag */
+	set_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags);
+	bt_dev_info(hdev, "TOP reset timer expires in %u ms", expires);
+	wake_up(&data->gp0_wait_q);
+}
+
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
+	mbox2_status = data->mbox.mbox_status &
+		       BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX2;
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX1) {
 		data->mbox.mbox1 = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MBOX_1_REG);
 		if (data->mbox.mbox1 ==
@@ -2574,14 +2740,29 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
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
+						BTINTEL_PCIE_CSR_MBOX_2_REG);
 		if (target_access)
 			addr = data->mbox.mbox2;
+		if (test_and_clear_bit(BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+				       &data->flags))
+			top_reset_mbox = true;
 	}
 
 	if (data->mbox.mbox_status & BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX3) {
@@ -2611,10 +2792,29 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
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
+	if (top_reset_mbox)
+		btintel_pcie_gp1_top_reset(data);
+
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
@@ -2682,9 +2882,9 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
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
@@ -3361,6 +3561,8 @@ static void btintel_pcie_msix_fw_trigger_handler(struct btintel_pcie_data *data)
 
 static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 {
+	unsigned long flags;
+
 	bt_dev_err(data->hdev, "Received hw exception interrupt");
 
 	/* A halted core cannot answer a pending doorbell */
@@ -3370,15 +3572,24 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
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
-
+	}
 	/* Stays set until a reset reprobes the device, so that a failed reset
 	 * delivers the exception again, once, if its error did not get a
-	 * recovery
+	 * recovery. Set
+	 * with the halt, under the lock that setup_exit() tests it with.
 	 */
 	set_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 
 	/* Queue companion coredump first so it is appended after hwexp_work
 	 * on the ordered @dump_workqueue (preserves the original
@@ -3783,16 +3994,21 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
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
 
 	if (unlikely(!(intr_fh | intr_hw))) {
@@ -3807,7 +4023,7 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP)
 		btintel_pcie_msix_hw_exp_handler(data);
 
-	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1)
+	if ((intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1) && !masked_gp1)
 		btintel_pcie_msix_gp1_handler(data);
 
 	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2)
@@ -3914,6 +4130,8 @@ static struct btintel_pcie_causes_list causes_list[] = {
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_0,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x00 },
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_1,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x01 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP0,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x20 },
+	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1,
+	  BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK, 0x21 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x22 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x23 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x25 },
@@ -4443,7 +4661,8 @@ static int btintel_pcie_send_frame(struct hci_dev *hdev,
 	int ret;
 	u32 type;
 
-	if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return -ENODEV;
 
 	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
@@ -4588,6 +4807,23 @@ static void btintel_pcie_mask_fwtrig(struct btintel_pcie_data *data)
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
@@ -4817,11 +5053,278 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 	return err;
 }
 
+static bool btintel_pcie_top_reset_mbox(struct btintel_pcie_data *data,
+					struct btintel_pcie_dev_recovery *rec)
+{
+	return test_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags) ||
+	       test_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+}
+
+static bool btintel_pcie_top_reset_done(struct btintel_pcie_data *data,
+					struct btintel_pcie_dev_recovery *rec)
+{
+	return test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+	       !btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG) ||
+	       test_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+}
+
+/* Scratch bits 15:8 survive a software reset. If removal interrupts the
+ * handshake, remove() clears our bit before resetting the controller.
+ */
+static void btintel_pcie_clear_top_scratch(struct btintel_pcie_data *data)
+{
+	lockdep_assert_held(&data->irq_hold_lock);
+	if (!data->top_scratch_set)
+		return;
+
+	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+			BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET);
+	data->top_scratch_set = false;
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
+	/* Drain GP1 before resetting the timeout and its notification flags
+	 * together. Leave a split WiFi request for the next GP1 interrupt.
+	 * remove() waits on irq_hold_lock before freeing the vectors.
+	 */
+	mutex_lock(&data->irq_hold_lock);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
+		mutex_unlock(&data->irq_hold_lock);
+		return -ENODEV;
+	}
+	btintel_pcie_mask_gp1(data);
+	btintel_pcie_synchronize_irqs(data);
+	WRITE_ONCE(data->top_reset_expires, 0);
+	clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags);
+	clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+	btintel_pcie_unmask_gp1(data);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
+		mutex_unlock(&data->irq_hold_lock);
+		return -ENODEV;
+	}
+
+	/* Set scratch register to indicate TOP silent reset to FW */
+	btintel_pcie_set_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+			BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET);
+	data->top_scratch_set = true;
+	mutex_unlock(&data->irq_hold_lock);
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
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		return -ENODEV;
+	err = btintel_send_intel_reset(hdev, intel_data->boot_addr);
+	if (err) {
+		bt_dev_err(hdev, "Intel Soft Reset failed (%d)", err);
+		reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		goto done;
+	}
+
+	/* First wait: wait for initial mbox event from FW */
+	ret = wait_event_timeout(data->gp0_wait_q,
+			btintel_pcie_top_reset_mbox(data, rec),
+			msecs_to_jiffies(BTINTEL_PCIE_TOP_RESET_FALLBACK_MS));
+
+	if (!ret) {
+		bt_dev_warn(hdev,
+			    "TOP reset: no mbox within %u ms; doing PLDR",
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
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		return -ENODEV;
+	reg = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+	bt_dev_info(hdev, "After side band reset boot-stage: 0x%8.8x", reg);
+
+	failed = test_and_clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED,
+				    &rec->flags) ||
+		 test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags) ||
+		 test_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	if ((!ret && reg != 0) || failed) {
+		bt_dev_warn(hdev,
+			    "TOP reset failed (boot_stage:0x%08x), doing PLDR",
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
+	/* remove() woke the flow up; the device is going away */
+	mutex_lock(&data->irq_hold_lock);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
+		mutex_unlock(&data->irq_hold_lock);
+		clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		return -ENODEV;
+	}
+	btintel_pcie_clear_top_scratch(data);
+	mutex_unlock(&data->irq_hold_lock);
+
+	wifi_pending = rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				       &rec->flags);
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
+	/* Fail the open; reset_work reprobes the device */
+	return -ECANCELED;
+}
+
+/* Reset the controller and start the firmware download over */
+static int btintel_pcie_retry_fw_dl(struct btintel_pcie_data *data,
+				    int fw_dl_retry)
+{
+	struct btintel_pcie_dev_recovery *rec;
+	struct hci_dev *hdev = data->hdev;
+	int err;
+
+	bt_dev_err(hdev, "Firmware download retry count: %d", fw_dl_retry);
+	btintel_pcie_dump_debug_registers(hdev);
+	btintel_pcie_disable_interrupts(data);
+	btintel_pcie_synchronize_irqs(data);
+	/* GP1 may have created the recovery entry since setup checked it.
+	 * With the gate closed, only the pending bit records a WiFi PLDR.
+	 * Leave the controller intact for setup_exit() and the dump workers.
+	 */
+	rec = btintel_pcie_find_recovery(data->pdev);
+	if ((rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+			     &rec->flags)) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags)) {
+		btintel_pcie_enable_interrupts(data);
+		return -ENODEV;
+	}
+	err = btintel_pcie_reset_bt(data);
+	if (err) {
+		bt_dev_err(hdev, "Failed to do shr reset: %d", err);
+		return err;
+	}
+	usleep_range(10000, 12000);
+	btintel_pcie_reset_ia(data);
+	btintel_pcie_enable_interrupts(data);
+	btintel_pcie_config_msix(data);
+	err = btintel_pcie_enable_bt(data);
+	if (err) {
+		bt_dev_err(hdev, "Failed to enable hardware: %d", err);
+		return err;
+	}
+	btintel_pcie_start_rx(data);
+
+	return 0;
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
+	rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (test_bit(BTINTEL_PCIE_SUSPENDED, &data->flags)) {
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return -EBUSY;
+	}
+	reset_queued = test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+				&data->flags);
+	if (!reset_queued) {
+		set_bit(BTINTEL_PCIE_SETUP_ACTIVE, &data->flags);
+		/* Restart the window only on the first setup after the final
+		 * FLR. A failed reset or reprobe must not extend it.
+		 */
+		if (rec &&
+		    test_and_clear_bit(BTINTEL_PCIE_REC_FINAL_FLR_PENDING,
+				       &rec->flags)) {
+			spin_lock(&btintel_pcie_recovery_lock);
+			rec->last_error = ktime_get_boottime_seconds();
+			set_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
+			spin_unlock(&btintel_pcie_recovery_lock);
+		}
+		clear_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+		clear_bit(BTINTEL_PCIE_SETUP_FAILED, &data->flags);
+		pldr_retry = test_and_clear_bit(BTINTEL_PCIE_PLDR_RETRY,
+						&data->flags);
+		/* Claim the saved TOP request only after excluding suspend. */
+		if (rec &&
+		    test_and_clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				       &rec->flags))
+			set_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+	}
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+	if (reset_queued)
+		return -ECANCELED;
+
+	if (test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags))
+		btintel_set_flag(hdev, INTEL_TOP_RESET);
 
 	/* hci_register_dev() only queues setup(), so it can run before
 	 * setup_hdev() returns. hdev is registered by now; publish it so RX
@@ -4829,57 +5332,125 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 	 */
 	WRITE_ONCE(data->hdev, hdev);
 
+	/* A failed reset before setup completed left interrupts masked.
+	 * Restore them only when a live controller starts setup again.
+	 */
+	if (pldr_retry) {
+		mutex_lock(&data->irq_hold_lock);
+		spin_lock(&data->irq_lock);
+		if (!test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) &&
+		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+			btintel_pcie_config_msix(data);
+		spin_unlock(&data->irq_lock);
+		mutex_unlock(&data->irq_hold_lock);
+	}
+
 	btintel_pcie_fatal_err_load(data);
 
 	while ((err = btintel_pcie_setup_internal(hdev, &fips_crc_failed)) &&
 	       fw_dl_retry++ < 1) {
-		if (fips_crc_failed)
+		/* -ENODEV comes from send_frame() when the core is halted or
+		 * a reset is in flight; the reset owns the recovery, so do not
+		 * race it with a firmware download retry.
+		 */
+		if (err == -ENODEV || fips_crc_failed || pldr_retry ||
+		    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+		    test_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags) ||
+		    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags) ||
+		    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) ||
+		    (rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				     &rec->flags)))
 			break;
 
-		bt_dev_err(hdev, "Firmware download retry count: %d",
-			   fw_dl_retry);
-		btintel_pcie_dump_debug_registers(hdev);
-		btintel_pcie_disable_interrupts(data);
-		btintel_pcie_synchronize_irqs(data);
-		err = btintel_pcie_reset_bt(data);
-		if (err) {
-			bt_dev_err(hdev, "Failed to do shr reset: %d", err);
+		/* remove() waits for the retry under this lock before it
+		 * turns the interrupts off, and no retry runs after it
+		 */
+		mutex_lock(&data->irq_hold_lock);
+		if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
+			mutex_unlock(&data->irq_hold_lock);
 			break;
 		}
-		usleep_range(10000, 12000);
-		btintel_pcie_reset_ia(data);
-		btintel_pcie_enable_interrupts(data);
-		btintel_pcie_config_msix(data);
-		err = btintel_pcie_enable_bt(data);
-		if (err) {
-			bt_dev_err(hdev, "Failed to enable hardware: %d", err);
+		err = btintel_pcie_retry_fw_dl(data, fw_dl_retry);
+		mutex_unlock(&data->irq_hold_lock);
+		if (err)
 			break;
-		}
-		btintel_pcie_start_rx(data);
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
+	/* btintel_boot() drops INTEL_TOP_RESET when it stops for the TOP
+	 * flow
+	 */
+	if (err == -ECANCELED &&
+	    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) &&
+	    !btintel_test_flag(hdev, INTEL_TOP_RESET)) {
+		err = btintel_pcie_do_top_reset(data, hdev);
+		goto done;
+	}
 
-		/* Once per setup, before the HCI init reset, as on Windows */
-		btintel_pcie_yoyo_handle_timepoint(data,
-						   BTINTEL_PCIE_TP_AFTER_ALIVE);
+	if (err) {
+		bool need_pldr = pldr_retry ||
+				 test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		int ret;
 
-		/* A power-off resume reaches the device through FLR and setup,
-		 * so D3_END commands are sent here as well as on resume.
+		/* The first lookup can fail; look again before the gate
+		 * opens
 		 */
-		btintel_pcie_yoyo_send_hcmds(data, BTINTEL_PCIE_TP_HOST_D3_END,
-					     true);
+		if (!rec)
+			rec = btintel_pcie_get_recovery(data->pdev, &hdev->dev);
+		ret = btintel_pcie_setup_exit(data, rec, true, need_pldr);
+		if (ret == -ECANCELED) {
+			bt_dev_err(hdev, "Setup failed (%d), doing PLDR", err);
+			err = ret;
+			goto done;
+		}
+		if (ret == -EIO) {
+			/* No reprobe will follow; a later reset must be PLDR */
+			set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+			clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+			btintel_clear_flag(hdev, INTEL_TOP_RESET);
+		}
+		goto done;
+	}
+
+	/* Fatal error test mode: arm the post-setup injection before SETUP_DONE
+	 * so the rfkill work cannot inject a fault ahead of it.
+	 */
+	if (btintel_pcie_fatal_err_testmode_active(data))
+		set_bit(BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING,
+			&data->flags);
+	clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+	btintel_clear_flag(hdev, INTEL_TOP_RESET);
+	smp_mb__after_atomic(); /* Pairs with GP1 handler */
+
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
+		if (err == -EIO) {
+			/* No reprobe will follow; a later reset must be PLDR */
+			set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+		}
+		goto done;
 	}
+
+	/* The rfkill work needs SETUP_DONE */
+	btintel_delayed_hw_rfkill(data, true);
+
+done:
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	clear_bit(BTINTEL_PCIE_SETUP_ACTIVE, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 	return err;
 }
 
@@ -4892,6 +5463,7 @@ btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 	const size_t name_len = strlen(name) + 1;
 	unsigned long flags;
 
+	/* Also called from the GP1 irq thread */
 	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
 	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
 		if (strcmp(tmp->name, name))
@@ -4926,6 +5498,26 @@ btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 	return data;
 }
 
+/* Look up the recovery entry of @pdev without creating one */
+static struct btintel_pcie_dev_recovery *
+btintel_pcie_find_recovery(struct pci_dev *pdev)
+{
+	struct btintel_pcie_dev_recovery *tmp, *rec = NULL;
+	const char *name = pci_name(pdev);
+	unsigned long flags;
+
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
+		if (!strcmp(tmp->name, name)) {
+			rec = tmp;
+			break;
+		}
+	}
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
+
+	return rec;
+}
+
 static void btintel_pcie_free_restart_list(void)
 {
 	struct btintel_pcie_dev_recovery *tmp;
@@ -4943,20 +5535,34 @@ static void btintel_pcie_free_restart_list(void)
  * the window expired opens a new window.
  */
 static bool btintel_pcie_take_recovery(struct btintel_pcie_dev_recovery *rec,
-				       time64_t now, int max_retry)
+				       enum btintel_pcie_reset_type *type)
 {
+	int max_retry = BTINTEL_PCIE_FLR_MAX_RETRY;
 	unsigned long flags;
 	bool taken = true;
+	time64_t now;
 
 	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	now = ktime_get_boottime_seconds();
 	if (!rec->count ||
 	    now - rec->last_error >= BTINTEL_PCIE_RESET_WINDOW_SECS) {
 		rec->last_error = now;
 		rec->count = 1;
-	} else if (rec->count < max_retry) {
-		rec->count++;
+		/* The extra attempt after a TOP reset is for its window */
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
 	} else {
-		taken = false;
+		/* A completed TOP reset grants one more attempt in this
+		 * window. A repeated 0x13 needs PLDR, not another TOP reset.
+		 */
+		if (test_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags))
+			max_retry++;
+		if (rec->count < max_retry) {
+			rec->count++;
+			if (*type == BTINTEL_PCIE_IOSF_TOP_RESET)
+				*type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		} else {
+			taken = false;
+		}
 	}
 	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 
@@ -4974,6 +5580,22 @@ static void btintel_pcie_put_recovery(struct btintel_pcie_dev_recovery *rec)
 	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 }
 
+/* The recovery entry outlives the device. Do not replay a reset on a
+ * later bind. The caller holds the device lock across the state change.
+ */
+static void
+btintel_pcie_drop_recovery_state(struct btintel_pcie_dev_recovery *rec)
+{
+	if (!rec)
+		return;
+
+	clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING, &rec->flags);
+	clear_bit(BTINTEL_PCIE_REC_FINAL_FLR_PENDING, &rec->flags);
+	clear_bit(BTINTEL_PCIE_REC_PROBE_DEFERRED, &rec->flags);
+	clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
+	clear_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags);
+}
+
 /* A failed probe leaves the device unbound without necessarily making
  * device_reprobe() fail, so check the binding as well. device_is_bound()
  * needs the device lock, which device_reprobe() has already released.
@@ -4981,11 +5603,30 @@ static void btintel_pcie_put_recovery(struct btintel_pcie_dev_recovery *rec)
 static int btintel_pcie_check_binding(struct pci_dev *pdev, const char *name,
 				      int err)
 {
-	bool bound;
+	struct btintel_pcie_dev_recovery *rec;
 
 	/* device_attach() returns 1 on success. */
 	if (err > 0)
 		return 0;
+	if (err != -EPROBE_DEFER) {
+		/* A retry clears PROBE_DEFERRED on entry and may set it
+		 * again. Drop stale state before another bind can publish
+		 * a request for the new instance.
+		 */
+		device_lock(&pdev->dev);
+		if (!device_is_bound(&pdev->dev)) {
+			rec = btintel_pcie_find_recovery(pdev);
+			if (rec && test_bit(BTINTEL_PCIE_REC_PROBE_DEFERRED,
+					    &rec->flags))
+				err = -EPROBE_DEFER;
+			else {
+				btintel_pcie_drop_recovery_state(rec);
+				if (!err)
+					err = -ENODEV;
+			}
+		}
+		device_unlock(&pdev->dev);
+	}
 	/* Probing is deferred during system sleep transitions; the PM core
 	 * probes the device once they complete.
 	 */
@@ -4993,13 +5634,6 @@ static int btintel_pcie_check_binding(struct pci_dev *pdev, const char *name,
 		BT_DBG("%s reprobe deferred for BDF:%s", name, pci_name(pdev));
 		return 0;
 	}
-	if (!err) {
-		device_lock(&pdev->dev);
-		bound = device_is_bound(&pdev->dev);
-		device_unlock(&pdev->dev);
-		if (!bound)
-			err = -ENODEV;
-	}
 
 	if (err)
 		BT_ERR("%s reprobe failed for BDF:%s (%d)", name,
@@ -5208,8 +5842,17 @@ static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 	if (wifi)
 		pci_dev_put(wifi);
 
-	if (!ret)
+	if (!ret) {
+		struct btintel_pcie_dev_recovery *rec;
+
+		/* This PLDR also reset WiFi; do not replay its request */
+		rec = btintel_pcie_get_recovery(pdev, &data->hdev->dev);
+		if (rec)
+			clear_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				  &rec->flags);
+
 		btintel_pcie_reprobe(pdev, "BT");
+	}
 
 	return ret;
 }
@@ -5240,9 +5883,19 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
 		return err;
 	}
 
-	/* device_reprobe() always detaches the driver first (running
-	 * .remove(), which frees 'data'), so only the result is used.
+	/* Only the final FLR completes a TOP reset. Publish it before
+	 * reprobe can start setup(), including a deferred probe.
 	 */
+	if (data->reset_type == BTINTEL_PCIE_IOSF_PRR_FLR &&
+	    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+		struct btintel_pcie_dev_recovery *rec;
+
+		rec = btintel_pcie_find_recovery(pdev);
+		if (rec)
+			set_bit(BTINTEL_PCIE_REC_FINAL_FLR_PENDING,
+				&rec->flags);
+	}
+
 	btintel_pcie_reprobe(pdev, "BT");
 
 	return 0;
@@ -5251,13 +5904,24 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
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
@@ -5268,12 +5932,33 @@ static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
 	bool redeliver;
 	struct btintel_pcie_dev_recovery *rec;
 
-	/* A failed reset recovered nothing; give back its attempt */
 	rec = btintel_pcie_get_recovery(data->pdev, &data->hdev->dev);
+
+	/* A failed reset recovered nothing; give back its attempt */
 	if (rec &&
 	    test_and_clear_bit(BTINTEL_PCIE_RESET_BUDGETED, &data->flags))
 		btintel_pcie_put_recovery(rec);
 
+	/* SETUP_DONE is not set during a TOP reset reprobe or after a setup
+	 * that handed over to a PLDR; allow a PLDR retry so that later reset
+	 * requests are not rejected. A device that completed setup keeps its
+	 * requested reset type, also when the failed reset was the first FLR
+	 * of a TOP reset: PLDR_RETRY would escalate every later request to a
+	 * PLDR that may never work, such as without _PRR.
+	 */
+	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+		set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+	/* The TOP reset of this instance did not complete; a reset that
+	 * failed after a completed one keeps its extra attempt
+	 */
+	if (rec) {
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING, &rec->flags);
+		if (test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags))
+			clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE,
+				  &rec->flags);
+	}
+	clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+	btintel_clear_flag(data->hdev, INTEL_TOP_RESET);
 	/* reset_work() cancelled the dump workers that had not started, and
 	 * their guards are released only by the worker. Nothing runs them
 	 * yet, and a requester that fails to queue releases its own guard, so
@@ -5290,13 +5975,17 @@ static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
 	enable_delayed_work(&data->user_dump_work);
 	enable_delayed_work(&data->hw_rfkill_work);
 
-	/* Interrupts are still disabled, so nothing can claim a recovery or
-	 * raise a hardware exception until the state below is settled, and
-	 * settling it in one critical section of the lock that suspend takes
-	 * keeps it from running in between.
+	/* Interrupts are still disabled, so nothing can halt the core, claim a
+	 * recovery or raise a hardware exception until the state below is
+	 * settled, and settling it in one critical section of the lock that
+	 * setup() and suspend take keeps them from running in between. The
+	 * halt only kept the device quiet for a PLDR that did not happen;
+	 * release it together with the recovery.
 	 */
 	/* MSI-X runs in a thread. Keep hard IRQs enabled across MMIO. */
 	spin_lock(&data->reset_gate_lock);
+	if (test_and_clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags))
+		clear_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 	/* A hardware exception that still needs a recovery: the reset drained
 	 * its delivery, hw_error() dropped its error during the recovery, or
 	 * the reset was its recovery. Deliver it again once, so that a reset
@@ -5316,7 +6005,7 @@ static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
 
 	/* Keep TX blocked if the reset wiped the firmware or DMA state. */
 	if (!test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) &&
-	    !btintel_pcie_opfw_ready(data))
+	    !btintel_pcie_stage_ready(data))
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 
 	spin_lock(&data->irq_lock);
@@ -5343,6 +6032,13 @@ static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
 	if (redeliver)
 		queue_work(data->dump_workqueue, &data->hwexp_work);
 	spin_unlock(&data->reset_gate_lock);
+
+	/* reset_work took the request this PLDR was for, so a request still
+	 * pending here arrived after that and needs a PLDR of its own.
+	 */
+	if (rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags))
+		btintel_pcie_queue_reset(data, BTINTEL_PCIE_IOSF_PRR_PLDR, true,
+					 true);
 }
 
 /* The reset helpers only trylock the device to stay clear of remove(), so
@@ -5371,6 +6067,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 {
 	struct btintel_pcie_data *data =
 		container_of(wk, struct btintel_pcie_data, reset_work);
+	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = data->pdev;
 	unsigned long flags;
 	int err;
@@ -5387,6 +6084,19 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		pci_dev_put(pdev);
 		return;
 	}
+	/* Arm TOP only once the worker has won against suspend. The
+	 * hardware error path already reserved a persistent recovery entry.
+	 */
+	if (data->reset_type == BTINTEL_PCIE_IOSF_TOP_RESET) {
+		rec = btintel_pcie_find_recovery(pdev);
+		if (rec) {
+			set_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+			set_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				&rec->flags);
+		} else {
+			data->reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		}
+	}
 	set_bit(BTINTEL_PCIE_RESET_ACTIVE, &data->flags);
 	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 
@@ -5418,6 +6128,18 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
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
 	/* Both reset paths follow the same contract: on success they
 	 * destroy 'data' via device_reprobe() (a fresh probe re-INIT_WORKs
 	 * the dump workers with disable count 0), so enable_work() must
@@ -5447,57 +6169,280 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	}
 
 	err = btintel_pcie_retry_flr(data);
-	if (err)
+	if (err) {
+		if (err != -EAGAIN &&
+		    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags)) {
+			bt_dev_warn(data->hdev,
+				    "FLR after TOP reset failed, doing PLDR");
+			data->reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+			if (rec) {
+				clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+					  &rec->flags);
+				clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE,
+					  &rec->flags);
+			}
+			if (!btintel_pcie_perform_pldr(data))
+				goto out;
+		}
+
 		btintel_pcie_reset_failed(data);
+	}
 
 out:
 	pci_dev_put(pdev);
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
+/* Release a recovery claim whose reset is not scheduled: give back its
+ * attempt and the halt it took, in the critical section that releases the
+ * claim, so that the next claim cannot pair with them
+ */
+static void btintel_pcie_release_claim(struct btintel_pcie_data *data,
+				       bool halted)
+{
+	struct btintel_pcie_dev_recovery *rec;
+	unsigned long flags;
+
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (test_and_clear_bit(BTINTEL_PCIE_RESET_BUDGETED, &data->flags)) {
+		rec = btintel_pcie_find_recovery(data->pdev);
+		if (rec)
+			btintel_pcie_put_recovery(rec);
+	}
+	if (halted &&
+	    test_and_clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags))
+		clear_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+}
+
+/* Called once RECOVERY_IN_PROGRESS is owned by the caller */
+static bool btintel_pcie_schedule_reset(struct btintel_pcie_data *data,
+					bool halted)
+{
+	pci_dev_get(data->pdev);
+	if (!queue_work(btintel_pcie_reset_wq, &data->reset_work)) {
+		pci_dev_put(data->pdev);
+		btintel_pcie_release_claim(data, halted);
+		return false;
+	}
+
+	return true;
+}
+
 /* Schedule a device reset of the requested type.
  *
- * BTINTEL_PCIE_RECOVERY_IN_PROGRESS serializes all reset requesters
- * (sysfs reset attribute, hci_cmd_timeout(), hw_error, resume error
- * path, etc.) so that:
+ * Claim RECOVERY_IN_PROGRESS and set reset_type under reset_gate_lock.
+ * Other requesters share that recovery. Resume can replace a queued TOP
+ * reset with FLR under the same lock before the worker becomes active.
  *
- *   - dev_data->reset_type is written by exactly one caller (the
- *     thread that wins test_and_set_bit), eliminating the race where
- *     a second hw_error could clobber an already-scheduled reset's
- *     type;
- *   - the write happens AFTER the bit is set, so reset_work observes
- *     it through schedule_work()'s memory ordering;
- *   - losers return without touching reset_type or scheduling the
- *     work, so concurrent triggers are silently coalesced into the
- *     in-flight one (whose recovery will reinitialize the device
- *     regardless of the dropped trigger's variant).
+ * An asynchronous requester passes 'gated': under the lock it is admitted
+ * only if setup has completed or the retry gate is open. setup() closes
+ * the gate and clears SETUP_DONE under the same lock: either the requester
+ * owns the bit first and setup() returns, or setup() runs first and the
+ * requester backs out. Exactly one of them proceeds, so reset_work never
+ * runs alongside setup(), also when setup() runs again on the same device
+ * after a failed open.
  *
  * Successful resets tear down and re-probe 'data'. On failure,
  * reset_failed() releases the bit after restoring the recovery state.
  */
-static bool btintel_pcie_request_reset(struct btintel_pcie_data *data,
-				       enum btintel_pcie_reset_type type)
+/* A WiFi requested PLDR keeps the core quiet until it runs, in the way of a
+ * hardware exception, but unlike one it is released by reset_failed() if the
+ * PLDR does not happen. @wifi halts the core when the reset is queued, in the
+ * same critical section that claims the recovery, so that reset_failed()
+ * either sees the halt or finds a recovery that it can still release.
+ * WIFI_HALT records that this path set CORE_HALTED.
+ */
+/* As btintel_pcie_queue_reset(), and take the attempt from the recovery
+ * budget of @budget, if given, once the gate admits the reset: under the
+ * lock that setup_exit() takes its own attempt with, so that neither sees
+ * an attempt the other one does not use.
+ *
+ * Returns 0 if the reset was queued, -EBUSY if it was not admitted or one
+ * is in flight, -ENOSPC if the budget is used up and -EIO if the reset could
+ * not be scheduled.
+ */
+static int
+btintel_pcie_try_queue_reset(struct btintel_pcie_data *data,
+			     enum btintel_pcie_reset_type type,
+			     bool gated, bool wifi,
+			     struct btintel_pcie_dev_recovery *budget)
 {
+	bool halted;
 	unsigned long flags;
 
-	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
-		return false;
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
+		return -EBUSY;
+	}
 
-	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
-		return false;
+	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags)) {
+		/* The recovery in flight turns into the PLDR this request is
+		 * for; keep the core quiet for it. reset_failed() releases the
+		 * halt under this lock together with the recovery.
+		 */
+		if (wifi &&
+		    !test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+			set_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags);
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return -EBUSY;
+	}
 
+	if (budget && !btintel_pcie_take_recovery(budget, &type)) {
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return -ENOSPC;
+	}
+	/* reset_failed() gives the attempt back */
+	if (budget)
+		set_bit(BTINTEL_PCIE_RESET_BUDGETED, &data->flags);
+
+	set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
 	data->reset_type = type;
+	halted = btintel_pcie_claim_halt(data, wifi);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 
-	pci_dev_get(data->pdev);
-	if (!queue_work(btintel_pcie_reset_wq, &data->reset_work)) {
-		pci_dev_put(data->pdev);
-		spin_lock_irqsave(&data->reset_gate_lock, flags);
-		clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	/* schedule_reset() gives the attempt back if it fails */
+	if (!btintel_pcie_schedule_reset(data, halted))
+		return -EIO;
+
+	return 0;
+}
+
+static bool btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type,
+				     bool gated, bool wifi)
+{
+	return !btintel_pcie_try_queue_reset(data, type, gated, wifi, NULL);
+}
+
+/* Publish the result of setup() to the reset requesters and, in the same
+ * critical section, claim the PLDR that setup() hands over to: for
+ * @need_pldr, for a hardware exception or for a WiFi request that is
+ * pending. A requester either queued its reset before, and setup() finds it
+ * in progress, or it sees the gate as left here and is coalesced into the
+ * PLDR claimed here. SETUP_DONE
+ * is only set when no PLDR follows, so no reset runs alongside the end of a
+ * successful setup().
+ *
+ * Returns 0 if no reset follows, -ECANCELED if a reset was queued or is in
+ * flight, -EIO if the PLDR could not be queued and -ENODEV if a hardware
+ * exception used up the recovery budget.
+ */
+static int btintel_pcie_setup_exit(struct btintel_pcie_data *data,
+				   struct btintel_pcie_dev_recovery *rec,
+				   bool failed, bool need_pldr)
+{
+	unsigned long flags;
+	bool wifi, halted, hwexp = false, exhausted = false;
+	enum btintel_pcie_reset_type type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	/* A GP1 WiFi request can create the entry that setup() did not get */
+	if (!rec)
+		rec = btintel_pcie_find_recovery(data->pdev);
+	/* A hardware exception during setup() found the gate closed, and the
+	 * core stays halted until a reset. Test it under the lock that the
+	 * exception handler sets it under, and take it from the recovery
+	 * budget, so that an exception that comes back on every setup() does
+	 * not reprobe the device forever. As in hw_error(), a completed TOP
+	 * reset leaves one more attempt for a PLDR.
+	 */
+	if (test_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags)) {
+		hwexp = rec && btintel_pcie_take_recovery(rec, &type);
+		exhausted = !hwexp;
+		failed = true;
+	}
+
+	wifi = rec && test_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING, &rec->flags);
+	need_pldr |= hwexp;
+	if (failed || wifi || need_pldr) {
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
 		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
-		return false;
+		if (!exhausted)
+			return 0;
+		/* The core stays halted without a recovery */
+		bt_dev_err(data->hdev,
+			   "Exception in setup, no recovery attempts left");
+		return -ENODEV;
 	}
 
-	return true;
+	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags)) {
+		/* A requester queued a reset first; it owns the recovery */
+		btintel_pcie_claim_halt(data, wifi);
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		if (hwexp)
+			btintel_pcie_put_recovery(rec);
+		return -ECANCELED;
+	}
+	/* reset_failed() gives the attempt back */
+	if (hwexp)
+		set_bit(BTINTEL_PCIE_RESET_BUDGETED, &data->flags);
+	data->reset_type = type;
+	halted = btintel_pcie_claim_halt(data, wifi);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	/* schedule_reset() gives the attempt back if it fails */
+	if (!btintel_pcie_schedule_reset(data, halted))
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
@@ -5544,13 +6489,34 @@ static struct attribute *btintel_pcie_attrs[] = {
 
 ATTRIBUTE_GROUPS(btintel_pcie);
 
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
 	struct btintel_pcie_data *dev_data = hci_get_drvdata(hdev);
 	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = dev_data->pdev;
 	enum btintel_pcie_reset_type type;
-	time64_t now;
+	int err;
 
 	/* A failed reset delivers a pending exception again */
 	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &dev_data->flags))
@@ -5562,23 +6528,17 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 	if (!rec)
 		return;
 
-	type = (code == 0x13) ? BTINTEL_PCIE_IOSF_PRR_PLDR
-			      : BTINTEL_PCIE_IOSF_PRR_FLR;
-
-	bt_dev_err(hdev, "Encountered exception err:0x%x triggering: %s", code,
-		   type == BTINTEL_PCIE_IOSF_PRR_PLDR ? "PLDR" : "FLR");
-
-	now = ktime_get_boottime_seconds();
-	if (!btintel_pcie_take_recovery(rec, now, BTINTEL_PCIE_FLR_MAX_RETRY)) {
-		bt_dev_err(hdev, "Exhausted maximum: %d recovery attempts",
-			   BTINTEL_PCIE_FLR_MAX_RETRY);
-		return;
-	}
-
-	if (btintel_pcie_request_reset(dev_data, type))
-		set_bit(BTINTEL_PCIE_RESET_BUDGETED, &dev_data->flags);
+	if (code != 0x13)
+		type = BTINTEL_PCIE_IOSF_PRR_FLR;
+	else if (btintel_pcie_top_reset_supported(dev_data))
+		type = BTINTEL_PCIE_IOSF_TOP_RESET;
 	else
-		btintel_pcie_put_recovery(rec);
+		type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+
+	bt_dev_err(hdev, "Hardware exception 0x%02x", code);
+	err = btintel_pcie_try_queue_reset(dev_data, type, true, false, rec);
+	if (err == -ENOSPC)
+		bt_dev_err(hdev, "Recovery attempts exhausted");
 }
 
 static bool btintel_pcie_wakeup(struct hci_dev *hdev)
@@ -5712,16 +6672,21 @@ static int btintel_pcie_setup_hdev(struct btintel_pcie_data *data)
 static int btintel_pcie_probe(struct pci_dev *pdev,
 			      const struct pci_device_id *ent)
 {
-	int err;
+	struct btintel_pcie_dev_recovery *rec;
+	int err = -ENOMEM;
 	bool pcie_configured = false;
 	struct btintel_pcie_data *data;
 
 	if (!pdev)
 		return -ENODEV;
 
+	rec = btintel_pcie_find_recovery(pdev);
+	if (rec)
+		clear_bit(BTINTEL_PCIE_REC_PROBE_DEFERRED, &rec->flags);
+
 	data = devm_kzalloc(&pdev->dev, sizeof(*data), GFP_KERNEL);
 	if (!data)
-		return -ENOMEM;
+		goto drop_state;
 
 	data->pdev = pdev;
 
@@ -5731,6 +6696,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	spin_lock_init(&data->dev_mem_lock);
 	mutex_init(&data->mac_access_lock);
 	spin_lock_init(&data->reset_gate_lock);
+	mutex_init(&data->irq_hold_lock);
 	mutex_init(&data->rfkill_doorbell_lock);
 
 	init_waitqueue_head(&data->gp0_wait_q);
@@ -5746,12 +6712,12 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 
 	data->workqueue = alloc_ordered_workqueue(KBUILD_MODNAME, WQ_HIGHPRI);
 	if (!data->workqueue)
-		return -ENOMEM;
+		goto drop_state;
 
 	data->dump_workqueue = alloc_ordered_workqueue(KBUILD_MODNAME "_cd", 0);
 	if (!data->dump_workqueue) {
 		destroy_workqueue(data->workqueue);
-		return -ENOMEM;
+		goto drop_state;
 	}
 
 	skb_queue_head_init(&data->rx_skb_q);
@@ -5839,12 +6805,23 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 
 	pci_set_drvdata(pdev, NULL);
 
+drop_state:
+	/* Keep the reset intent only if the driver core will retry probe. */
+	rec = btintel_pcie_find_recovery(pdev);
+	if (err == -EPROBE_DEFER) {
+		if (rec)
+			set_bit(BTINTEL_PCIE_REC_PROBE_DEFERRED, &rec->flags);
+	} else {
+		btintel_pcie_drop_recovery_state(rec);
+	}
+
 	return err;
 }
 
 static void btintel_pcie_remove(struct pci_dev *pdev)
 {
 	struct btintel_pcie_data *data;
+	bool in_reset;
 
 	data = pci_get_drvdata(pdev);
 	if (!data) {
@@ -5871,15 +6848,30 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	 *
 	 * If a queued reset_work is cancelled before it runs, release the
 	 * pci_dev reference that it owned.
+	 *
+	 * REMOVING tells a running reset_work to stop retrying the device
+	 * lock that remove() holds, setup() to stop retrying the firmware
+	 * download and a TOP reset to stop waiting for the firmware. The TOP
+	 * reset is woken up only once reset_work is disabled, and it does not
+	 * queue a reset after REMOVING either.
 	 */
-	if (current_work() != &data->reset_work) {
-		/* Tell a running reset_work to stop retrying the device lock
-		 * that remove() holds.
-		 */
-		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
-		if (disable_work_sync(&data->reset_work))
-			pci_dev_put(pdev);
-	}
+	spin_lock(&data->dev_mem_lock);
+	set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	spin_unlock(&data->dev_mem_lock);
+
+	in_reset = current_work() == &data->reset_work;
+	if (!in_reset && disable_work_sync(&data->reset_work))
+		pci_dev_put(pdev);
+
+	wake_up(&data->tx_wait_q);
+	wake_up(&data->gp0_wait_q);
+
+	/* setup() holds the vectors off, and turns the interrupts back on,
+	 * only under this lock; it does neither once it sees REMOVING
+	 */
+	mutex_lock(&data->irq_hold_lock);
+	btintel_pcie_clear_top_scratch(data);
+	mutex_unlock(&data->irq_hold_lock);
 
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_synchronize_irqs(data);
@@ -5892,6 +6884,7 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	flush_work(&data->rx_work);
 
 	btintel_pcie_reset_bt(data);
+
 	for (int i = 0; i < data->alloc_vecs; i++) {
 		struct msix_entry *msix_entry;
 
@@ -5902,6 +6895,15 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	pci_free_irq_vectors(pdev);
 
 	btintel_pcie_release_hdev(data);
+	/* Both GP1 and setup() have stopped updating the persistent flags.
+	 * Only a reset reprobe needs them for the next instance.
+	 */
+	if (!in_reset) {
+		struct btintel_pcie_dev_recovery *rec;
+
+		rec = btintel_pcie_find_recovery(pdev);
+		btintel_pcie_drop_recovery_state(rec);
+	}
 
 	/* Cleanup YoYo debug framework */
 	btintel_pcie_yoyo_cleanup(&data->yoyo);
@@ -6192,14 +7194,10 @@ static void btintel_pcie_yoyo_at_d3_entry(struct btintel_pcie_data *data)
 			    BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS);
 }
 
-/* A reset that already touches the device would race the D3 handshake, so
- * back out of suspend for it. From here on reset_work defers to resume.
- *
- * Failing suspend is the lesser evil: a reset only runs after the
- * controller failed, it is bounded by the reset itself and the device lock
- * retries, and the PM core or the next suspend attempt retries suspend
- * shortly after. Suspending instead would put a device into D3 that is
- * halfway through a reset and that resume cannot recover.
+/* Before HCI_UP, HCI suspend need not wait for setup(). Firmware download
+ * and the D3 handshake share GP0, so exclude setup in both directions.
+ * A TOP reset also needs GP1 until WiFi replies or the timeout expires.
+ * An active reset cannot pause across D3; queued work defers to resume.
  */
 static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 {
@@ -6207,7 +7205,17 @@ static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 	int err = 0;
 
 	spin_lock_irqsave(&data->reset_gate_lock, flags);
-	if (test_bit(BTINTEL_PCIE_RESET_ACTIVE, &data->flags))
+	/* Registration queued the initial power_on before probe returned.
+	 * It is not retried if setup finds SUSPENDED. Cover the interval
+	 * before SETUP_ACTIVE as well, without blocking suspend forever
+	 * if power_on was cancelled. REC_TOP_RESET_PENDING alone is only
+	 * intent for a later setup, not a running firmware handshake.
+	 */
+	if ((hci_dev_test_flag(data->hdev, HCI_SETUP) &&
+	     work_busy(&data->hdev->power_on)) ||
+	    test_bit(BTINTEL_PCIE_SETUP_ACTIVE, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_RESET_ACTIVE, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags))
 		err = -EBUSY;
 	else
 		set_bit(BTINTEL_PCIE_SUSPENDED, &data->flags);
@@ -6217,22 +7225,50 @@ static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 }
 
 /* Run the reset that suspend deferred, once resume is done with the device */
-static void btintel_pcie_suspend_end(struct btintel_pcie_data *data)
+static int btintel_pcie_suspend_end(struct btintel_pcie_data *data,
+				    bool force_flr)
 {
 	unsigned long flags;
 	bool deferred;
 
 	spin_lock_irqsave(&data->reset_gate_lock, flags);
-	clear_bit(BTINTEL_PCIE_SUSPENDED, &data->flags);
 	deferred = test_and_clear_bit(BTINTEL_PCIE_RESET_DEFERRED,
 				      &data->flags);
-	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+	if (force_flr) {
+		struct btintel_pcie_dev_recovery *rec;
 
-	if (deferred) {
-		pci_dev_get(data->pdev);
-		if (!queue_work(btintel_pcie_reset_wq, &data->reset_work))
-			pci_dev_put(data->pdev);
+		/* A forced FLR supersedes either stage of a TOP reset left
+		 * pending by a cancelled power-on.
+		 */
+		rec = btintel_pcie_find_recovery(data->pdev);
+		if (rec) {
+			clear_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+				  &rec->flags);
+			clear_bit(BTINTEL_PCIE_REC_FINAL_FLR_PENDING,
+				  &rec->flags);
+		}
+
+		/* Resume owns the device even before the first setup. Claim
+		 * recovery with the halt, or join an outstanding reset. A
+		 * pending WiFi PLDR still takes precedence over FLR.
+		 */
+		if (!test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+				      &data->flags)) {
+			data->reset_type = BTINTEL_PCIE_IOSF_PRR_FLR;
+			deferred = true;
+		} else if (data->reset_type == BTINTEL_PCIE_IOSF_TOP_RESET) {
+			data->reset_type = BTINTEL_PCIE_IOSF_PRR_FLR;
+		}
+		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		clear_bit(BTINTEL_PCIE_WIFI_HALT, &data->flags);
 	}
+	clear_bit(BTINTEL_PCIE_SUSPENDED, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	if (deferred && !btintel_pcie_schedule_reset(data, false))
+		return -EIO;
+
+	return 0;
 }
 
 static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
@@ -6247,7 +7283,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	err = btintel_pcie_suspend_begin(data);
 	if (err) {
-		bt_dev_info(data->hdev, "Reset in progress, suspend aborted");
+		bt_dev_info(data->hdev, "Setup or reset in progress");
 		return err;
 	}
 
@@ -6267,6 +7303,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_mask_fwtrig(data);
+	btintel_pcie_mask_gp1(data);
 	btintel_pcie_synchronize_irqs(data);
 	cancel_delayed_work_sync(&data->hw_rfkill_work);
 
@@ -6280,6 +7317,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	flush_work(&data->fwtrigger_work);
 	flush_work(&data->coredump_work);
 	flush_work(&data->hwexp_work);
+	flush_work(&data->mbox_work);
 
 	if (data->log_mask & BTINTEL_PCIE_LOG_SX)
 		bt_dev_info(data->hdev,
@@ -6293,16 +7331,23 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	err = btintel_pcie_set_dxstate(data, dxstate);
 
 	if (err) {
-		if (btintel_pcie_fw_operational(data) &&
-		    !test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) &&
-		    btintel_pcie_opfw_ready(data)) {
+		/* A failed suspend has no matching resume. Restore mailbox
+		 * delivery even in ROM, but only OPFW can handle rfkill.
+		 */
+		if (!test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) &&
+		    !test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+			      &data->flags) &&
+		    btintel_pcie_stage_ready(data)) {
 			btintel_pcie_unmask_fwtrig(data);
-			btintel_pcie_unmask_hw_rfkill(data);
-			set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK,
-				&data->flags);
-			btintel_delayed_hw_rfkill(data, true);
+			btintel_pcie_unmask_gp1(data);
+			if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags)) {
+				btintel_pcie_unmask_hw_rfkill(data);
+				set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK,
+					&data->flags);
+				btintel_delayed_hw_rfkill(data, true);
+			}
 		}
-		btintel_pcie_suspend_end(data);
+		btintel_pcie_suspend_end(data, false);
 		bt_dev_err(data->hdev, "Failed to set dxstate:%u (%d)",
 			   dxstate, err);
 		return err;
@@ -6357,10 +7402,8 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	if (mesg.event == PM_EVENT_RESTORE ||
 	    (mesg.event == PM_EVENT_RESUME &&
 	     pm_suspend_target_state == PM_SUSPEND_MEM)) {
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
-		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
-		btintel_pcie_suspend_end(data);
-		return 0;
+		/* Keep GP1 masked until reprobe restores the IVARs. */
+		return btintel_pcie_suspend_end(data, true);
 	}
 
 	/* Refer: 6.4.11.7 -> Platform power management */
@@ -6370,6 +7413,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	 * a later recovery does not leave it masked.
 	 */
 	btintel_pcie_unmask_fwtrig(data);
+	btintel_pcie_unmask_gp1(data);
 
 	if (err) {
 		bt_dev_err(data->hdev, "Failed to set D0 state (%d)", err);
@@ -6391,8 +7435,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 			btintel_pcie_yoyo_send_hcmds(data,
 						     BTINTEL_PCIE_TP_HOST_D3_END,
 						     false);
-		btintel_pcie_suspend_end(data);
-		return err;
+		return btintel_pcie_suspend_end(data, false);
 	}
 
 	/* Trigger function level reset if the controller is in error
@@ -6408,10 +7451,10 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 		btintel_pcie_queue_coredump(data,
 					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
 					    BTINTEL_PCIE_TP_FW_ASSERT);
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
-		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
+		btintel_pcie_suspend_end(data, true);
+	} else {
+		btintel_pcie_suspend_end(data, false);
 	}
-	btintel_pcie_suspend_end(data);
 	return err;
 }
 
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 25a71eced08e..24cc7072edb1 100644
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
@@ -184,6 +193,7 @@ enum {
 	BTINTEL_PCIE_HWRFKILL_ON,
 	BTINTEL_PCIE_HW_RFKILL_STATE_CHECK,
 	BTINTEL_PCIE_SETUP_DONE,
+	BTINTEL_PCIE_SETUP_ACTIVE,
 	BTINTEL_PCIE_MAIL_BOX_INTR,
 	BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING,
 	BTINTEL_PCIE_REMOVING,
@@ -193,6 +203,24 @@ enum {
 	BTINTEL_PCIE_RESET_ACTIVE,
 	BTINTEL_PCIE_HWEXP_REDELIVERED,
 	BTINTEL_PCIE_RESET_BUDGETED,
+	BTINTEL_PCIE_TOP_RESET,
+	BTINTEL_PCIE_PLDR_RETRY,
+	BTINTEL_PCIE_SETUP_FAILED,
+	BTINTEL_PCIE_WIFI_HALT,
+	BTINTEL_PCIE_TOP_RESET_MBOX1_PENDING,
+};
+
+/* Bit numbers for struct btintel_pcie_dev_recovery::flags, which outlives
+ * the device data across a reprobe
+ */
+enum {
+	BTINTEL_PCIE_REC_MBOX_TOP_RESET,
+	BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED,
+	BTINTEL_PCIE_REC_TOP_RESET_PENDING,
+	BTINTEL_PCIE_REC_FINAL_FLR_PENDING,
+	BTINTEL_PCIE_REC_PROBE_DEFERRED,
+	BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+	BTINTEL_PCIE_REC_TOP_RESET_DONE,
 };
 
 enum btintel_pcie_tlv_type {
@@ -222,14 +250,25 @@ enum msix_mbox_int_causes {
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
@@ -786,7 +825,9 @@ struct btintel_pcie_page_table {
  * @irq_lock: spinlock for MSI-X
  * @hci_rx_lock: spinlock for HCI RX flow
  * @ipc_lock: protects IPC control writes and the rfkill wait state
- * @reset_gate_lock: orders reset requests against suspend
+ * @reset_gate_lock: orders reset requests against setup() and suspend
+ * @irq_hold_lock: orders holding the IRQ vectors against their release
+ * @top_scratch_set: TOP scratch bit owned by this instance, under irq_hold_lock
  * @base_addr: pci base address (from BAR)
  * @msix_entries: array of MSI-X entries
  * @msix_enabled: true if MSI-X is enabled;
@@ -850,8 +891,11 @@ struct btintel_pcie_data {
 	 * with the target accesses done under it. Held across sleeping calls.
 	 */
 	struct mutex	mac_access_lock;
-	/* lock to order reset requests against suspend */
+	/* lock to order reset requests against setup() and suspend */
 	spinlock_t	reset_gate_lock;
+	/* keeps remove() from freeing the vectors while setup() holds them */
+	struct mutex	irq_hold_lock;
+	bool		top_scratch_set;
 
 	void __iomem	*base_addr;
 
@@ -925,6 +969,7 @@ struct btintel_pcie_data {
 	atomic64_t	last_dump_jiffies64;
 
 	bool		pcie_alloc_init;
+	u32			top_reset_expires;
 };
 
 static inline u32 btintel_pcie_rd_reg32(struct btintel_pcie_data *data,
-- 
2.56.1

