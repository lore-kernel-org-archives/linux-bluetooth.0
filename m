Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451837;
	b=DobuEoEMm7M0OpWwWgQ37fXyn3uSuWcZWV4ValBBB7DZ8+Y0Z3cwPNaxS8Eh7Opju6Xb
	 mUo5f2MvmrFpp02KTWfDD+9/ReVaJSI6YLdl8MsmQN63IbXePiDzx6mX6gja4XdV0MuYi
	 32GqkCQqsax4x5ZsUrxyLTlaSrGDFtAtxeQCycQwETgv7gTnLJ3oDb8YUvroLrH2mctqn
	 WQXqvWuFHVdb2aa7EZ2i1qWREfURSGEsYlUWuaXEQcZOehkuexS4KQhdsqMQTuyz0vC7c
	 v5u/vBBFT6D4uZecDtOy/WQO8pSX+D/VZ5go09OVEjBZWfnXSCXFNSv7COeDHPO6CwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gFEX/uN93AYqifzThVdgFu7tEv45XKJjJ8N6+U4IsDM=;
	b=sXeBqBoQCuHPOo3j2ZGS9Rd3gJ1XYU8imJLO2AWnptCMrGIKRyJcu9KBJd3ap/8S0J+b
	 32fMmw6MHtWzVvCq/c+zzeuXQfUBMmLtQbHwYaAtjWbI6pB54IiojoRRejnVD5UWBP+qW
	 z7+HmoTlmbZqPuUDPOQk2rDEDnwYuIEgLm8drakJYyOS8c4nzHS+tx17auDyMsR2+Xs2v
	 tm4I9mJOMWNj405QfwHhTfk6eNf1kk74fb5JNP+8tVKM1J0VnjyqU4zbAp9Jpz4rE9Zvp
	 V0bg9irRDLRWvJxTzavPqywPUcNnNBu3rOy/14FRIojv7Si8CDJ61jUdLLshUe5G0vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vn6EeRMV;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482DA606A33C
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 20:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482DA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vn6EeRMV
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f17ac6b797so1464219e0c.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 12:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451835; x=1798056635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gFEX/uN93AYqifzThVdgFu7tEv45XKJjJ8N6+U4IsDM=;
        b=vn6EeRMVqvokF9qXS7130j4LzIgY4DKnw4IjTHmNUDapkHkjoNG8I2PqIwTlfWOXOH
         PL5w6TwtDLvOGViVBGsIvf8j23tKnZslU6Bsa0jhoDQ60shK90AOqESw4gN3sIpApcnE
         gQYlXg3mGf9iimaZRZs8cQ+rAcfOx2LTrQ/S86e3AZ5a9wrGPqbcqZN578q0Go/mAnGa
         PHusqM34PKajo9NNQawyizajJT+0m40LX3hO4vkVmwa6ZY0Q/ZNz7iYnMEDqaw2XALOZ
         6cBnJcDW3XPY4bVjp69FOAGTJ6uXHwvMmUpn9nttNVLlc0NuAlYYHuwpCOmSnDK6I13q
         Rq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451835; x=1798056635;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gFEX/uN93AYqifzThVdgFu7tEv45XKJjJ8N6+U4IsDM=;
        b=jFMWV9l7ys7euZ3OHLF/pn7R4nmqUW49NglGy6ypKv1TO0t+HYrsh9PsmkqU5LGDW2
         sLiNFDEFqOcwlCidxzuM+8iwoq54XVApKA1ovXzM9BmWN0GlpjqOy2D6aOUCVuTKWTiW
         wTyTJ7uJJH/69p1qVrS7vP+P+yYfqhM7fHQkVGPdBcbdVtVsV+wXX/xfb98SsYqVqYWD
         pdlTCpAFTVQzMAW6g+HcmZuWO64B8R5cNQo+CAXHVf51qbTW8+kQhoOMLh1qFFROKTFQ
         /d6m4BOU7jwsXzIrXLL+15faeUdO0xR6/vq1jjfdXbtM/GfZ0bZeHFKIFeOsYOsIfonD
         KbDg==
X-Gm-Message-State: AB4q+uFDnnaJoTNlUvIFieG/Bic1gzy35MwmSyr0aDz0Hn6sBDZFDoZ0
	W6ib4MV0uI29t4skEiv1Cxm9W53MvQJc1DP2rO2L6DtDU0v/m2iZqX/fkCyTTX4L
X-Gm-Gg: AZFdTZfc7QvFy9Geze1IZ8S9qGVtSZ8RYypE1y4KhSsYLYfXLZ0LXGCxu9aZ99mosRb
	MSPTD7fY5lwyvxqAwYJxUVkhoNp1bUUTVBi+kurAGNmEiFivUe/lVBMMEB4K+Ijfh3pj8GJmtiT
	pJZ7jq4aKZjP6gzj9Pbg2DxPCY1gv7y5sBMgY/0K2M1KmDuAKoo/4mIBfpBWPDo1QXhfDwIr+Yz
	yxG9Eo6ASP971YvYYlvFtX/4APdwX9ezJ4k83enN0TV90R5XJc44MzCWjx7xxkptvHYi7bMzB+n
	ZmV9ZOG+MNqmlkj7hCKu2e2TXKee9Erjorf4qHc31Jfihmu6c/ARlliEfEMOZSFSV9lFbGCCPHG
	3izXPdIHTjklVqKyC3i8x3OJ4leLOClrBdqaLgtGXeiXKO807yrtiYK4FCU/mmUJfJwPJnnbZOk
	Z8FjGoUiTGrd10uZEpTW/Ihx6jtXo7j2gbp2GYzJecn9WwzaoIZyFH135zHVvxaDqq1sVDF1iWY
	4y6IyzLsCfVqIluO4wyN1K8Nl/OpLD7aNM/zqvp/SAYA/TAWGyXHoIw70oE622H5LYBx8TUjTLm
	e1d4SDgdLentYgML1UkG+M9upEEqLBKicrGb4X1tOsDmcKiYrqtkVSi1KVDFfc8CoveePJajPPX
	rsC5O1tuFe2y1ze50NwnBLDkIMlnWO6Bew1lp0oHkJBrY+zBp+fXoJvtbL9rF0gZc4sB4aqeikx
	emqfIh0r8AOEsspM6dIKvBLQ==
X-Received: by 2002:a05:6122:488d:b0:5f0:42af:3378 with SMTP id 71dfb90a1353d-5f1adcd2059mr1872958e0c.18.1797451834979;
        Wed, 16 Dec 2026 12:10:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1b4ca7bbasm626841e0c.9.2026.12.16.12.10.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:10:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v1 1/6] Bluetooth: btintel_pcie: Restore the controller after failed PCI resets
Date: Wed, 16 Dec 2026 15:10:21 -0500
Message-ID: <20261216201026.345685-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216201026.345685-1-luiz.dentz@gmail.com>
References: <20261216201026.345685-1-luiz.dentz@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

A failed PLDR leaves dump work disabled and a failed FLR leaves
recovery claimed. Return reset errors to the worker and restore the
workers, interrupt routing and rfkill checks only where appropriate.
Build masks from the cause table rather than potentially invalid MMIO.

Use bounded PCI trylocks and only detach WiFi for a supported PLDR.
Match its detach to this task and keep it unbound across the shared
reset. Drain reset work before freeing the recovery list on exit.

Based on the FLR/PLDR fixes in Chandrashekar Devegowda’s v27 series.

Fixes: 9c36951474d8 ("Bluetooth: btintel_pcie: Refactor FLR to use device_reprobe()")
Link: https://lore.kernel.org/linux-bluetooth/20261216155858.102529-1-luiz.dentz@gmail.com/
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 drivers/bluetooth/btintel_pcie.c | 336 ++++++++++++++++++++++++-------
 drivers/bluetooth/btintel_pcie.h |   1 +
 2 files changed, 269 insertions(+), 68 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 2ed0cf459e1c..bbef91f675d0 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -102,6 +102,8 @@ struct btintel_pcie_dev_recovery {
 
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_FLR_MAX_RETRY	1
+#define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
+#define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
 
 /* Alive interrupt context */
 enum {
@@ -187,6 +189,7 @@ struct btintel_pcie_fwtrigger_evt {
 } __packed;
 
 static LIST_HEAD(btintel_pcie_recovery_list);
+static struct workqueue_struct *btintel_pcie_reset_wq;
 static DEFINE_SPINLOCK(btintel_pcie_recovery_lock);
 
 static inline char *btintel_pcie_alivectxt_state2str(u32 alive_intr_ctxt)
@@ -3587,7 +3590,8 @@ static void btintel_pcie_hw_rfkill_delay_work(struct work_struct *wk)
 	/* Firmware is not ready for the rfkill handshake before setup
 	 * completes; setup schedules its own state check afterwards.
 	 */
-	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return;
 
 	/* Intentional: with the fatal error test mode enabled, the post-setup
@@ -3825,6 +3829,8 @@ static struct btintel_pcie_causes_list causes_list[] = {
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_0,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x00 },
 	{ BTINTEL_PCIE_MSIX_FH_INT_CAUSES_1,	BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK,	0x01 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP0,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x20 },
+	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP1,
+	  BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK, 0x21 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_GP2,	BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x22 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_HWEXP, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x23 },
 	{ BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK,	0x25 },
@@ -3840,22 +3846,28 @@ static struct btintel_pcie_causes_list causes_list[] = {
  */
 static void btintel_pcie_config_msix(struct btintel_pcie_data *data)
 {
+	u32 fh = 0, hw = 0;
 	int i;
 	int val = data->def_irq | BTINTEL_PCIE_MSIX_NON_AUTO_CLEAR_CAUSE;
 
-	/* Set Non Auto Clear Cause */
+	/* Derive the masks from the supported causes. A failed reset can
+	 * leave BAR reads returning all ones. Program IVARs before unmasking.
+	 */
 	for (i = 0; i < ARRAY_SIZE(causes_list); i++) {
-		btintel_pcie_wr_reg8(data,
-				     BTINTEL_PCIE_CSR_MSIX_IVAR(causes_list[i].cause_num),
-				     val);
-		btintel_pcie_clr_reg_bits(data,
-					  causes_list[i].mask_reg,
-					  causes_list[i].cause);
+		const struct btintel_pcie_causes_list *cause = &causes_list[i];
+		u32 reg = BTINTEL_PCIE_CSR_MSIX_IVAR(cause->cause_num);
+
+		btintel_pcie_wr_reg8(data, reg, val);
+		if (cause->mask_reg == BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK)
+			fh |= cause->cause;
+		else
+			hw |= cause->cause;
 	}
 
-	/* Save the initial interrupt mask */
-	data->fh_init_mask = ~btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK);
-	data->hw_init_mask = ~btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK);
+	data->fh_init_mask = fh;
+	data->hw_init_mask = hw;
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK, ~fh);
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK, ~hw);
 }
 
 static int btintel_pcie_config_pcie(struct pci_dev *pdev,
@@ -4461,8 +4473,8 @@ static void btintel_pcie_release_hdev(struct btintel_pcie_data *data)
 static void btintel_pcie_disable_interrupts(struct btintel_pcie_data *data)
 {
 	spin_lock(&data->irq_lock);
-	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK, data->fh_init_mask);
-	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK, data->hw_init_mask);
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK, U32_MAX);
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK, U32_MAX);
 	spin_unlock(&data->irq_lock);
 }
 
@@ -4856,9 +4868,90 @@ static void btintel_pcie_inc_recovery_count(struct pci_dev *pdev,
 	}
 }
 
+/* A failed probe leaves the device unbound without necessarily making
+ * device_reprobe() fail, so check the binding as well. device_is_bound()
+ * needs the device lock, which device_reprobe() has already released.
+ */
+static int btintel_pcie_check_binding(struct pci_dev *pdev, const char *name,
+				      int err)
+{
+	bool bound;
+
+	/* device_attach() returns 1 on success. */
+	if (err > 0)
+		return 0;
+	/* Probing is deferred during system sleep transitions; the PM core
+	 * probes the device once they complete.
+	 */
+	if (err == -EPROBE_DEFER) {
+		BT_DBG("%s reprobe deferred for BDF:%s", name, pci_name(pdev));
+		return 0;
+	}
+	if (!err) {
+		device_lock(&pdev->dev);
+		bound = device_is_bound(&pdev->dev);
+		device_unlock(&pdev->dev);
+		if (!bound)
+			err = -ENODEV;
+	}
+
+	if (err)
+		BT_ERR("%s reprobe failed for BDF:%s (%d)", name,
+		       pci_name(pdev), err);
+
+	return err;
+}
+
+static int btintel_pcie_reprobe(struct pci_dev *pdev, const char *name)
+{
+	return btintel_pcie_check_binding(pdev, name,
+					  device_reprobe(&pdev->dev));
+}
+
 #ifdef CONFIG_ACPI
-static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
+struct btintel_pcie_wifi_unbind {
+	struct notifier_block nb;
+	struct device *dev;
+	struct task_struct *task;
+	bool detached;
+};
+
+/* device_release_driver() has no return value. Only restore a binding
+ * that this task removed, not one removed concurrently through sysfs.
+ */
+static int btintel_pcie_wifi_notify(struct notifier_block *nb,
+				    unsigned long action, void *dev)
+{
+	struct btintel_pcie_wifi_unbind *unbind =
+		container_of(nb, struct btintel_pcie_wifi_unbind, nb);
+
+	if (dev == unbind->dev && action == BUS_NOTIFY_UNBOUND_DRIVER)
+		unbind->detached = current == unbind->task;
+
+	return NOTIFY_DONE;
+}
+
+/* Retry only the BT lock, sharing one wait budget across WiFi unbind. */
+static bool btintel_pcie_lock_for_pldr(struct btintel_pcie_data *data,
+				       int *retries)
+{
+	while (!test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
+		if (pci_dev_trylock(data->pdev))
+			return true;
+		if (!*retries)
+			break;
+		(*retries)--;
+		msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
+	}
+
+	return false;
+}
+
+static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
+					  struct pci_dev *wifi)
 {
+	int retries = BTINTEL_PCIE_RESET_BUSY_RETRIES;
+	bool detached = false;
 	union acpi_object *obj, argv4;
 	acpi_handle handle;
 	int ret;
@@ -4888,6 +4981,46 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
 		return -ENODEV;
 	}
 
+	/* Check before WiFi is unbound for a PLDR that cannot run */
+	if (!acpi_check_dsm(handle, &btintel_guid_dsm, 0,
+			    BIT(BTINTEL_PCIE_DSM_DYNAMIC_PLDR))) {
+		bt_dev_err(data->hdev, "No support for dynamic PLDR in ACPI");
+		return -EOPNOTSUPP;
+	}
+
+	/* Unbind may hold the device lock while waiting for reset_work. */
+	if (!btintel_pcie_lock_for_pldr(data, &retries))
+		return -EAGAIN;
+
+	if (wifi) {
+		struct btintel_pcie_wifi_unbind unbind = {
+			.nb.notifier_call = btintel_pcie_wifi_notify,
+			.dev = &wifi->dev,
+			.task = current,
+		};
+
+		pci_dev_unlock(data->pdev);
+		ret = bus_register_notifier(&pci_bus_type, &unbind.nb);
+		if (ret)
+			return ret;
+		device_release_driver(&wifi->dev);
+		bus_unregister_notifier(&pci_bus_type, &unbind.nb);
+		detached = unbind.detached;
+
+		/* The PCI rescan lock does not exclude sysfs bind. Keep WiFi
+		 * unbound through _PRR, or abort if another driver got there.
+		 */
+		device_lock(&wifi->dev);
+		if (device_is_bound(&wifi->dev)) {
+			device_unlock(&wifi->dev);
+			return -EBUSY;
+		}
+		if (!btintel_pcie_lock_for_pldr(data, &retries)) {
+			ret = -EBUSY;
+			goto out_wifi;
+		}
+	}
+
 	argv4.buffer.type = ACPI_TYPE_BUFFER;
 	argv4.buffer.length = sizeof(mode);
 	argv4.buffer.pointer = (void *)&mode;
@@ -4896,29 +5029,38 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
 				BTINTEL_PCIE_DSM_DYNAMIC_PLDR, &argv4);
 	if (!obj) {
 		bt_dev_err(data->hdev, "Failed to call dsm to set reset method");
-		return -EIO;
+		ret = -EIO;
+		goto out_unlock;
 	}
 	ACPI_FREE(obj);
 
-	pci_dev_lock(data->pdev);
 	pci_save_state(data->pdev);
 	ret = btintel_acpi_reset_method(hdev);
 	if (ret)
 		bt_dev_err(data->hdev, "ACPI _PRR reset failed (%d), PLDR incomplete",
 			   ret);
 	pci_restore_state(data->pdev);
+out_unlock:
 	pci_dev_unlock(data->pdev);
+out_wifi:
+	if (wifi)
+		device_unlock(&wifi->dev);
+	/* Do not detach a new driver that raced the restore. */
+	if (detached)
+		btintel_pcie_check_binding(wifi, "WiFi",
+					   device_attach(&wifi->dev));
 	return ret;
 }
 #else
-static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
+static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
+					  struct pci_dev *wifi)
 {
 	bt_dev_err(data->hdev, "No support for ACPI, cold boot");
 	return -EOPNOTSUPP;
 }
 #endif
 
-static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
+static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 {
 	struct pci_dev *pdev = data->pdev;
 	struct pci_dev *wifi = NULL;
@@ -4939,7 +5081,7 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 
 	bus = pdev->bus;
 	if (!bus)
-		return;
+		return -ENODEV;
 
 	list_for_each_entry(tmp, &bus->devices, bus_list) {
 		if (pci_match_id(wifi_device_ids, tmp)) {
@@ -4948,9 +5090,6 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 		}
 	}
 
-	if (wifi)
-		device_release_driver(&wifi->dev);
-
 	/* Wi-Fi is fully unbound before the reset and fully reprobed after
 	 * the normal PCI probe path handles all state setup from scratch.
 	 * BT needs pci_save_state()/pci_restore_state() because the BT driver
@@ -4958,18 +5097,15 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 	 * The PCI device needs to remain minimally functional so that
 	 * device_reprobe(&pdev->dev) can work afterward
 	 */
-	ret = btintel_pcie_acpi_reset_method(data);
+	ret = btintel_pcie_acpi_reset_method(data, wifi);
 
-	if (wifi) {
-		if (device_reprobe(&wifi->dev))
-			BT_ERR("WiFi reprobe failed for BDF:%s", pci_name(wifi));
+	if (wifi)
 		pci_dev_put(wifi);
-	}
 
-	if (!ret) {
-		if (device_reprobe(&pdev->dev))
-			BT_ERR("BT reprobe failed for BDF:%s", pci_name(pdev));
-	}
+	if (!ret)
+		btintel_pcie_reprobe(pdev, "BT");
+
+	return ret;
 }
 
 /*
@@ -4992,25 +5128,82 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
 	 */
 	err = pci_try_reset_function(pdev);
 	if (err) {
-		BT_ERR("Failed resetting the pcie device (%d)", err);
+		/* Busy is retried by the caller */
+		if (err != -EAGAIN)
+			BT_ERR("Failed resetting the pcie device (%d)", err);
 		return err;
 	}
 
 	/* device_reprobe() always detaches the driver first (running
-	 * .remove(), which frees 'data'); any re-probe failure leaves the
-	 * device unbound but 'data' is already gone, so just log it.
+	 * .remove(), which frees 'data'), so only the result is used.
 	 */
-	if (device_reprobe(&pdev->dev))
-		BT_ERR("BT reprobe failed for BDF:%s", pci_name(pdev));
+	btintel_pcie_reprobe(pdev, "BT");
 
 	return 0;
 }
 
+/* FLR may have reset the controller before timing out. Neither the
+ * cached boot stage nor SETUP_DONE tells us whether firmware survived.
+ */
+static bool btintel_pcie_opfw_ready(struct btintel_pcie_data *data)
+{
+	u32 stage;
+
+	stage = btintel_pcie_rd_reg32(data, BTINTEL_PCIE_CSR_BOOT_STAGE_REG);
+	return stage != U32_MAX && (stage & BTINTEL_PCIE_CSR_BOOT_STAGE_OPFW) &&
+	       !(stage & (BTINTEL_PCIE_CSR_BOOT_STAGE_D3_STATE_READY |
+			  BTINTEL_PCIE_CSR_BOOT_STAGE_ABORT_HANDLER |
+			  BTINTEL_PCIE_CSR_BOOT_STAGE_DEVICE_HALTED));
+}
+
+static int btintel_pcie_retry_flr(struct btintel_pcie_data *data)
+{
+	int err, i = 0;
+
+	while ((err = btintel_pcie_perform_flr(data)) == -EAGAIN &&
+	       !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
+	       i++ < BTINTEL_PCIE_RESET_BUSY_RETRIES)
+		msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
+
+	return err;
+}
+
+/* A failed reset leaves the original binding responsible for recovery. */
+static void btintel_pcie_reset_complete(struct btintel_pcie_data *data)
+{
+	clear_bit(BTINTEL_PCIE_COREDUMP_INPROGRESS, &data->flags);
+	clear_bit(BTINTEL_PCIE_FWTRIGGER_DUMP_INPROGRESS, &data->flags);
+	clear_bit(BTINTEL_PCIE_MAIL_BOX_INTR, &data->flags);
+	enable_work(&data->user_dump_req_work);
+	enable_work(&data->coredump_work);
+	enable_work(&data->hwexp_work);
+	enable_work(&data->fwtrigger_work);
+	enable_work(&data->mbox_work);
+	enable_delayed_work(&data->user_dump_work);
+	enable_delayed_work(&data->hw_rfkill_work);
+
+	if (!btintel_pcie_opfw_ready(data))
+		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+
+	guard(spinlock)(&data->irq_lock);
+	if (!test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
+		/* Ignore the reply to a dump cancelled by reset_work. */
+		btintel_pcie_wr_reg32(data,
+				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+				      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG);
+		btintel_pcie_config_msix(data);
+		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
+		btintel_delayed_hw_rfkill(data, true);
+	}
+	clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+}
+
 static void btintel_pcie_reset_work(struct work_struct *wk)
 {
 	struct btintel_pcie_data *data =
 		container_of(wk, struct btintel_pcie_data, reset_work);
 	struct pci_dev *pdev = data->pdev;
+	int err;
 
 	pci_lock_rescan_remove();
 
@@ -5040,32 +5233,16 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	clear_bit(BTINTEL_PCIE_USER_TRIGGERED_DUMP, &data->flags);
 	bt_dev_dbg(data->hdev, "Release bluetooth interface");
 
-	/* Both reset paths follow the same contract: on success they
-	 * destroy 'data' via device_reprobe() (a fresh probe re-INIT_WORKs
-	 * the dump workers with disable count 0), so enable_work() must
-	 * NOT be called on the success path. Only the FLR path can fail
-	 * with 'data' still alive, in which case we balance the
-	 * disable_work_sync() calls above so a later successful reset is
-	 * not permanently blocked.
-	 *
-	 * pci_lock_rescan_remove() (held above) serializes against PCI
-	 * device addition/removal (hotplug), so no device can be added to
-	 * or removed from the bus list while this code runs.
-	 */
 	if (data->reset_type == BTINTEL_PCIE_IOSF_PRR_PLDR) {
-		btintel_pcie_perform_pldr(data);
-		goto out;
-	}
-
-	if (btintel_pcie_perform_flr(data)) {
-		enable_work(&data->user_dump_req_work);
-		enable_work(&data->coredump_work);
-		enable_work(&data->hwexp_work);
-		enable_work(&data->fwtrigger_work);
-		enable_work(&data->mbox_work);
-		enable_delayed_work(&data->user_dump_work);
-		enable_delayed_work(&data->hw_rfkill_work);
+		err = btintel_pcie_perform_pldr(data);
+		if (err && err != -EAGAIN && err != -EBUSY &&
+		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags))
+			err = btintel_pcie_retry_flr(data);
+	} else {
+		err = btintel_pcie_retry_flr(data);
 	}
+	if (err)
+		btintel_pcie_reset_complete(data);
 
 out:
 	pci_dev_put(pdev);
@@ -5089,10 +5266,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
  *     in-flight one (whose recovery will reinitialize the device
  *     regardless of the dropped trigger's variant).
  *
- * The bit is cleared only by .remove() / re-probe via fresh devm
- * allocation, which is the intended one-shot semantics: a reset
- * tears down and re-probes 'data', so there is no "in-flight"
- * reset to follow up after device_reprobe() succeeds.
+ * A failed reset releases the claim after restoring the workers.
  */
 static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
 				       enum btintel_pcie_reset_type type)
@@ -5106,7 +5280,10 @@ static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
 	data->reset_type = type;
 
 	pci_dev_get(data->pdev);
-	schedule_work(&data->reset_work);
+	if (!queue_work(btintel_pcie_reset_wq, &data->reset_work)) {
+		pci_dev_put(data->pdev);
+		clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	}
 }
 
 static void btintel_pcie_hci_reset(struct hci_dev *hdev)
@@ -5477,9 +5654,18 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 	 * within the reset work itself (PLDR device_reprobe path) to avoid
 	 * deadlock. current_work() returns the work_struct of the caller if
 	 * we are in a workqueue context.
+	 *
+	 * If a queued reset_work is cancelled before it runs, release the
+	 * pci_dev reference that it owned.
 	 */
-	if (current_work() != &data->reset_work)
-		disable_work_sync(&data->reset_work);
+	if (current_work() != &data->reset_work) {
+		/* Tell a running reset_work to stop retrying the device lock
+		 * that remove() holds.
+		 */
+		set_bit(BTINTEL_PCIE_REMOVING, &data->flags);
+		if (disable_work_sync(&data->reset_work))
+			pci_dev_put(pdev);
+	}
 
 	btintel_pcie_mask_hw_rfkill(data);
 	btintel_pcie_synchronize_irqs(data);
@@ -5993,12 +6179,26 @@ static struct pci_driver btintel_pcie_driver = {
 
 static int __init btintel_pcie_init(void)
 {
-	return pci_register_driver(&btintel_pcie_driver);
+	int err;
+
+	btintel_pcie_reset_wq = alloc_workqueue(KBUILD_MODNAME "_reset",
+					       WQ_UNBOUND, 0);
+	if (!btintel_pcie_reset_wq)
+		return -ENOMEM;
+
+	err = pci_register_driver(&btintel_pcie_driver);
+	if (err)
+		destroy_workqueue(btintel_pcie_reset_wq);
+	return err;
 }
 
 static void __exit btintel_pcie_exit(void)
 {
 	pci_unregister_driver(&btintel_pcie_driver);
+	/* A worker that detached its own device during reprobe may still
+	 * be using the recovery list after driver unregistration.
+	 */
+	destroy_workqueue(btintel_pcie_reset_wq);
 	btintel_pcie_free_restart_list();
 }
 
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index f4e804e133b7..f648182006e9 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -186,6 +186,7 @@ enum {
 	BTINTEL_PCIE_SETUP_DONE,
 	BTINTEL_PCIE_MAIL_BOX_INTR,
 	BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING,
+	BTINTEL_PCIE_REMOVING,
 };
 
 enum btintel_pcie_tlv_type {
-- 
2.56.1

