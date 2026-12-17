Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524222;
	b=L6Yb/jvwcCKVXgZ7NbRTfswJVRDTbF7QtcJ28+Cn4Wrh77NAI73XXFm3IDzb4Quf690r
	 jj9SeB9ieMX6KotfzjBtn6XHyq58lAM/qwznOL2YxNgVE9xB4f4QN8cTZrdOu12l50bbb
	 AotcqWuQs6ocokZ4zWDMnKjBwmhPGyTdQhg49ws7gldZpMXZxld8qB5ndRRCP5PSbEww8
	 Mv/499tZHfkk/BN9hKxtncoLe0Eeg1PwxtcdT6bF827pkvay+NBca4zQnK1TD4IaCx0vK
	 /4qZfYC966caOW8JLwQAbRuOW9ijlIVaz9GkpmEYE2USHgKA2ZeaXoFqLJFkn112hMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lMF+RXQSlnoBv2FrH3CDgF2tvbija2YUaIbA0EnXaCo=;
	b=zTJnWfjOPnAjk8XGHmM6855LLeIRK+/lxDwmM6ilbwsz4l2CxwJpvYBAWPmmIringlsY
	 WBPoNYap7ad/J0FANIiEqtn8AUFQZ2Rmm89dXP7vdrAn82FYgTGXWG74YvAmoh6cVD4mb
	 OTDePBQ4q5GkN3NWgH2TcmUH8TXYoMk+gs1D8eAPicNb1IlfwtO8LTyf1ag5UjaUuHyHx
	 KNwlNxPnAq+qjV1n83YCZpba8QpXYDIPixepaAHvnttUaUkqkKV9E58T300IjovPtDCFQ
	 pSsL2FTrTnQLiPocrd19d6UUKGbTKvxtZ+Xw4SrV3BXjUXj1a8xM5e3Vj7Vq/cyHbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlGbpyOH;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A126E606A333
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A126E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlGbpyOH
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a103509210so167946241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524220; x=1798129020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lMF+RXQSlnoBv2FrH3CDgF2tvbija2YUaIbA0EnXaCo=;
        b=HlGbpyOHlTN4e+3Y1WpHrvt6AKJL76IqYXAn8h8sGKOQAIjC8LRgx35lRYnEbbyqAQ
         2PdNfopN0+mcUVLkt1VvWUxjH6rSRdl+ngTV45IFkm8Rdjqtth+iW/cIKi8msSB17vcW
         YpI1WaV4pJdfrkZ9e4uoQm3l1My7VSVZO7d0BCellNDXUKN4sAmZZPGAGgWKDNSu/Pya
         6Mm+M9S5izsaBhH28VqUZ2UeSAU65zLsURhyRjg38fkgP+j3qg5auoJYMfGaHx+eHpTq
         rtoiSJcSNTMNbD8PMB0b1NXKa277srq4IbSptoNKU5DBpJHU2+GJDfkCKIOJSnB4lvRs
         gXRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524220; x=1798129020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lMF+RXQSlnoBv2FrH3CDgF2tvbija2YUaIbA0EnXaCo=;
        b=hK97B7pQZlDOZASk4+/S5VR35MUvSfTT0/tI+P4zPSOCZs09GWYlRFEUG8ImtjSMJm
         LfF7PB/RA+AxVR50qEfjt42HEML2vJcWuhGbqgIlBvbAF/sfM6kcvMaFcWW38oe7nYhm
         GyXmem2dRbhFm1eUj0NYG5bh6tNVhIiCz4PhsGbUA5XEMqIU55HODJuDH3sQAeC8tJHh
         V32GetevCuoT3QhcWVsPI4ccq/VN9N/TUAcQk5C5JtR/xSTeondbrVEHr1icbcPp1qWo
         rbCeTD1dTpumJW78QBI/RHDQHsNJ8xeXNItmscZTfRZkt7JBo/3g3OKAUAw/pvjtimME
         Fxqw==
X-Gm-Message-State: AB4q+uHiG7n/Q6PQxTvoCRt5P75UyjwU3YtMIETa2xV16bxdKLIp9gTG
	VtckdC306TacBSEesPT+w+I+CqZsNLEonoE6hUp4iYMcuEJ1h2KROCfFYqsgjWegNGE=
X-Gm-Gg: AZFdTZdQZ44ImGio/57WL3/yjnTszrtX+n0YFbEJDZtCsu7s+9sWfBRdsZkBzF8K+5B
	VDlX3dzDF/Kg0K0Eg75rAHWfK40161yZD6AIHS+A8L/8d48/ZhFYa+1ezqezqVfLFlKyhigZq5u
	TYqSm+3oyjdcLUovE6hwppWU8ymS1ZU3nllsDof6ic7GoKis1PKShHy4e7plD8K8MBokycqY6lX
	teQBae+wZDGC7ssHO0jgDALwB8wzKTHils5G8+XxDZ0JyMkX5UlXHCQtQHd7/X4rj4MiRDSU80j
	HGIAQD5yVW9LqfRXsf6f5dBDE+Z2SmUfiT9tZNA5iY5fhBHaHXZePvDI3nfk5FyjeVxrBuY+MeE
	oPNEGYRIIGoYif6EeYZmjYSe14icJYz8nn1Di0CrxRmS0p18+yvlpuRnttqhX1H3xpADxYpyQzf
	po41YhA9pCyEihN4UHaIE3PqaktjBC4JApNasWGsxIcVJ69K7A5jiNVV8P2j/Iz5R696NAuNqMg
	uJhBSdcvZ4r4zF5uQd5xE2w+0AgOTbmy6hBAPo76mhWOf5cAbeGvnokgAScokOs9fF9fcy/i+NY
	1wK8Ao2VvYuJTMNnJXMhh1nbKs7runGEpo41zUEvxy9W4ChNFg6HSk/I3430PhKSZWpL7LeorNt
	g5TNtXONLnC5xiNGwluc8Jd/Heou6R+roHPJzuOWmamPCOJGkbBe0TC+55v/oHOZUxwRf6Tp5av
	Pl
X-Received: by 2002:a05:6122:3407:b0:5ec:4a13:8aae with SMTP id 71dfb90a1353d-5f1bfba948emr1110611e0c.17.1797524220329;
        Thu, 17 Dec 2026 08:17:00 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a18b5dc791sm1239406241.4.2026.12.17.08.16.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:16:59 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v3 3/4] Bluetooth: btintel_pcie: Coordinate TOP reset requests with WiFi
Date: Thu, 17 Dec 2026 11:16:46 -0500
Message-ID: <20261217161647.753254-4-luiz.dentz@gmail.com>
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
halted controller without enabling normal traffic.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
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

v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 214 +++++++++++++++++++++++++++----
 drivers/bluetooth/btintel_pcie.h |   1 +
 2 files changed, 189 insertions(+), 26 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 865ca05eaece..f80454e48849 100644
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
 
@@ -123,6 +125,7 @@ struct btintel_reset {
 	enum { TOP_PENDING, TOP_ACK, TOP_SWITCH, TOP_NACK } response;
 	struct mutex rx_lock;
 	bool fragment;
+	bool quiesced;
 };
 
 static bool btintel_pcie_resetting(struct btintel_pcie_data *data)
@@ -725,6 +728,8 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
+static int btintel_pcie_request_reset(struct btintel_pcie_data *data,
+				      enum btintel_phase action, bool limit);
 static void btintel_pcie_reset_work(struct work_struct *wk);
 
 static void btintel_pcie_reset_ia(struct btintel_pcie_data *data);
@@ -2669,6 +2674,15 @@ static void btintel_top_reply(struct btintel_pcie_data *data, u32 msg)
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
@@ -3919,7 +3933,8 @@ static void btintel_pcie_msix_gp2_handler(struct btintel_pcie_data *data)
 		wake_up(&data->rfkill_wait_q);
 }
 
-#define BTINTEL_ASYNC_CAUSES BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP
+#define BTINTEL_ASYNC_CAUSES (BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP | \
+			      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1)
 
 static irqreturn_t btintel_pcie_irq_msix_handler(int irq, void *dev_id)
 {
@@ -4603,7 +4618,9 @@ static int btintel_pcie_send_frame(struct hci_dev *hdev,
 	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return -ENODEV;
 
-	if (btintel_pcie_resetting(data))
+	/* A pending WiFi reset also stops TX during firmware download. */
+	if (btintel_pcie_resetting(data) ||
+	    READ_ONCE(data->reset->history->wifi))
 		return -ENODEV;
 
 	/* Account for the 4-byte PCIe type header prepended before the
@@ -4895,7 +4912,6 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 		goto exit_error;
 	}
 
-	data->dmp_hdr.cnvi_bt = ver_tlv.cnvi_bt;
 	switch (INTEL_HW_PLATFORM(ver_tlv.cnvi_bt)) {
 	case 0x37:
 		break;
@@ -4920,6 +4936,10 @@ static int btintel_pcie_setup_internal(struct hci_dev *hdev,
 	case 0x21:	/* ScP2 F */
 	case 0x22:	/* BzrIW */
 	case 0x23:	/* DrC */
+		/* Firmware preparation may skip the download entirely. */
+		scoped_guard(spinlock, &data->reset->lock)
+			data->dmp_hdr.cnvi_bt = ver_tlv.cnvi_bt;
+
 		/* Display version information of TLV type */
 		btintel_version_info_tlv(hdev, &ver_tlv);
 
@@ -5059,6 +5079,71 @@ static void btintel_pcie_reset(struct btintel_pcie_data *data,
 		btintel_pcie_request_reset(data, action, limit);
 }
 
+/* With GP1 masked and its IRQ synchronized, the caller owns the mailbox.
+ * Acknowledge the cause before reading, just as the IRQ thread does.
+ */
+static int btintel_pcie_take_gp1(struct btintel_pcie_data *data)
+{
+	u32 causes;
+
+	guard(spinlock)(&data->irq_lock);
+	if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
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
+	return false;
+}
+
 static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 {
 	int err, fw_dl_retry = 0;
@@ -5069,22 +5154,15 @@ static int btintel_pcie_download(struct hci_dev *hdev, bool top)
 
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
@@ -5169,7 +5247,7 @@ static int btintel_pcie_top_reset(struct btintel_pcie_data *data)
 	if (!intel->boot_addr)
 		return -EINVAL;
 	scoped_guard(spinlock, &r->lock) {
-		if (r->exception ||
+		if (r->history->wifi || r->exception ||
 		    test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
 			return -ENODEV;
 		reinit_completion(&r->reply);
@@ -5218,7 +5296,8 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 	 * when a pending WiFi request skips firmware download altogether.
 	 */
 	WRITE_ONCE(data->hdev, hdev);
-	err = btintel_pcie_download(hdev, top);
+	err = READ_ONCE(rec->wifi) ? -ECANCELED :
+		btintel_pcie_download(hdev, top);
 	if (top) {
 		if (err == -ECANCELED &&
 		    !btintel_test_flag(hdev, INTEL_TOP_RESET))
@@ -5229,14 +5308,14 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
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
@@ -5285,6 +5364,7 @@ static void btintel_drop_intent(struct btintel_pcie_dev_recovery *rec)
 	btintel_clear_handoff(rec);
 	rec->recovering = false;
 	rec->deferred = false;
+	rec->wifi = false;
 }
 
 #ifdef CONFIG_ACPI
@@ -5545,7 +5625,8 @@ static bool btintel_claim_hwexp(struct btintel_pcie_data *data)
 	return true;
 }
 
-static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
+/* Return true if recovery left the interrupt sources masked. */
+static bool btintel_pcie_reset_complete(struct btintel_pcie_data *data)
 {
 	struct btintel_reset *r = data->reset;
 	bool latched, halted;
@@ -5594,6 +5675,36 @@ static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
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
@@ -5616,7 +5727,6 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 		spin_unlock(&r->lock);
 		goto unlock;
 	}
-	action = r->phase;
 	spin_unlock(&r->lock);
 
 	/* Drain any ROM repost that started before TOP_WAIT ended. */
@@ -5648,6 +5758,33 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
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
@@ -5676,7 +5813,10 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	if (err) {
 		bt_dev_err(data->hdev, "Recovery failed (%d)", err);
 		mutex_lock(&r->setup);
-		btintel_pcie_reset_complete(data);
+		if (btintel_pcie_reset_complete(data)) {
+			btintel_pcie_drain_gp1(data);
+			btintel_pcie_restore_gp1(data);
+		}
 		mutex_unlock(&r->setup);
 		goto unlock;
 	}
@@ -5758,12 +5898,24 @@ ATTRIBUTE_GROUPS(btintel_pcie);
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
@@ -6015,6 +6167,13 @@ static int btintel_pcie_bind(struct pci_dev *pdev,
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
@@ -6406,7 +6565,7 @@ static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
 	if (!mutex_trylock(&r->run))
 		return -EBUSY;
 	scoped_guard(spinlock, &r->lock) {
-		if (r->owner && r->phase != RESET_SETUP &&
+		if (r->owner && !r->quiesced && r->phase != RESET_SETUP &&
 		    r->phase != TOP_WAIT &&
 		    !(hci_dev_test_flag(data->hdev, HCI_SETUP) &&
 		      work_busy(&data->hdev->power_on)))
@@ -6450,8 +6609,11 @@ static bool btintel_pcie_pm_failed(struct btintel_pcie_data *data)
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

