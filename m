Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020570;
	b=Nq+76EY0fUKRCnBrOPO0YbdjOFx5eoHEnD6tyiqRDaqv/6IGVW8REU1GjGQjy3IeJXs7
	 kE2bg08Nl7ED+gS3Me7qnwturKuXRkSIAu1y53OILMO0QK9zyROpoA12wpBZQNNfi+Ifz
	 FXI48KdGWKfjL+61Qxrja7sinMBLQiEMRfuTMKrRrvOec7x6L/a3SvUhaecNot2CqHgUV
	 rUR+ISCs+e+8lXgjTMyRtf9zuEEGnfBbserzYJxK9fk4si+XMdjGgJ6JTb7ycGfbbeVH6
	 /6l7/vhRfiYGX2ajJ4+B810gweLXuRCgDQFFVjtU9OcnTQsgUkrsGRpMnFKSkcM7kbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZxXzdfeK7wVWOAY/PGXNxblBJwT9S6mYQqN5abP6OD8=;
	b=WJmFY8tcB9B0vMslORlfY2EhvJq/jFlA5tbOZgpIQpOzzXsk9ZnnaI0uzDcTwctRZXu0
	 NWOiTZ5YfJjXEmP70ymIH2qsY4UexFAe/IIfZjFm+d5f+pijRFBLHIK8ZexDMzfEmy8R1
	 bBeWSbISlnb+9DPu/s613ryMxuGNk9CTl7ALlo3oGtesUiWNUiH28iqSeW0oYSih0iGJz
	 yQHCNmBegWrzuL1pQo7Enz596B0r7CxFxOfHKq5hxpMgFnWqSn8TmV2ebduEh3q47Wz+m
	 E+hygcmR5wCNX+TPfEbhW/Ry9yg6TM28gxCwQclImAsD6wQAIEhBBekoi/dzb2ubfFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNNKG8Me;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83141606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83141606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNNKG8Me
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso801479137.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 12:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020568; x=1797625368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxXzdfeK7wVWOAY/PGXNxblBJwT9S6mYQqN5abP6OD8=;
        b=rNNKG8MemaN7OQ7f8V7Sug6BAX9tlEJc0w2SDPXDrQEgwqAHVbogwq5zVQo2fabLH7
         wA2q3audsgQqvqRJpZhbiDoJEKDAmnduwVSRfLWvKbwnbqyVVA3RRRZe4PWKPGFsNRvB
         VdWjIaBr5PNvsjmdd1hzISajGJNeut8ARQ9woRGl6LTnHsu0l/Ob9MtIyV0twq/+wCwe
         dp8hSxlfYHdxq1ocXk4DRZPlsM1HtfrThAEWiXvnKygXZJxAl9mh6Qs1dUT6EL8RPugy
         3DfMIvy8j4dw7M0QOrh5KWQHnXtmi4nLdEM8CrF4wWGml3+eTwUwUvM34ZOzo8jJef/V
         VDCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020568; x=1797625368;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZxXzdfeK7wVWOAY/PGXNxblBJwT9S6mYQqN5abP6OD8=;
        b=O6/PdxG1dT10FGcHUVhqROp//j/UZXIhk+LWpQjIh+kdUyQm6MIzSmUkEHJJq0C9CO
         oLi4RRSk4gRDGU9DDTE5trzLQOMof2EOEae8s6SbPCSjileYnjfQ9B+x3UkuYRWJui19
         NL4+w5iHKuDdfoR6CJ/G7tRqiL540ulW1Kosar5FzfIBWMu3HcNFOUxZHglplekrJQQp
         CviZpzsSQtcCgwYZJ4gRHXDPWFuKgFi2fmwXaHvGAdlR9gYn6SEj1/6+ohqCsd6T5x3B
         r2A7X4ovd0XJLGzg3bOUepyvoMWxlx/E1+6M5UVxGDCXE8Nv8hTHB+KC4mPceNc0S6Vc
         OEeg==
X-Gm-Message-State: AB4q+uHoI44VXIRi/usOcsQ7fEdeiBwnX19f3WFxE90qMbA3KqKpBnY4
	WKiOFKjccTJWKt0u0gLxMNRU5yzkO+1e9yQOaPaVguHJ+A0KAmuyAKunmUvHe+w7
X-Gm-Gg: AZFdTZcdd84E8kSNLr0WElOPPjf9UwYtG6aIZar0WtJORJAoRNg71ViCu+1qQBksVI1
	GRq2FLqMbPh/NCjHB9N8bdJGs5iZTL9se0FzRg3dQdYybuLd/Ly4GDn6HlMv+Sz1XNGqBFGnzGH
	wJ84Tl6zdiPjYv+WxmuUvJQR7HNoVa/9vaURbZflYDjijUPFfMxlLfCzrMh+t/wCgMSdJMR50ZD
	A3xfMq3x/SxqVVI1HQqJ98ZL10ij219xIXQeo7EBwi/QFEip/RTNeS6H3cvX9R0Jdu1cRH/pWzK
	vBdQr2ZxmJswU9/ZAZF1qeaVtXkwfWhs/eXHq14HBH04MCz0FKVBsR+NuPzfIW4hLtUSgQpFxes
	ipj5sknlOyHFrRyK98Cbg6/rc+5GrXx+wx3HFkTRqTnskU7JYIGQU+/vudh+mSqCJOFVO2naTHi
	bv5TbNIIMM8WhUKHPYeU/5nxWvpd4mBQxwLJ5o0TrYysbG46rMF7vR0D3JX+902REIbyPKYeaUt
	xCsN+3eIUTX10//y7GUtVoEO+EUx1cX851E41fJdDaapKZfWumAYCsckKj7xIYgyTGWbGFpGUR7
	2BjXZC/L2fsoi4oTY8mQuL4zqs4m2mZSLVXqnKMDUIktnrBKLLA98Mns1fDfIn410vJi1uv4R5E
	0miRjRC+eToi8xw7eVpUBhlgQd52bLSmxBEZVOFcntSibZ9SxzsCfXW8=
X-Received: by 2002:a05:6102:290a:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db732e28fdmr3355300137.23.1797020567895;
        Fri, 11 Dec 2026 12:22:47 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm1300592241.7.2026.12.11.12.22.47
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:22:47 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v13 1/3] Bluetooth: btintel_pcie: Fix recovery from a failed reset
Date: Fri, 11 Dec 2026 15:22:36 -0500
Message-ID: <20261211202238.46312-1-luiz.dentz@gmail.com>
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
 - keep a hardware exception pending until a reset reprobes the device,
   and deliver it again after a failed reset unless its event is still
   on its way to hw_error(). Stand in for an error that the exception
   dump did not deliver, as only the error requests the recovery of the
   halted core, and call hw_error() directly while the HCI core, which
   drops the event with the device down, would not
 - use pci_dev_trylock() in acpi_reset_method() to avoid an ABBA
   deadlock with remove(). Unbind WiFi from there, with the BT device
   unlocked, and retry taking the BT device lock afterwards, so that a
   busy lock does not cost another WiFi unbind and reprobe; stop retrying
   once remove() waits for reset_work
 - check device_is_bound(), under the device lock, after reprobing the
   BT and WiFi devices after both FLR and PLDR; a probe deferred during a
   system sleep transition is not a failure
 - check the HW rfkill state again after a failed reset, as the reset
   drops the rfkill work
 - avoid a duplicate recovery entry, take the list lock with irqsave and
   read the recovery window under it
 - count a recovery attempt only when the reset was queued, and open a
   new window for an attempt after the previous one expired
 - defer a reset queued once suspend has started to the end of resume,
   and abort suspend while a reset is running

Fixes: 256ab9520d15 ("Bluetooth: btintel_pcie: Support Function level reset")
Fixes: 2d00975c841f ("Bluetooth: btintel_pcie: Support Product level reset")
Fixes: 9c36951474d8 ("Bluetooth: btintel_pcie: Refactor FLR to use device_reprobe()")
Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
---
Changes in v13:
- Call hw_error() directly for the error of a hardware exception while
  the HCI device is down, as the HCI core drops the event then, so a
  failed recovery does not leave the core halted. A user channel gets
  the event and owns the recovery.
- Count the exception dump's Hardware Error event only with its error
  code present, and pass on the dump's other events unchanged.
- Set HWEXP_PENDING right with the halt, and keep it when the exception
  comes before hdev is published.
- Queue the HW rfkill check of a failed reset before suspend can start.
- Reprobe WiFi with the same deferred probe and binding checks as BT.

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

 drivers/bluetooth/btintel_pcie.c | 474 ++++++++++++++++++++++++++-----
 drivers/bluetooth/btintel_pcie.h |   9 +
 2 files changed, 409 insertions(+), 74 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 2ed0cf459e1c..fa7ba70b2865 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -102,6 +102,8 @@ struct btintel_pcie_dev_recovery {
 
 #define BTINTEL_PCIE_RESET_WINDOW_SECS		5
 #define BTINTEL_PCIE_FLR_MAX_RETRY	1
+#define BTINTEL_PCIE_RESET_BUSY_RETRIES	25
+#define BTINTEL_PCIE_RESET_BUSY_DELAY_MS	20
 
 /* Alive interrupt context */
 enum {
@@ -665,6 +667,7 @@ static inline void btintel_pcie_dump_debug_registers(struct hci_dev *hdev)
 
 static inline bool btintel_pcie_in_d3(struct btintel_pcie_data *data);
 static void btintel_pcie_user_dump_req_worker(struct work_struct *work);
+static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code);
 
 static int btintel_pcie_send_sync(struct btintel_pcie_data *data,
 				  struct sk_buff *skb, u32 pkt_type, u16 opcode)
@@ -2986,14 +2989,62 @@ static int btintel_pcie_recv_frame(struct btintel_pcie_data *data,
 	return ret;
 }
 
+/* Hand the error of a hardware exception to hw_error(). The HCI core runs
+ * its error recovery from the Hardware Error event only while the device is
+ * up or initializing; it drops the event otherwise, as after a recovery
+ * that left the device down, so call hw_error() directly then. With a user
+ * channel the event goes to its owner, which also owns the recovery.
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
+		if (!skb)
+			goto direct;
+
+		hdr = skb_put(skb, sizeof(*hdr));
+		hdr->evt = HCI_EV_HARDWARE_ERROR;
+		hdr->plen = sizeof(*evt);
+		evt = skb_put(skb, sizeof(*evt));
+		evt->code = code;
+		hci_skb_pkt_type(skb) = HCI_EVENT_PKT;
+
+		/* hw_error() takes the event; a failed reset delivers the
+		 * exception again only once it did
+		 */
+		if (!user)
+			set_bit(BTINTEL_PCIE_HWEXP_READ, &data->flags);
+		if (!hci_recv_frame(hdev, skb) || user)
+			return;
+		clear_bit(BTINTEL_PCIE_HWEXP_READ, &data->flags);
+	}
+
+direct:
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
@@ -3008,7 +3059,7 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 	case BTINTEL_CNVI_BLAZARIW:
 		/* only from step B0 onwards */
 		if (INTEL_CNVX_TOP_STEP(data->dmp_hdr.cnvi_top) != 0x01)
-			return;
+			goto exit_on_error;
 		break;
 	case BTINTEL_CNVI_SCP:
 	case BTINTEL_CNVI_SCP2:
@@ -3018,7 +3069,7 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 		break;
 	default:
 		bt_dev_err(data->hdev, "Unsupported cnvi 0x%8.8x", data->dmp_hdr.cnvi_top);
-		return;
+		goto exit_on_error;
 	}
 
 	len = data->dump_info.exception_dump_len;
@@ -3027,7 +3078,7 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 	if (!addr || len < sizeof(__le32) || len > SZ_4K) {
 		bt_dev_err(data->hdev, "Invalid exception address: 0x%8.8x or length: %u",
 			   addr, len);
-		return;
+		goto exit_on_error;
 	}
 
 	/* Ensure size is 4-byte aligned; btintel_pcie_read_device_mem()
@@ -3095,11 +3146,35 @@ static void btintel_pcie_read_hwexp(struct btintel_pcie_data *data)
 		print_hex_dump(KERN_DEBUG, prefix, DUMP_PREFIX_OFFSET, 16, 1,
 			       tlv->val, pkt_len, false);
 
+		/* The exception's own error takes the path of
+		 * deliver_hw_error(); the dump can carry other events as well.
+		 */
+		hw_err = pkt_len >= HCI_EVENT_HDR_SIZE +
+				    sizeof(struct hci_ev_hardware_error) &&
+			 tlv->val[0] == HCI_EV_HARDWARE_ERROR &&
+			 tlv->val[1] >= sizeof(struct hci_ev_hardware_error);
+		if (hw_err && !delivered) {
+			kfree_skb(skb);
+			btintel_pcie_deliver_hw_error(data,
+						      tlv->val[HCI_EVENT_HDR_SIZE]);
+			delivered = true;
+			continue;
+		}
+
 		btintel_pcie_recv_frame(data, skb);
 	} while (offset < len);
 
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
@@ -3295,6 +3370,12 @@ static void btintel_pcie_msix_hw_exp_handler(struct btintel_pcie_data *data)
 	if (test_and_set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags))
 		return;
 
+	/* Stays set until a reset reprobes the device, so that a failed reset
+	 * delivers the exception again if its error did not reach hw_error()
+	 * or was dropped there; hw_error()'s retry budget bounds that
+	 */
+	set_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags);
+
 	/* Queue companion coredump first so it is appended after hwexp_work
 	 * on the ordered @dump_workqueue (preserves the original
 	 * coredump-then-hwexp ordering).
@@ -3346,6 +3427,9 @@ static void btintel_pcie_hwexp_worker(struct work_struct *work)
 	struct btintel_pcie_data *data = container_of(work,
 					struct btintel_pcie_data, hwexp_work);
 
+	/* Before hdev is published, setup() hands the pending exception over
+	 * to a reset
+	 */
 	if (!data->hdev)
 		return;
 
@@ -4791,19 +4875,20 @@ static int btintel_pcie_setup(struct hci_dev *hdev)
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
@@ -4815,9 +4900,17 @@ btintel_pcie_get_recovery(struct pci_dev *pdev, struct device *dev)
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
@@ -4834,30 +4927,64 @@ static void btintel_pcie_free_restart_list(void)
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
+}
+
+/* A failed probe leaves the device unbound without necessarily making
+ * device_reprobe() fail, so check the binding as well. device_is_bound()
+ * needs the device lock, which device_reprobe() has already released.
+ */
+static int btintel_pcie_reprobe(struct pci_dev *pdev, const char *name)
+{
+	bool bound;
+	int err;
+
+	err = device_reprobe(&pdev->dev);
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
+		BT_ERR("%s reprobe failed for BDF:%s (%d)", name, pci_name(pdev),
+		       err);
+
+	return err;
 }
 
 #ifdef CONFIG_ACPI
-static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
+static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data,
+					  struct pci_dev *wifi)
 {
 	union acpi_object *obj, argv4;
 	acpi_handle handle;
@@ -4888,6 +5015,29 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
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
+				btintel_pcie_reprobe(wifi, "WiFi");
+				return -EBUSY;
+			}
+			msleep(BTINTEL_PCIE_RESET_BUSY_DELAY_MS);
+		}
+	}
+
 	argv4.buffer.type = ACPI_TYPE_BUFFER;
 	argv4.buffer.length = sizeof(mode);
 	argv4.buffer.pointer = (void *)&mode;
@@ -4896,29 +5046,33 @@ static int btintel_pcie_acpi_reset_method(struct btintel_pcie_data *data)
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
+	if (wifi)
+		btintel_pcie_reprobe(wifi, "WiFi");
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
@@ -4939,7 +5093,7 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 
 	bus = pdev->bus;
 	if (!bus)
-		return;
+		return -ENODEV;
 
 	list_for_each_entry(tmp, &bus->devices, bus_list) {
 		if (pci_match_id(wifi_device_ids, tmp)) {
@@ -4948,9 +5102,6 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
 		}
 	}
 
-	if (wifi)
-		device_release_driver(&wifi->dev);
-
 	/* Wi-Fi is fully unbound before the reset and fully reprobed after
 	 * the normal PCI probe path handles all state setup from scratch.
 	 * BT needs pci_save_state()/pci_restore_state() because the BT driver
@@ -4958,18 +5109,15 @@ static void btintel_pcie_perform_pldr(struct btintel_pcie_data *data)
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
@@ -4992,25 +5140,116 @@ static int btintel_pcie_perform_flr(struct btintel_pcie_data *data)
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
+	/* A hardware exception that still needs a recovery: the reset drained
+	 * its delivery, or hw_error() dropped its event during the recovery.
+	 * An event still on its way to hw_error() requests the recovery
+	 * itself. A new exception can only be raised once the interrupts are
+	 * enabled below, and the core stays halted for it, so it is not
+	 * delivered twice.
+	 */
+	if (test_bit(BTINTEL_PCIE_HWEXP_PENDING, &data->flags) &&
+	    !test_bit(BTINTEL_PCIE_HWEXP_READ, &data->flags)) {
+		btintel_pcie_queue_coredump(data,
+					    BTINTEL_PCIE_TRIGGER_REASON_FW_ASSERT,
+					    BTINTEL_PCIE_TP_FW_ASSERT);
+		queue_work(data->dump_workqueue, &data->hwexp_work);
+	}
+
+	/* The reset dropped the rfkill work, and the interrupt that queued it
+	 * is already acked. Queue it before suspend, which cancels it, can
+	 * start.
+	 */
+	set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
+	btintel_delayed_hw_rfkill(data, true);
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
 
@@ -5043,7 +5282,7 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
 	/* Both reset paths follow the same contract: on success they
 	 * destroy 'data' via device_reprobe() (a fresh probe re-INIT_WORKs
 	 * the dump workers with disable count 0), so enable_work() must
-	 * NOT be called on the success path. Only the FLR path can fail
+	 * NOT be called on the success path. Either reset can fail
 	 * with 'data' still alive, in which case we balance the
 	 * disable_work_sync() calls above so a later successful reset is
 	 * not permanently blocked.
@@ -5053,19 +5292,14 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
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
@@ -5089,24 +5323,32 @@ static void btintel_pcie_reset_work(struct work_struct *wk)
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
@@ -5155,13 +5397,25 @@ ATTRIBUTE_GROUPS(btintel_pcie);
 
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
+	bool in_recovery;
+	int count;
 
-	if (test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &dev_data->flags))
+	/* Take the delivered exception event, if any, under the lock that
+	 * reset_failed() tests it with: a failed reset delivers a pending
+	 * exception again unless its event is still on its way here.
+	 */
+	spin_lock_irqsave(&dev_data->reset_gate_lock, flags);
+	clear_bit(BTINTEL_PCIE_HWEXP_READ, &dev_data->flags);
+	in_recovery = test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS,
+			       &dev_data->flags);
+	spin_unlock_irqrestore(&dev_data->reset_gate_lock, flags);
+	if (in_recovery)
 		return;
 
 	btintel_pcie_dump_debug_registers(hdev);
@@ -5175,20 +5429,29 @@ static void btintel_pcie_hw_error(struct hci_dev *hdev, u8 code)
 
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
@@ -5340,6 +5603,7 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	spin_lock_init(&data->ipc_lock);
 	spin_lock_init(&data->dev_mem_lock);
 	mutex_init(&data->mac_access_lock);
+	spin_lock_init(&data->reset_gate_lock);
 	mutex_init(&data->rfkill_doorbell_lock);
 
 	init_waitqueue_head(&data->gp0_wait_q);
@@ -5477,9 +5741,18 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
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
@@ -5791,6 +6064,49 @@ static void btintel_pcie_yoyo_at_d3_entry(struct btintel_pcie_data *data)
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
+		if (!schedule_work(&data->reset_work))
+			pci_dev_put(data->pdev);
+	}
+}
+
 static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
@@ -5801,6 +6117,12 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 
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
@@ -5846,6 +6168,7 @@ static int btintel_pcie_suspend_late(struct device *dev, pm_message_t mesg)
 		btintel_pcie_unmask_hw_rfkill(data);
 		set_bit(BTINTEL_PCIE_HW_RFKILL_STATE_CHECK, &data->flags);
 		btintel_delayed_hw_rfkill(data, true);
+		btintel_pcie_suspend_end(data);
 		bt_dev_err(data->hdev, "Failed to set dxstate:%u (%d)",
 			   dxstate, err);
 		return err;
@@ -5902,6 +6225,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 	     pm_suspend_target_state == PM_SUSPEND_MEM)) {
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
+		btintel_pcie_suspend_end(data);
 		return 0;
 	}
 
@@ -5933,6 +6257,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 			btintel_pcie_yoyo_send_hcmds(data,
 						     BTINTEL_PCIE_TP_HOST_D3_END,
 						     false);
+		btintel_pcie_suspend_end(data);
 		return err;
 	}
 
@@ -5952,6 +6277,7 @@ static int btintel_pcie_resume_event(struct device *dev, pm_message_t mesg)
 		set_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags);
 		btintel_pcie_request_reset(data, BTINTEL_PCIE_IOSF_PRR_FLR);
 	}
+	btintel_pcie_suspend_end(data);
 	return err;
 }
 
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

