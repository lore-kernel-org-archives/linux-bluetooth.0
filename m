Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528875;
	b=GLdYWIm/KaYtpYCO+MghpvSWMBJNfEONl+z8iQvbK9NoAFIIr8gXESnCXyZdxfVnhFnj
	 MMtpGq4O0FHG3iQtz1V5udutZr4oFwAihSqeBSmaE1ywC7pu1ZVioxx2ZrY1Tizeccvj3
	 P21/cQD3QeKzyspUpGKJaqMUAp4cM9vu6fY12c9ncBkK2YapUsN6jg1h2xZ78gnDVQt2B
	 S+xKEpiCipjMaxjWVq9AvoSDLYpQFPZ1wYtjS3+xfwAAtExxrCIL+d9utR6Fau00RNMCW
	 Jfo6X4gDQW+ia6qauirjijg9c4D236eFrVEGknj/DgC/8eGGUd5gmxuBbXpbc6jKnUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cu+Mq3e2zosozQfl4O1VB0fHy1HMviZkfzjCBmCOoNw=;
	b=PP+AWQBY3bngbcsWu6yIDdc9pfqNsujOEdtRxcnbZQrF4TPx5raW+QbX7mqSi+1GI5AY
	 +rjTdH1vGevzYIhgqXBuiBAIvawnEP93CihOeqYC0elte/nmBLNpKls7sAN0gln861skE
	 VrmwYdpdZWMQiWhif18/K5QbFDXuWj99nc091BDpBaelhdZjRDQ0gqMEdy73A1BApjwTc
	 T5kN90MbxLkEtCvjgn+2sIPUvo9hjlO9OYw1OClsqbETEXe26J3rUbl2v0pAmCErjQLj3
	 yykmZCDYnLQBllhOu0JZRJt8CIRoh9m6MocQJdLLP5xloiiUM3Zaushr2ZBtJXCMpiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTg10MrH;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1F6606A33E
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1F6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTg10MrH
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a18c0f51e1so475430241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528873; x=1798133673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Cu+Mq3e2zosozQfl4O1VB0fHy1HMviZkfzjCBmCOoNw=;
        b=qTg10MrHlUYCjd6Qpxxio+VdsMM7g36KYmOpSwfYSXuGgPew9SD7P1rLtU3gdpVd6T
         G062HeiCkt64aVogME4cpjKE99wBW9ath7xB7oBcnkt1B5el+6MF6Odn1rDA7IJolQpL
         RFBu/FHaIV4EUabS6EzA6AqwL7G/xGDSZJrTBvJsNYiDxhrETE+I5QAZPl88e7d0gbyG
         n26WNvFxmovVKx8gf3QvmuIlBXglW+c48tQFWM3e1yZFfvXFUFinYW/YSzITLeifAdeF
         ZnyzRlluDZShz8AybFUExsPQnIOVR/m80gmpBeXt7HcXBZPlqkBHOo96xYVuH9W2/Z2K
         HG0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528873; x=1798133673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Cu+Mq3e2zosozQfl4O1VB0fHy1HMviZkfzjCBmCOoNw=;
        b=c14GIiW7ECCx5BQjtv3O/kd5u9HW4FLtVlUbaJWFLOwweFKmzQgw4g8Xzhnuzk8++V
         mpb0PQ0DJeF5ykdZLAgzbUjRa6u4b5EJWNUGVnB6k56wb02ncr2ib/yesZ/kKhTL7aKg
         JfHJKtVUoOMrW/hIFWQ5HlbqUNYB1UDq8minRSt2HHhAR6uoa9+zRoSXtyPqOLBk3Enu
         rsAxuT+vhhjFIztiFmDHk7AwWOS4TVbSae4QpbykOr5tCqHIzxtOmSYIm4lOXzeoSSS5
         4U6JSK2EoZl+7pUyVowtEhCN1ZYCAe+Y/Sy46drm9tD+/aVT+ReL/g6wzPT1LSJk1EiD
         WWMA==
X-Gm-Message-State: AB4q+uEzUxipcPj3JFXQh1+CmIgdrVUYuesK5ke/OyGgMZfHRKarN4Ne
	AnKsiCJdale/tUIwaAtD+8r1IVN9fYFtFPMgyV7mR24jYiyW19hpyP6p9FDMXuVe+tY=
X-Gm-Gg: AZFdTZfrx9EV3SJnIQq1/RoRMwBcRnJezjo7X6w4dL/SKK51P8x1FSTV39yU9/DRMs3
	IqIA1Ii1WzygToCpy3C19UNec4gFdQ28BfPB9V8uYZyI609HFInhC8Rsg63OY9GSIBqcNjoru7S
	qTYuKWfvB72qe5EQpwL65ElDGSu+iH0pkWDJFFxL80aeqQx4qUnmS08tTLV8AtXjKmqRnt8wc3m
	HvlR4eZWjAKkJfdZx5v3kA6Y5CO9CcSW5Hh7sSyZ0d1zYcv2t+fM8BnjspDB1UaZtheNV0UGISZ
	gMGO4JoAtMyqnKbogL3kGskpDtMViApYcW7tjKA2BPvESjkAGciPh7b4iqW820uZA9g4QYBxTCV
	zYd6PeydvwUaOLUdnLWaxKiVAUXITYpP8crMYonb1KKG0Xd0Pic4qt44hKbzbBYYqsZQW/PIkny
	YWgF5/zrhd9D3oGd3N3aDe4MxouuZGijeay9EshFlMlVMTjv6KkTIsGtLZ06EmOnGc2wZanPswZ
	pPgLCChkXUaxqvrOmyNet7+P+Ui80kTXQq7MpTCv2iaKiftUSi09QLry5oLzy/VkHjRh1MzfrM9
	1DZcUSQd4Z5nqq8PxGqzUBpq+s5aM8OUI05uTX6gHAQJQrG2IcyIJVu1b+hAHIPW28f6nOSa9rz
	Fm6Dg9O50eT9b+v05SP4c19uywHUlzCb3QhTkuZEZoI5A5JbezO0tnkNRMGLK2jD0DvH361haKZ
	wi
X-Received: by 2002:a05:6102:41a5:b0:7db:39d5:3a5b with SMTP id ada2fe7eead31-7dd6c33245cmr1407721137.14.1797528872197;
        Thu, 17 Dec 2026 09:34:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a16ff5a32dsm3346216241.0.2026.12.17.09.34.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:34:31 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 1/4] Bluetooth: btintel_pcie: Centralize reset admission and lifetime
Date: Thu, 17 Dec 2026 12:34:18 -0500
Message-ID: <20261217173421.918633-2-luiz.dentz@gmail.com>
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

Use a single phase for setup and reset ownership. Charge the BT retry
window only for hardware errors. Carry ownership through reprobe, but
drop it on terminal failure. Do not charge resume, command timeouts or
sysfs resets. Log an automatic PLDR fallback to FLR and keep explicit
vendor_reset requests PLDR-only.

Give queued work a reference independent of the binding. Let remove
revoke the binding without waiting for the PCI rescan lock. Recheck
removal after the hardware operation before restoring work or reprobe.

Use the reset phase for admission and a separate setup mutex for
teardown. This keeps setup independent of a worker draining rfkill
work under the reset mutex and avoids losing initial power-on to
transient suspend contention. Release recovery ownership if setup
cannot queue another reset, without refunding the retry window.

Decide recovery once per halted binding. A delayed Hardware Error event
must not turn a rejected setup exception into another recovery after
the retry window expires. Keep the event visible to HCI.

Honor both interrupt masks on the shared vector. Check for latched
exceptions before and after restoring interrupts, even on successful
D0 entry. Mandatory power recovery supersedes a queued vendor reset.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v4:
- Record the recovery decision on the binding so delayed delivery of a
  rejected exception cannot restart the same recovery sequence.
- Prioritize power recovery over vendor_reset. Check the boot stage and
  claim exceptions across interrupt restoration on D0 entry.

Changes in v3:
- Use a separate setup mutex to synchronize with removal. Keep setup
  admission independent of transient contention on the worker mutex.
- Release recovery ownership when the retry limit rejects setup recovery.
- Respect FH and HW masks on the shared vector. Handle latched exceptions
  on failed D0 and D3 transitions through the same helper.

Changes in v2:
- Track BT recovery at admission. Drop ownership on setup and reprobe
  failure and keep operational resets separate from the BT budget.
- Avoid waiting for the reset worker under the HCI request lock. Check
  removal again after reset and claim HWEXP on failed D3 entry.
- Log automatic fallback and distinguish explicit sysfs requests.

v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 982 ++++++++++++++++++++-----------
 drivers/bluetooth/btintel_pcie.h |   9 +-
 2 files changed, 636 insertions(+), 355 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index aaec2dc650c8..0abf2eed92d9 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -75,13 +75,51 @@ static const struct pci_device_id btintel_pcie_table[] = {
 };
 MODULE_DEVICE_TABLE(pci, btintel_pcie_table);
 
+/* RESET_FLR and higher are queued or executing hardware actions. */
+enum btintel_phase {
+	RESET_NEW,
+	RESET_SETUP,
+	RESET_IDLE,
+	RESET_FAILED,
+	RESET_FLR,
+	RESET_PLDR,
+	RESET_VENDOR,
+};
+
+/* PCI device_lock serializes binding changes. Only history and the next
+ * setup action survive reprobe. No pointer back into a binding lives here.
+ */
 struct btintel_pcie_dev_recovery {
 	struct list_head list;
-	u8 count;
-	time64_t last_error;
+	time64_t expires;
+	bool recovering;
+	bool deferred;
 	char name[];
 };
 
+/* A queued worker can be waiting for pci_lock_rescan_remove() while
+ * remove holds it. Pin this small ticket, not the device's DMA resources.
+ * Take run before setup if both are needed, then lock. Never acquire
+ * PCI locks under the spinlock.
+ */
+struct btintel_reset {
+	struct work_struct work;
+	refcount_t refs;
+	struct mutex run;
+	struct mutex setup;
+	struct btintel_pcie_data *owner;
+	struct btintel_pcie_dev_recovery *history;
+	spinlock_t lock;
+	enum btintel_phase phase;
+	bool suspended;
+	enum { HWEXP_NONE, HWEXP_PENDING, HWEXP_CONSUMED } exception;
+};
+
+static bool btintel_pcie_resetting(struct btintel_pcie_data *data)
+{
+	return READ_ONCE(data->reset->phase) >= RESET_FLR;
+}
+
 /* Intel PCIe uses 4 bytes of HCI type instead of 1 byte BT SIG HCI type */
 #define BTINTEL_PCIE_HCI_TYPE_LEN	4
 #define BTINTEL_PCIE_HCI_CMD_PKT	0x00000001
@@ -101,7 +139,6 @@ struct btintel_pcie_dev_recovery {
 #define BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS	2000
 
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
-#define BTINTEL_PCIE_FLR_MAX_RETRY	1
 #define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
 #define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
 
@@ -190,7 +227,7 @@ struct btintel_pcie_fwtrigger_evt {
 
 static LIST_HEAD(btintel_pcie_recovery_list);
 static struct workqueue_struct *btintel_pcie_reset_wq;
-static DEFINE_SPINLOCK(btintel_pcie_recovery_lock);
+static DEFINE_MUTEX(btintel_pcie_recovery_lock);
 
 static inline char *btintel_pcie_alivectxt_state2str(u32 alive_intr_ctxt)
 {
@@ -542,14 +579,21 @@ static struct btintel_pcie_data *btintel_pcie_get_data(struct msix_entry *entry)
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
@@ -668,6 +712,8 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
+static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
+static void btintel_pcie_reset_work(struct work_struct *wk);
 
 static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 				  struct sk_buff *skb, u32 pkt_type, u16 opcode)
@@ -725,12 +771,17 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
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
@@ -740,8 +791,11 @@ static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 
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
@@ -950,7 +1004,7 @@ static void btintel_pcie_yoyo_send_hcmds_locked(struct btintel_pcie_data *data,
 
 		/* Stop if device state changed or driver is shutting down */
 		if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
-		    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags) ||
+		    btintel_pcie_resetting(data) ||
 		    btintel_pcie_in_d3(data) ||
 		    hci_dev_test_flag(data->hdev, HCI_UNREGISTER))
 			break;
@@ -2715,7 +2769,7 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
 	case BTINTEL_PCIE_D3:
 		if (btintel_pcie_in_d0(data)) {
 			data->alive_intr_ctxt = BTINTEL_PCIE_D0;
-			submit_rx = true;
+			submit_rx = !btintel_pcie_in_device_halt(data);
 			signal_waitq = true;
 			break;
 		}
@@ -2989,14 +3043,63 @@ static int btintel_pcie_recv_frame(struct btintel_pcie_data *data,
 	return ret;
 }
 
+/* Hand the error of a hardware exception to hw_error(). While the device is
+ * up or initializing, it goes as a Hardware Error event through the HCI
+ * core, which shows it to the monitor and closes the device if no reprobe
+ * follows. The core drops the event while the device is down, as after a
+ * failed recovery, so call hw_error() directly then. With a user channel
+ * the event goes to its owner, which owns the recovery as well.
+ */
+static void btintel_pcie_deliver_hw_error(struct btintel_pcie_data *data,
+					  u8 code)
+{
+	struct hci_dev *hdev = READ_ONCE(data->hdev);
+	struct hci_ev_hardware_error *evt;
+	struct hci_event_hdr *hdr;
+	struct sk_buff *skb;
+	bool user;
+
+	/* Without hdev, setup() hands the pending exception over to a reset */
+	if (!hdev)
+		return;
+
+	user = hci_dev_test_flag(hdev, HCI_USER_CHANNEL);
+	if (user || test_bit(HCI_UP, &hdev->flags) ||
+	    test_bit(HCI_INIT, &hdev->flags)) {
+		skb = bt_skb_alloc(sizeof(*hdr) + sizeof(*evt), GFP_KERNEL);
+		if (skb) {
+			int err;
+
+			hdr = skb_put(skb, sizeof(*hdr));
+			hdr->evt = HCI_EV_HARDWARE_ERROR;
+			hdr->plen = sizeof(*evt);
+			evt = skb_put(skb, sizeof(*evt));
+			evt->code = code;
+			hci_skb_pkt_type(skb) = HCI_EVENT_PKT;
+
+			/* A closing user channel can outlive HCI_UP. Only
+			 * -ENXIO means there is no receiver left to recover.
+			 */
+			err = hci_recv_frame(hdev, skb);
+			if (!err || (user && err != -ENXIO))
+				return;
+		} else if (user) {
+			return;
+		}
+	}
+
+	btintel_pcie_hw_error(hdev, code);
+}
+
 static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 {
 	int err, offset, pending;
 	u32 len;
 	struct sk_buff *skb;
-	u8 *buf, prefix[64];
+	u8 *buf = NULL, prefix[64];
 	u32 addr, val;
 	u16 pkt_len;
+	bool hw_err, delivered = false;
 
 	struct tlv {
 		u8	type;
@@ -3011,7 +3114,7 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 	case BTINTEL_CNVI_BLAZARIW:
 		/* only from step B0 onwards */
 		if (INTEL_CNVX_TOP_STEP(data->dmp_hdr.cnvi_top) != 0x01)
-			return;
+			goto exit_on_error;
 		break;
 	case BTINTEL_CNVI_SCP:
 	case BTINTEL_CNVI_SCP2:
@@ -3021,7 +3124,7 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 		break;
 	default:
 		bt_dev_err(data->hdev, "Unsupported cnvi 0x%8.8x", data->dmp_hdr.cnvi_top);
-		return;
+		goto exit_on_error;
 	}
 
 	len = data->dump_info.exception_dump_len;
@@ -3030,7 +3133,7 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 	if (!addr || len < sizeof(__le32) || len > SZ_4K) {
 		bt_dev_err(data->hdev, "Invalid exception address: 0x%8.8x or length: %u",
 			   addr, len);
-		return;
+		goto exit_on_error;
 	}
 
 	/* Ensure size is 4-byte aligned; btintel_pcie_read_device_mem()
@@ -3084,6 +3187,23 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 		bt_dev_dbg(data->hdev, "TLV packet length: %u", pkt_len);
 		if (pkt_len > HCI_MAX_EVENT_SIZE)
 			break;
+
+		/* The exception's own error takes the path of
+		 * deliver_hw_error(); the dump can carry other events as well.
+		 */
+		hw_err = pkt_len >= HCI_EVENT_HDR_SIZE +
+				    sizeof(struct hci_ev_hardware_error) &&
+			 tlv->val[0] == HCI_EV_HARDWARE_ERROR &&
+			 tlv->val[1] >= sizeof(struct hci_ev_hardware_error);
+		if (hw_err) {
+			u8 code = tlv->val[HCI_EVENT_HDR_SIZE];
+
+			if (!delivered)
+				btintel_pcie_deliver_hw_error(data, code);
+			delivered = true;
+			continue;
+		}
+
 		skb = bt_skb_alloc(pkt_len, GFP_KERNEL);
 		if (!skb)
 			goto exit_on_error;
@@ -3103,6 +3223,15 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 
 exit_on_error:
 	kfree(buf);
+
+	/* The core stays halted until a reset, and only the error requests
+	 * one, so stand in for an error that the dump did not deliver
+	 */
+	if (!delivered) {
+		bt_dev_err(data->hdev,
+			   "No hardware error event in the exception dump");
+		btintel_pcie_deliver_hw_error(data, 0x00);
+	}
 }
 
 static int btintel_pcie_dump_fwtrigger_event(struct btintel_pcie_data *data)
@@ -3283,6 +3412,16 @@ static void btintel_pcie_msix_fw_trigger_handler(struct btintel_pcie_data *data)
 				    BTINTEL_PCIE_TP_FW_RSP_OR_NOTIF);
 }
 
+/* The ordered dump queue must capture the failure before its Hardware
+ * Error event starts another recovery.
+ */
+static void btintel_pcie_queue_hwexp(struct btintel_pcie_data *data)
+{
+	btintel_pcie_queue_coredump(data, BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
+				    BTINTEL_PCIE_TP_FW_ASSERT);
+	queue_work(data->dump_workqueue, &data->hwexp_work);
+}
+
 static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 {
 	bt_dev_err(data->hdev, "Received hw exception interrupt");
@@ -3290,22 +3429,14 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	/* A halted core cannot answer a pending doorbell */
 	btintel_pcie_consume_user_dump(data);
 
-	/* CORE_HALTED is the single-writer guard for this handler. It is
-	 * set once on first HW exception and cleared only by re-probe
-	 * (data is reallocated), so it also serializes hwexp_work
-	 * scheduling without needing a separate bit.
-	 */
-	if (test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
-		return;
-
-	/* Queue companion coredump first so it is appended after hwexp_work
-	 * on the ordered @dump_workqueue (preserves the original
-	 * coredump-then-hwexp ordering).
-	 */
-	btintel_pcie_queue_coredump(data, BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
-				    BTINTEL_PCIE_TP_FW_ASSERT);
+	scoped_guard(spinlock, &data->reset->lock) {
+		if (data->reset->exception)
+			return;
+		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		WRITE_ONCE(data->reset->exception, HWEXP_PENDING);
+	}
 
-	queue_work(data->dump_workqueue, &data->hwexp_work);
+	btintel_pcie_queue_hwexp(data);
 }
 
 static void btintel_pcie_coredump_worker(struct work_struct *work)
@@ -3358,9 +3489,8 @@ static void btintel_pcie_hwexp_worker(struct work_struct *work)
 	 * and halts. Driver shall read the exception event from device
 	 * memory and passes it to the stack for further processing.
 	 *
-	 * Re-entry is gated by BTINTEL_PCIE_CORE_HALTED in the IRQ
-	 * handler, which is only cleared by re-probe; no per-work bit
-	 * is needed here.
+	 * The IRQ and reset failure paths claim the same exception once
+	 * under the reset lock.
 	 */
 	btintel_pcie_read_hwexp(data);
 }
@@ -3694,23 +3824,39 @@ static void btintel_pcie_msix_gp2_handler(struct btintel_pcie_data *data)
 		wake_up(&data->rfkill_wait_q);
 }
 
+#define BTINTEL_ASYNC_CAUSES BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP
+
 static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 {
 	struct msix_entry *entry = dev_id;
 	struct btintel_pcie_data *data = btintel_pcie_get_data(entry);
-	u32 intr_fh, intr_hw, hw_mask;
+	u32 intr_fh, intr_hw, fh_mask, hw_mask;
+	bool pending;
 
 	spin_lock(&data->irq_lock);
 	intr_fh = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES);
 	intr_hw = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES);
 	hw_mask = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK);
 
-	/* Clear causes registers to avoid being handling the same cause */
-	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES, intr_fh);
-	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES, intr_hw);
+	if (unlikely(intr_fh == U32_MAX || intr_hw == U32_MAX)) {
+		spin_unlock(&data->irq_lock);
+		return IRQ_NONE;
+	}
+	fh_mask = btintel_pcie_rd_reg32(data,
+				       BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK);
+	/* All causes share a vector. Leave masked causes latched, even
+	 * when GP1 alone can interrupt a halted controller.
+	 */
+	pending = intr_fh || intr_hw;
+	intr_fh &= ~fh_mask;
+	intr_hw &= ~hw_mask;
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES,
+			      intr_fh);
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+			      intr_hw);
 	spin_unlock(&data->irq_lock);
 
-	if (unlikely(!(intr_fh | intr_hw))) {
+	if (unlikely(!pending)) {
 		/* Ignore interrupt, inta == 0 */
 		bt_warn_ratelimited("Bluetooth: btintel_pcie: Received spurious interrupt\n");
 		btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_AUTOMASK_ST,
@@ -3731,25 +3877,23 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 	/* For TX */
 	if (intr_fh & BTINTEL_PCIE_MSIX_FH_INT_CAUSES_0) {
 		btintel_pcie_msix_tx_handle(data);
-		if (!btintel_pcie_is_rxq_empty(data))
+		if (!(fh_mask & BTINTEL_PCIE_MSIX_FH_INT_CAUSES_1) &&
+		    !btintel_pcie_is_rxq_empty(data))
 			btintel_pcie_msix_rx_handle(data);
 	}
 
 	/* For RX */
 	if (intr_fh & BTINTEL_PCIE_MSIX_FH_INT_CAUSES_1) {
 		btintel_pcie_msix_rx_handle(data);
-		if (!btintel_pcie_is_txackq_empty(data))
+		if (!(fh_mask & BTINTEL_PCIE_MSIX_FH_INT_CAUSES_0) &&
+		    !btintel_pcie_is_txackq_empty(data))
 			btintel_pcie_msix_tx_handle(data);
 	}
 
-	/* A masked cause still latches; ignore it once masked (suspend). */
-	if ((intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG) &&
-	    !(hw_mask & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG))
+	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG)
 		btintel_pcie_msix_fw_trigger_handler(data);
 
-	/* A masked cause still latches; ignore it once masked. */
-	if ((intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HW_RFKILL) &&
-	    !(hw_mask & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HW_RFKILL))
+	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HW_RFKILL)
 		btintel_delayed_hw_rfkill(data, false);
 
 	/* This interrupt is triggered by the firmware after updating
@@ -4360,10 +4504,11 @@ static int btintel_pcie_send_frame(struct hci_dev *hdev,
 	int ret;
 	u32 type;
 
-	if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return -ENODEV;
 
-	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
+	if (btintel_pcie_resetting(data))
 		return -ENODEV;
 
 	/* Account for the 4-byte PCIe type header prepended before the
@@ -4497,25 +4642,26 @@ static void btintel_pcie_unmask_hw_rfkill(struct btintel_pcie_data *data)
 	spin_unlock(&data->irq_lock);
 }
 
-static void btintel_pcie_mask_fwtrig(struct btintel_pcie_data *data)
+static void btintel_pcie_mask_async(struct btintel_pcie_data *data)
 {
 	spin_lock(&data->irq_lock);
 	btintel_pcie_set_reg_bits(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
-				  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG);
+				  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG |
+				  BTINTEL_ASYNC_CAUSES);
 	spin_unlock(&data->irq_lock);
 }
 
-static void btintel_pcie_unmask_fwtrig(struct btintel_pcie_data *data)
+static void btintel_pcie_unmask_async(struct btintel_pcie_data *data)
 {
-	spin_lock(&data->irq_lock);
+	lockdep_assert_held(&data->irq_lock);
 	/* Drop a reply latched while masked so it is not taken as a
 	 * firmware trigger.
 	 */
 	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
 			      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG);
 	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
-				  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG);
-	spin_unlock(&data->irq_lock);
+				  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG |
+				  BTINTEL_ASYNC_CAUSES);
 }
 
 static void btintel_pcie_enable_interrupts(struct btintel_pcie_data *data)
@@ -4734,7 +4880,92 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 	return err;
 }
 
-static int btintel_pcie_setup(struct hci_dev *hdev)
+static struct btintel_pcie_dev_recovery *btintel_history(struct pci_dev *pdev)
+{
+	struct btintel_pcie_dev_recovery *rec;
+	const char *name = pci_name(pdev);
+	size_t len = strlen(name) + 1;
+
+	guard(mutex)(&btintel_pcie_recovery_lock);
+	list_for_each_entry(rec, &btintel_pcie_recovery_list, list)
+		if (!strcmp(rec->name, name))
+			return rec;
+
+	rec = kzalloc_flex(*rec, name, len);
+	if (rec) {
+		strscpy(rec->name, name, len);
+		list_add_tail(&rec->list, &btintel_pcie_recovery_list);
+	}
+	return rec;
+}
+
+static void btintel_reset_put(void *ptr)
+{
+	struct btintel_reset *reset = ptr;
+
+	if (refcount_dec_and_test(&reset->refs))
+		kfree(reset);
+}
+
+/* Work is never disabled. A false return from queue_work means the
+ * pending invocation already owns a reference and will see this action.
+ */
+static void btintel_queue_reset(struct btintel_reset *r)
+{
+	lockdep_assert_held(&r->lock);
+	if (r->suspended)
+		return;
+	refcount_inc(&r->refs);
+	if (!queue_work(btintel_pcie_reset_wq, &r->work))
+		btintel_reset_put(r);
+}
+
+/* Only BT hardware errors start a new budgeted sequence. The first
+ * reprobe, firmware handshake and final reset are internal steps. Do
+ * not renew the budget for repeated failures during the same reprobe.
+ * -ECANCELED tells setup to stop opening the instance being replaced.
+ */
+static int btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				      enum btintel_phase action, bool limit)
+{
+	struct btintel_reset *r = data->reset;
+	struct btintel_pcie_dev_recovery *rec = r->history;
+	time64_t now = ktime_get_boottime_seconds();
+
+	lockdep_assert_held(&r->lock);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		return -ENODEV;
+	if (btintel_pcie_resetting(data))
+		return -ECANCELED;
+	/* Setup and the delayed HCI event report the same halted core.
+	 * Decide once per binding, even if the budget rejects the reset.
+	 * Reprobe supplies a fresh ticket, independent of the retry timer.
+	 */
+	if (limit && r->exception == HWEXP_CONSUMED)
+		return -ENOSPC;
+	if (r->exception == HWEXP_PENDING)
+		WRITE_ONCE(r->exception, HWEXP_CONSUMED);
+	if (limit && (rec->recovering || now < rec->expires))
+		return -ENOSPC;
+	if (limit)
+		rec->expires = now + BTINTEL_PCIE_RESET_WINDOW_SECS;
+	rec->recovering = limit;
+	WRITE_ONCE(r->phase, action);
+	btintel_queue_reset(r);
+	return -ECANCELED;
+}
+
+static void btintel_pcie_reset(struct btintel_pcie_data *data,
+			       enum btintel_phase action, bool limit)
+{
+	struct btintel_reset *r = data->reset;
+
+	guard(spinlock)(&r->lock);
+	if (r->phase == RESET_IDLE || r->phase == RESET_FAILED)
+		btintel_pcie_request_reset(data, action, limit);
+}
+
+static int btintel_pcie_download(struct hci_dev *hdev)
 {
 	int err, fw_dl_retry = 0;
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
@@ -4750,7 +4981,9 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 
 	while ((err = btintel_pcie_setup_internal(hdev, &fips_crc_failed)) &&
 	       fw_dl_retry++ < 1) {
-		if (fips_crc_failed)
+		if (fips_crc_failed || err == -ENODEV ||
+		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+		    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 			break;
 
 		bt_dev_err(hdev, "Firmware download retry count: %d",
@@ -4758,6 +4991,11 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		btintel_pcie_dump_debug_registers(hdev);
 		btintel_pcie_disable_interrupts(data);
 		btintel_pcie_synchronize_irqs(data);
+		if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
+			btintel_pcie_enable_interrupts(data);
+			break;
+		}
 		err = btintel_pcie_reset_bt(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to do shr reset: %d", err);
@@ -4782,10 +5020,8 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 		 */
 		if (btintel_pcie_fatal_err_testmode_active(data))
 			set_bit(BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING, &data->flags);
-		set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
 		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
 		btintel_pcie_unmask_hw_rfkill(data);
-		btintel_delayed_hw_rfkill(data, true);
 
 		/* Once per setup, before the HCI init reset, as on Windows */
 		btintel_pcie_yoyo_handle_timepoint(data,
@@ -4800,38 +5036,43 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 	return err;
 }
 
-static struct btintel_pcie_dev_recovery *
-btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
+static int btintel_pcie_setup(struct hci_dev *hdev)
 {
-	struct btintel_pcie_dev_recovery *tmp, *data = NULL;
-	const char *name = pci_name(pdev);
-	const size_t name_len = strlen(name) + 1;
-	struct hci_dev *hdev = to_hci_dev(dev);
-
-	spin_lock(&btintel_pcie_recovery_lock);
-	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
-		if (strcmp(tmp->name, name))
-			continue;
-		data = tmp;
-		break;
-	}
-	spin_unlock(&btintel_pcie_recovery_lock);
+	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+	struct btintel_reset *r = data->reset;
+	struct btintel_pcie_dev_recovery *rec = r->history;
+	int err;
 
-	if (data) {
-		bt_dev_dbg(hdev, "Found restart data for BDF: %s", data->name);
-		return data;
+	/* The phase excludes suspend and reset. Use a separate mutex for
+	 * teardown: setup holds req_lock, which rfkill work may need while
+	 * the reset worker holds run and drains it.
+	 */
+	guard(mutex)(&r->setup);
+	scoped_guard(spinlock, &r->lock) {
+		if (r->suspended || btintel_pcie_resetting(data) ||
+		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+			return -EBUSY;
+		clear_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+		WRITE_ONCE(r->phase, RESET_SETUP);
 	}
 
-	data = kzalloc_flex(*data, name, name_len, GFP_ATOMIC);
-	if (!data)
-		return NULL;
+	err = btintel_pcie_download(hdev);
 
-	strscpy(data->name, name, name_len);
-	spin_lock(&btintel_pcie_recovery_lock);
-	list_add_tail(&data->list, &btintel_pcie_recovery_list);
-	spin_unlock(&btintel_pcie_recovery_lock);
+	guard(spinlock)(&r->lock);
+	WRITE_ONCE(r->phase, RESET_FAILED);
+	if (r->exception) {
+		err = btintel_pcie_request_reset(data, RESET_PLDR, true);
+		if (err == -ECANCELED)
+			return err;
+	}
+	rec->recovering = false;
+	if (err)
+		return err;
 
-	return data;
+	WRITE_ONCE(r->phase, RESET_IDLE);
+	set_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags);
+	btintel_delayed_hw_rfkill(data, true);
+	return 0;
 }
 
 static void btintel_pcie_free_restart_list(void)
@@ -4845,67 +5086,10 @@ static void btintel_pcie_free_restart_list(void)
 	}
 }
 
-static void btintel_pcie_inc_recovery_count(struct pci_dev *pdev,
-					    struct device *dev)
+static void btintel_drop_intent(struct btintel_pcie_dev_recovery *rec)
 {
-	struct btintel_pcie_dev_recovery *data;
-	time64_t retry_window;
-
-	data = btintel_pcie_get_recovery(pdev, dev);
-	if (!data)
-		return;
-
-	retry_window = ktime_get_boottime_seconds() - data->last_error;
-	if (data->count == 0) {
-		data->last_error = ktime_get_boottime_seconds();
-		data->count++;
-	} else if (retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
-		   data->count <= BTINTEL_PCIE_FLR_MAX_RETRY) {
-		data->count++;
-	} else if (retry_window > BTINTEL_PCIE_RESET_WINDOW_SECS) {
-		data->last_error = 0;
-		data->count = 0;
-	}
-}
-
-/* A failed probe leaves the device unbound without necessarily making
- * device_reprobe() fail, so check the binding as well. device_is_bound()
- * needs the device lock, which device_reprobe() has already released.
- */
-static int btintel_pcie_check_binding(struct pci_dev *pdev, const char *name,
-				      int err)
-{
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
+	rec->recovering = false;
+	rec->deferred = false;
 }
 
 #ifdef CONFIG_ACPI
@@ -5046,9 +5230,13 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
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
@@ -5102,56 +5290,30 @@ static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 	if (wifi)
 		pci_dev_put(wifi);
 
-	if (!ret)
-		btintel_pcie_reprobe(pdev, "BT");
-
 	return ret;
 }
 
-/*
- * Issue a Function Level Reset and hand teardown/re-init off to the PCI
- * core via device_reprobe(), mirroring the PLDR path's contract.
- *
- * Caller must hold pci_lock_rescan_remove() and must have already
- * disabled interrupts and drained both rx_work and coredump_work.
- */
-static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
-{
-	struct pci_dev *pdev = data->pdev;
-	int err;
-
-	/* pci_try_reset_function() avoids the device_lock ABBA against
-	 * btintel_pcie_remove(): .remove() runs with device_lock held and
-	 * then waits for this work via disable_work_sync(); the blocking
-	 * pci_reset_function() would deadlock by trying to re-acquire
-	 * device_lock here.
-	 */
-	err = pci_try_reset_function(pdev);
-	if (err) {
-		/* Busy is retried by the caller */
-		if (err != -EAGAIN)
-			BT_ERR("Failed resetting the pcie device (%d)", err);
-		return err;
-	}
-
-	/* device_reprobe() always detaches the driver first (running
-	 * .remove(), which frees 'data'), so only the result is used.
-	 */
-	btintel_pcie_reprobe(pdev, "BT");
-
-	return 0;
-}
-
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
@@ -5160,7 +5322,7 @@ static int btintel_pcie_retry_flr(struct btintel_pcie_data *data)
 {
 	int err, i = 0;
 
-	while ((err = btintel_pcie_perform_flr(data)) == -EAGAIN &&
+	while ((err = pci_try_reset_function(data->pdev)) == -EAGAIN &&
 	       !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
 	       i++ < BTINTEL_PCIE_RESET_BUSY_RETRIES)
 		msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
@@ -5168,9 +5330,31 @@ static int btintel_pcie_retry_flr(struct btintel_pcie_data *data)
 	return err;
 }
 
-/* A failed reset leaves the original binding responsible for recovery. */
+/* A reset or D3 transition can mask the only exception notification. */
+static bool btintel_claim_hwexp(struct btintel_pcie_data *data)
+{
+	struct btintel_reset *r = data->reset;
+	u32 causes;
+
+	lockdep_assert_held(&r->lock);
+	lockdep_assert_held(&data->irq_lock);
+	causes = btintel_pcie_rd_reg32(data,
+				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES);
+	if (r->exception || causes == U32_MAX ||
+	    !(causes & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP))
+		return false;
+	set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	WRITE_ONCE(r->exception, HWEXP_PENDING);
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+			      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP);
+	return true;
+}
+
 static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 {
+	struct btintel_reset *r = data->reset;
+	bool latched, halted;
+
 	clear_bit(BTINTEL_PCIE_COREDUMP_INPROGRESS, &data->flags);
 	clear_bit(BTINTEL_PCIE_FWTRIGGER_DUMP_INPROGRESS, &data->flags);
 	clear_bit(BTINTEL_PCIE_MAIL_BOX_INTR, &data->flags);
@@ -5182,36 +5366,61 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 	enable_delayed_work(&data->user_dump_work);
 	enable_delayed_work(&data->hw_rfkill_work);
 
-	if (!btintel_pcie_opfw_ready(data))
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	guard(spinlock)(&r->lock);
+	r->history->recovering = false;
 
 	guard(spinlock)(&data->irq_lock);
-	if (!test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
+	latched = btintel_claim_hwexp(data);
+	if (r->exception || !btintel_pcie_stage_ready(data))
+		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+
+	halted = test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	if (!halted) {
 		/* Ignore the reply to a dump cancelled by reset_work. */
 		btintel_pcie_wr_reg32(data,
 				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
 				      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG);
 		btintel_pcie_config_msix(data);
-		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
-		btintel_delayed_hw_rfkill(data, true);
+		if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags)) {
+			set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK,
+				&data->flags);
+			btintel_delayed_hw_rfkill(data, true);
+		} else {
+			btintel_pcie_set_reg_bits(data,
+				BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+				BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HW_RFKILL);
+		}
 	}
-	clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	if (!halted && test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+		WRITE_ONCE(r->phase, RESET_IDLE);
+	else
+		WRITE_ONCE(r->phase, RESET_FAILED);
+	if (latched)
+		btintel_pcie_queue_hwexp(data);
 }
 
 static void btintel_pcie_reset_work(struct work_struct *wk)
 {
-	struct btintel_pcie_data *data =
-		container_of(wk, struct btintel_pcie_data, reset_work);
-	struct pci_dev *pdev = data->pdev;
+	struct btintel_reset *r = container_of(wk, struct btintel_reset, work);
+	struct btintel_pcie_dev_recovery *rec = r->history;
+	struct btintel_pcie_data *data;
+	enum btintel_phase action;
+	struct pci_dev *pdev;
 	int err;
 
 	pci_lock_rescan_remove();
+	mutex_lock(&r->run);
+	data = r->owner;
+	if (!data || test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		goto unlock;
 
-	if (!pdev->bus)
-		goto out;
-
-	if (!data)
-		goto out;
+	spin_lock(&r->lock);
+	if (r->suspended || !btintel_pcie_resetting(data)) {
+		spin_unlock(&r->lock);
+		goto unlock;
+	}
+	action = r->phase;
+	spin_unlock(&r->lock);
 
 	disable_work_sync(&data->user_dump_req_work);
 
@@ -5225,6 +5434,8 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	/* Drain any in-flight dump/rfkill workers and block new ones across
 	 * reset. Safe from self-deadlock: they all run on a separate wq.
 	 */
+	flush_work(&data->coredump_work);
+	flush_work(&data->hwexp_work);
 	disable_work_sync(&data->coredump_work);
 	disable_work_sync(&data->hwexp_work);
 	disable_work_sync(&data->fwtrigger_work);
@@ -5233,60 +5444,71 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	clear_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags);
 	bt_dev_dbg(data->hdev, "Release bluetooth interface");
 
-	if (data->reset_type == BTINTEL_PCIE_IOSF_PRR_PLDR)
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		goto unlock;
+
+	/* A sequence has at most two hardware attempts per binding. Never
+	 * requeue the exception or collect a second dump to retry it.
+	 */
+	if (action == RESET_VENDOR) {
+		/* The vendor_reset ABI specifically requests PLDR. */
 		err = btintel_pcie_perform_pldr(data);
-	else
+	} else if (action == RESET_PLDR) {
+		err = btintel_pcie_perform_pldr(data);
+		if (err && err != -EAGAIN && err != -EBUSY &&
+		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
+			bt_dev_warn(data->hdev, "PLDR failed (%d), trying FLR",
+				    err);
+			err = btintel_pcie_retry_flr(data);
+		}
+	} else {
 		err = btintel_pcie_retry_flr(data);
-	if (err)
+		if (err && err != -EAGAIN && err != -EBUSY &&
+		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
+		    READ_ONCE(r->exception)) {
+			action = RESET_PLDR;
+			err = btintel_pcie_perform_pldr(data);
+		}
+	}
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		goto unlock;
+	if (err) {
+		bt_dev_err(data->hdev, "Recovery failed (%d)", err);
+		mutex_lock(&r->setup);
 		btintel_pcie_reset_complete(data);
+		mutex_unlock(&r->setup);
+		goto unlock;
+	}
 
-out:
+	/* The driver's remove callback also takes run. Publish the handoff
+	 * before detaching and never access data after dropping run.
+	 */
+	pdev = pci_dev_get(data->pdev);
+	r->owner = NULL;
+	mutex_unlock(&r->run);
+	err = device_reprobe(&pdev->dev);
+	device_lock(&pdev->dev);
+	if (err != -EPROBE_DEFER && !device_is_bound(&pdev->dev) &&
+	    !rec->deferred) {
+		btintel_drop_intent(rec);
+		pci_err(pdev, "BT reprobe failed (%d)\n", err ?: -ENODEV);
+	}
+	device_unlock(&pdev->dev);
 	pci_dev_put(pdev);
-	pci_unlock_rescan_remove();
-}
+	goto out;
 
-/* Schedule a device reset of the requested type.
- *
- * BTINTEL_PCIE_RECOVERY_IN_PROGRESS serializes all reset requesters
- * (sysfs reset attribute, hci_cmd_timeout(), hw_error, resume error
- * path, etc.) so that:
- *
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
- *
- * A failed reset releases the claim after restoring the workers.
- */
-static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
-				       enum btintel_pcie_reset_type type)
-{
-	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
-		return;
-
-	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
-		return;
-
-	data->reset_type = type;
-
-	pci_dev_get(data->pdev);
-	if (!queue_work(btintel_pcie_reset_wq, &data->reset_work)) {
-		pci_dev_put(data->pdev);
-		clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
-	}
+unlock:
+	mutex_unlock(&r->run);
+out:
+	pci_unlock_rescan_remove();
+	btintel_reset_put(r);
 }
 
 static void btintel_pcie_hci_reset(struct hci_dev *hdev)
 {
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
 
-	btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
+	btintel_pcie_reset(data, RESET_FLR, false);
 }
 
 static ssize_t vendor_reset_store(struct device *dev,
@@ -5306,7 +5528,7 @@ static ssize_t vendor_reset_store(struct device *dev,
 	}
 
 	bt_dev_info(data->hdev, "PLDR triggered via sysfs");
-	btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_PLDR);
+	btintel_pcie_reset(data, RESET_VENDOR, false);
 
 	return count;
 }
@@ -5328,40 +5550,13 @@ ATTRIBUTE_GROUPS(btintel_pcie);
 
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 {
-	struct btintel_pcie_dev_recovery *rec;
-	struct btintel_pcie_data *dev_data = hci_get_drvdata(hdev);
-	struct pci_dev *pdev = dev_data->pdev;
-	enum btintel_pcie_reset_type type;
-	time64_t retry_window;
-
-	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &dev_data->flags))
-		return;
-
-	btintel_pcie_dump_debug_registers(hdev);
-
-	rec = btintel_pcie_get_recovery(pdev, &hdev->dev);
-	if (!rec)
-		return;
+	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+	enum btintel_phase action = RESET_FLR;
 
-	type = (code == 0x13) ? BTINTEL_PCIE_IOSF_PRR_PLDR
-			      : BTINTEL_PCIE_IOSF_PRR_FLR;
-
-	bt_dev_err(hdev, "Encountered exception err:0x%x triggering: %s", code,
-		   type == BTINTEL_PCIE_IOSF_PRR_PLDR ? "PLDR" : "FLR");
-	retry_window = ktime_get_boottime_seconds() - rec->last_error;
-
-	if (retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
-	    rec->count >= BTINTEL_PCIE_FLR_MAX_RETRY) {
-		bt_dev_err(hdev, "Exhausted maximum: %d recovery attempts: %d",
-			   BTINTEL_PCIE_FLR_MAX_RETRY, rec->count);
-		bt_dev_dbg(hdev, "Boot time: %lld seconds",
-			   ktime_get_boottime_seconds());
-		bt_dev_dbg(hdev, "last error at: %lld seconds",
-			   rec->last_error);
-		return;
-	}
-	btintel_pcie_inc_recovery_count(pdev, &hdev->dev);
-	btintel_pcie_request_reset(dev_data, type);
+	if (code == 0x13)
+		action = RESET_PLDR;
+	bt_dev_err(hdev, "Hardware exception 0x%02x", code);
+	btintel_pcie_reset(data, action, true);
 }
 
 static bool btintel_pcie_wakeup(struct hci_dev *hdev)
@@ -5492,8 +5687,8 @@ static int btintel_pcie_setup_hdev(struct btintel_pcie_data *data)
 	return 0;
 }
 
-static int btintel_pcie_probe(struct pci_dev *pdev,
-			      const struct pci_device_id *ent)
+static int btintel_pcie_bind(struct pci_dev *pdev,
+			     struct btintel_pcie_dev_recovery *rec)
 {
 	int err;
 	bool pcie_configured = false;
@@ -5507,6 +5702,20 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 		return -ENOMEM;
 
 	data->pdev = pdev;
+	data->reset = kzalloc_obj(*data->reset);
+	if (!data->reset)
+		return -ENOMEM;
+	refcount_set(&data->reset->refs, 1);
+	err = devm_add_action_or_reset(&pdev->dev, btintel_reset_put,
+				       data->reset);
+	if (err)
+		return err;
+	data->reset->history = rec;
+	data->reset->owner = data;
+	mutex_init(&data->reset->run);
+	mutex_init(&data->reset->setup);
+	spin_lock_init(&data->reset->lock);
+	INIT_WORK(&data->reset->work, btintel_pcie_reset_work);
 
 	spin_lock_init(&data->irq_lock);
 	spin_lock_init(&data->hci_rx_lock);
@@ -5540,7 +5749,6 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	INIT_WORK(&data->rx_work, btintel_pcie_rx_work);
 	INIT_DELAYED_WORK(&data->hw_rfkill_work,
 			  btintel_pcie_hw_rfkill_delay_work);
-	INIT_WORK(&data->reset_work, btintel_pcie_reset_work);
 	INIT_WORK(&data->coredump_work, btintel_pcie_coredump_worker);
 	INIT_WORK(&data->hwexp_work, btintel_pcie_hwexp_worker);
 	INIT_WORK(&data->fwtrigger_work, btintel_pcie_fwtrigger_worker);
@@ -5556,11 +5764,6 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	data->pcie_alloc_init = false;
 	data->enable_yoyo = false;
 	btintel_pcie_yoyo_init(&data->yoyo);
-	/* FLR can be invoked by echoing to debugfs path, so explicitly
-	 * initialized
-	 */
-	data->reset_type = BTINTEL_PCIE_IOSF_PRR_FLR;
-
 	btintel_pcie_load_dbg_path_from_ini(data);
 
 	err = btintel_pcie_config_pcie(pdev, data);
@@ -5624,6 +5827,23 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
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
@@ -5634,11 +5854,18 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 		return;
 	}
 
-	/* Permanently block all dump triggers and drain the workers before
-	 * tearing down. Must run before disable_work_sync(&reset_work) so
-	 * the disable counters stay >= 1 even after reset_work()'s
-	 * balanced enable_work() (counter 2 -> 1, never reaching 0).
+	/* A queued ticket may wait for the PCI rescan lock held by the
+	 * caller. Revoke its binding instead of waiting for the work.
 	 */
+	scoped_guard(spinlock, &data->dev_mem_lock)
+		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+	wake_up(&data->tx_wait_q);
+	wake_up(&data->gp0_wait_q);
+	scoped_guard(mutex, &data->reset->run)
+		data->reset->owner = NULL;
+	mutex_lock(&data->reset->setup);
+	mutex_unlock(&data->reset->setup);
+
 	disable_work_sync(&data->user_dump_req_work);
 	disable_work_sync(&data->coredump_work);
 	disable_work_sync(&data->hwexp_work);
@@ -5646,23 +5873,6 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	disable_work_sync(&data->mbox_work);
 	disable_delayed_work_sync(&data->user_dump_work);
 
-	/* Cancel pending reset work. Skip only when remove() is called from
-	 * within the reset work itself (PLDR device_reprobe path) to avoid
-	 * deadlock. current_work() returns the work_struct of the caller if
-	 * we are in a workqueue context.
-	 *
-	 * If a queued reset_work is cancelled before it runs, release the
-	 * pci_dev reference that it owned.
-	 */
-	if (current_work() != &data->reset_work) {
-		/* Tell a running reset_work to stop retrying the device lock
-		 * that remove() holds.
-		 */
-		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
-		if (disable_work_sync(&data->reset_work))
-			pci_dev_put(pdev);
-	}
-
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_synchronize_irqs(data);
 	disable_delayed_work_sync(&data->hw_rfkill_work);
@@ -5684,6 +5894,8 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	pci_free_irq_vectors(pdev);
 
 	btintel_pcie_release_hdev(data);
+	if (current_work() != &data->reset->work)
+		btintel_drop_intent(data->reset->history);
 
 	/* Cleanup YoYo debug framework */
 	btintel_pcie_yoyo_cleanup(&data->yoyo);
@@ -5727,7 +5939,7 @@ static void btintel_pcie_trigger_fw_dump_collect(struct btintel_pcie_data *data)
 static bool btintel_pcie_fw_operational(struct btintel_pcie_data *data)
 {
 	return test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) &&
-	       !test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	       !btintel_pcie_resetting(data);
 }
 
 /* Drained by reset_work() before the device is quiesced */
@@ -5867,6 +6079,10 @@ static int btintel_pcie_set_dxstate(struct btintel_pcie_data *data, u32 dxstate)
 			if (btintel_pcie_in_d0(data)) {
 				bool armed;
 
+				if (btintel_pcie_in_device_halt(data) ||
+				    btintel_pcie_in_error(data))
+					return -EIO;
+
 				/* Claim the transition under irq_lock so a
 				 * concurrent gp0 handler run cannot also arm RX.
 				 */
@@ -5973,6 +6189,87 @@ static void btintel_pcie_yoyo_at_d3_entry(struct btintel_pcie_data *data)
 			    BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS);
 }
 
+/* Never wait for an active PCI reset under the PM device lock. */
+static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
+{
+	struct btintel_reset *r = data->reset;
+
+	if (!mutex_trylock(&r->run))
+		return -EBUSY;
+	scoped_guard(spinlock, &r->lock) {
+		if (r->owner && r->phase != RESET_SETUP &&
+		    !(hci_dev_test_flag(data->hdev, HCI_SETUP) &&
+		      work_busy(&data->hdev->power_on)))
+			r->suspended = true;
+	}
+	mutex_unlock(&r->run);
+	return r->suspended ? 0 : -EBUSY;
+}
+
+static int btintel_pcie_suspend_end(struct btintel_pcie_data *data, bool flr)
+{
+	struct btintel_reset *r = data->reset;
+
+	guard(spinlock)(&r->lock);
+	r->suspended = false;
+	if (flr) {
+		r->history->recovering = false;
+		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		/* Power loss supersedes an optional vendor_reset request. */
+		if (r->phase != RESET_PLDR)
+			WRITE_ONCE(r->phase, RESET_FLR);
+	}
+	if (btintel_pcie_resetting(data))
+		btintel_queue_reset(r);
+	return 0;
+}
+
+/* Reconcile the live boot stage and pending causes even when D0 entry
+ * reported success: clearing D3_STATE_READY does not imply healthy FW.
+ * Return true when power recovery requires an FLR.
+ */
+static bool btintel_pcie_restore_pm(struct btintel_pcie_data *data)
+{
+	struct btintel_reset *r = data->reset;
+	bool latched, ready, halted;
+
+	scoped_guard(spinlock, &r->lock) {
+		guard(spinlock)(&data->irq_lock);
+		ready = btintel_pcie_stage_ready(data);
+		latched = btintel_claim_hwexp(data);
+		if (ready && !btintel_pcie_resetting(data) &&
+		    !test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
+			/* Check again after unmasking, before the IRQ thread
+			 * can acknowledge an exception on the shared vector.
+			 */
+			btintel_pcie_unmask_async(data);
+			latched = btintel_claim_hwexp(data);
+			if (latched)
+				btintel_pcie_set_reg_bits(data,
+					BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+					BTINTEL_ASYNC_CAUSES |
+					BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG);
+		}
+		halted = test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+	}
+	if (latched)
+		btintel_pcie_queue_hwexp(data);
+	if ((!ready || halted) && READ_ONCE(r->phase) == RESET_VENDOR)
+		return true;
+	if (btintel_pcie_resetting(data))
+		return false;
+	if (halted)
+		return false;
+	if (!ready)
+		return true;
+	if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags)) {
+		btintel_pcie_unmask_hw_rfkill(data);
+		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
+		btintel_delayed_hw_rfkill(data, true);
+	}
+	return false;
+}
+
 static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -5983,6 +6280,12 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	data = pci_get_drvdata(pdev);
 
+	err = btintel_pcie_suspend_begin(data);
+	if (err) {
+		bt_dev_info(data->hdev, "Setup or reset in progress");
+		return err;
+	}
+
 	/* S0ix (s2idle) uses D3_HOT; S3, freeze and hibernate use D3_COLD. */
 	if (mesg.event == PM_EVENT_SUSPEND &&
 	    pm_suspend_target_state == PM_SUSPEND_TO_IDLE)
@@ -5998,7 +6301,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 		btintel_pcie_yoyo_at_d3_entry(data);
 
 	btintel_pcie_mask_hw_rfkill(data);
-	btintel_pcie_mask_fwtrig(data);
+	btintel_pcie_mask_async(data);
 	btintel_pcie_synchronize_irqs(data);
 	cancel_delayed_work_sync(&data->hw_rfkill_work);
 
@@ -6011,6 +6314,8 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	cancel_delayed_work_sync(&data->user_dump_work);
 	flush_work(&data->fwtrigger_work);
 	flush_work(&data->coredump_work);
+	flush_work(&data->hwexp_work);
+	flush_work(&data->mbox_work);
 
 	if (data->log_mask & BTINTEL_PCIE_LOG_SX)
 		bt_dev_info(data->hdev,
@@ -6024,10 +6329,9 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	err = btintel_pcie_set_dxstate(data, dxstate);
 
 	if (err) {
-		btintel_pcie_unmask_fwtrig(data);
-		btintel_pcie_unmask_hw_rfkill(data);
-		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
-		btintel_delayed_hw_rfkill(data, true);
+		bool flr = btintel_pcie_restore_pm(data);
+
+		btintel_pcie_suspend_end(data, flr);
 		bt_dev_err(data->hdev, "Failed to set dxstate:%u (%d)",
 			   dxstate, err);
 		return err;
@@ -6082,25 +6386,26 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	if (mesg.event == PM_EVENT_RESTORE ||
 	    (mesg.event == PM_EVENT_RESUME &&
 	     pm_suspend_target_state == PM_SUSPEND_MEM)) {
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
-		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
-		return 0;
+		/* Keep GP1 masked until reprobe restores the IVARs. */
+		return btintel_pcie_suspend_end(data, true);
 	}
 
 	/* Refer: 6.4.11.7 -> Platform power management */
 	err = btintel_pcie_set_dxstate(data, BTINTEL_PCIE_STATE_D0);
 
-	/* Restore the firmware trigger interrupt even if D0 entry failed, so
-	 * a later recovery does not leave it masked.
-	 */
-	btintel_pcie_unmask_fwtrig(data);
-
-	if (err) {
+	if (err)
 		bt_dev_err(data->hdev, "Failed to set D0 state (%d)", err);
-	} else {
-		btintel_pcie_unmask_hw_rfkill(data);
-		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
-		btintel_delayed_hw_rfkill(data, true);
+	if (btintel_pcie_restore_pm(data)) {
+		bt_dev_err(data->hdev, "Controller not ready on D0 entry");
+		if (!READ_ONCE(data->reset->exception))
+			btintel_pcie_queue_coredump(data,
+				BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
+				BTINTEL_PCIE_TP_FW_ASSERT);
+		btintel_pcie_suspend_end(data, true);
+		return err;
+	}
+	if (!err && !btintel_pcie_resetting(data) &&
+	    !test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
 		bt_dev_dbg(data->hdev,
 			   "device entered into d0 state from d3 in %lld us",
 			   ktime_to_us(ktime_get() - start));
@@ -6115,25 +6420,8 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 			btintel_pcie_yoyo_send_hcmds(data,
 						     BTINTEL_PCIE_TP_HOST_D3_END,
 						     false);
-		return err;
-	}
-
-	/* Trigger function level reset if the controller is in error
-	 * state during resume() to bring back the controller to
-	 * operational mode
-	 */
-
-	data->boot_stage_cache = btintel_pcie_rd_reg32(data,
-			BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
-	if (btintel_pcie_in_error(data) ||
-			btintel_pcie_in_device_halt(data)) {
-		bt_dev_err(data->hdev, "Controller in error state for D0 entry");
-		btintel_pcie_queue_coredump(data,
-					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
-					    BTINTEL_PCIE_TP_FW_ASSERT);
-		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
-		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 	}
+	btintel_pcie_suspend_end(data, false);
 	return err;
 }
 
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index f648182006e9..0ff14b6c4f60 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -180,7 +180,6 @@ enum {
 	BTINTEL_PCIE_COREDUMP_INPROGRESS,
 	BTINTEL_PCIE_FWTRIGGER_DUMP_INPROGRESS,
 	BTINTEL_PCIE_USER_TRIGGERED_DUMP,
-	BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
 	BTINTEL_PCIE_HWRFKILL_ON,
 	BTINTEL_PCIE_HW_RFKILL_STATE_CHECK,
 	BTINTEL_PCIE_SETUP_DONE,
@@ -213,11 +212,6 @@ enum msix_mbox_int_causes {
 	BTINTEL_PCIE_CSR_MBOX_STATUS_MBOX4 = BIT(3), /* cause MBOX4 */
 };
 
-enum btintel_pcie_reset_type {
-	BTINTEL_PCIE_IOSF_PRR_FLR = 0,
-	BTINTEL_PCIE_IOSF_PRR_PLDR = 1,
-};
-
 enum btintel_pcie_mbox_msg {
 	BTINTEL_PCIE_NO_USE = 0,
 	BTINTEL_PCIE_TOP_SILENT_RESET,
@@ -881,7 +875,7 @@ struct btintel_pcie_data {
 	struct sk_buff_head	rx_skb_q;
 	struct work_struct	rx_work;
 	struct delayed_work	hw_rfkill_work;
-	struct work_struct      reset_work;
+	struct btintel_reset	*reset;
 
 	struct workqueue_struct	*dump_workqueue;
 	struct work_struct	coredump_work;
@@ -903,7 +897,6 @@ struct btintel_pcie_data {
 	struct txq	txq;
 	struct rxq	rxq;
 	u32	alive_intr_ctxt;
-	enum btintel_pcie_reset_type	reset_type;
 	struct btintel_pcie_dbgc	dbgc;
 	struct btintel_pcie_mdbgc	mdbgc;
 	struct btintel_pcie_dump_header dmp_hdr;
-- 
2.56.1

