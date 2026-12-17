Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528879;
	b=gQB0CVejhzvdU4TrwFd8JDGG4tV0Z4hXkpCb3hoyeJbFyVjYHe6e/5VSfBahEZV70WHT
	 H7sCaqGRZRKDKO1v2KKHyJmolcO3cQeTaCXiXQboyOnaWelEm5VaWZ+mhcUbeNumlpUbn
	 LsRBFdKXA3st7cUk93/d9/zRyGBBEJybeKX5oL6DhFpJxLhIN+wohJIYOUH8vsyUIZ/+O
	 ElbEFtre1jfUBYtX/N3gSyA2fHMgJ9K6G/hw8l1jLnRqJ47kHCgtvhr5XjMyhT0BzGbdR
	 hfCxbBM4ZLJg2yg4BDnPoc9T+VSK4v6qQkLR4sKFzpqXJCDRKDrfEj73nzG6BbHZIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eB8o1t0J6kvi3dT336w0Lk0Z4nbKfmEHO/a6k+O15WM=;
	b=V1j70CVETQO3B7hyhcmx1gwr2tzRMF52GS8bLkB+3Srb9hRrBRk1onlpnIMAmrvm5zBM
	 liES5uL8x1DiwFqANazVdJsPIuFVdcUPAWKEnDO2DpaGmDCUfyh0kyB7XAqz7oS+SRbBy
	 zp0Sg+5z8TgIp524UIQUJEgT4XTYjK76sHEEaFcoBDVDR/uTwaicvXECAUPt8i9ghTZDI
	 voLuOv48C7Cum8qV9zoI5vWaptmEBL2q3s/Gy+3d/aD3FyuyCL4ZYjwYVVm7xqhAVOrhc
	 c6NiPTJEPf2YdWLl7xdDDTUCR5K+rH1uMx5yoZ8cSwd72DnNCy4ItfvUqgY5Ci5j8lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QSKw9D7/";
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A240606A33D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A240606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSKw9D7/
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9a18c0f51e1so475439241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528874; x=1798133674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eB8o1t0J6kvi3dT336w0Lk0Z4nbKfmEHO/a6k+O15WM=;
        b=QSKw9D7/seiJARu5cvr29bT3bRY+9dzubMEsMuTzJvjunm/ld9JUpz+H51fgCUz359
         8D2lB6J7/j82mvpjcPn7zcHG4YY+Sb16PYhAnJJcvOwvmHWk5O3JrTv7WEN5VqFrze6B
         +1u5ejxqeVTAX0fjC2gXgk9YRybD2MeoyDp4RPKbn6JRLattfSI+8hs+CfDuZTV7Y51n
         IW/BWcumS+FSRvepQzj5TuIB9Z72b0zcYuIoNV/3ebd7nx87QqVs2bmA1XZ0Jp8j7tFY
         0Vq/wwccxDFO4FHX+FNFgNMmV1A8+TAxDbFz/+OTUz33cdqwY+R2ndjSSyIr6+evAow5
         nrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528874; x=1798133674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eB8o1t0J6kvi3dT336w0Lk0Z4nbKfmEHO/a6k+O15WM=;
        b=d8L0hulphfIKahzW5rEKfBr5z55aTAm1ZaTiErySVaaZu1/WHUKdcFj73YatfMVcFU
         aynSU9gSOPnxDttv64iL6xuAHu84H6d6cBgE4u8GPcAYFQ7Q/T18JZinLItAkQeupEP0
         GKDtgfvmpgF0x7/eghjkUVw58sqPadpZO7+9pas2KtOr3l0S3GnOd1k1KAhjlX50BynL
         w6Vxo8gGObiKY6112CAEFBrceMbxesNwDIKEOcn/6IBs8iK8GbnybqxT/veqHaCABJQP
         h81ubTy5Um04rveiu94ji1SDwFOPV2MX4ZT4KMgJzfGR9qc5oOQU/n1gXe94lDfDpjpD
         bYqA==
X-Gm-Message-State: AB4q+uGgmPlGBuwfI3a1BTmz2/8pL5rHZzIk8nxYgh1Nx1V3qiEKHQKu
	2QMcuZ2w101ihoNjKxux6yYEa+2bZ/ZHyNI/DVrQdDQ674eUUAwd+sj9UmskPp9qYs0=
X-Gm-Gg: AZFdTZeZfnYvNpkntKjbG1SuywCIe1VEawIt6uAcW7/fv9MHkkUr4SVrinxb3swlta9
	QVAFHVESCdKwwqaWuhz6tgflv1Si39jnJ67Qd7Sie7H5MrYpKSppGqK1DtmjphHG+Y6heqnQpFy
	kfGrzY2ypLz4/YikqIHEnBrHbkgpkZR0UxnoV8DwLkrZZ5RSjHY0FvO92CCvrM9Cv3o6+Vgce+E
	VDJhSOimTE2nhDKW656SKexOb0SUwmFJGIyaKOP8M4vrudnfC89I3ImUCtftQ/reFRQ5d4yadKc
	FbW9wpOYinUsjUkTE3gxA8CZ6L817uUR+gYf4sS5J2loIYvdiuCIUxT321gYLZbl5c8vcZyXw+B
	hll9uAWWYvtb7NV8aiD0ucOvjuXHF/1Bm9s9qirrYfAID2Ue7shw1c40glDVmzMvB1KLn4YBgP8
	OlnTtk6k8Ielb+a5cIGwGTbLwCGXvUzE5GvUQLmFzC+of7jRuMGute0mo6Ybi0s+7i1IuLxe7i2
	OKCF5ZN4jC5dIurTct4AnTkhw1hskKcjQz1HjpgzbvMEFwcK9VQC6Rr3Q5XakJS+WolsVvDFOr4
	RQk7lIT7nPzJrYYPEr20QdkJUGzFLS9jhf+oz3EL/eL/Nl5Jd9rAaMGUGteWzUT2Q3H/zOCMJ8K
	KKUkLWykNBNUjVeSh12473NlQwygkHO4n13DxPALu1+diEPsLoQ+tWC9BPmEr2bpmUd3cSTqX/c
	VImj6xWRE0NIsLL7NEYc/MNw==
X-Received: by 2002:a05:6102:2d0e:b0:7db:867a:ef76 with SMTP id ada2fe7eead31-7dd6c358eebmr1426276137.24.1797528874067;
        Thu, 17 Dec 2026 09:34:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a16ff5a32dsm3346216241.0.2026.12.17.09.34.33
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:34:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v4 3/4] Bluetooth: btintel_pcie: Coordinate TOP reset requests with WiFi
Date: Thu, 17 Dec 2026 12:34:20 -0500
Message-ID: <20261217173421.918633-4-luiz.dentz@gmail.com>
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

Enable TOP for error 0x13 on PEP controllers from SCP2 onwards except
BZRIW. A WiFi request takes priority over queued BT recovery without
starting a new BT error sequence. Keep the existing protocol choice
of PLDR for a WiFi follower request.

Use the controller version reported by the transport before firmware
download. Select and admit recovery under the same lock. A WiFi
handoff must not extend the BT recovery window.

Drain GP1 before resetting or retrying firmware download. Allow one
reply interval for a split message outside the PCI rescan lock and
discard incomplete headers before reset. Restore GP1 on an accessible
halted controller without enabling normal traffic. Do the same after
a failed firmware retry reset. Skip mailbox access in D3 and check for
pending messages after unmasking GP1, serialized with the IRQ thread.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v4:
- Check D3 and BAR accessibility before acknowledging GP1. Restore the
  mailbox after a failed firmware retry reset. Serialize the post-unmask
  check with the threaded handler, including split mailbox replies.

Changes in v3:
- Use the version reported by PCIe setup and select the reset under
  the admission lock. Keep WiFi handoff outside post-TOP accounting.
- Discard incomplete mailbox messages at reset boundaries, stop polling
  on removal or link loss and wait outside the PCI rescan lock. Recheck
  the binding before continuing. Let GP1 handle replies after restore.

Changes in v2:
- Keep WiFi follower resets independent of BT recovery ownership.
- Drain split GP1 messages before reset and firmware download retry.
  Restore mailbox delivery after failed reset or suspend on a halted
  controller when the registers remain accessible.

v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 264 +++++++++++++++++++++++++++----
 drivers/bluetooth/btintel_pcie.h |   1 +
 2 files changed, 236 insertions(+), 29 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index db288eb95be0..31c634e74ce0 100644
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
 
@@ -122,7 +124,9 @@ struct btintel_reset {
 	unsigned long deadline;
 	enum { TOP_PENDING, TOP_ACK, TOP_SWITCH, TOP_NACK } response;
 	struct mutex rx_lock;
+	struct mutex gp1_lock;
 	bool fragment;
+	bool quiesced;
 };
 
 static bool btintel_pcie_resetting(struct btintel_pcie_data *data)
@@ -725,6 +729,8 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
+static int btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				      enum btintel_phase action, bool limit);
 static void btintel_pcie_reset_work(struct work_struct *wk);
 
 static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
@@ -2669,6 +2675,15 @@ static void btintel_top_reply(struct btintel_pcie_data *data, u32 msg)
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
@@ -3919,7 +3934,19 @@ static void btintel_pcie_msix_gp2_handler(struct btintel_pcie_data *data)
 		wake_up(&data->rfkill_wait_q);
 }
 
-#define BTINTEL_ASYNC_CAUSES BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP
+static bool btintel_pcie_gp1_accessible(struct btintel_pcie_data *data)
+{
+	u32 stage;
+
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		return false;
+	stage = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+	return stage != U32_MAX &&
+	       !(stage & BTINTEL_PCIE_CSR_BOOT_STAGE_D3_STATE_READY);
+}
+
+#define BTINTEL_ASYNC_CAUSES (BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP | \
+			      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1)
 
 static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 {
@@ -3945,6 +3972,9 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 	pending = intr_fh || intr_hw;
 	intr_fh &= ~fh_mask;
 	intr_hw &= ~hw_mask;
+	if ((intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1) &&
+	    !btintel_pcie_gp1_accessible(data))
+		intr_hw &= ~BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1;
 	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_CAUSES,
 			      intr_fh);
 	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
@@ -3963,8 +3993,10 @@ static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP)
 		btintel_pcie_msix_hw_exp_handler(data);
 
-	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1)
+	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1) {
+		guard(mutex)(&data->reset->gp1_lock);
 		btintel_pcie_msix_gp1_handler(data);
+	}
 
 	if (intr_hw & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2)
 		btintel_pcie_msix_gp2_handler(data);
@@ -4603,7 +4635,9 @@ static int btintel_pcie_send_frame(struct hci_dev *hdev,
 	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return -ENODEV;
 
-	if (btintel_pcie_resetting(data))
+	/* A pending WiFi reset also stops TX during firmware download. */
+	if (btintel_pcie_resetting(data) ||
+	    READ_ONCE(data->reset->history->wifi))
 		return -ENODEV;
 
 	/* Account for the 4-byte PCIe type header prepended before the
@@ -4894,7 +4928,6 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 		goto exit_error;
 	}
 
-	data->dmp_hdr.cnvi_bt = ver_tlv.cnvi_bt;
 	switch (INTEL_HW_PLATFORM(ver_tlv.cnvi_bt)) {
 	case 0x37:
 		break;
@@ -4919,6 +4952,10 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 	case 0x21:	/* ScP2 F */
 	case 0x22:	/* BzrIW */
 	case 0x23:	/* DrC */
+		/* Firmware preparation may skip the download entirely. */
+		scoped_guard(spinlock, &data->reset->lock)
+			data->dmp_hdr.cnvi_bt = ver_tlv.cnvi_bt;
+
 		/* Display version information of TLV type */
 		btintel_version_info_tlv(hdev, &ver_tlv);
 
@@ -5066,6 +5103,108 @@ static void btintel_pcie_reset(struct btintel_pcie_data *data,
 		btintel_pcie_request_reset(data, action, limit);
 }
 
+/* Claim the cause under the same lock as the threaded IRQ handler. */
+static int btintel_pcie_take_gp1(struct btintel_pcie_data *data)
+{
+	u32 causes;
+
+	guard(spinlock)(&data->irq_lock);
+	if (!btintel_pcie_gp1_accessible(data))
+		return -ENODEV;
+	causes = btintel_pcie_rd_reg32(data,
+				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES);
+	if (causes == U32_MAX)
+		return -ENODEV;
+	if (!(causes & BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1))
+		return 0;
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+			      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	return 1;
+}
+
+static void btintel_pcie_drain_gp1(struct btintel_pcie_data *data)
+{
+	int pending = btintel_pcie_take_gp1(data);
+
+	if (pending > 0)
+		btintel_pcie_msix_gp1_handler(data);
+	else if (pending < 0)
+		data->reset->fragment = false;
+}
+
+/* Wait only before a destructive reset. When restoring GP1 the IRQ
+ * thread can receive the second word. Never carry a header across reset.
+ */
+static void btintel_pcie_finish_gp1(struct btintel_pcie_data *data)
+{
+	int pending;
+
+	if (!read_poll_timeout(btintel_pcie_take_gp1, pending, pending != 0,
+			       1000, TOP_REPLY_MS * USEC_PER_MSEC,
+			       false, data) && pending > 0)
+		btintel_pcie_msix_gp1_handler(data);
+	data->reset->fragment = false;
+}
+
+/* A cause latched before unmasking need not produce another edge.
+ * Serialize with the IRQ thread and check once more if acknowledging
+ * the first word released the second half of a split message.
+ */
+static void btintel_pcie_replay_gp1(struct btintel_pcie_data *data)
+{
+	guard(mutex)(&data->reset->gp1_lock);
+	btintel_pcie_drain_gp1(data);
+	if (data->reset->fragment)
+		btintel_pcie_drain_gp1(data);
+}
+
+/* Restore only the mailbox on an accessible but halted controller. */
+static void btintel_pcie_restore_gp1(struct btintel_pcie_data *data)
+{
+	u8 val = data->def_irq | BTINTEL_PCIE_MSIX_NON_AUTO_CLEAR_CAUSE;
+
+	scoped_guard(spinlock, &data->irq_lock) {
+		if (!btintel_pcie_gp1_accessible(data))
+			return;
+		btintel_pcie_wr_reg8(data, BTINTEL_PCIE_CSR_MSIX_IVAR(0x21),
+				     val);
+		btintel_pcie_clr_reg_bits(data,
+					  BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,
+					  BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1);
+	}
+	btintel_pcie_replay_gp1(data);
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
+	if (data->reset->fragment)
+		btintel_pcie_finish_gp1(data);
+	if (!btintel_retry_blocked(data))
+		return true;
+	btintel_pcie_enable_interrupts(data);
+	btintel_pcie_replay_gp1(data);
+	return false;
+}
+
+static int btintel_pcie_reset_download(struct btintel_pcie_data *data)
+{
+	int err = btintel_pcie_reset_bt(data);
+
+	if (err)
+		btintel_pcie_restore_gp1(data);
+	return err;
+}
+
 static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 {
 	int err, fw_dl_retry = 0;
@@ -5076,31 +5215,28 @@ static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 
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
-		err = btintel_pcie_reset_bt(data);
+		err = btintel_pcie_reset_download(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to do shr reset: %d", err);
 			break;
 		}
 		usleep_range(10000, 12000);
 		btintel_pcie_reset_ia(data);
-		btintel_pcie_enable_interrupts(data);
 		btintel_pcie_config_msix(data);
+		btintel_pcie_replay_gp1(data);
+		if (btintel_retry_blocked(data)) {
+			err = -ECANCELED;
+			break;
+		}
 		err = btintel_pcie_enable_bt(data);
 		if (err) {
 			bt_dev_err(hdev, "Failed to enable hardware: %d", err);
@@ -5176,7 +5312,7 @@ static int btintel_pcie_top_reset(struct btintel_pcie_data *data)
 	if (!intel->boot_addr)
 		return -EINVAL;
 	scoped_guard(spinlock, &r->lock) {
-		if (r->exception ||
+		if (r->history->wifi || r->exception ||
 		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 			return -ENODEV;
 		reinit_completion(&r->reply);
@@ -5225,7 +5361,8 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 	 * when a pending WiFi request skips firmware download altogether.
 	 */
 	WRITE_ONCE(data->hdev, hdev);
-	err = btintel_pcie_download(hdev, top);
+	err = READ_ONCE(rec->wifi) ? -ECANCELED :
+		btintel_pcie_download(hdev, top);
 	if (top) {
 		if (err == -ECANCELED &&
 		    !btintel_test_flag(hdev, INTEL_TOP_RESET))
@@ -5236,14 +5373,14 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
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
@@ -5292,6 +5429,7 @@ static void btintel_drop_intent(struct btintel_pcie_dev_recovery *rec)
 	btintel_clear_handoff(rec);
 	rec->recovering = false;
 	rec->deferred = false;
+	rec->wifi = false;
 }
 
 #ifdef CONFIG_ACPI
@@ -5552,7 +5690,8 @@ static bool btintel_claim_hwexp(struct btintel_pcie_data *data)
 	return true;
 }
 
-static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
+/* Return true if recovery left the interrupt sources masked. */
+static bool btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 {
 	struct btintel_reset *r = data->reset;
 	bool latched, halted;
@@ -5601,6 +5740,18 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 		WRITE_ONCE(r->phase, RESET_FAILED);
 	if (latched)
 		btintel_pcie_queue_hwexp(data);
+
+	return halted;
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
@@ -5623,7 +5774,6 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		spin_unlock(&r->lock);
 		goto unlock;
 	}
-	action = r->phase;
 	spin_unlock(&r->lock);
 
 	/* Drain any ROM repost that started before TOP_WAIT ended. */
@@ -5655,6 +5805,33 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 		goto unlock;
 
+	/* A WiFi request may have latched while we drained the dumps. */
+	btintel_pcie_drain_gp1(data);
+	if (r->fragment) {
+		/* Do not stall PCI hotplug waiting for MBOX2. Keep the
+		 * binding pinned by run while polling, then let remove
+		 * revoke it before reacquiring the locks in normal order.
+		 */
+		pci_unlock_rescan_remove();
+		btintel_pcie_finish_gp1(data);
+		r->quiesced = true;
+		mutex_unlock(&r->run);
+		pci_lock_rescan_remove();
+		mutex_lock(&r->run);
+		r->quiesced = false;
+		data = r->owner;
+		if (data) {
+			/* A complete request may have arrived while waiting
+			 * for the PCI lock. Do not renew the deadline.
+			 */
+			btintel_pcie_drain_gp1(data);
+			r->fragment = false;
+		}
+	}
+	if (!data || test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+		goto unlock;
+	action = btintel_reset_action(r);
+
 	/* A sequence has at most two hardware attempts per binding. Never
 	 * requeue the exception or collect a second dump to retry it.
 	 */
@@ -5683,7 +5860,10 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	if (err) {
 		bt_dev_err(data->hdev, "Recovery failed (%d)", err);
 		mutex_lock(&r->setup);
-		btintel_pcie_reset_complete(data);
+		if (btintel_pcie_reset_complete(data))
+			btintel_pcie_restore_gp1(data);
+		else
+			btintel_pcie_replay_gp1(data);
 		mutex_unlock(&r->setup);
 		goto unlock;
 	}
@@ -5765,12 +5945,24 @@ ATTRIBUTE_GROUPS(btintel_pcie);
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 {
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+	struct btintel_reset *r = data->reset;
 	enum btintel_phase action = RESET_FLR;
 
-	if (code == 0x13)
-		action = RESET_PLDR;
 	bt_dev_err(hdev, "Hardware exception 0x%02x", code);
-	btintel_pcie_reset(data, action, true);
+	guard(spinlock)(&r->lock);
+	if (r->phase != RESET_IDLE && r->phase != RESET_FAILED)
+		return;
+	if (code == 0x13) {
+		u8 variant = INTEL_HW_VARIANT(data->dmp_hdr.cnvi_bt);
+		u16 subsystem = data->pdev->subsystem_device;
+
+		action = RESET_PLDR;
+		if (variant >= BTINTEL_HWID_SCP2 &&
+		    variant != BTINTEL_HWID_BZRIW &&
+		    subsystem == BTINTEL_PCIE_SUBSYSTEM_ID_PEP)
+			action = TOP_PREPARE;
+	}
+	btintel_pcie_request_reset(data, action, true);
 }
 
 static bool btintel_pcie_wakeup(struct hci_dev *hdev)
@@ -5928,6 +6120,7 @@ static int btintel_pcie_bind(struct pci_dev *pdev,
 	data->reset->owner = data;
 	init_completion(&data->reset->reply);
 	mutex_init(&data->reset->rx_lock);
+	mutex_init(&data->reset->gp1_lock);
 	mutex_init(&data->reset->run);
 	mutex_init(&data->reset->setup);
 	spin_lock_init(&data->reset->lock);
@@ -6022,6 +6215,13 @@ static int btintel_pcie_bind(struct pci_dev *pdev,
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
@@ -6417,7 +6617,7 @@ static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 	if (!mutex_trylock(&r->run))
 		return -EBUSY;
 	scoped_guard(spinlock, &r->lock) {
-		if (r->owner && r->phase != RESET_SETUP &&
+		if (r->owner && !r->quiesced && r->phase != RESET_SETUP &&
 		    r->phase != TOP_WAIT &&
 		    !(hci_dev_test_flag(data->hdev, HCI_SETUP) &&
 		      work_busy(&data->hdev->power_on)))
@@ -6480,10 +6680,16 @@ static bool btintel_pcie_restore_pm(struct btintel_pcie_data *data)
 		return true;
 	if (btintel_pcie_resetting(data))
 		return false;
-	if (halted)
+	if (halted) {
+		btintel_pcie_restore_gp1(data);
 		return false;
+	}
 	if (!ready)
 		return true;
+	btintel_pcie_replay_gp1(data);
+	if (btintel_pcie_resetting(data) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
+		return false;
 	if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags)) {
 		btintel_pcie_unmask_hw_rfkill(data);
 		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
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

