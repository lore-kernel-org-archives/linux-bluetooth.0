Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474819;
	b=2LclXp8nNpiEkR7QEZfgqXgqsjFZTEf2XWC2RG3Eut+hvkA2TWWAxgpLGCDgONKauAB9
	 JPrA4GODpLeUqx9ZsQ3YnMe7T0Dzci1RwLJyLYpP2NjJO5mWd3evM3KmlIsC6rPycbDvU
	 DZ/Bkk7X5CpMEd6HBPrqjaa8CwQQbnMjCvB6AVAY7eOVkMzqtO2zGetK6bELnqqml/011
	 8h7xyFjHOpf79YiI7Ta+BFKA91lx7ENV37E46QOyCN+y9iqTzI1rmjZUQIBBM8aUfEGvN
	 jXcDKWlCCnx5+Q4I29K51K2AZEtMLg21FlxmarvTlhYndolPNrcNOBRKalRYSp2cpig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rCDHzxxUg9evCVKEcLnaSuWFwQSf7w9JHxohZuv36zI=;
	b=Q91wwAq30+NTfmZlaDjV8eKQ1aMHnILAHtdRgkKCoz346FbLI+pGlACXx4ZWAHBwUdQ/
	 w6LlySCa33jvgMG/hsZDux2kec/zhhr5iZ2w+pYigvz9ujA2vPEoaw+SrRUfZXQzTihCW
	 u5hrSEGcG7pdyPWlUxVmcZxMXAtEgcu3ZtghoaljcfVrYgqhFxtMp9KCm3r2pPjFVL4tL
	 ktCj2fJjbmzYqvMyMKQ6S0V2yiJTTkEwepZZtM+O6QHsPWIn1nOxNCNrItDKoQPaR07B0
	 6JU6LeNRZxlWr0GF1LJBfpP7W2HhEGBvidq6Dzixabv8DVQiaTjhUiR67g9y+0YAcNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvSbn811;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03BC606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 02:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03BC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvSbn811
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-990703f817fso102242241.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 18:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474818; x=1798079618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rCDHzxxUg9evCVKEcLnaSuWFwQSf7w9JHxohZuv36zI=;
        b=wvSbn811dvZjOuvg6XAlJ9ItyEGHaem9rq9i/3aSt1oae8ZBjtE+X2bwZxlV9G59Oc
         tpI7205Y7g+6L8oRIH/El7Wxboa7PFcnKx/CY8SF/uYJQYHeohSxrtf6yl9jFW8kFKZe
         6iVW1B4ViNX3yrAl1ymZxfiv04W1NIvUAfEEWzCHg/zHhh72O6a9wIJsFUrASFYzC4iu
         dm2+4xCNamEbNLB9fWJNH9e8ude3YZq4dEvFxnorzXndvErhiXnP5UtYSTleqleS+LKA
         laElp5KwsTjgEkp8wfNWXZ0z4WFmfz/f5hetw2/IvaMzyhWYQMPvF3+SUZ8Y0Th6hkg1
         afpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474818; x=1798079618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rCDHzxxUg9evCVKEcLnaSuWFwQSf7w9JHxohZuv36zI=;
        b=dm3iAMSoUkUk3Gp6L4qacEUu/yFzR835GP7Cp+zcLGPwLEbbzy7SptYD6IUYDWzmz1
         jtDk1msWi+xw2C0HSxC2iXhm8XmqqiHQkfIUzc39OFS7nJ7mqwkPIJ/2wY7rg/wnF6oW
         4ER3psuC0RNr9AuWZ6zqhVHZLAoc+5wwsfSPD5t2t1e/8z3knBWzUDAdhVxaRqb4pAOW
         lbUK4Td3jW+G85NW+3xy4NJJuwsjHN/Hy/mHixlmYj9VHa/HGS67bX0x0cojO887yf+2
         tvqGg0eOl1lmbDaVfPgE4B/dOlL8X5PJrqZInUzPoTKGxj1S/hAc2YRgZc7Hmlsg8oLl
         JYtw==
X-Gm-Message-State: AB4q+uHoQ/cj/DsqInQROC4UAu8ppIgcWLGut4txkQIZU0/CTTj6xT1m
	KrKeeCfjBTYLPYniIsBt0tNqOIIKke42ImeNr6V/bwu+B//IKuBi/f6z4vahJm7REqE=
X-Gm-Gg: AZFdTZdWCvQHh1K3wM7o8x6M7+ZmXns4YhP62Gn8ChiRHeP3+j1q1Ys/KZ10Nh2/Lrx
	Y2mSl99N0EUtwUIzd5Mc7boMLtzR/p9cYEnP+kjd2r7yCJRZjZ0uYluA7Sz1dHGDJolQspTth0s
	ov3pncaRurlARHUHGm7sElytdcTmHlWvFpXyurxo+kavv+xvRw+M3I68aspgB8GoSm8BmxuYdLR
	a06VLxk1XXAtUY2sZxaOHlLx6Y7aSInn+iFE+QuyWrtzY8lv0DhoKDgu3pN+8wjIqTeZysbjjky
	um5D3B7Q5ombfV4nVCTxxEZfgT1hx6eepNTxBqFz8fDvsaaxiumY2Am63VEKqQSwsUjPO3sTjDA
	lFhB1twAwhrAUFfj1hfZbjufC9CZh6QUuzsCjiMzmxPs0XGupbCvf/8BE8RRg3YP/6IZXhsvp8w
	qY7b+2VgwDLgsl+8d+b4nozYr735Gg5N2IV4G8/v8TeHs1m9fvr/fgJ6XacsqzjeCg3I2iBFlUn
	Dr2IUpWdkryteL6WNmheh0DDLWHvk1/fYGLCk0NKRBk6h7AdYVR9e7gpCi84GyTUi4Rd4hUvK+s
	0iCqTUSjD+faJqrdk9AJr2t1h7GigHFEZIXyIokZgf9LfJ6/5cuk959kk7FVGKXCCpukK0kmETo
	xMcuudLzkOSwWmdetLugeek8FQARbQTiOTbHICftHUcAlh+PpAziT/y6o/OPEs8d2ilGG40xXVE
	ZOC82JidnJju1KHTH3AN9aHw==
X-Received: by 2002:a05:6102:e07:b0:7d8:ce8f:8973 with SMTP id ada2fe7eead31-7dd6c1ccc0fmr136461137.7.1797474817819;
        Wed, 16 Dec 2026 18:33:37 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc052e12dsm2242395137.2.2026.12.16.18.33.36
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:33:37 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 4/5] Bluetooth: btintel_pcie: Coordinate TOP reset requests with WiFi
Date: Wed, 16 Dec 2026 21:33:20 -0500
Message-ID: <20261217023321.504760-5-luiz.dentz@gmail.com>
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

Enable TOP for error 0x13 on PEP controllers from SCP2 onwards except
BZRIW. A WiFi request takes priority over queued BT recovery without
starting a new BT error sequence. Keep the existing protocol choice
of PLDR for a WiFi follower request.

Drain GP1 before resetting or retrying firmware download. Allow one
reply interval for a split mailbox message. After a failed reset or
aborted suspend, restore mailbox delivery on an accessible halted
controller without enabling normal traffic.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v2:
- Keep WiFi follower resets independent of BT recovery ownership.
- Drain split GP1 messages before reset and firmware download retry.
  Restore mailbox delivery after failed reset or suspend on a halted
  controller when the registers remain accessible.

v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 169 ++++++++++++++++++++++++++-----
 drivers/bluetooth/btintel_pcie.h |   1 +
 2 files changed, 146 insertions(+), 24 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 7f641b093fb7..84ae328ae87a 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -16,6 +16,7 @@
 #include <linux/wait.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
+#include <linux/iopoll.h>
 #include <linux/acpi.h>
 #include <linux/suspend.h>
 
@@ -99,6 +100,7 @@ struct btintel_pcie_dev_recovery {
 	enum btintel_phase next;
 	bool extra;
 	bool deferred;
+	bool wifi;
 	char name[];
 };
 
@@ -723,6 +725,8 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
+static int btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				      enum btintel_phase action, bool limit);
 static void btintel_pcie_reset_work(struct work_struct *wk);
 
 static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
@@ -2667,6 +2671,15 @@ static void btintel_top_reply(struct btintel_pcie_data *data, u32 msg)
 	struct btintel_reset *r = data->reset;
 
 	guard(spinlock)(&r->lock);
+	/* A follower request is independent of the BT error budget. During
+	 * setup or a queued reset, leave it for the owner to consume.
+	 */
+	if (msg == BTINTEL_PCIE_TOP_RESET_WIFI_REQUEST) {
+		WRITE_ONCE(r->history->wifi, true);
+		if (r->phase == RESET_IDLE || r->phase == RESET_FAILED ||
+		    (r->phase == RESET_NEW && READ_ONCE(data->hdev)))
+			btintel_pcie_request_reset(data, RESET_PLDR, false);
+	}
 	if (r->phase != TOP_WAIT)
 		return;
 	if (r->response == TOP_NACK)
@@ -3917,7 +3930,8 @@ static void btintel_pcie_msix_gp2_handler(struct btintel_pcie_data *data)
 		wake_up(&data->rfkill_wait_q);
 }
 
-#define BTINTEL_ASYNC_CAUSES BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP
+#define BTINTEL_ASYNC_CAUSES (BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP | \
+			      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1)
 
 static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 {
@@ -4593,7 +4607,9 @@ static int btintel_pcie_send_frame(struct hci_dev *hdev,
 	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return -ENODEV;
 
-	if (btintel_pcie_resetting(data))
+	/* A pending WiFi reset also stops TX during firmware download. */
+	if (btintel_pcie_resetting(data) ||
+	    READ_ONCE(data->reset->history->wifi))
 		return -ENODEV;
 
 	/* Account for the 4-byte PCIe type header prepended before the
@@ -5049,6 +5065,58 @@ static void btintel_pcie_reset(struct btintel_pcie_data *data,
 		btintel_pcie_request_reset(data, action, limit);
 }
 
+/* With GP1 masked and its IRQ synchronized, the caller owns the mailbox.
+ * Acknowledge the cause before reading, just as the IRQ thread does.
+ */
+static bool btintel_pcie_take_gp1(struct btintel_pcie_data *data)
+{
+	u32 causes;
+
+	guard(spinlock)(&data->irq_lock);
+	causes = btintel_pcie_rd_reg32(data,
+				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES);
+	if (causes == U32_MAX ||
+	    !(causes & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1))
+		return false;
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+			      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	return true;
+}
+
+static void btintel_pcie_drain_gp1(struct btintel_pcie_data *data)
+{
+	bool pending;
+
+	if (btintel_pcie_take_gp1(data))
+		btintel_pcie_msix_gp1_handler(data);
+
+	/* Confirming MBOX1 may release MBOX2. Bound the wait to one
+	 * response interval, even if firmware keeps sending headers.
+	 */
+	if (data->reset->fragment &&
+	    !read_poll_timeout(btintel_pcie_take_gp1, pending, pending, 1000,
+			       TOP_REPLY_MS * USEC_PER_MSEC, false, data))
+		btintel_pcie_msix_gp1_handler(data);
+}
+
+static bool btintel_retry_blocked(struct btintel_pcie_data *data)
+{
+	return READ_ONCE(data->reset->history->wifi) ||
+	       test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+	       test_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+}
+
+static bool btintel_pcie_quiesce_download(struct btintel_pcie_data *data)
+{
+	btintel_pcie_disable_interrupts(data);
+	btintel_pcie_synchronize_irqs(data);
+	btintel_pcie_drain_gp1(data);
+	if (!btintel_retry_blocked(data))
+		return true;
+	btintel_pcie_enable_interrupts(data);
+	return false;
+}
+
 static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 {
 	int err, fw_dl_retry = 0;
@@ -5059,22 +5127,15 @@ static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 
 	while ((err = btintel_pcie_setup_internal(hdev, &fips_crc_failed)) &&
 	       fw_dl_retry++ < 1) {
-		if (fips_crc_failed || err == -ENODEV ||
-		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
-		    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
-		    top)
+		if (fips_crc_failed || err == -ENODEV || top ||
+		    btintel_retry_blocked(data))
 			break;
 
 		bt_dev_err(hdev, "Firmware download retry count: %d",
 			   fw_dl_retry);
 		btintel_pcie_dump_debug_registers(hdev);
-		btintel_pcie_disable_interrupts(data);
-		btintel_pcie_synchronize_irqs(data);
-		if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
-		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
-			btintel_pcie_enable_interrupts(data);
+		if (!btintel_pcie_quiesce_download(data))
 			break;
-		}
 		err = btintel_pcie_reset_bt(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to do shr reset: %d", err);
@@ -5159,7 +5220,7 @@ static int btintel_pcie_top_reset(struct btintel_pcie_data *data)
 	if (!intel->boot_addr)
 		return -EINVAL;
 	scoped_guard(spinlock, &r->lock) {
-		if (r->exception ||
+		if (r->history->wifi || r->exception ||
 		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 			return -ENODEV;
 		reinit_completion(&r->reply);
@@ -5213,7 +5274,8 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 	 * when a pending WiFi request skips firmware download altogether.
 	 */
 	WRITE_ONCE(data->hdev, hdev);
-	err = btintel_pcie_download(hdev, top);
+	err = READ_ONCE(rec->wifi) ? -ECANCELED :
+		btintel_pcie_download(hdev, top);
 	if (top) {
 		if (err == -ECANCELED &&
 		    !btintel_test_flag(hdev, INTEL_TOP_RESET))
@@ -5224,14 +5286,14 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 	}
 
 	guard(spinlock)(&r->lock);
-	if (top) {
+	if (rec->wifi || top) {
 		enum btintel_phase next = RESET_PLDR;
 
-		if (!r->exception && !err)
+		if (!rec->wifi && !r->exception && !err)
 			next = TOP_COMPLETE;
 		WRITE_ONCE(r->phase, RESET_FAILED);
 		err = btintel_pcie_request_reset(data, next, false);
-		rec->recovering = true;
+		rec->recovering = top && !rec->wifi;
 		return err;
 	}
 	WRITE_ONCE(r->phase, RESET_FAILED);
@@ -5269,6 +5331,7 @@ static void btintel_drop_intent(struct btintel_pcie_dev_recovery *rec)
 	btintel_clear_handoff(rec);
 	rec->recovering = false;
 	rec->deferred = false;
+	rec->wifi = false;
 }
 
 #ifdef CONFIG_ACPI
@@ -5529,7 +5592,8 @@ static bool btintel_claim_hwexp(struct btintel_pcie_data *data)
 	return true;
 }
 
-static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
+/* Return true if recovery left the interrupt sources masked. */
+static bool btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 {
 	struct btintel_reset *r = data->reset;
 	bool latched, halted;
@@ -5578,6 +5642,36 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 		WRITE_ONCE(r->phase, RESET_FAILED);
 	if (latched)
 		btintel_pcie_queue_hwexp(data);
+
+	return halted;
+}
+
+/* A halted core cannot handle normal traffic, but WiFi can still ask
+ * for recovery. Restore only the mailbox vector on accessible hardware.
+ */
+static void btintel_pcie_restore_gp1(struct btintel_pcie_data *data)
+{
+	u8 val = data->def_irq | BTINTEL_PCIE_MSIX_NON_AUTO_CLEAR_CAUSE;
+	u32 stage;
+
+	guard(spinlock)(&data->irq_lock);
+	stage = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+	if (stage == U32_MAX ||
+	    (stage & BTINTEL_PCIE_CSR_BOOT_STAGE_D3_STATE_READY))
+		return;
+	btintel_pcie_wr_reg8(data, BTINTEL_PCIE_CSR_MSIX_IVAR(0x21), val);
+	btintel_pcie_clr_reg_bits(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+				  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+}
+
+static enum btintel_phase btintel_reset_action(struct btintel_reset *r)
+{
+	guard(spinlock)(&r->lock);
+	if (!r->history->wifi)
+		return r->phase;
+	WRITE_ONCE(r->history->wifi, false);
+	r->history->recovering = false;
+	return RESET_PLDR;
 }
 
 static void btintel_pcie_reset_work(struct work_struct *wk)
@@ -5600,7 +5694,6 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		spin_unlock(&r->lock);
 		goto unlock;
 	}
-	action = r->phase;
 	spin_unlock(&r->lock);
 
 	/* Drain any ROM repost that started before TOP_WAIT ended. */
@@ -5632,6 +5725,12 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 		goto unlock;
 
+	/* A WiFi request may have latched while we drained the dumps. */
+	btintel_pcie_drain_gp1(data);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		goto unlock;
+	action = btintel_reset_action(r);
+
 	/* A sequence has at most two hardware attempts per binding. Never
 	 * requeue the exception or collect a second dump to retry it.
 	 */
@@ -5659,7 +5758,10 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		goto unlock;
 	if (err) {
 		bt_dev_err(data->hdev, "Recovery failed (%d)", err);
-		btintel_pcie_reset_complete(data);
+		if (btintel_pcie_reset_complete(data)) {
+			btintel_pcie_drain_gp1(data);
+			btintel_pcie_restore_gp1(data);
+		}
 		goto unlock;
 	}
 
@@ -5742,8 +5844,17 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
 	enum btintel_phase action = RESET_FLR;
 
-	if (code == 0x13)
+	if (code == 0x13) {
+		struct btintel_data *intel = hci_get_priv(hdev);
+		u8 variant = INTEL_HW_VARIANT(intel->cnvi_bt);
+		u16 subsystem = data->pdev->subsystem_device;
+
 		action = RESET_PLDR;
+		if (variant >= BTINTEL_HWID_SCP2 &&
+		    variant != BTINTEL_HWID_BZRIW &&
+		    subsystem == BTINTEL_PCIE_SUBSYSTEM_ID_PEP)
+			action = TOP_PREPARE;
+	}
 	bt_dev_err(hdev, "Hardware exception 0x%02x", code);
 	btintel_pcie_reset(data, action, true);
 }
@@ -5996,6 +6107,13 @@ static int btintel_pcie_bind(struct pci_dev *pdev,
 	data->yoyo.hdev = data->hdev;
 	bt_dev_dbg(data->hdev, "cnvi: 0x%8.8x cnvr: 0x%8.8x", data->cnvi,
 		   data->cnvr);
+	/* GP1 may have arrived before hdev was published. Do not depend
+	 * on power_on running: userspace can cancel that work.
+	 */
+	scoped_guard(spinlock, &data->reset->lock) {
+		if (data->reset->phase == RESET_NEW && rec->wifi)
+			btintel_pcie_request_reset(data, RESET_PLDR, false);
+	}
 	return 0;
 
 exit_error:
@@ -6418,8 +6536,8 @@ static bool btintel_abort_suspend(struct btintel_pcie_data *data)
 {
 	bool latched;
 
-	/* A failed suspend has no matching resume. Leave queued resets
-	 * for suspend_end to dispatch after interrupt handling is restored.
+	/* A failed suspend has no matching resume. A pending worker will
+	 * handle the mailbox itself once suspend_end releases it.
 	 */
 	scoped_guard(spinlock, &data->reset->lock) {
 		guard(spinlock)(&data->irq_lock);
@@ -6429,8 +6547,11 @@ static bool btintel_abort_suspend(struct btintel_pcie_data *data)
 		btintel_pcie_queue_hwexp(data);
 	if (btintel_pcie_resetting(data))
 		return false;
-	if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+	if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
+		btintel_pcie_drain_gp1(data);
+		btintel_pcie_restore_gp1(data);
 		return false;
+	}
 	if (!btintel_pcie_stage_ready(data))
 		return true;
 	btintel_pcie_unmask_async(data);
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index 1e3818ff1095..6c99f72a21fd 100644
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
-- 
2.56.1

