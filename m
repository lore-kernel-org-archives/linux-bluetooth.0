Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436752;
	b=Upa7YjK13kBCAsj8H4stOXNnOaglaRKxem3u+J9CfR51HXSkgVUFH7HP/Ce17u9GlDUQ
	 wOKB4mtdSINDLGB4YvuJCmzGl5qKoVBRzY53s+CDEhHogkZ9x5jwJM5WD5jel9exNIkvn
	 ZD5weG+J6J9yka0LaKn/B1whjmz4LXWftoAgJFSNwkmE36vG7Lmcb9apeczQfElJNAttt
	 5cAq0KQxLOyDLPFPCbL1Jmnm+NvI9agATRVDgMNmySUbdMe7MCGOeDXfKxKn2FbIQ6tMx
	 FuxJYdm6wTDxZii3JcwZ+PvH2o+gUCwd8yQHDghY2j49vuAxWKlZRGALUKW5vh1E4Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rt6G4VZCQwSzAqwVpX/bCp2haUtr78LjFoITsSMtR/o=;
	b=OmehBs25NmABPVXdhGzqlQSoQepwWlTjBs7yZWyEjHv3DCKrf+k4eGJjOKVHGZ/UWDIr
	 mQHDUpeGoC+r+6LwCLcPF0wFN0DepTmfl7HG3l/RAXWATmepZVl2t2SLdn31aohhs5cjO
	 rSdQY2zQcpbkE73aqkPyiu1p+PfwmCDPvylaZHfGJBhdSuexxG3SwZqDMgtj1zvPP16g1
	 ap+bxwkx1orB6YXiUZh3n5vPw4xBK1gLmY3zgIjY/RcFgG2hNMdVN+xw0Nrp9pdukRcjV
	 R2hRpBNZybTRn6UL3enZb+YxPBoAat02gZYqK9qW/DVkghn8H7I643ZKWPb+Oz/20Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVWe5MGh;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ED6606A32C
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53ED6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVWe5MGh
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d88baba78dso710244137.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436750; x=1798041550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Rt6G4VZCQwSzAqwVpX/bCp2haUtr78LjFoITsSMtR/o=;
        b=qVWe5MGhgmV6brG0bCiU4NsDGoy3DIlTA3Qhzriomuov0vyR5XVDCIVDQ4hFZWTWM9
         5EAlWbkEYcUONaYSzHq5V4JAWCJqp+AcTYgb724nk9TiYKfWz9tIn5yWg2eXKMnowBj5
         Rp+9CQs/KD3/a+pxi4kBGkpsCge3c19GJzEddSeeYyTGqXvTZ3I8VVmfhNexjc3zqFlT
         BkgQldbLga/O60ftNJ9volwM4s8xCywhCW6FyIcDWLFjiqELbxb1zQ9HcbJiI4in56OX
         Qgu7HXO7jVQx+43ej+frFx1O/V/e31EBc4x+TKg586WniTjXsOSiOMxFAkInIQcZBLh7
         ADEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436750; x=1798041550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Rt6G4VZCQwSzAqwVpX/bCp2haUtr78LjFoITsSMtR/o=;
        b=zyOf8xv10fbxDtAWN34Qu6Q1JNAhHB5N7nnpBapi8/HDFiBD4hDCvWoIRox0kEZJSd
         Q3BtPgkAGZgQZ77bMBEy+lzfaatNqeZGJpsnX+lCCD2DZuGzF6YKOji4ObZx5vHP9jG7
         o+KDEoviIpDMUNAVpoxvb9Iqp4Dg21+dHK2DG7W9Isrjy+uoMMP83IrWopYOe2ZMzggj
         CRlQ4f3mw5lBkh8zeW1wtpke6Wn5ujTaMMex8RvQlj1jDYepjAE+46oX8TaBMtL5ZQpB
         V7HgeUHBMJgAC/bl2aU23/wcyP1eFZTLLwx8KEDhbsYcmx3zmzCeXf5QvbmjlxPpmL27
         BnrA==
X-Gm-Message-State: AB4q+uFSl2kIUDTd2CO++Ic6wC8kOxFY1F72pfECjraTcQc01DKIskKo
	DqEBOBDVvUCa1asNZXKoeVnFiTI6O6GW7H++GgTt9yFAk9EzetKb+sxwXfiBxwel
X-Gm-Gg: AZFdTZeztGxFbFo8oVfdFKMDwVS+6FTOXaoL+mOoCfLtZjpqp9mKxCZD+sfDm2byrGZ
	y1PBCqLnU1RHAzliPOrTjfIef94ERIcA1gCABAn91oRTS02wKBJ5ImRDjaB4KWiOHQG41V93OFj
	6EJS9vvc988Ygar4pfqn6fMOAoi3y1wwZrA1lOLxFPfskoKXYVx9ZC1DWL09/Lp6H7wEcerbq1N
	SPTMR7voUjIkjYISibpPFTY2OOzcD/FgzxKBXnlRKRp5deHnCxuwxH4TO9yYyYh9q5RMt24Bdgd
	TMtrGaIJA5yYButhBVZzWiIi61W0iH0hTxhrqtxMme3tNolc2bavLT8+94+HBCgswCKBynIHGhe
	Q/j3Wz0tmrIzjDhdgElUUjCEPLG+KzxwcsK9SJyh+Ao+6gOgNkIz6zwOlg+JuaMvDm7Ln6Fjps0
	6H4lg11060gKC79jJkpRprLclbZOcha2wMYrvnU6yULdRpuft04qIEmC5TvQOrXVS9lNb1rLGfL
	epBnoRC3utKArlDh3Gy6g6+0NEtyE3zseDzximdfTEOHvt9m2RwtHOhI61BSaB7FOLQqg2PVpNn
	19M0hapJ8YsaNKCKMfQWFX+Z6LGQsgZkj6ham9PrbUzA2/4cQ0qgmzkVpFFPVQgspHir9MHKxYE
	rpwX9DD5Ff7JTVSDLxSCM2sdpmxZR2Eljv2dcywen4AOyNkrF8Y8M1Iku9pvgqvhMjdt15F+Pzd
	Pp
X-Received: by 2002:a05:6102:14a8:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dbd048c193mr1421437137.30.1797436749668;
        Wed, 16 Dec 2026 07:59:09 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a18a9fe419sm243074241.6.2026.12.16.07.59.08
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:09 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v27 2/4] Bluetooth: btintel_pcie: Fix recovery from a failed reset
Date: Wed, 16 Dec 2026 10:58:56 -0500
Message-ID: <20261216155858.102529-2-luiz.dentz@gmail.com>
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

A failed FLR or PLDR leaves the device with RECOVERY_IN_PROGRESS set, so
no later reset can be requested, and a hardware exception whose delivery
the reset drained is lost with the core halted. Fix the existing reset
paths:

 - drop the pci_dev reference when disable_work_sync() cancels
   reset_work
 - check the result of btintel_pcie_perform_pldr() and undo the reset
   state after a failed FLR or PLDR: release the dump guards, enable the
   works and interrupts, and release the recovery
 - keep a hardware exception pending until a reset reprobes the device,
   and deliver it again once after a failed reset. Hand its error to
   hw_error() directly while the device is down, as the HCI core drops
   the Hardware Error event then, and stand in for an error that the
   exception dump did not deliver, as only the error requests the
   recovery of the halted core
 - fall back to FLR when PLDR fails, such as without _PRR or its _DSM,
   and check for the _DSM before WiFi is unbound
 - give back the recovery attempt of a reset that failed, and restore
   MSI-X only for a running controller, using the configured causes
 - drop a firmware trigger cause latched while a failed reset kept the
   interrupts masked
 - use pci_dev_trylock() in acpi_reset_method() to avoid an ABBA
   deadlock with remove(). Unbind WiFi from there, with the BT device
   unlocked, and retry taking the BT device lock afterwards, so that a
   busy lock does not cost another WiFi unbind and reprobe; stop retrying
   once remove() waits for reset_work
 - check device_is_bound(), under the device lock, after reprobing the
   BT and WiFi devices after both FLR and PLDR; a probe deferred during a
   system sleep transition is not a failure
 - recheck HW rfkill on a running core after a failed reset, which
   drops the rfkill work
 - avoid a duplicate recovery entry, take the list lock with irqsave and
   read the recovery window under it
 - take a recovery attempt from the budget before the reset is
   requested and give it back if it is not queued, and open a new window
   for an attempt after the previous one expired
 - defer a reset queued once suspend has started to the end of resume,
   and abort suspend while a reset is running

Fixes: 256ab9520d15 ("Bluetooth: btintel_pcie: Support Function level reset")
Fixes: 2d00975c841f ("Bluetooth: btintel_pcie: Support Product level reset")
Fixes: 9c36951474d8 ("Bluetooth: btintel_pcie: Refactor FLR to use device_reprobe()")
Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
Changes in v27:
- Allow direct manual dumps on a halted controller. Check for a halted
  core separately before restoring interrupts on suspend failure.
- OpenCode assisted with this change following Sashiko review.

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

 drivers/bluetooth/btintel_pcie.c | 678 ++++++++++++++++++++++++++-----
 drivers/bluetooth/btintel_pcie.h |  10 +
 2 files changed, 586 insertions(+), 102 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 2ed0cf459e1c..69d0af556578 100644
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
@@ -665,6 +668,7 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
+static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
 
 static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 				  struct sk_buff *skb, u32 pkt_type, u16 opcode)
@@ -2986,14 +2990,63 @@ static int btintel_pcie_recv_frame(struct btintel_pcie_data *data,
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
@@ -3008,7 +3061,7 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 	case BTINTEL_CNVI_BLAZARIW:
 		/* only from step B0 onwards */
 		if (INTEL_CNVX_TOP_STEP(data->dmp_hdr.cnvi_top) != 0x01)
-			return;
+			goto exit_on_error;
 		break;
 	case BTINTEL_CNVI_SCP:
 	case BTINTEL_CNVI_SCP2:
@@ -3018,7 +3071,7 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 		break;
 	default:
 		bt_dev_err(data->hdev, "Unsupported cnvi 0x%8.8x", data->dmp_hdr.cnvi_top);
-		return;
+		goto exit_on_error;
 	}
 
 	len = data->dump_info.exception_dump_len;
@@ -3027,7 +3080,7 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 	if (!addr || len < sizeof(__le32) || len > SZ_4K) {
 		bt_dev_err(data->hdev, "Invalid exception address: 0x%8.8x or length: %u",
 			   addr, len);
-		return;
+		goto exit_on_error;
 	}
 
 	/* Ensure size is 4-byte aligned; btintel_pcie_read_device_mem()
@@ -3081,6 +3134,23 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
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
@@ -3100,6 +3170,15 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 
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
@@ -3295,6 +3374,12 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	if (test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return;
 
+	/* Stays set until a reset reprobes the device, so that a failed reset
+	 * delivers the exception again, once, if its error did not get a
+	 * recovery
+	 */
+	set_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags);
+
 	/* Queue companion coredump first so it is appended after hwexp_work
 	 * on the ordered @dump_workqueue (preserves the original
 	 * coredump-then-hwexp ordering).
@@ -3346,6 +3431,9 @@ static void btintel_pcie_hwexp_worker(struct work_struct *work)
 	struct btintel_pcie_data *data = container_of(work,
 					struct btintel_pcie_data, hwexp_work);
 
+	/* Before hdev is published, setup() hands the pending exception over
+	 * to a reset
+	 */
 	if (!data->hdev)
 		return;
 
@@ -3587,7 +3675,8 @@ static void btintel_pcie_hw_rfkill_delay_work(struct work_struct *wk)
 	/* Firmware is not ready for the rfkill handshake before setup
 	 * completes; setup schedules its own state check afterwards.
 	 */
-	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags))
+	if (!test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return;
 
 	/* Intentional: with the fatal error test mode enabled, the post-setup
@@ -3840,22 +3929,28 @@ static struct btintel_pcie_causes_list causes_list[] = {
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
@@ -4461,8 +4556,8 @@ static void btintel_pcie_release_hdev(struct btintel_pcie_data *data)
 static void btintel_pcie_disable_interrupts(struct btintel_pcie_data *data)
 {
 	spin_lock(&data->irq_lock);
-	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK, data->fh_init_mask);
-	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK, data->hw_init_mask);
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_FH_INT_MASK, U32_MAX);
+	btintel_pcie_wr_reg32(data, BTINTEL_PCIE_CSR_MSIX_HW_INT_MASK, U32_MAX);
 	spin_unlock(&data->irq_lock);
 }
 
@@ -4791,19 +4886,20 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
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
@@ -4815,9 +4911,17 @@ btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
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
@@ -4833,32 +4937,127 @@ static void btintel_pcie_free_restart_list(void)
 	}
 }
 
-static void btintel_pcie_inc_recovery_count(struct pci_dev *pdev,
-					    struct device *dev)
+/* Take an attempt from the recovery budget of @rec, or return false if it
+ * is used up. Taking it before the reset is requested keeps a concurrent
+ * requester from seeing the budget before it is updated. An attempt after
+ * the window expired opens a new window.
+ */
+static bool btintel_pcie_take_recovery(struct btintel_pcie_dev_recovery *rec,
+				       time64_t now, int max_retry)
 {
-	struct btintel_pcie_dev_recovery *data;
-	time64_t retry_window;
+	unsigned long flags;
+	bool taken = true;
+
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	if (!rec->count ||
+	    now - rec->last_error >= BTINTEL_PCIE_RESET_WINDOW_SECS) {
+		rec->last_error = now;
+		rec->count = 1;
+	} else if (rec->count < max_retry) {
+		rec->count++;
+	} else {
+		taken = false;
+	}
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
 
-	data = btintel_pcie_get_recovery(pdev, dev);
-	if (!data)
-		return;
+	return taken;
+}
+
+/* Give back an attempt whose reset was not queued */
+static void btintel_pcie_put_recovery(struct btintel_pcie_dev_recovery *rec)
+{
+	unsigned long flags;
 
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
+	spin_lock_irqsave(&btintel_pcie_recovery_lock, flags);
+	if (rec->count)
+		rec->count--;
+	spin_unlock_irqrestore(&btintel_pcie_recovery_lock, flags);
+}
+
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
 	}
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
 }
 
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
 {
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
+{
+	int retries = BTINTEL_PCIE_RESET_BUSY_RETRIES;
+	bool detached = false;
 	union acpi_object *obj, argv4;
 	acpi_handle handle;
 	int ret;
@@ -4888,6 +5087,46 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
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
@@ -4896,29 +5135,38 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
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
@@ -4939,7 +5187,7 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 
 	bus = pdev->bus;
 	if (!bus)
-		return;
+		return -ENODEV;
 
 	list_for_each_entry(tmp, &bus->devices, bus_list) {
 		if (pci_match_id(wifi_device_ids, tmp)) {
@@ -4948,9 +5196,6 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 		}
 	}
 
-	if (wifi)
-		device_release_driver(&wifi->dev);
-
 	/* Wi-Fi is fully unbound before the reset and fully reprobed after
 	 * the normal PCI probe path handles all state setup from scratch.
 	 * BT needs pci_save_state()/pci_restore_state() because the BT driver
@@ -4958,18 +5203,15 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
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
@@ -4992,25 +5234,161 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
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
+/* No reprobe will follow a failed reset; undo the reset state */
+static void btintel_pcie_reset_failed(struct btintel_pcie_data *data)
+{
+	bool redeliver;
+	struct btintel_pcie_dev_recovery *rec;
+
+	/* A failed reset recovered nothing; give back its attempt */
+	rec = btintel_pcie_get_recovery(data->pdev, &data->hdev->dev);
+	if (rec &&
+	    test_and_clear_bit(BTINTEL_PCIE_RESET_BUDGETED, &data->flags))
+		btintel_pcie_put_recovery(rec);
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
+	/* MSI-X runs in a thread. Keep hard IRQs enabled across MMIO. */
+	spin_lock(&data->reset_gate_lock);
+	/* A hardware exception that still needs a recovery: the reset drained
+	 * its delivery, hw_error() dropped its error during the recovery, or
+	 * the reset was its recovery. Deliver it again once, so that a reset
+	 * that keeps failing does not loop; hw_error()'s retry budget applies
+	 * as well, and got back the attempt of the reset that failed. The core
+	 * stays halted for the exception, so no new one is raised once the
+	 * interrupts are enabled below.
+	 */
+	redeliver = test_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags) &&
+		    !test_and_set_bit(BTINTEL_PCIE_HWEXP_REDELIVERED,
+				      &data->flags);
+	/* Claim the coredump while the recovery still keeps a user dump out */
+	if (redeliver)
+		btintel_pcie_queue_coredump(data,
+				BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
+				BTINTEL_PCIE_TP_FW_ASSERT);
+
+	/* Keep TX blocked if the reset wiped the firmware or DMA state. */
+	if (!test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) &&
+	    !btintel_pcie_opfw_ready(data))
+		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
+
+	spin_lock(&data->irq_lock);
+	if (test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) &&
+	    !test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags)) {
+		/* Drop a stale user dump reply before enabling FWTRIG. */
+		btintel_pcie_wr_reg32(data,
+				      BTINTEL_PCIE_CSR_MSIX_HW_INT_CAUSES,
+				      BTINTEL_PCIE_MSIX_HW_INT_CAUSES_FWTRIG);
+		btintel_pcie_config_msix(data);
+
+		/* Recheck a switch transition lost while IRQs were masked. */
+		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
+		btintel_delayed_hw_rfkill(data, true);
+	}
+
+	/* After the hardware, as the dump and TX paths test it without this
+	 * lock, and before the exception is delivered again, as hw_error()
+	 * drops it during a recovery
+	 */
+	clear_bit(BTINTEL_PCIE_RESET_ACTIVE, &data->flags);
+	clear_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
+	spin_unlock(&data->irq_lock);
+	if (redeliver)
+		queue_work(data->dump_workqueue, &data->hwexp_work);
+	spin_unlock(&data->reset_gate_lock);
+}
+
+/* The reset helpers only trylock the device to stay clear of remove(), so
+ * ride out brief PM or probe contention instead of giving up, unless remove()
+ * is the one holding the lock and waiting for this work. On success the
+ * device is reprobed and 'data' is gone, so only the result is used.
+ *
+ * reset_work holds pci_lock_rescan_remove() across the retries, as it does
+ * across the reset itself. They only run under device lock contention and
+ * are capped at BTINTEL_PCIE_RESET_BUSY_RETRIES; dropping the lock between
+ * attempts would let the device go away under the reset.
+ */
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
 
@@ -5043,7 +5421,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	/* Both reset paths follow the same contract: on success they
 	 * destroy 'data' via device_reprobe() (a fresh probe re-INIT_WORKs
 	 * the dump workers with disable count 0), so enable_work() must
-	 * NOT be called on the success path. Only the FLR path can fail
+	 * NOT be called on the success path. Either reset can fail
 	 * with 'data' still alive, in which case we balance the
 	 * disable_work_sync() calls above so a later successful reset is
 	 * not permanently blocked.
@@ -5053,19 +5431,24 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	 * or removed from the bus list while this code runs.
 	 */
 	if (data->reset_type == BTINTEL_PCIE_IOSF_PRR_PLDR) {
-		btintel_pcie_perform_pldr(data);
+		err = btintel_pcie_perform_pldr(data);
+		/* Without a working PLDR an FLR still recovers BT, but not for
+		 * a busy device or during remove()
+		 */
+		if (err && err != -EAGAIN && err != -EBUSY &&
+		    !test_bit(BTINTEL_PCIE_REMOVING, &data->flags)) {
+			bt_dev_warn(data->hdev, "PLDR failed (%d), trying FLR",
+				    err);
+			err = btintel_pcie_retry_flr(data);
+		}
+		if (err)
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
+	err = btintel_pcie_retry_flr(data);
+	if (err)
+		btintel_pcie_reset_failed(data);
 
 out:
 	pci_dev_put(pdev);
@@ -5089,24 +5472,32 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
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
+	if (!queue_work(btintel_pcie_reset_wq, &data->reset_work)) {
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
@@ -5155,12 +5546,13 @@ ATTRIBUTE_GROUPS(btintel_pcie);
 
 static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 {
-	struct btintel_pcie_dev_recovery *rec;
 	struct btintel_pcie_data *dev_data = hci_get_drvdata(hdev);
+	struct btintel_pcie_dev_recovery *rec;
 	struct pci_dev *pdev = dev_data->pdev;
 	enum btintel_pcie_reset_type type;
-	time64_t retry_window;
+	time64_t now;
 
+	/* A failed reset delivers a pending exception again */
 	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &dev_data->flags))
 		return;
 
@@ -5175,20 +5567,18 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 
 	bt_dev_err(hdev, "Encountered exception err:0x%x triggering: %s", code,
 		   type == BTINTEL_PCIE_IOSF_PRR_PLDR ? "PLDR" : "FLR");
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
+
+	now = ktime_get_boottime_seconds();
+	if (!btintel_pcie_take_recovery(rec, now, BTINTEL_PCIE_FLR_MAX_RETRY)) {
+		bt_dev_err(hdev, "Exhausted maximum: %d recovery attempts",
+			   BTINTEL_PCIE_FLR_MAX_RETRY);
 		return;
 	}
-	btintel_pcie_inc_recovery_count(pdev, &hdev->dev);
-	btintel_pcie_request_reset(dev_data, type);
+
+	if (btintel_pcie_request_reset(dev_data, type))
+		set_bit(BTINTEL_PCIE_RESET_BUDGETED, &dev_data->flags);
+	else
+		btintel_pcie_put_recovery(rec);
 }
 
 static bool btintel_pcie_wakeup(struct hci_dev *hdev)
@@ -5340,6 +5730,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	spin_lock_init(&data->ipc_lock);
 	spin_lock_init(&data->dev_mem_lock);
 	mutex_init(&data->mac_access_lock);
+	spin_lock_init(&data->reset_gate_lock);
 	mutex_init(&data->rfkill_doorbell_lock);
 
 	init_waitqueue_head(&data->gp0_wait_q);
@@ -5477,9 +5868,18 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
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
@@ -5544,6 +5944,7 @@ static void btintel_pcie_trigger_fw_dump_collect(struct btintel_pcie_data *data)
 
 static bool btintel_pcie_fw_operational(struct btintel_pcie_data *data)
 {
+	/* A halted core still permits a direct dump without a doorbell. */
 	return test_bit(BTINTEL_PCIE_SETUP_DONE, &data->flags) &&
 	       !test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags);
 }
@@ -5791,6 +6192,49 @@ static void btintel_pcie_yoyo_at_d3_entry(struct btintel_pcie_data *data)
 			    BTINTEL_PCIE_D3_COREDUMP_TIMEOUT_MS);
 }
 
+/* A reset that already touches the device would race the D3 handshake, so
+ * back out of suspend for it. From here on reset_work defers to resume.
+ *
+ * Failing suspend is the lesser evil: a reset only runs after the
+ * controller failed, it is bounded by the reset itself and the device lock
+ * retries, and the PM core or the next suspend attempt retries suspend
+ * shortly after. Suspending instead would put a device into D3 that is
+ * halfway through a reset and that resume cannot recover.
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
+/* Run the reset that suspend deferred, once resume is done with the device */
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
+		if (!queue_work(btintel_pcie_reset_wq, &data->reset_work))
+			pci_dev_put(data->pdev);
+	}
+}
+
 static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -5801,6 +6245,12 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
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
@@ -5829,6 +6279,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	cancel_delayed_work_sync(&data->user_dump_work);
 	flush_work(&data->fwtrigger_work);
 	flush_work(&data->coredump_work);
+	flush_work(&data->hwexp_work);
 
 	if (data->log_mask & BTINTEL_PCIE_LOG_SX)
 		bt_dev_info(data->hdev,
@@ -5842,10 +6293,16 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 	err = btintel_pcie_set_dxstate(data, dxstate);
 
 	if (err) {
-		btintel_pcie_unmask_fwtrig(data);
-		btintel_pcie_unmask_hw_rfkill(data);
-		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
-		btintel_delayed_hw_rfkill(data, true);
+		if (btintel_pcie_fw_operational(data) &&
+		    !test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) &&
+		    btintel_pcie_opfw_ready(data)) {
+			btintel_pcie_unmask_fwtrig(data);
+			btintel_pcie_unmask_hw_rfkill(data);
+			set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK,
+				&data->flags);
+			btintel_delayed_hw_rfkill(data, true);
+		}
+		btintel_pcie_suspend_end(data);
 		bt_dev_err(data->hdev, "Failed to set dxstate:%u (%d)",
 			   dxstate, err);
 		return err;
@@ -5902,6 +6359,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	     pm_suspend_target_state == PM_SUSPEND_MEM)) {
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
+		btintel_pcie_suspend_end(data);
 		return 0;
 	}
 
@@ -5933,6 +6391,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 			btintel_pcie_yoyo_send_hcmds(data,
 						     BTINTEL_PCIE_TP_HOST_D3_END,
 						     false);
+		btintel_pcie_suspend_end(data);
 		return err;
 	}
 
@@ -5952,6 +6411,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 	}
+	btintel_pcie_suspend_end(data);
 	return err;
 }
 
@@ -5993,12 +6453,26 @@ static struct pci_driver btintel_pcie_driver = {
 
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
index f4e804e133b7..25a71eced08e 100644
--- a/drivers/bluetooth/btintel_pcie.h
+++ b/drivers/bluetooth/btintel_pcie.h
@@ -186,6 +186,13 @@ enum {
 	BTINTEL_PCIE_SETUP_DONE,
 	BTINTEL_PCIE_MAIL_BOX_INTR,
 	BTINTEL_PCIE_FATAL_ERR_POST_SETUP_PENDING,
+	BTINTEL_PCIE_REMOVING,
+	BTINTEL_PCIE_HWEXP_PENDING,
+	BTINTEL_PCIE_SUSPENDED,
+	BTINTEL_PCIE_RESET_DEFERRED,
+	BTINTEL_PCIE_RESET_ACTIVE,
+	BTINTEL_PCIE_HWEXP_REDELIVERED,
+	BTINTEL_PCIE_RESET_BUDGETED,
 };
 
 enum btintel_pcie_tlv_type {
@@ -779,6 +786,7 @@ struct btintel_pcie_page_table {
  * @irq_lock: spinlock for MSI-X
  * @hci_rx_lock: spinlock for HCI RX flow
  * @ipc_lock: protects IPC control writes and the rfkill wait state
+ * @reset_gate_lock: orders reset requests against suspend
  * @base_addr: pci base address (from BAR)
  * @msix_entries: array of MSI-X entries
  * @msix_enabled: true if MSI-X is enabled;
@@ -842,6 +850,8 @@ struct btintel_pcie_data {
 	 * with the target accesses done under it. Held across sleeping calls.
 	 */
 	struct mutex	mac_access_lock;
+	/* lock to order reset requests against suspend */
+	spinlock_t	reset_gate_lock;
 
 	void __iomem	*base_addr;
 
-- 
2.56.1

