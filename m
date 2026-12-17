Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545830;
	b=3ZwFUyn3mZWnbzzp954EEn5w3N/CYWUeg2g80LPqqGi0/oPj4MY8+uNUmq+f05XATBI1
	 2e4TDOdZ/XBORWU0RHIiDhJ+5uluDU6FF5VkRD0FHRmJp5sxq6fCDAa0xdFrb6ABlfNK5
	 dU0shqyjovwPQyxJ/9aCrmLAVPPREC2GdE6i/YViSdSJQDceJhB8b7i3favXbw03OLYeC
	 CntNjC11WwO+ubSQB1/RiAtf8O4Wrsq8UGgfIEjRiCesKZonR+BM0NEOIj39+4oZanW4H
	 pMcbxJuNu1X5NIjQXOrzjL6IdzpwoOkrXzdYgqSc56zvQIic1dPwPnlqgJAG6n3bAzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BfI61riLSl9b1wgB3AVKVHadz8K2CAsFCbyMprBCXgc=;
	b=lGKnniNlZjrarZs2BfiVYLZyibz1haXRGf/w4TVliC7dSW6zteK1Ok/r2n/6N4Mdg9N5
	 VjWHok3x/awiDJWQKRHuuu7M7yN3CH/lJzLG3IHUj7Ef831OqXdNy2yOHsDnPpv7RD9lG
	 +OjlFpKeSFGYpFbG7cC8V3t59oKTGGFlRZHiZ+QjxfcSWjY+yJM0QCsId5tsq7d/emng4
	 XXd9POPp5Dr7yj7ygqAt4SIdb9cP1MNbyDH2o4cEND/B5oW5TGKfXiw+dJxrK1nxX2emv
	 UzttXDx9pOFnexJlJteI/snCqS+929GOPJKjGkvmrjjehifTN6yAcdPzDG2/jiod6Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MiBNnmD/";
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D269F606A332
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 22:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D269F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiBNnmD/
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9851592ada1so301427241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545829; x=1798150629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BfI61riLSl9b1wgB3AVKVHadz8K2CAsFCbyMprBCXgc=;
        b=MiBNnmD/Eip2VYgnbLSNil0+QUrZg4IiJsLI6TDewDcJAGTazokvs3BEMJRm0LEvpT
         4x1bz1rbMWG3WG8oZ8g4kWwcdClXrRNb0R2iApDSnwET9nn+TNlCJuVZJbhsuA08SzC6
         lnHdJfsb6GFquSidc1OKjwaQL3VCC47tC/9rxG15lIKIvjibC9ZN3fmJDrEfcNHvM0sJ
         goJwGNObXKFUaHD3VGrER5jfW5i31pl9rYvXz1RB2Stf5MoNu12l0VVc2uS8h6W1zz0U
         NVqE4ch49GLLOQ/1HSp8BadzMEgTNkCpXRWd8GB3eZxfuxIrgKO8u4jIyrlPmzLVg7jF
         Vggw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545829; x=1798150629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BfI61riLSl9b1wgB3AVKVHadz8K2CAsFCbyMprBCXgc=;
        b=lIhQ719r+d5dGVcdtkjiQvNP4VKFf7Rp2bARVRjtFYQRGnX++zMCIeydWiYrj3bfpb
         nBqCquDQ6QtjO/a2IWmFyaxz6XYgOlonG7qInZRJJ2rBXd5DxfQoLJD2tkVmv0oqA8qV
         u7LKOkvyCtjlJe/mcqOLCrszvUm1pqtLfQ9tsg09OFXVhd+UB+bsRqNfcsRWOpTcP2FH
         5cBCPEJqWv07ibxLFF+lFGEhMig4qIwhUAsp9PSUG0INEk99yyyvt12pkLiSV1KZvpgC
         BwKZIhN95m7ThGRaiss/7G2vjPEPANt/kvsK1N1gk1+lyG7m6pzpHLI5ct45z/x6GZuE
         2oCw==
X-Gm-Message-State: AB4q+uEajEZjFXw2KjyZWdxrUjp89FjlqomiedCcEY5KO2izARcpnYpw
	mEehjRMwVIFbzlHgqw6pcE4aU42ls4s0b57GLdU45Irzg58By3uQUtOvYCU/uzX4
X-Gm-Gg: AZFdTZfhnrdBZcSsMMKetDMWMk9H1EWf9G2Cv6TUz1lLfuou4GfYCNXOf7El4IR7aP2
	LDAIKy+6YKsXfUgUDRUmabTeRGisrsTBL2/gL/9xbBhC3E5qiKUYxcQA+79rq0JBMnpzzyKJfXx
	aLcWDh0DJIiFZ+ZnFXtTaEkpyTuEITZ5aYCOypaY9P8Y6A6QiVrHBG+GElzTfoHUK4BtDd+JQNQ
	997VZNvOgi8KU274e5MrkzcYhRbXhvmKSJ+bk9NH6uTgIPcqqQ6EU5BF+cN9pYqkYrByKPjoqDS
	PfpGLDPaRmurWRaOdkihEkFdDi/ks9c4N0sQ8EVUUWs6G6+rFKcXLDrUxF9qybPHXywIhOj7kTW
	fxnqmExXQP+lpZLRrqmlfFIuhj2+ipHXfEBAKhO7o3XN1eMNsiVjQr9r8if80tvFfEuoBXrwku2
	mL7SwVmwl879iQ48xxUt4K4CwQ9ATi1sjh0s+lv9GFiYO2p6rMbyIu0u/tXfHcV4Y3gCxtGmm9h
	ZVExUx2QXvnJ0TNetXL95rMcgbXmo3PiqfDqZDAT6/xN3R6mvB+Ql7oF9xUu7lKIo1sZNwdiNDq
	JwH1yaialht7WRBsD40N3i4CO1ZCjQVBC3uWOda3TeTlb7T+pXaTprgtcfIjLmCb/chWX7RS6wm
	0wiiaRW5C9AQg59c/oI/7gRzlR/TRbmo9QKywkFNgkLalEZFf/x2rxim29U9ncriCNeEYXT3w+b
	e3
X-Received: by 2002:a05:6102:5123:b0:7c3:3890:6076 with SMTP id ada2fe7eead31-7dd6c18acdamr1791343137.6.1797545828626;
        Thu, 17 Dec 2026 14:17:08 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc075fd2bsm3202108137.3.2026.12.17.14.17.07
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:17:08 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v6 2/2] Bluetooth: btintel_pcie: Enable Bluetooth-initiated TOP silent reset
Date: Thu, 17 Dec 2026 17:16:59 -0500
Message-ID: <20261217221659.1192561-3-luiz.dentz@gmail.com>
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

Enable TOP for error 0x13 on PEP controllers from SCP2 onwards except
BZRIW. Keep PLDR for unsupported controllers and FLR for other errors.
Use the existing retry accounting and reset worker.

Defer initiation during system sleep and keep the bootloader handoff
out of D3. A role switch continues the Bluetooth request; handling
unsolicited WiFi requests is separate.

Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v6:
- Keep the Bluetooth error 0x13 trigger and controller selection.
  Defer unsolicited WiFi requests and mailbox replay to separate work.
- Defer TOP initiation across system sleep. Reject sleep preparation
  while reset work owns recovery or a TOP handoff is pending.

Changes in v5:
- Latch WiFi requests during setup and suspend. Upgrade a queued FLR
  in the existing reset worker, without replacing reset admission.
- Discard a preempted TOP handoff even if the follower PLDR fails.
- Allow unrelated notifications during a split GP1 message. Check for
  pending mailbox traffic when restoring GP1.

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

v5: https://lore.kernel.org/linux-bluetooth/20261217204451.1120604-1-luiz.dentz@gmail.com/
v4: https://lore.kernel.org/linux-bluetooth/20261217173421.918633-1-luiz.dentz@gmail.com/
v3: https://lore.kernel.org/linux-bluetooth/20261217161647.753254-1-luiz.dentz@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261217023321.504760-1-luiz.dentz@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261216201026.345685-1-luiz.dentz@gmail.com/

 drivers/bluetooth/btintel_pcie.c | 57 +++++++++++++++++++++++++++++---
 drivers/bluetooth/btintel_pcie.h |  2 ++
 2 files changed, 55 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 05e6e8c0403b..45b8ca55df93 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -5523,7 +5523,17 @@ static void btintel_pcie_queue_reset(struct btintel_pcie_data *data,
 static void btintel_pcie_request_reset(struct btintel_pcie_data *data,
 				       enum btintel_pcie_reset_type type)
 {
-	if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+		return;
+	if (type != BTINTEL_PCIE_TOP_PREPARE) {
+		btintel_pcie_queue_reset(data, type);
+		return;
+	}
+
+	guard(spinlock)(&data->irq_lock);
+	if (data->top.pm != TOP_AWAKE)
+		data->top.pm = TOP_DEFERRED;
+	else
 		btintel_pcie_queue_reset(data, type);
 }
 
@@ -5571,6 +5581,19 @@ static struct attribute *btintel_pcie_attrs[] = {
 
 ATTRIBUTE_GROUPS(btintel_pcie);
 
+static enum btintel_pcie_reset_type
+btintel_top_select(struct btintel_pcie_data *data, u8 code)
+{
+	u8 variant = INTEL_HW_VARIANT(data->dmp_hdr.cnvi_bt);
+
+	if (code != 0x13)
+		return BTINTEL_PCIE_IOSF_PRR_FLR;
+	if (variant >= BTINTEL_HWID_SCP2 && variant != BTINTEL_HWID_BZRIW &&
+	    data->pdev->subsystem_device == BTINTEL_PCIE_SUBSYSTEM_ID_PEP)
+		return BTINTEL_PCIE_TOP_PREPARE;
+	return BTINTEL_PCIE_IOSF_PRR_PLDR;
+}
+
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 {
 	struct btintel_pcie_dev_recovery *rec;
@@ -5588,10 +5611,9 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 	if (!rec)
 		return;
 
-	type = (code == 0x13) ? BTINTEL_PCIE_IOSF_PRR_PLDR
-			      : BTINTEL_PCIE_IOSF_PRR_FLR;
-
+	type = btintel_top_select(dev_data, code);
 	bt_dev_err(hdev, "Encountered exception err:0x%x triggering: %s", code,
+		   type == BTINTEL_PCIE_TOP_PREPARE ? "TOP" :
 		   type == BTINTEL_PCIE_IOSF_PRR_PLDR ? "PLDR" : "FLR");
 	retry_window = ktime_get_boottime_seconds() - rec->last_error;
 
@@ -6405,7 +6427,34 @@ static int btintel_pcie_thaw(struct device *dev)
 	return btintel_pcie_resume_event(dev, PMSG_THAW);
 }
 
+/* Do not enter D3 between the first FLR and the bootloader handoff.
+ * Defer a new TOP request until PM completes, including suspend abort.
+ */
+static int btintel_top_pm_prepare(struct device *dev)
+{
+	struct btintel_pcie_data *data = dev_get_drvdata(dev);
+
+	guard(spinlock)(&data->irq_lock);
+	if (data->top.prepare ||
+	    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
+		return -EBUSY;
+	data->top.pm = TOP_SUSPENDED;
+	return 0;
+}
+
+static void btintel_top_pm_complete(struct device *dev)
+{
+	struct btintel_pcie_data *data = dev_get_drvdata(dev);
+
+	guard(spinlock)(&data->irq_lock);
+	if (data->top.pm == TOP_DEFERRED)
+		btintel_pcie_queue_reset(data, BTINTEL_PCIE_TOP_PREPARE);
+	data->top.pm = TOP_AWAKE;
+}
+
 static const struct dev_pm_ops btintel_pcie_pm_ops = {
+	.prepare = btintel_top_pm_prepare,
+	.complete = btintel_top_pm_complete,
 	.suspend = btintel_pcie_suspend,
 	.resume = btintel_pcie_resume,
 	.freeze = btintel_pcie_freeze,
diff --git a/drivers/bluetooth/btintel_pcie.h b/drivers/bluetooth/btintel_pcie.h
index c3879b80f749..0abd1f785b9d 100644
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
@@ -791,6 +792,7 @@ struct btintel_pcie_top {
 	struct completion reply;
 	unsigned long deadline;
 	enum { TOP_PENDING, TOP_ACK, TOP_SWITCH, TOP_NACK } response;
+	enum { TOP_AWAKE, TOP_SUSPENDED, TOP_DEFERRED } pm;
 	bool prepare;
 	bool waiting;
 	bool fragment;
-- 
2.56.1

