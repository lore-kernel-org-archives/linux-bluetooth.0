Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003246;
	b=p5LjH+mPVv5cBSaJMnDUit/IQWZi8q+z9Dfea5+CpYIkKLpsWsyUGWbdhua47Prw3hSD
	 so6Ejix8KbSRhxFs8CGTRBoRFbzgtpBgEdn2mqBxHvXVlE3sm+zRXXdg8fU8v0Mkfidnh
	 U+ImxIWaHdjugCHOLd9yOoZaGrFve3JLXhYI9gCsJ4SAb0pbfVFpdgUc8pnz9v6wRrAWq
	 c7ISl62ztyf2DI22PHkLxp9TDPgQgH0Hn2OmLhV7YXmQEI7hHLZ8JZSANfzEeXc9zn+9J
	 bmC1/xm5urkJ5jMwaO+CaWeC6WhKjpWpYwY1uMzSK7grOrVOdOB+ecLV82S31g6hezA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CRqXlp8QCn8Q93BKdIlFppiQ9zEJSJ6TIraR0E8h0Vk=;
	b=JeUCzB7Og+t/rhw3eoNYUfS/8zIkLxJ9shezYHYAMId+CfQbysIpCuOEbPl6xWNt03kn
	 AZSfcTJWyVa41AGIkx3IldPI4eCS1TX29c4c4NX/5l6M7kRto0wc71Y7uFDmfZzEAKP7D
	 QOYdK3TmrIT2fTox+PyvpnnkhS2c/GJP/O17IjKFd7TCslXD95mVdLMuvmO2M8AbBQSKv
	 iYkg2K13nwPKU0DBY5BPWTEKf6ZFeRv6MCapB7mzY43hL461m1gzVUvsjo1K4abWUOCEs
	 wUrdFKvJ16Hn5G6BkcSvaYmSaiVqDnk2shm1aNOew1kXpl36ltkhDW8vItsDEEW1X2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvGUwvwB;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27494606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27494606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvGUwvwB
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f04aa0b54fso550158e0c.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003245; x=1797608045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CRqXlp8QCn8Q93BKdIlFppiQ9zEJSJ6TIraR0E8h0Vk=;
        b=JvGUwvwBIp0/ZmDDN24JEJ5NLwHjtG0n9x+rkuyG1VCrMoKHrGIsoj2FsyDkN+tUo4
         O/eFkTWrqSFQwinIM6SGq1E016DT191kv3CcafRPVIG7f9euf76YhSgAy4rjly3bc2Qv
         b4dWWQTq5Q8VnMvH41WJ0A8aJhkaWJyT9aC9NyHSbi8wa1OUujBC/MIWFq1F1l9CvceA
         ND+sFOipRVCsJGEfJYdRpDr7kOHaAuseZ45obWURNLI5M3LUhCAxvP05nHI5WwnM6d+8
         19pz7VuBaA3wgCJ3VIRJVt8UpAgDBG70iFdDQrxAdIRmUyaM5ZIymYGui6uc7be0a0Wj
         hQ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003245; x=1797608045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CRqXlp8QCn8Q93BKdIlFppiQ9zEJSJ6TIraR0E8h0Vk=;
        b=fhKyonBPpQyc/P0UjZ4jVK86nZ3XBTUCExcvtPoLJb/KuAZnaqimGf4FBZCd2ImYKT
         dhGDXkMxGxCwBiquTIDx/1Hd7+OGTqj61nbNckjx6FCSmiiqsE8ZAJKVi3vQhc/4lfBu
         3+WVd6HH7iVPvZB/8KtFyqopiYrOXehnkAaD86mFQcHAqhQv+tX6NUC+gZgQ/HBCVrez
         4/m/ekUMFgNUyGmXLq+PzW5upulWgNFvQyl43fmANuYnu6xEm0Octtwj9LMMiBGM3mbR
         EhXP4LD3RvwK+RNRhlv2mQwI4mqRPAY5zWyp5gmbr99Lzvk9uCeu1Qop0c/+rvblDx/i
         CRyA==
X-Gm-Message-State: AB4q+uHeQsIpVbqkG5h2/XudlV8NjS9ie+BW+u/mJ/stHzvDV7skSTrj
	MzmKRN4GwyWzJsk6EBZcQbf27deR1N6xUSmMFCKCB3qEoUOFFezA2GV/N2/K9n+f
X-Gm-Gg: AZFdTZfp1krlzdiv3PyPxIo/jYZySMI4MjTzkokE/slhcur6I0e+bXXwgMTr+t0syMC
	xuPTAMlTIlDeItgL4ziuwaVpP2wzz93gkAUO8QuTweJVAjb+k74wEiNj82UbgIVAmqwHZdfViQ5
	eOrdXWwnT4PuNPQGq6I/bn/0zFJLRGfHq3YITM6ycqoAANv08Uty0cDjqBMFBEyxf7Vd0RrJyxS
	9IU/FtPAJMLeglfVBi7/LE6AdAv7IUTBaTc+/pZM5mswuLyh4DJGxVWUQOS40fJ2eR/ufMiIv8s
	q/C/9j29HEL+Had4+XrDvQ66/QjPkvqaTi5c6o7xLT2hQAnOGGKepJY7tN6FPePnTq/waD0qVA3
	sFWYUZHsldF91Fd21ELUakvCY6IjYvDrfFGC2fR1On57UkEgGSLaab2uDRHQTSFBypPwcBtciiO
	eC6crkufmHdQ7RXv2zsWmoHZsEWAT2h4rGvzsCXDhdsmx28oImwrBMfHpagklGeyO7BcBq9TmVx
	Heio9L1hrdq8D0AWh1JHLoBfEvV/Pv+C3NEy91OlpqJLVP1rbJNOGpVH41Ub0FpR8bgH6rZ0OvR
	bI9STYNVUF0O19McIv8m3qQPYure/7fx613mcYSvNxlhW7MLnylyrgCSiGHX+o8wJc/eI/X3E/E
	iwYObl/i9a347s1z0rVm2ZLy7Bv0oYlyfnQ1F8qNi+kciV1u0UnLi/Fk=
X-Received: by 2002:a05:6122:330e:b0:5f0:f3c:6467 with SMTP id 71dfb90a1353d-5f067689c55mr2812903e0c.20.1797003244735;
        Fri, 11 Dec 2026 07:34:04 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f06aa3475bsm796177e0c.4.2026.12.11.07.34.03
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:34:04 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v11 1/3] Bluetooth: btintel_pcie: Fix recovery from a failed reset
Date: Fri, 11 Dec 2026 10:33:53 -0500
Message-ID: <20261211153355.4081218-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A failed FLR or PLDR leaves the device with RECOVERY_IN_PROGRESS set, so
no later reset can be requested, and a hardware exception whose delivery
the reset drained is lost with the core halted. Fix the existing reset
paths:

 - drop the pci_dev reference when disable_work_sync() cancels
   reset_work
 - check the result of btintel_pcie_perform_pldr() and undo the reset
   state after a failed FLR or PLDR: release the dump guards, enable the
   works and interrupts, and release the recovery
 - keep a hardware exception pending until hw_error() takes it outside
   of a recovery, and deliver it again after a failed reset
 - use pci_dev_trylock() in acpi_reset_method() to avoid an ABBA
   deadlock with remove(), unbind WiFi under it, and retry a busy device
   lock unless remove() waits for reset_work
 - check device_is_bound(), under the device lock, after reprobing the
   BT device after both FLR and PLDR
 - avoid a duplicate recovery entry, take the list lock with irqsave and
   read the recovery window under it
 - count a recovery attempt only when the reset was queued, and open a
   new window for an attempt after the previous one expired
 - defer a reset queued once suspend has started to resume, and abort
   suspend while a reset is running

Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
---
Changes in v11:
- New patch, split out of "Add TOP silent reset support" so that the
  fixes to the existing FLR and PLDR paths can be reviewed and applied
  on their own.
- Keep a hardware exception pending until hw_error() takes it outside of
  a recovery, so that a failed reset delivers it again instead of
  leaving the core halted. An error from another source that comes in
  before the exception is read leaves it pending.
- Release the recovery, redeliver a drained hardware exception and
  enable the interrupts in one reset_gate_lock section in
  reset_failed().
- Rework the suspend handling: reset_work defers to resume without
  touching the device once suspend has started, and suspend backs out
  with -EBUSY while a reset is running. This replaces the v10 checks in
  the FLR and PLDR paths and the deferred interrupt enable, which left
  the device open to resets and dump workers during D3.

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

 drivers/bluetooth/btintel_pcie.c | 375 +++++++++++++++++++++++++------
 drivers/bluetooth/btintel_pcie.h |   9 +
 2 files changed, 313 insertions(+), 71 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 2ed0cf459e1c..cd362afdd52e 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -102,6 +102,8 @@ struct btintel_pcie_dev_recovery {
 
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_FLR_MAX_RETRY	1
+#define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
+#define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
 
 /* Alive interrupt context */
 enum {
@@ -3095,6 +3097,8 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 		print_hex_dump(KERN_DEBUG, prefix, DUMP_PREFIX_OFFSET, 16, 1,
 			       tlv->val, pkt_len, false);
 
+		/* The exception reaches hw_error() through this event */
+		set_bit(BTINTEL_PCIE_HWEXP_READ, &data->flags);
 		btintel_pcie_recv_frame(data, skb);
 	} while (offset < len);
 
@@ -3302,6 +3306,11 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	btintel_pcie_queue_coredump(data, BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
 				    BTINTEL_PCIE_TP_FW_ASSERT);
 
+	/* Stays set until hw_error() takes the exception outside of a
+	 * recovery, so that reset_failed() delivers it again if a reset drains
+	 * the work or drops the error first
+	 */
+	set_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags);
 	queue_work(data->dump_workqueue, &data->hwexp_work);
 }
 
@@ -3346,8 +3355,10 @@ static void btintel_pcie_hwexp_worker(struct work_struct *work)
 	struct btintel_pcie_data *data = container_of(work,
 					struct btintel_pcie_data, hwexp_work);
 
-	if (!data->hdev)
+	if (!data->hdev) {
+		clear_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags);
 		return;
+	}
 
 	/* Unlike usb products, controller will not send hardware exception
 	 * event on exception. Instead controller writes the hardware event
@@ -4791,19 +4802,20 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
 static struct btintel_pcie_dev_recovery *
 btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 {
+	struct hci_dev *hdev = dev ? to_hci_dev(dev) : NULL;
 	struct btintel_pcie_dev_recovery *tmp, *data = NULL;
 	const char *name = pci_name(pdev);
 	const size_t name_len = strlen(name) + 1;
-	struct hci_dev *hdev = to_hci_dev(dev);
+	unsigned long flags;
 
-	spin_lock(&btintel_pcie_recovery_lock);
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
 	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
 		if (strcmp(tmp->name, name))
 			continue;
 		data = tmp;
 		break;
 	}
-	spin_unlock(&btintel_pcie_recovery_lock);
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 
 	if (data) {
 		bt_dev_dbg(hdev, "Found restart data for BDF: %s", data->name);
@@ -4815,9 +4827,17 @@ btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
 		return NULL;
 
 	strscpy(data->name, name, name_len);
-	spin_lock(&btintel_pcie_recovery_lock);
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	/* Recheck: another caller may have added this BDF meanwhile */
+	list_for_each_entry(tmp, &btintel_pcie_recovery_list, list) {
+		if (strcmp(tmp->name, name))
+			continue;
+		spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
+		kfree(data);
+		return tmp;
+	}
 	list_add_tail(&data->list, &btintel_pcie_recovery_list);
-	spin_unlock(&btintel_pcie_recovery_lock);
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 
 	return data;
 }
@@ -4834,30 +4854,32 @@ static void btintel_pcie_free_restart_list(void)
 }
 
 static void btintel_pcie_inc_recovery_count(struct pci_dev *pdev,
-					    struct device *dev)
+					    struct device *dev, time64_t now)
 {
 	struct btintel_pcie_dev_recovery *data;
-	time64_t retry_window;
+	unsigned long flags;
 
 	data = btintel_pcie_get_recovery(pdev, dev);
 	if (!data)
 		return;
 
-	retry_window = ktime_get_boottime_seconds() - data->last_error;
-	if (data->count == 0) {
-		data->last_error = ktime_get_boottime_seconds();
-		data->count++;
-	} else if (retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
-		   data->count <= BTINTEL_PCIE_FLR_MAX_RETRY) {
+	/* An attempt after the window expired opens a new window, so that
+	 * hw_error() can see it as the previous attempt.
+	 */
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	if (data->count == 0 ||
+	    now - data->last_error >= BTINTEL_PCIE_RESET_WINDOW_SECS) {
+		data->last_error = now;
+		data->count = 1;
+	} else if (data->count <= BTINTEL_PCIE_FLR_MAX_RETRY) {
 		data->count++;
-	} else if (retry_window > BTINTEL_PCIE_RESET_WINDOW_SECS) {
-		data->last_error = 0;
-		data->count = 0;
 	}
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 }
 
 #ifdef CONFIG_ACPI
-static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
+static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
+					  struct pci_dev *wifi)
 {
 	union acpi_object *obj, argv4;
 	acpi_handle handle;
@@ -4888,6 +4910,31 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
 		return -ENODEV;
 	}
 
+	/* Unbind may hold the device lock while waiting for reset_work. */
+	if (!pci_dev_trylock(data->pdev))
+		return -EAGAIN;
+
+	if (wifi) {
+		int i = 0;
+
+		pci_dev_unlock(data->pdev);
+		device_release_driver(&wifi->dev);
+		/* Brief PM contention should not cost another WiFi unbind and
+		 * reprobe cycle on every retry of the caller, so a failure
+		 * here is not reported as busy.
+		 */
+		while (!pci_dev_trylock(data->pdev)) {
+			if (test_bit(BTINTEL_PCIE_REMOVING, &data->flags) ||
+			    i++ >= BTINTEL_PCIE_RESET_BUSY_RETRIES) {
+				if (device_reprobe(&wifi->dev))
+					BT_ERR("WiFi reprobe failed for BDF:%s",
+					       pci_name(wifi));
+				return -EBUSY;
+			}
+			msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
+		}
+	}
+
 	argv4.buffer.type = ACPI_TYPE_BUFFER;
 	argv4.buffer.length = sizeof(mode);
 	argv4.buffer.pointer = (void *)&mode;
@@ -4896,29 +4943,57 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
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
+	if (wifi && device_reprobe(&wifi->dev))
+		BT_ERR("WiFi reprobe failed for BDF:%s", pci_name(wifi));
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
+/* A failed probe leaves the device unbound without necessarily making
+ * device_reprobe() fail, so check the binding as well. device_is_bound()
+ * needs the device lock, which device_reprobe() has already released.
+ */
+static int btintel_pcie_reprobe(struct pci_dev *pdev)
+{
+	bool bound;
+	int err;
+
+	err = device_reprobe(&pdev->dev);
+	if (!err) {
+		device_lock(&pdev->dev);
+		bound = device_is_bound(&pdev->dev);
+		device_unlock(&pdev->dev);
+		if (!bound)
+			err = -ENODEV;
+	}
+
+	if (err)
+		BT_ERR("BT reprobe failed for BDF:%s (%d)", pci_name(pdev), err);
+
+	return err;
+}
+
+static int btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 {
 	struct pci_dev *pdev = data->pdev;
 	struct pci_dev *wifi = NULL;
@@ -4939,7 +5014,7 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 
 	bus = pdev->bus;
 	if (!bus)
-		return;
+		return -ENODEV;
 
 	list_for_each_entry(tmp, &bus->devices, bus_list) {
 		if (pci_match_id(wifi_device_ids, tmp)) {
@@ -4948,9 +5023,6 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 		}
 	}
 
-	if (wifi)
-		device_release_driver(&wifi->dev);
-
 	/* Wi-Fi is fully unbound before the reset and fully reprobed after
 	 * the normal PCI probe path handles all state setup from scratch.
 	 * BT needs pci_save_state()/pci_restore_state() because the BT driver
@@ -4958,18 +5030,15 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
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
+		btintel_pcie_reprobe(pdev);
+
+	return ret;
 }
 
 /*
@@ -4992,25 +5061,107 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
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
+	btintel_pcie_reprobe(pdev);
 
 	return 0;
 }
 
+/* No reprobe will follow a failed reset; undo the reset state */
+static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
+{
+	unsigned long flags;
+
+	/* reset_work() cancelled the dump workers that had not started, and
+	 * their guards are released only by the worker. Nothing runs them
+	 * yet, and a requester that fails to queue releases its own guard, so
+	 * drop them before the works are enabled.
+	 */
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
+	/* Interrupts are still disabled, so nothing can claim a recovery or
+	 * raise a hardware exception until the state below is settled, and
+	 * settling it in one critical section of the lock that suspend takes
+	 * keeps it from running in between.
+	 */
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	clear_bit(BTINTEL_PCIE_RESET_ACTIVE, &data->flags);
+
+	/* A hardware exception whose delivery the reset drained. A new one can
+	 * only be raised once the interrupts are enabled below, and the core
+	 * stays halted for it, so it is not delivered twice.
+	 */
+	if (test_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags)) {
+		/* Its error is taken when it is read again */
+		clear_bit(BTINTEL_PCIE_HWEXP_READ, &data->flags);
+		btintel_pcie_queue_coredump(data,
+					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
+					    BTINTEL_PCIE_TP_FW_ASSERT);
+		queue_work(data->dump_workqueue, &data->hwexp_work);
+	}
+
+	btintel_pcie_enable_interrupts(data);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+}
+
+/* The reset helpers only trylock the device to stay clear of remove(), so
+ * ride out brief PM or probe contention instead of giving up, unless remove()
+ * is the one holding the lock and waiting for this work. On success the
+ * device is reprobed and 'data' is gone, so only the result is used.
+ */
+static int btintel_pcie_reset_retry_busy(struct btintel_pcie_data *data,
+					 int (*reset)(struct btintel_pcie_data *))
+{
+	int err, i = 0;
+
+	while ((err = reset(data)) == -EAGAIN &&
+	       !test_bit(BTINTEL_PCIE_REMOVING, &data->flags) &&
+	       i++ < BTINTEL_PCIE_RESET_BUSY_RETRIES)
+		msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
+
+	return err;
+}
+
 static void btintel_pcie_reset_work(struct work_struct *wk)
 {
 	struct btintel_pcie_data *data =
 		container_of(wk, struct btintel_pcie_data, reset_work);
 	struct pci_dev *pdev = data->pdev;
+	unsigned long flags;
+	int err;
+
+	/* Leave the device alone once suspend has started; resume runs this
+	 * work again with the recovery still claimed. Otherwise suspend sees
+	 * the reset active and backs out, so that no reset runs while the
+	 * device enters or is in D3.
+	 */
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (test_bit(BTINTEL_PCIE_SUSPENDED, &data->flags)) {
+		set_bit(BTINTEL_PCIE_RESET_DEFERRED, &data->flags);
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		pci_dev_put(pdev);
+		return;
+	}
+	set_bit(BTINTEL_PCIE_RESET_ACTIVE, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
 
 	pci_lock_rescan_remove();
 
@@ -5043,7 +5194,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	/* Both reset paths follow the same contract: on success they
 	 * destroy 'data' via device_reprobe() (a fresh probe re-INIT_WORKs
 	 * the dump workers with disable count 0), so enable_work() must
-	 * NOT be called on the success path. Only the FLR path can fail
+	 * NOT be called on the success path. Either reset can fail
 	 * with 'data' still alive, in which case we balance the
 	 * disable_work_sync() calls above so a later successful reset is
 	 * not permanently blocked.
@@ -5053,19 +5204,14 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	 * or removed from the bus list while this code runs.
 	 */
 	if (data->reset_type == BTINTEL_PCIE_IOSF_PRR_PLDR) {
-		btintel_pcie_perform_pldr(data);
+		if (btintel_pcie_reset_retry_busy(data, btintel_pcie_perform_pldr))
+			btintel_pcie_reset_failed(data);
 		goto out;
 	}
 
-	if (btintel_pcie_perform_flr(data)) {
-		enable_work(&data->user_dump_req_work);
-		enable_work(&data->coredump_work);
-		enable_work(&data->hwexp_work);
-		enable_work(&data->fwtrigger_work);
-		enable_work(&data->mbox_work);
-		enable_delayed_work(&data->user_dump_work);
-		enable_delayed_work(&data->hw_rfkill_work);
-	}
+	err = btintel_pcie_reset_retry_busy(data, btintel_pcie_perform_flr);
+	if (err)
+		btintel_pcie_reset_failed(data);
 
 out:
 	pci_dev_put(pdev);
@@ -5089,24 +5235,32 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
  *     in-flight one (whose recovery will reinitialize the device
  *     regardless of the dropped trigger's variant).
  *
- * The bit is cleared only by .remove() / re-probe via fresh devm
- * allocation, which is the intended one-shot semantics: a reset
- * tears down and re-probes 'data', so there is no "in-flight"
- * reset to follow up after device_reprobe() succeeds.
+ * Successful resets tear down and re-probe 'data'. On failure,
+ * reset_failed() releases the bit after restoring the recovery state.
  */
-static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
+static bool btintel_pcie_request_reset(struct btintel_pcie_data *data,
 				       enum btintel_pcie_reset_type type)
 {
+	unsigned long flags;
+
 	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
-		return;
+		return false;
 
 	if (test_and_set_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
-		return;
+		return false;
 
 	data->reset_type = type;
 
 	pci_dev_get(data->pdev);
-	schedule_work(&data->reset_work);
+	if (!schedule_work(&data->reset_work)) {
+		pci_dev_put(data->pdev);
+		spin_lock_irqsave(&data->reset_gate_lock, flags);
+		clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+		spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+		return false;
+	}
+
+	return true;
 }
 
 static void btintel_pcie_hci_reset(struct hci_dev *hdev)
@@ -5155,14 +5309,28 @@ ATTRIBUTE_GROUPS(btintel_pcie);
 
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 {
-	struct btintel_pcie_dev_recovery *rec;
 	struct btintel_pcie_data *dev_data = hci_get_drvdata(hdev);
+	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = dev_data->pdev;
 	enum btintel_pcie_reset_type type;
-	time64_t retry_window;
+	time64_t now, last_error, retry_window;
+	unsigned long flags;
+	int count;
 
-	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &dev_data->flags))
+	/* Leave a hardware exception that a recovery in flight drops to
+	 * reset_failed(), which tests it under the same lock.
+	 */
+	spin_lock_irqsave(&dev_data->reset_gate_lock, flags);
+	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &dev_data->flags)) {
+		spin_unlock_irqrestore(&dev_data->reset_gate_lock, flags);
 		return;
+	}
+	/* An error from another source can come in before the exception is
+	 * read; that one does not take the exception.
+	 */
+	if (test_and_clear_bit(BTINTEL_PCIE_HWEXP_READ, &dev_data->flags))
+		clear_bit(BTINTEL_PCIE_HWEXP_PENDING, &dev_data->flags);
+	spin_unlock_irqrestore(&dev_data->reset_gate_lock, flags);
 
 	btintel_pcie_dump_debug_registers(hdev);
 
@@ -5175,20 +5343,29 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 
 	bt_dev_err(hdev, "Encountered exception err:0x%x triggering: %s", code,
 		   type == BTINTEL_PCIE_IOSF_PRR_PLDR ? "PLDR" : "FLR");
-	retry_window = ktime_get_boottime_seconds() - rec->last_error;
+
+	/* Share the timestamp with inc_recovery_count() so both agree on the
+	 * window.
+	 */
+	now = ktime_get_boottime_seconds();
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	last_error = rec->last_error;
+	count = rec->count;
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
+	retry_window = now - last_error;
 
 	if (retry_window < BTINTEL_PCIE_RESET_WINDOW_SECS &&
-	    rec->count >= BTINTEL_PCIE_FLR_MAX_RETRY) {
+	    count >= BTINTEL_PCIE_FLR_MAX_RETRY) {
 		bt_dev_err(hdev, "Exhausted maximum: %d recovery attempts: %d",
-			   BTINTEL_PCIE_FLR_MAX_RETRY, rec->count);
+			   BTINTEL_PCIE_FLR_MAX_RETRY, count);
 		bt_dev_dbg(hdev, "Boot time: %lld seconds",
 			   ktime_get_boottime_seconds());
-		bt_dev_dbg(hdev, "last error at: %lld seconds",
-			   rec->last_error);
+		bt_dev_dbg(hdev, "last error at: %lld seconds", last_error);
 		return;
 	}
-	btintel_pcie_inc_recovery_count(pdev, &hdev->dev);
-	btintel_pcie_request_reset(dev_data, type);
+
+	if (btintel_pcie_request_reset(dev_data, type))
+		btintel_pcie_inc_recovery_count(pdev, &hdev->dev, now);
 }
 
 static bool btintel_pcie_wakeup(struct hci_dev *hdev)
@@ -5340,6 +5517,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	spin_lock_init(&data->ipc_lock);
 	spin_lock_init(&data->dev_mem_lock);
 	mutex_init(&data->mac_access_lock);
+	spin_lock_init(&data->reset_gate_lock);
 	mutex_init(&data->rfkill_doorbell_lock);
 
 	init_waitqueue_head(&data->gp0_wait_q);
@@ -5477,9 +5655,18 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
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
@@ -5791,6 +5978,43 @@ static void btintel_pcie_yoyo_at_d3_entry(struct btintel_pcie_data *data)
 			    BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS);
 }
 
+/* A reset that already touches the device would race the D3 handshake, so
+ * back out of suspend for it. From here on reset_work defers to resume.
+ */
+static int btintel_pcie_suspend_begin(struct btintel_pcie_data *data)
+{
+	unsigned long flags;
+	int err = 0;
+
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	if (test_bit(BTINTEL_PCIE_RESET_ACTIVE, &data->flags))
+		err = -EBUSY;
+	else
+		set_bit(BTINTEL_PCIE_SUSPENDED, &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	return err;
+}
+
+/* Run the reset that suspend deferred, once the device is out of D3 */
+static void btintel_pcie_suspend_end(struct btintel_pcie_data *data)
+{
+	unsigned long flags;
+	bool deferred;
+
+	spin_lock_irqsave(&data->reset_gate_lock, flags);
+	clear_bit(BTINTEL_PCIE_SUSPENDED, &data->flags);
+	deferred = test_and_clear_bit(BTINTEL_PCIE_RESET_DEFERRED,
+				      &data->flags);
+	spin_unlock_irqrestore(&data->reset_gate_lock, flags);
+
+	if (deferred) {
+		pci_dev_get(data->pdev);
+		if (!schedule_work(&data->reset_work))
+			pci_dev_put(data->pdev);
+	}
+}
+
 static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -5801,6 +6025,12 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
 	data = pci_get_drvdata(pdev);
 
+	err = btintel_pcie_suspend_begin(data);
+	if (err) {
+		bt_dev_info(data->hdev, "Reset in progress, suspend aborted");
+		return err;
+	}
+
 	/* S0ix (s2idle) uses D3_HOT; S3, freeze and hibernate use D3_COLD. */
 	if (mesg.event == PM_EVENT_SUSPEND &&
 	    pm_suspend_target_state == PM_SUSPEND_TO_IDLE)
@@ -5846,6 +6076,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 		btintel_pcie_unmask_hw_rfkill(data);
 		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
 		btintel_delayed_hw_rfkill(data, true);
+		btintel_pcie_suspend_end(data);
 		bt_dev_err(data->hdev, "Failed to set dxstate:%u (%d)",
 			   dxstate, err);
 		return err;
@@ -5901,6 +6132,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	    (mesg.event == PM_EVENT_RESUME &&
 	     pm_suspend_target_state == PM_SUSPEND_MEM)) {
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+		btintel_pcie_suspend_end(data);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 		return 0;
 	}
@@ -5912,6 +6144,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	 * a later recovery does not leave it masked.
 	 */
 	btintel_pcie_unmask_fwtrig(data);
+	btintel_pcie_suspend_end(data);
 
 	if (err) {
 		bt_dev_err(data->hdev, "Failed to set D0 state (%d)", err);
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index f4e804e133b7..76d9bcf7b59c 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -186,6 +186,12 @@ enum {
 	BTINTEL_PCIE_SETUP_DONE,
 	BTINTEL_PCIE_MAIL_BOX_INTR,
 	BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING,
+	BTINTEL_PCIE_REMOVING,
+	BTINTEL_PCIE_HWEXP_PENDING,
+	BTINTEL_PCIE_SUSPENDED,
+	BTINTEL_PCIE_RESET_DEFERRED,
+	BTINTEL_PCIE_RESET_ACTIVE,
+	BTINTEL_PCIE_HWEXP_READ,
 };
 
 enum btintel_pcie_tlv_type {
@@ -779,6 +785,7 @@ struct btintel_pcie_page_table {
  * @irq_lock: spinlock for MSI-X
  * @hci_rx_lock: spinlock for HCI RX flow
  * @ipc_lock: protects IPC control writes and the rfkill wait state
+ * @reset_gate_lock: orders reset requests against suspend
  * @base_addr: pci base address (from BAR)
  * @msix_entries: array of MSI-X entries
  * @msix_enabled: true if MSI-X is enabled;
@@ -842,6 +849,8 @@ struct btintel_pcie_data {
 	 * with the target accesses done under it. Held across sleeping calls.
 	 */
 	struct mutex	mac_access_lock;
+	/* lock to order reset requests against suspend */
+	spinlock_t	reset_gate_lock;
 
 	void __iomem	*base_addr;
 
-- 
2.56.1

