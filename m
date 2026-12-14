Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277662;
	b=tQ6mEl1qtSbG9Dmfa6F92WH301O75VWBY82mrH0JuW4hes2jCTHrEjnZNAYMJf2kH+zS
	 f399mmxdxIfThYLE/YT6VnVbsYJuoOpfljCI+GVq9BxKG4z2ISXbk2iZ+W4T6Qt+emKAe
	 BVf1qlr15UwyWNl77ERMlpIDjIBNcLSulrzi6rQ6TL7esFzJuGp9cxSR38AgrxGArT4FP
	 vKkHZxfVUhJm4gYaK9u6zHY4p9bTHl1p6Ir/EUouN3v7uQxEFIWcIjP27lmiXsSeOJN/Y
	 SXZSx8GQud32MKahPlHS2JYJGNxZG3z7gZAzKxdQ/Q3TVX3VUU/vi8C5jl2xKAhXouw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B6IZXb+UqF5bBXI/JgEptow4x46ln9/5hbMC9j71FAY=;
	b=PFPETmFR+yby8j8mL3JdWr7DkfWjA8LZ4YVsnwAhUu4KEBKy7Z0WBHTW8eBgQOd3JDwa
	 WJ9GiHKDS6lPXUq73qxHYAdEcO1n4Lmtwl7FGcm3h8j6lBsAHzxRcqUWA5Xx/oOoj0Mbq
	 tW7xxmx56vm4QMT5NrEZwebBRMzHWaxkgMjAEScjeAnS7loWjqfitdSaqHfyRkcVn9VEk
	 npunmGV6M9rZDEV+AjczdIsF/hW37cpzjD/E6tW+h1RTNKwHLQRv56OXA/Aary8HeV2C1
	 orrIn1THUsxtfQWx2QKzORIEheNW64Y6gDE1aC8iFd0ZUnqNeoTXIL75QMGjhOxTsDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMhaoB+s;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE7E606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TMhaoB+s
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db7f87b82aso864061137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797277660; x=1797882460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=B6IZXb+UqF5bBXI/JgEptow4x46ln9/5hbMC9j71FAY=;
        b=TMhaoB+sYBGZrIIepGyvq48iwqGs1zHSxj43ophANhvayAdIw6WsSc/fUPMhB5FwR+
         cNTUuV5cNFEA9viyDA0T+91INTx9VYCHTaIroYDXLx4SG5QyWpmfhePdHyaUjQa3LIsw
         /IPLKhi+2BmqJMoxVWEIJwLRUDfokMutQGHq9+v9sCHjY6NTWkTOZ8/w1HFfZOBU3hm2
         ZoOJhhTBRpARc1j3uHvTJIqD7GYzF+B0pd5lpwwjUP90poVivi1uFGINOLEjU2LYHo3a
         TBqXHBsTtsHNDf+G53wWQuHZuGZ/CTt0huaZgzuCXq8fdCiF+cYqzZZ7r09L6Hw6myxb
         EccQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277660; x=1797882460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=B6IZXb+UqF5bBXI/JgEptow4x46ln9/5hbMC9j71FAY=;
        b=OqpL3gvRskUs3wloqvu23aO2rZUqitBHhH5I1h0u3t7EELkL/Ge+nlPih2f6uxC52x
         vHuQht4/gjiqGybo7DBTUN+kdHmNAOdRRTUwoCuWukvm5Nruf+Rv60sHtnRm87blMpW2
         hYrEycAUBpJVYTZI/AMVALDowbbUs9V35ybs53fNHNsdRq1CNRJwp7jketmLkDLCxEpa
         eQYvVRQ+4jSUKHi96rrn2gMigw/YcRNQwF44M4F9B36GCG7g5WnlS5NQJhJ7/km2DBds
         SpRO+nF4ex85v0mHTeq/ZoOUog8mTZsdBfzxpdspmB5qWyDx3Lk4ER/J9vmw7HIF/Vhb
         kMvQ==
X-Gm-Message-State: AB4q+uFl4WjJ+DOY7rQXIGnsF4D16bxh8mdGrfKrSIK5qSkfceYT3EM6
	5vqnOQIQWXVYWt2Ios9AxukW/zUK9nWJBst+t6At4+zX8cCSCzDw9PcZQb4nuB2d
X-Gm-Gg: AZFdTZcdXdstEWEtilZXLXDECS7BNWLtQAPGx6iMmX2MHZ++Cd4fyGJ76cftN6m3x1E
	zqxU4664qgUpgHxO3DoyG4BDyAO+5WOdHCTmKeJwoKdVkyhjLBnb2T+ZNK7I3o3kL56CuG0/4R8
	+JqPYHI7UcfyPWwNz4V1qtoJLVKj6bX7Y7V3eWdiNZLFMO8tp5iohKaP3A+TtjUrnOtN7B0BWCD
	/T4fE8+kiJ+Fpg/VST6Mpz8TUFoi3k/p6Xcn12Jlubr3ZJp43/WDGV6AGv6/SKut+emjCaGskaU
	4MyBPjVXUgkyKghV3PgloDavyZiHy7xAOHIzIZil9FgWMerw2q7ThABx08h2z/cMSQNBFfjMsFS
	fGvbte+/vGiGqaxCgl73Sgz9l53bBMWWU2fhbGlD28JtpgnQy6PeBj3jb7R4myL1LLKav5+tPBD
	oKyrCoNxf14NYfRaYTJpIy/d+4EY0F94VAowxMhCQmsx39CEj7cWh0WnNTNQ8iLkLLefGng/X8v
	fg8XrK+K0FXywBEeO7t13tEuR7Qb8WC67rZj+atRkWVPkjjyqLvvWMJCMPpSKlGuvGlXXSAdVf2
	BrvnH6mULlJhhZL89GIH5y0Xf7DHEJOoEykc5/7Zl8wNUtuTw1V+7ZFaBXNU2XaDyNNcoi5GNDH
	O+skWuGEIbiBLXtGri5X5n1Ictifc9K2ZdZXhpW+Oe/pxDAggk04MRhg=
X-Received: by 2002:a05:6102:390a:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7db8e1889f3mr3580832137.10.1797277659358;
        Mon, 14 Dec 2026 11:47:39 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2276501241.9.2026.12.14.11.47.38
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:47:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v19 3/3] Bluetooth: btintel_pcie: Add TOP silent reset support
Date: Mon, 14 Dec 2026 14:47:28 -0500
Message-ID: <20261214194728.1197352-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214194728.1197352-1-luiz.dentz@gmail.com>
References: <20261214194728.1197352-1-luiz.dentz@gmail.com>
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
Changes in v19:
- Arm TOP in reset_work under reset_gate_lock after checking suspend.
  Replace a queued TOP request with FLR on S3/S4 power loss.
- Preserve TOP intent when the driver core hides a deferred probe behind
  a successful device_reprobe() return.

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

 drivers/bluetooth/btintel_pcie.c | 1254 ++++++++++++++++++++++++++----
 drivers/bluetooth/btintel_pcie.h |   56 +-
 2 files changed, 1172 insertions(+), 138 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index db72065b09fa..b124ddcc89f1 100644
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
@@ -668,6 +672,42 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
+static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
+static int btintel_pcie_start_rx(struct btintel_pcie_data *data);
+static struct btintel_pcie_dev_recovery *
+btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev);
+static bool btintel_pcie_queue_reset(struct btintel_pcie_data *data,
+				     enum btintel_pcie_reset_type type,
+				     bool gated, bool wifi);
+static int btintel_pcie_setup_exit(struct btintel_pcie_data *data,
+				   struct btintel_pcie_dev_recovery *rec,
+				   bool failed, bool need_pldr);
+static void btintel_pcie_drop_recovery_state(struct pci_dev *pdev);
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
@@ -676,6 +716,7 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 	u16 tfd_index;
 	u32 old_ctxt;
 	bool wait_on_alive = false;
+	bool top_rom = false;
 	struct hci_dev *hdev = data->hdev;
 
 	struct txq *txq = &data->txq;
@@ -697,7 +738,26 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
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
@@ -738,6 +798,16 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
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
 					 data->gp0_received,
@@ -2559,13 +2629,93 @@ static int btintel_parse_mbox_tlv(struct btintel_pcie_data *data)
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
@@ -2573,14 +2723,29 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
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
@@ -2610,10 +2775,29 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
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
@@ -2681,9 +2865,9 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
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
@@ -3354,6 +3538,8 @@ static void btintel_pcie_msix_fw_trigger_handler(struct btintel_pcie_data *data)
 
 static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 {
+	unsigned long flags;
+
 	bt_dev_err(data->hdev, "Received hw exception interrupt");
 
 	/* A halted core cannot answer a pending doorbell */
@@ -3363,15 +3549,24 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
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
@@ -3775,16 +3970,21 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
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
@@ -3799,7 +3999,7 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP)
 		btintel_pcie_msix_hw_exp_handler(data);
 
-	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1)
+	if ((intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1) && !masked_gp1)
 		btintel_pcie_msix_gp1_handler(data);
 
 	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2)
@@ -3906,6 +4106,8 @@ static struct btintel_pcie_causes_list causes_list[] = {
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_0,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x00 },
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_1,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x01 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP0,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x20 },
+	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1,
+	  BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK, 0x21 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x22 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x23 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x25 },
@@ -4574,6 +4776,23 @@ static void btintel_pcie_mask_fwtrig(struct btintel_pcie_data *data)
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
@@ -4803,11 +5022,234 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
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
+	/* An old timeout must not extend this flow. Reset it before the flag
+	 * that the GP1 handler publishes it with is cleared, so that it cannot
+	 * overwrite a timeout already published for this flow. A half-seen
+	 * mbox1 is left to the GP1 handler, which drops it on any other mbox1:
+	 * clearing it here could split a WiFi request whose mbox2 is still to
+	 * come.
+	 */
+	WRITE_ONCE(data->top_reset_expires, 0);
+	smp_mb__before_atomic(); /* Pairs with the GP1 handler */
+
+	/* Clear mbox flag before sending reset to avoid race with ISR */
+	clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET, &rec->flags);
+	clear_bit(BTINTEL_PCIE_REC_MBOX_TOP_RESET_FAILED, &rec->flags);
+
+	/* Set scratch register to indicate TOP silent reset to FW */
+	btintel_pcie_set_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+			BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET);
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
+	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_FUNC_SCRATCH_CSR,
+			BTINTEL_PCIE_CSR_FUNC_SCRATCH_TOP_SILENT_RESET);
+
+	/* remove() woke the flow up; the device is going away */
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
+		clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+		return -ENODEV;
+	}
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
+	struct hci_dev *hdev = data->hdev;
+	int err;
+
+	bt_dev_err(hdev, "Firmware download retry count: %d", fw_dl_retry);
+	btintel_pcie_dump_debug_registers(hdev);
+	btintel_pcie_disable_interrupts(data);
+	btintel_pcie_synchronize_irqs(data);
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
+	reset_queued = test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+				&data->flags);
+	if (!reset_queued) {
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
+		/* Restore the TOP reset intent saved across device_reprobe(),
+		 * under the lock that suspend tests both with
+		 */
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
@@ -4819,54 +5261,99 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 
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
+	    !btintel_test_flag(hdev, INTEL_TOP_RESET))
+		return btintel_pcie_do_top_reset(data, hdev);
 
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
+			return ret;
+		}
+		if (ret == -EIO) {
+			/* No reprobe will follow; a later reset must be PLDR */
+			set_bit(BTINTEL_PCIE_PLDR_RETRY, &data->flags);
+			clear_bit(BTINTEL_PCIE_TOP_RESET, &data->flags);
+			btintel_clear_flag(hdev, INTEL_TOP_RESET);
+		}
+		return err;
 	}
-	return err;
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
+		return err;
+	}
+
+	/* The rfkill work needs SETUP_DONE */
+	btintel_delayed_hw_rfkill(data, true);
+
+	return 0;
 }
 
 static struct btintel_pcie_dev_recovery *
@@ -4878,6 +5365,7 @@ btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 	const size_t name_len = strlen(name) + 1;
 	unsigned long flags;
 
+	/* Also called from the GP1 irq thread */
 	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
 	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
 		if (strcmp(tmp->name, name))
@@ -4912,6 +5400,26 @@ btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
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
@@ -4939,6 +5447,8 @@ static bool btintel_pcie_take_recovery(struct btintel_pcie_dev_recovery *rec,
 	    now - rec->last_error >= BTINTEL_PCIE_RESET_WINDOW_SECS) {
 		rec->last_error = now;
 		rec->count = 1;
+		/* The extra attempt after a TOP reset is for its window */
+		clear_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags);
 	} else if (rec->count < max_retry) {
 		rec->count++;
 	} else {
@@ -4996,8 +5506,19 @@ static int btintel_pcie_check_binding(struct pci_dev *pdev, const char *name,
 
 static int btintel_pcie_reprobe(struct pci_dev *pdev, const char *name)
 {
-	return btintel_pcie_check_binding(pdev, name,
-					  device_reprobe(&pdev->dev));
+	struct btintel_pcie_dev_recovery *rec;
+	int err;
+
+	err = device_reprobe(&pdev->dev);
+	/* device_attach() can return zero when our probe deferred. Keep
+	 * the TOP intent for the retry rather than reporting an unbind.
+	 */
+	rec = btintel_pcie_find_recovery(pdev);
+	if (!err && rec && test_bit(BTINTEL_PCIE_REC_PROBE_DEFERRED,
+				    &rec->flags))
+		err = -EPROBE_DEFER;
+
+	return btintel_pcie_check_binding(pdev, name, err);
 }
 
 #ifdef CONFIG_ACPI
@@ -5144,6 +5665,24 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
 }
 #endif
 
+/* The recovery entry outlives the device; drop what only a bound device
+ * acts on, so that a later bind does not reset the device for it
+ */
+static void btintel_pcie_drop_recovery_state(struct pci_dev *pdev)
+{
+	struct btintel_pcie_dev_recovery *rec;
+
+	rec = btintel_pcie_find_recovery(pdev);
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
 static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 {
 	struct pci_dev *pdev = data->pdev;
@@ -5186,8 +5725,18 @@ static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 	if (wifi)
 		pci_dev_put(wifi);
 
-	if (!ret)
-		btintel_pcie_reprobe(pdev, "BT");
+	if (!ret) {
+		struct btintel_pcie_dev_recovery *rec;
+
+		/* This PLDR also reset WiFi; do not replay its request */
+		rec = btintel_pcie_get_recovery(pdev, &data->hdev->dev);
+		if (rec)
+			clear_bit(BTINTEL_PCIE_REC_WIFI_PLDR_PENDING,
+				  &rec->flags);
+
+		if (btintel_pcie_reprobe(pdev, "BT"))
+			btintel_pcie_drop_recovery_state(pdev);
+	}
 
 	return ret;
 }
@@ -5218,10 +5767,21 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
 		return err;
 	}
 
-	/* device_reprobe() always detaches the driver first (running
-	 * .remove(), which frees 'data'), so only the result is used.
+	/* Only the final FLR completes a TOP reset. Publish it before
+	 * reprobe can start setup(), including a deferred probe.
 	 */
-	btintel_pcie_reprobe(pdev, "BT");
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
+	if (btintel_pcie_reprobe(pdev, "BT"))
+		btintel_pcie_drop_recovery_state(pdev);
 
 	return 0;
 }
@@ -5232,12 +5792,33 @@ static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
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
@@ -5254,13 +5835,17 @@ static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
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
@@ -5313,6 +5898,13 @@ static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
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
@@ -5343,6 +5935,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 {
 	struct btintel_pcie_data *data =
 		container_of(wk, struct btintel_pcie_data, reset_work);
+	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = data->pdev;
 	unsigned long flags;
 	int err;
@@ -5359,6 +5952,19 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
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
 
@@ -5390,6 +5996,18 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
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
@@ -5421,57 +6039,288 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	}
 
 	err = btintel_pcie_reset_retry_busy(data, btintel_pcie_perform_flr);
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
+			if (!btintel_pcie_reset_retry_busy(data,
+					btintel_pcie_perform_pldr))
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
+	if (!schedule_work(&data->reset_work)) {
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
+			     struct btintel_pcie_dev_recovery *budget,
+			     time64_t now, int max_retry)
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
+
+	if (budget && !btintel_pcie_take_recovery(budget, now, max_retry)) {
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return -ENOSPC;
+	}
+	/* reset_failed() gives the attempt back */
+	if (budget)
+		set_bit(BTINTEL_PCIE_RESET_BUDGETED, &data->flags);
 
+	set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
 	data->reset_type = type;
+	halted = btintel_pcie_claim_halt(data, wifi);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 
-	pci_dev_get(data->pdev);
-	if (!schedule_work(&data->reset_work)) {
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
+	return !btintel_pcie_try_queue_reset(data, type, gated, wifi, NULL, 0,
+					     0);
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
+	int max_retry = BTINTEL_PCIE_FLR_MAX_RETRY;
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
+		if (rec && test_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE,
+				    &rec->flags))
+			max_retry++;
+		hwexp = rec && btintel_pcie_take_recovery(rec,
+						ktime_get_boottime_seconds(),
+						max_retry);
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
+	data->reset_type = BTINTEL_PCIE_IOSF_PRR_PLDR;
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
@@ -5518,13 +6367,51 @@ static struct attribute *btintel_pcie_attrs[] = {
 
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
 	struct btintel_pcie_data *dev_data = hci_get_drvdata(hdev);
 	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = dev_data->pdev;
 	enum btintel_pcie_reset_type type;
-	time64_t now;
+	time64_t now, last_error, retry_window;
+	unsigned long flags;
+	bool top_reset;
+	int count, err, max_retry = BTINTEL_PCIE_FLR_MAX_RETRY;
 
 	/* A failed reset delivers a pending exception again */
 	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &dev_data->flags))
@@ -5536,23 +6423,49 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 	if (!rec)
 		return;
 
-	type = (code == 0x13) ? BTINTEL_PCIE_IOSF_PRR_PLDR
-			      : BTINTEL_PCIE_IOSF_PRR_FLR;
+	top_reset = code == 0x13 && btintel_pcie_top_reset_supported(dev_data);
+	/* Share the timestamp with take_recovery() so both agree on the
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
+	} else if (top_reset &&
+		   !(retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS && count)) {
+		type = BTINTEL_PCIE_IOSF_TOP_RESET;
+	} else {
+		type = BTINTEL_PCIE_IOSF_PRR_PLDR;
+		/* A repeated error right after a completed TOP reset gets one
+		 * PLDR; not one that already fell back to PLDR. The variant is
+		 * not known yet if setup() failed early after the reset.
+		 */
+		if (test_bit(BTINTEL_PCIE_REC_TOP_RESET_DONE, &rec->flags))
+			max_retry++;
+	}
 
 	bt_dev_err(hdev, "Encountered exception err:0x%x triggering: %s", code,
-		   type == BTINTEL_PCIE_IOSF_PRR_PLDR ? "PLDR" : "FLR");
+		   btintel_pcie_resettype_to_str(type));
 
-	now = ktime_get_boottime_seconds();
-	if (!btintel_pcie_take_recovery(rec, now, BTINTEL_PCIE_FLR_MAX_RETRY)) {
-		bt_dev_err(hdev, "Exhausted maximum: %d recovery attempts",
-			   BTINTEL_PCIE_FLR_MAX_RETRY);
-		return;
+	err = btintel_pcie_try_queue_reset(dev_data, type, true, false, rec,
+					   now, max_retry);
+	if (err == -ENOSPC) {
+		bt_dev_err(hdev, "Exhausted maximum: %d recovery attempts: %d",
+			   max_retry, count);
+		bt_dev_dbg(hdev, "Boot time: %lld seconds", now);
+		bt_dev_dbg(hdev, "last error at: %lld seconds", last_error);
 	}
-
-	if (btintel_pcie_request_reset(dev_data, type))
-		set_bit(BTINTEL_PCIE_RESET_BUDGETED, &dev_data->flags);
-	else
-		btintel_pcie_put_recovery(rec);
 }
 
 static bool btintel_pcie_wakeup(struct hci_dev *hdev)
@@ -5686,16 +6599,21 @@ static int btintel_pcie_setup_hdev(struct btintel_pcie_data *data)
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
 
@@ -5705,6 +6623,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	spin_lock_init(&data->dev_mem_lock);
 	mutex_init(&data->mac_access_lock);
 	spin_lock_init(&data->reset_gate_lock);
+	mutex_init(&data->irq_hold_lock);
 	mutex_init(&data->rfkill_doorbell_lock);
 
 	init_waitqueue_head(&data->gp0_wait_q);
@@ -5720,12 +6639,12 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 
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
@@ -5813,12 +6732,23 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 
 	pci_set_drvdata(pdev, NULL);
 
+drop_state:
+	/* Keep the reset intent only if the driver core will retry probe. */
+	if (err == -EPROBE_DEFER) {
+		rec = btintel_pcie_find_recovery(pdev);
+		if (rec)
+			set_bit(BTINTEL_PCIE_REC_PROBE_DEFERRED, &rec->flags);
+	} else {
+		btintel_pcie_drop_recovery_state(pdev);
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
@@ -5845,15 +6775,26 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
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
+	set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+
+	in_reset = current_work() == &data->reset_work;
+	if (!in_reset && disable_work_sync(&data->reset_work))
+		pci_dev_put(pdev);
+
+	wake_up(&data->gp0_wait_q);
+
+	/* setup() holds the vectors off, and turns the interrupts back on,
+	 * only under this lock; it does neither once it sees REMOVING
+	 */
+	mutex_lock(&data->irq_hold_lock);
+	mutex_unlock(&data->irq_hold_lock);
 
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_synchronize_irqs(data);
@@ -5863,9 +6804,17 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 
 	btintel_pcie_synchronize_irqs(data);
 
+	/* No GP1 interrupt can set a WiFi request from here on. Outside of a
+	 * reset no setup() follows that consumes the reset state; a reset
+	 * reprobe keeps it for the next instance.
+	 */
+	if (!in_reset)
+		btintel_pcie_drop_recovery_state(pdev);
+
 	flush_work(&data->rx_work);
 
 	btintel_pcie_reset_bt(data);
+
 	for (int i = 0; i < data->alloc_vecs; i++) {
 		struct msix_entry *msix_entry;
 
@@ -6165,22 +7114,36 @@ static void btintel_pcie_yoyo_at_d3_entry(struct btintel_pcie_data *data)
 			    BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS);
 }
 
-/* A reset that already touches the device would race the D3 handshake, so
- * back out of suspend for it. From here on reset_work defers to resume.
+/* A reset that already touches the device, or a TOP reset that is due or
+ * waiting for the firmware after its first FLR, would race the D3
+ * handshake, so back out of suspend for it. From here on reset_work defers
+ * to resume.
  *
  * Failing suspend is the lesser evil: a reset only runs after the
- * controller failed, it is bounded by the reset itself and the device lock
- * retries, and the PM core or the next suspend attempt retries suspend
- * shortly after. Suspending instead would put a device into D3 that is
- * halfway through a reset and that resume cannot recover.
+ * controller failed, and the PM core or the next suspend attempt retries
+ * suspend shortly after. A TOP reset is also bounded: setup() runs it right
+ * after the reprobe of its first FLR, and the firmware has to answer within
+ * BTINTEL_PCIE_TOP_RESET_FALLBACK_MS, or BTINTEL_PCIE_TOP_RESET_ROLE_SWITCH_MS
+ * when WiFi takes over, before the final FLR or the PLDR fallback ends it.
+ * The firmware and WiFi handshake of the TOP reset cannot be held across
+ * D3, and a device put into D3 halfway through it is left for a PLDR at
+ * best.
  */
 static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 {
+	struct btintel_pcie_dev_recovery *rec;
 	unsigned long flags;
 	int err = 0;
 
+	rec = btintel_pcie_find_recovery(data->pdev);
+
 	spin_lock_irqsave(&data->reset_gate_lock, flags);
-	if (test_bit(BTINTEL_PCIE_RESET_ACTIVE, &data->flags))
+	/* setup() restores TOP_RESET from REC_TOP_RESET_PENDING under this
+	 * lock, so one of them is seen while the TOP reset is due
+	 */
+	if (test_bit(BTINTEL_PCIE_RESET_ACTIVE, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_TOP_RESET, &data->flags) ||
+	    (rec && test_bit(BTINTEL_PCIE_REC_TOP_RESET_PENDING, &rec->flags)))
 		err = -EBUSY;
 	else
 		set_bit(BTINTEL_PCIE_SUSPENDED, &data->flags);
@@ -6190,12 +7153,18 @@ static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 }
 
 /* Run the reset that suspend deferred, once resume is done with the device */
-static void btintel_pcie_suspend_end(struct btintel_pcie_data *data)
+static void btintel_pcie_suspend_end(struct btintel_pcie_data *data,
+				     bool power_lost)
 {
 	unsigned long flags;
 	bool deferred;
 
 	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	/* The forced FLR may have coalesced with a queued TOP request.
+	 * Firmware lost across S3/S4 cannot finish that handshake.
+	 */
+	if (power_lost && data->reset_type == BTINTEL_PCIE_IOSF_TOP_RESET)
+		data->reset_type = BTINTEL_PCIE_IOSF_PRR_FLR;
 	clear_bit(BTINTEL_PCIE_SUSPENDED, &data->flags);
 	deferred = test_and_clear_bit(BTINTEL_PCIE_RESET_DEFERRED,
 				      &data->flags);
@@ -6240,6 +7209,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_mask_fwtrig(data);
+	btintel_pcie_mask_gp1(data);
 	btintel_pcie_synchronize_irqs(data);
 	cancel_delayed_work_sync(&data->hw_rfkill_work);
 
@@ -6253,6 +7223,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	flush_work(&data->fwtrigger_work);
 	flush_work(&data->coredump_work);
 	flush_work(&data->hwexp_work);
+	flush_work(&data->mbox_work);
 
 	if (data->log_mask & BTINTEL_PCIE_LOG_SX)
 		bt_dev_info(data->hdev,
@@ -6267,10 +7238,11 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	if (err) {
 		btintel_pcie_unmask_fwtrig(data);
+		btintel_pcie_unmask_gp1(data);
 		btintel_pcie_unmask_hw_rfkill(data);
 		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
 		btintel_delayed_hw_rfkill(data, true);
-		btintel_pcie_suspend_end(data);
+		btintel_pcie_suspend_end(data, false);
 		bt_dev_err(data->hdev, "Failed to set dxstate:%u (%d)",
 			   dxstate, err);
 		return err;
@@ -6303,6 +7275,21 @@ static int btintel_pcie_freeze(struct device *dev)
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
@@ -6325,9 +7312,13 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	if (mesg.event == PM_EVENT_RESTORE ||
 	    (mesg.event == PM_EVENT_RESUME &&
 	     pm_suspend_target_state == PM_SUSPEND_MEM)) {
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		/* A failed reset keeps the device, so GP1 must not stay
+		 * masked
+		 */
+		btintel_pcie_unmask_gp1(data);
+		btintel_pcie_halt_core(data);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
-		btintel_pcie_suspend_end(data);
+		btintel_pcie_suspend_end(data, true);
 		return 0;
 	}
 
@@ -6338,6 +7329,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	 * a later recovery does not leave it masked.
 	 */
 	btintel_pcie_unmask_fwtrig(data);
+	btintel_pcie_unmask_gp1(data);
 
 	if (err) {
 		bt_dev_err(data->hdev, "Failed to set D0 state (%d)", err);
@@ -6359,7 +7351,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 			btintel_pcie_yoyo_send_hcmds(data,
 						     BTINTEL_PCIE_TP_HOST_D3_END,
 						     false);
-		btintel_pcie_suspend_end(data);
+		btintel_pcie_suspend_end(data, false);
 		return err;
 	}
 
@@ -6376,10 +7368,10 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 		btintel_pcie_queue_coredump(data,
 					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
 					    BTINTEL_PCIE_TP_FW_ASSERT);
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		btintel_pcie_halt_core(data);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 	}
-	btintel_pcie_suspend_end(data);
+	btintel_pcie_suspend_end(data, false);
 	return err;
 }
 
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 25a71eced08e..7e091506aa98 100644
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
@@ -193,6 +202,24 @@ enum {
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
@@ -222,14 +249,25 @@ enum msix_mbox_int_causes {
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
@@ -786,7 +824,8 @@ struct btintel_pcie_page_table {
  * @irq_lock: spinlock for MSI-X
  * @hci_rx_lock: spinlock for HCI RX flow
  * @ipc_lock: protects IPC control writes and the rfkill wait state
- * @reset_gate_lock: orders reset requests against suspend
+ * @reset_gate_lock: orders reset requests against setup() and suspend
+ * @irq_hold_lock: orders holding the IRQ vectors against their release
  * @base_addr: pci base address (from BAR)
  * @msix_entries: array of MSI-X entries
  * @msix_enabled: true if MSI-X is enabled;
@@ -850,8 +889,10 @@ struct btintel_pcie_data {
 	 * with the target accesses done under it. Held across sleeping calls.
 	 */
 	struct mutex	mac_access_lock;
-	/* lock to order reset requests against suspend */
+	/* lock to order reset requests against setup() and suspend */
 	spinlock_t	reset_gate_lock;
+	/* keeps remove() from freeing the vectors while setup() holds them */
+	struct mutex	irq_hold_lock;
 
 	void __iomem	*base_addr;
 
@@ -925,6 +966,7 @@ struct btintel_pcie_data {
 	atomic64_t	last_dump_jiffies64;
 
 	bool		pcie_alloc_init;
+	u32			top_reset_expires;
 };
 
 static inline u32 btintel_pcie_rd_reg32(struct btintel_pcie_data *data,
-- 
2.56.1

