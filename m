Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886217;
	b=PTpPW3LSrvRDLQIVa081+ABa3afUNCHrGM+EB8esPdrlrUToAUuaC45DR45TedUg7UvT
	 hASGblA/FadPK/xz0OoTsn6tQAX3ig+mwM6vkd3tvS4UrDQWr/6riCgSQiyISngxjV7CP
	 dnvETxdXnyjHhFWZ33XQ4jotlgmiX1u/WnHHg2MMr/KfDCC5PFiDIzI1esxmNMUe5U9hv
	 xwItqvWuP82pt2q45bLFsAkOVhmo/6JBH1vC0pk5H5TL7TH+HBGNTBoCYBNXi4EZ514yP
	 ye2eaO86XnnulaIb7SH1f1cZ5gtvsRyT/fCh9izTCsK9yDkJdBPg3xusAI4MiLya2IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886217;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=mFN7gnoaI3eCWDxzdz6bAxHr9rSA6hRr8LCR0BkAUEE=;
	b=K3hgOJSpYNp0u/8vp7PLGiHpm0QU5QtGk6Z03Mj2p3PtWm1f11FQzfR3uDHvf/OlftoD
	 kJ81dcE1cOyrZqQDN1n3ZEttKkA2eY5vZAdTh7XRw7kbchxjnz17Y85B8mzUHnx7EJ4o/
	 rfSSSc9HeYXzAcSyXH1CrtDgfu7mziDeW8HYiDJZL2zdmIJXGLuK1uCH6M2pxoL5uuVJ5
	 kGwhusfUjNH6dlUnL4jylq9o5iMkKuy1FR+igqTWRXezs8xwt7ixsp3RfKWm0U1Gu9yxQ
	 pa0Amjcl7QRsMR/NcIv8Z+J8+iAir6T57dzZRvGbJ74tagmw6EItkOLPgE3IbHJBcjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astier.eu;
	spf=pass smtp.mailfrom=astier.eu;
	dkim=pass header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=RlCdbpGF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Wqtj2SS3;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF42606A68A
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 10:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF42606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=RlCdbpGF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Wqtj2SS3
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C311E14002A7
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 05:36:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sat, 02 Jan 2027 05:36:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798886215; x=
	1798972615; bh=mFN7gnoaI3eCWDxzdz6bAxHr9rSA6hRr8LCR0BkAUEE=; b=R
	lCdbpGFxQBT9VHBgQ7fX+JNGJLf6tH+eRHthuZt5ofPI0WjJikZ/UyANoHpn+Myl
	9dv1AIP0jNDKhuJKUAP0n1ztnuhzwKhHUE6EHQ+funR+kqfTmYF3wld6wDnH2Cxj
	KPHZzM8em/EhwxBFyzPy51JLl1DzALbHKWatfrD96cXIWvQwUR4jG0rhDJPhXLNt
	xEgraBDFxqlvHYMqG9zXOQ0AKVHUIEGjlgPFqiMEjuHVyzgG1at3rsBAtm/PSmVU
	owziZo7zoY9jnwa/NX2GoZxZdsMuTueudgr30HsWcVLVXz14lbXmiBLpc/L/qf/q
	XVrY65ybxMLV5edO80ihw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798886215; x=1798972615; bh=m
	FN7gnoaI3eCWDxzdz6bAxHr9rSA6hRr8LCR0BkAUEE=; b=Wqtj2SS3pGpIe2wNW
	n8bJcETgGuB+yaMyOK0GoUCjZ8/MxRSen0AxrKm/vw6UYCui8Z/Af3OQM8LNl1u4
	cKMiXJ84lp+0ueCW/ihS7/BrDjnkIrBpOibL7npekFQUurB9BykzaRrHPaTDBYqQ
	6nFk7UsCmNmdhG2Bl2lVXiSN0Ntd76jLpSlSqyzjpIU3CYIsPZL9nAA8Xntxy88v
	eFO1J9LgGUaGWH9gQ08LgF87bWH8d3q8eSg7Fp/E9O/6FxCfdVJFKtN/3zyUDQ6Y
	xqGqvuXXMJVX8JB+yPkXaYL8KZBRpqZ788mj5GYPAouDa/X7zERg1gesTGqhXTbJ
	LZPtA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798886215; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWJsdWV0b290aEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:1OeD3augAl7R2rEg2I5cQTAiGne0+gwSS4ZH4ixUD6KtMtl
	mnaC3JelndJ53WlJPdphty0cn+4LFUstxB+gdaZu8t4oSJ9caZReA29SQTN2CTBW
	e1DiXbm4CMyi5Wp2eYR2lDlqhqF7Us74Pq/eSHvS/XHGjvsn5dfzi7pW+Pzen8Qx
	+adkQzFDYZ5R8IIOEkT41M1DasO58Nabj7YOtVgoTsoGDmefIOxyzh/TICfPJZGb
	zrPOLzMl/mv+BP5orxjjuLVMRrDEvdewk0qnr9fIknqH+ZBw2sAARh4b/OsbZn/r
	4daI4a6GZ1OaNykhE9F1FC3EXpAV+XRsRBNdvBA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:tn3TRsqnUoe9lNfGBhRnxyw5Ivp8Ja+KqXl6j3n2YWY=:1XP15Hu6m0Zb2NadSgQkTHdkxd7MIj2zxm/l25k9kjc=;
X-ME-Sender: <xms:R9M4a1FQmzTGDw80sLMo7Hfsbo0YPnFyb6p7TMpWiNSVM_UvdNKduA>
    <xme:R9M4a6yul0oQhUht2mQuZhv26CkPAKhuY5BCs8uAyDbr7tnqAsrYiopXPIZowFPdk
    lsygWEvxII_Oo1sb5a_yWocNIECv332cY7gy9I1fUm0mHLRP6ntqNc>
X-ME-Received: <xmr:R9M4a33jGgHNjXflWhcDNPly7jyyI-es3lCWDIxsu4O0HRFwMLoDvPDxhkN_20bdLHgIISZ3r-e05svCxdXNcg>
X-ME-Proxy-Cause: dmFkZTFahc36rmM4WaxGvnMURsvkqpVej69nOlOwa71uS2Dzt8sDxGut7ENx8j5HigWnOb
    iQUH/3OTBcsKkHxl20mrZiMak3MAtjXLE3LAGHzrIP224R/+tI3Q5+pXaxBf1AzOS2ypJe
    yjHabrAf2Z8rfExgfJPR5GPqDpkO+OPAuAL2l86jiaLe9FCNNbCAthjK+REQnzEgYaVcfs
    sVf/ixJqay3qN/R1O+h6unWvky0ZJROWe3AMy9WlC93pXMKJmb/86nOJJBnsabl1rha9mu
    gYOy2ERvc+YVvf4I+wSG81rtxB9LvalaDKFO0EUTpw98ebTNFFXoeWRhw+xe6ePZ034dM3
    x9N2X98fN8gDqClVlSdko6epx+ZAgbYTPCUhLkXkB8cn5Izm6ozDr2Bawn5z6sBFAWj6rI
    adhwyMAmS7UPeCkRGCcr5AfGt8SN4+6pKpmhtda9WsO7Y63z3plwmxu4UgaPYCFqjzCUsN
    OygK4Nf4iVgJ4WH9Qnxg+TDbexwMDHrS756cewoJI9x2+E6vuDRcC0vsJntr431SH2en/A
    GdW/Ox4vA15wUPkjGUEbw76sWbZtOBuxpHh0hMDjyDM4dvYaXYifKxFHT+VmQJ8ZxTjWiy
    KLp28Ff/xmMluBVZDRqKUbX52nP47jicLC0FTf3XrgYZBeqopoXaLvsew3TA
X-ME-Proxy: <xmx:R9M4ayoR3TXzL82fpNsVpBhuQmG_qI0X-fflJizS1SJh9X5kzNziyw>
    <xmx:R9M4a8VD6j78gf9f_qryoLw1DEM9CuxzO4bBH5Z56fyTRcom6FACSg>
    <xmx:R9M4azrassLZEYI66PFVu81oyz8wgb0h0-AFCfS8BBhxz0o6qetOOA>
    <xmx:R9M4a7DezGu6czNjX5-tysyVFZaFxd6esE9Bv-LhEux3wvcejp8_aQ>
    <xmx:R9M4a3vm1db3T2OE8-1dUuYfQn50Fa79DSQb0-Tnj6oIbplpsBue9Pvk>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 05:36:54 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	Anisse Astier <anisse@astier.eu>
Subject: [PATCH 2/2] Bluetooth: hci_bcm4377: add ack mechanism for sleeping
Date: Sat,  2 Jan 2027 11:36:43 +0100
Message-ID: <20270102103644.350119-3-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102103644.350119-1-anisse@astier.eu>
References: <20270102103644.350119-1-anisse@astier.eu>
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

This fixes a race on wakeup, which is easier to reproduce when using
deeper PCIe ASPM powersave. Its symptom is that bluetooth becomes
unfunctionnal after a resume (until next suspend), and the following
message in dmesg:

  Bluetooth: hci0: command 0x0c01 tx timeout
  Bluetooth: hci0: Opcode 0x0c01 failed: -110

The observed race seems to be the following: in bcm4377_resume,
UNQUIESCE is written to bar0 SLEEP_CONTROL, then we get a call tree of:
hci_resume_dev() > hci_resume_sync() > hci_set_event_mask_sync() -> ...
post work, then workqueue thread continues
... -> bcm4377_hci_send_frame() -> bcm4377_enqueue()
and the latter writes AWAKE to the same bar0 SLEEP_CONTROL register, a
few us later. Adding an msleep works around the race.

After some debugging on the unused peripheral info, a field seems to be
used to signal the readiness/sleep status of the device.

An IRQ is also sent when this happen. Use this field to synchronize
resume and suspend device sleep status, which fixes the race.

Using the debugging present in this commit, interrupts can be observed,
but no sleep_status change while: (dis)connecting headphones, playing
audio over bluetooth, sending play/pause commands, turning `bluetoothctl
power` off/on and BLE scanning. It reinforces the diagnosis that this
field is for {,UN}QUIESCE command synchronization.

Tested on J293 laptop / BCM4378 hardware.

Signed-off-by: Anisse Astier <anisse@astier.eu>
---
 drivers/bluetooth/hci_bcm4377.c | 68 ++++++++++++++++++++++++++-------
 1 file changed, 55 insertions(+), 13 deletions(-)

diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
index 6a7d117cf23e..7d9c07765fec 100644
--- a/drivers/bluetooth/hci_bcm4377.c
+++ b/drivers/bluetooth/hci_bcm4377.c
@@ -36,6 +36,7 @@ enum bcm4377_chip {
 
 #define BCM4377_TIMEOUT msecs_to_jiffies(1000)
 #define BCM4377_BOOT_TIMEOUT msecs_to_jiffies(5000)
+#define BCM4377_SLEEP_TIMEOUT msecs_to_jiffies(200)
 
 /*
  * These devices only support DMA transactions inside a 32bit window
@@ -58,6 +59,9 @@ enum bcm4377_chip {
 
 #define BCM4377_PCIECFG_SUBSYSTEM_CTRL 0x88
 
+#define BCM4377_SLEEP_STATUS_ACTIVE	0
+#define BCM4377_SLEEP_STATUS_QUIESCED	0x3
+
 #define BCM4377_BAR0_FW_DOORBELL 0x140
 #define BCM4377_BAR0_RTI_CONTROL 0x144
 
@@ -301,7 +305,7 @@ static_assert(sizeof(struct bcm4377_destroy_transfer_ring_msg) ==
  * size: Size of this structure, must be 0x68.
  * enabled_caps: Enabled capabilities. Unknown bitfield but should be 2.
  * peripheral_info_addr: DMA address for a 0x20 buffer to which the device will
- *                       write unknown contents
+ *                       write mostly unknown contents
  * {completion,xfer}_ring_{tails,heads}_addr: DMA pointers to ring heads/tails
  * n_completion_rings: Number of completion rings, the firmware only works if
  *                     this is set to BCM4377_N_COMPLETION_RINGS.
@@ -529,6 +533,18 @@ struct bcm4377_hw {
 			const struct firmware *fw);
 };
 
+/*
+ * Chip struct to which the device writes; most fields are unknown.
+ *
+ * sleep_status: doorbell that signals readiness after sleep command
+ */
+struct bcm4377_peripheral_info {
+	__le32 unk1[2];
+	__le32 sleep_status;
+	__le32 unk2[5];
+};
+static_assert(sizeof(struct bcm4377_peripheral_info) == 0x20);
+
 static const struct bcm4377_hw bcm4377_hw_variants[];
 static const struct dmi_system_id bcm4377_dmi_board_table[];
 
@@ -541,7 +557,9 @@ static const struct dmi_system_id bcm4377_dmi_board_table[];
  * bar1: iomem pointing to BAR2
  * bootstage: Current value of the bootstage
  * rti_status: Current "RTI" status value
+ * sleep_status: Status of the sleep doorbell
  * hw: Pointer to chip-specific struct bcm4377_hw
+ * peripheral_info: Pointer to DMA area to which the device writes
  * taurus_cal_blob: "Taurus" calibration blob used for some chips
  * taurus_cal_size: "Taurus" calibration blob size
  * taurus_beamforming_cal_blob: "Taurus" beamforming calibration blob used for
@@ -550,7 +568,8 @@ static const struct dmi_system_id bcm4377_dmi_board_table[];
  * stepping: Chip stepping read from OTP; used for firmware selection
  * vendor: Antenna vendor read from OTP; used for firmware selection
  * board_type: Board type from FDT or DMI match; used for firmware selection
- * event: Event for changed bootstage or rti_status; used for booting firmware
+ * event: Event for changed bootstage, rti_status or sleep_status; used for
+ *        booting firmware and sleep state machines.
  * ctx: "Converged IPC" context
  * ctx_dma: "Converged IPC" context DMA address
  * ring_state: Shared memory buffer containing ring head and tail indexes
@@ -571,9 +590,12 @@ struct bcm4377_data {
 
 	u32 bootstage;
 	u32 rti_status;
+	u32 sleep_status;
 
 	const struct bcm4377_hw *hw;
 
+	struct bcm4377_peripheral_info *peripheral_info;
+
 	const void *taurus_cal_blob;
 	int taurus_cal_size;
 	const void *taurus_beamforming_cal_blob;
@@ -838,19 +860,22 @@ static void bcm4377_poll_completion_ring(struct bcm4377_data *bcm4377,
 static irqreturn_t bcm4377_irq(int irq, void *data)
 {
 	struct bcm4377_data *bcm4377 = data;
-	u32 bootstage, rti_status;
+	u32 bootstage, rti_status, sleep_status;
 
 	bootstage = ioread32(bcm4377->bar2 + bcm4377->hw->bar2_offset + BCM4377_BAR2_BOOTSTAGE);
 	rti_status = ioread32(bcm4377->bar2 + bcm4377->hw->bar2_offset + BCM4377_BAR2_RTI_STATUS);
+	sleep_status = le32_to_cpu(READ_ONCE(bcm4377->peripheral_info->sleep_status));
 
 	if (bootstage != bcm4377->bootstage ||
-	    rti_status != bcm4377->rti_status) {
+	    rti_status != bcm4377->rti_status ||
+	    sleep_status != bcm4377->sleep_status) {
 		dev_dbg(&bcm4377->pdev->dev,
-			"bootstage = %d -> %d, rti state = %d -> %d\n",
+			"bootstage = %d -> %d, rti state = %d -> %d, sleep = %d -> %d\n",
 			bcm4377->bootstage, bootstage, bcm4377->rti_status,
-			rti_status);
+			rti_status, bcm4377->sleep_status, sleep_status);
 		bcm4377->bootstage = bootstage;
 		bcm4377->rti_status = rti_status;
+		bcm4377->sleep_status = sleep_status;
 		complete(&bcm4377->event);
 	}
 
@@ -1620,13 +1645,10 @@ static int bcm4377_init_context(struct bcm4377_data *bcm4377)
 	bcm4377->ctx->size = cpu_to_le16(sizeof(*bcm4377->ctx));
 	bcm4377->ctx->enabled_caps = cpu_to_le32(2);
 
-	/*
-	 * The BT device will write 0x20 bytes of data to this buffer but
-	 * the exact contents are unknown. It only needs to exist for BT
-	 * to work such that we can just allocate and then ignore it.
-	 */
-	if (!dmam_alloc_coherent(&bcm4377->pdev->dev, 0x20,
-				 &peripheral_info_dma, GFP_KERNEL))
+	bcm4377->peripheral_info =
+		dmam_alloc_coherent(dev, sizeof(*bcm4377->peripheral_info),
+				    &peripheral_info_dma, GFP_KERNEL);
+	if (!bcm4377->peripheral_info)
 		return -ENOMEM;
 	bcm4377->ctx->peripheral_info_addr = cpu_to_le64(peripheral_info_dma);
 
@@ -2428,6 +2450,16 @@ static int bcm4377_suspend(struct device *dev)
 	iowrite32(BCM4377_BAR0_SLEEP_CONTROL_QUIESCE,
 		  bcm4377->bar0 + BCM4377_BAR0_SLEEP_CONTROL);
 
+	if (!wait_for_completion_timeout(&bcm4377->event,
+					  BCM4377_SLEEP_TIMEOUT))
+		dev_warn(dev,
+			 "timed out waiting for QUIESCE ack, status = %d\n",
+			 le32_to_cpu(READ_ONCE(
+				 bcm4377->peripheral_info->sleep_status)));
+
+	if (bcm4377->sleep_status != BCM4377_SLEEP_STATUS_QUIESCED)
+		dev_err(dev, "device not ready, suspend might have failed\n");
+
 	return 0;
 }
 
@@ -2439,6 +2471,16 @@ static int bcm4377_resume(struct device *dev)
 	iowrite32(BCM4377_BAR0_SLEEP_CONTROL_UNQUIESCE,
 		  bcm4377->bar0 + BCM4377_BAR0_SLEEP_CONTROL);
 
+	if (!wait_for_completion_timeout(&bcm4377->event,
+					 BCM4377_SLEEP_TIMEOUT))
+		dev_warn(dev,
+			 "timed out waiting for UNQUIESCE ack, status = %d\n",
+			 le32_to_cpu(READ_ONCE(
+				 bcm4377->peripheral_info->sleep_status)));
+
+	if (bcm4377->sleep_status != BCM4377_SLEEP_STATUS_ACTIVE)
+		dev_err(dev, "device not ready, resume might have failed\n");
+
 	return hci_resume_dev(bcm4377->hdev);
 }
 
-- 
2.98.0

