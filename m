Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286207;
	b=ogE8C9+iosLPsrR1UoU9m4z5Dp/3h/toIrw6VR/ZE4wE6cxvfhNJ17Lg8dOCg42ABdVZ
	 SIxw5iW4r0QMhyFodVwr3mK/zxgaArc/CYSDjodCtTr5ocmlWF2t2lxRg6LADdAXw+6K0
	 9ml6plseG3HAqLNmOc/zv71B5nvpxItFcmJS26a7y1tXHyLVu1Cu+FTqgLtSyxv+v7d0P
	 rPIzR/bk/ICuaEjbDmGyGR02DxAMQetFHyliNcYttpTQ2NpChJSHUKnWZavhm6MM5vS3e
	 Vt0t2aE2n0XFFJIpgm/oRBSNOlno7Gh+ltgH81UZSSjVutPFOW2AwWTCnCU8g2rgPHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N7Tt8/YRj5NSC/BcvMTZmxBdV3SHFBf4a/5keTriY2U=;
	b=lr8UaEXX+R/OCNDm1XDtVj2EfQXx4C3r1zzs3v2ylvWn5fkPYC217nWzoLD4QYewFKuh
	 rgrimAPaeGCD8C6PedTdias8EjWXWIJ+PN8WFYlc/nUIYbQuu/W8nHonMPAdjSnd3iyeX
	 ljIDbq8UZw48J/cIqGx3x6QaHF39lwqO+8v7MKK3laBWIIFPw00ADTM7bspxp/GOgToPi
	 TMRjWmXb5ZMUvGwTk0P04l13fHAsPGIJ/XxIh/CZN34Xp7v/qnQJjTP1OIsuZZT+MM0xe
	 YGP1YrKHj8dFdsFMH3Ru7RNH91kW/IxFlXcB5chymAMwB18I7kynUr0gK1ucOLD2d7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJRrBlEI;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC6D606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 11:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJRrBlEI
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff9a7079dso181758f8f.2
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 03:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286205; x=1798891005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N7Tt8/YRj5NSC/BcvMTZmxBdV3SHFBf4a/5keTriY2U=;
        b=hJRrBlEIcCncCrGg/zqXTO9RRaSN/Jd30lknHjvN1BE9s0Kq8Pe7rQazt2PzcItbZ/
         C8PyTenjkj6vfnc4QgETjYscs7VkC9wv/dPRQujF3K8rUOH8I+1gCImHLPtjZc3o+S2s
         I4006DZh1cc06c1fEsmTVRRVxYem3/OH7BSXdA8bfpYeICsX6ozT/5xU0/b0aje+XLgv
         2quC5Imuu1jljOsee9bheJtEzeUlcvDKl8EiAkP4MIv9g+dI9Rr5y2IWX39YLzhMnYfs
         Tk36R3qi/xFCyBCw+O+0RlMX0C+AhH4hZGsJhr4WRyf1ixZREq1rpYOwXfKe/Z4wgxOQ
         +MOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286205; x=1798891005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N7Tt8/YRj5NSC/BcvMTZmxBdV3SHFBf4a/5keTriY2U=;
        b=BPKuI7LeHpSOA+Ef0M0Fga8vHrnbmRVSFeAMhSa48Ps8Sqd0/CuKRFMlwZW/B0+mFd
         HHH6xuiwdZIlFHj6KAKatB+UqWdcIVaJo8Wg2Dtcz8K8c94QUOvoBQt9NxMasmTb2oQB
         z0i0+ZjBx8M7dtvWhYsL5OHfA9jlhrjHfWymMY+VAUczf4BGaHMl0jRR6oCaUZxmkPe2
         mBZ0elAKzAFP6GlT2wzo0CYR7Qf55dFrmnKIAoHw7mVU9Rsjb/HFVqm/LhR4KE/uXZyD
         4aGFY1/VhdrUze88KzBDyPfIQFEoG73BeRjlmy0NyzwpCFFgVHg3Zb7686En8h1fU6YR
         m3qA==
X-Gm-Message-State: AB4q+uGgin+ouDFN+PjT7f6OBigM5Z3Rvm8mOC6xPqPDY4YVOVxSVVRi
	9ylM6js7zqoPXSAkDStjKTDFT8zMSr9TQPah8hmUz6eZJUQ1fSDvXxkUP2oDxg==
X-Gm-Gg: AZFdTZfrl4BsqIL2DNWMA4uUc4bb63HAtZ6JaSzpdXFWy0+gvsj7v+YeeS6HehJUQP9
	2ERhiiaIUu43psYOPyjq3YOx4qj2R3klRLwmRa0F3D0GsSRKKWjODM/HUQA+tW6NJbGlxb1q0B4
	8/LuUIcNYFiVQwHIYJHI6G3TtKB9kM760fTmxHCy+CKiUbSHSA/mu28Y2vujfqfG0Lv0QKr+ufE
	wmCwaEnhFNiSuNVQNPKy5oAUyUszK9A2Vqbt69tWqr6ci0as6Y7vtLKjlhVf3FmzchSEKv3/hVh
	zDSEvNUa8DpMZHWK12hLrzWa7yDXv2lRXivlQaNOPZ29OlK1NM91iozZph2NUbwRgZhyWartWED
	JZzUrQlsYMT/g/TF8aMEzwVaZTu2mgkhVQmfah6hZBkH6yErfFRBgTj3kHFZRLFZvgth8XntVPH
	ilui+WYouByJElLuHXCfZPEFH6qcMzkiWAgwOBMiXWmlngmDvOPEIOquijKkcC9PeRdPbYFyout
	tu/j6kurzMzZcdm30OCfij5u4uIwVYoc0b+Rav8Uc9LrM2FdjKHTF8zT7+gtqCQd5v7ZBPwQS6W
	AXJvZULCqZHeR97Xl69y/FYx/nA6gcCJz4YBkvdP7iF2VHQ6f99orZtL/I4WYrU5hbi/539hS/T
	l
X-Received: by 2002:a05:6000:25ca:b0:4f1:5400:81d3 with SMTP id ffacd0b85a97d-4f15400840emr8663069f8f.1.1798286205272;
        Sat, 26 Dec 2026 03:56:45 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3b5:8400:2135:2bb7:a71f:c79a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm44475500f8f.21.2026.12.26.03.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:56:44 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [PATCH v3] Bluetooth: hci_sync: Fix missing random address of set 0x00
Date: Sat, 26 Dec 2026 12:56:35 +0100
Message-ID: <20261226115635.2872663-1-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Advertising instance 0x00 has no adv_info, so the random address of its
advertising set is compared with hdev->random_addr, and LE Set Advertising
Set Random Address is skipped when the two are equal. hdev->random_addr
is the address last set with LE Set Random Address, though, which scanning
and initiating use and which is set at power on when the static address is
the own address. It tells nothing about the set: when the wanted address
is already there, the set never gets it.

The controller then refuses to enable the set, as it has to for a set
with a random own address and no random address (Core, Vol 4, Part E,
7.8.56):

  < HCI Command: LE Set Extended Advertising Enable (0x08|0x0039)
  > HCI Event: Command Complete (0x0e)
        Status: Invalid HCI Command Parameters (0x12)

  Bluetooth: hci0: Opcode 0x2039 failed: -22

Set Advertising answers success without the advertising setting in that
case. It happens at the first connectable Set Advertising after power on
with a static address. Directed advertising has the same comparison,
after it removed set 0x00 and updated the random address.

Track the address of set 0x00 in a field of its own, which is cleared
when the set is removed, and compare with that one. Send LE Set Random
Address for instance 0x00 only when the address differs, and use the new
field for the responder address of a connection through set 0x00.

Fixes: a73c046a2869 ("Bluetooth: Implement Set ADV set random address")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
Changes in v3, for the findings of the Sashiko review on v2:
- hci_cc_reset() also clears hdev->random_addr: a reset removes the
  random address of the controller, and LE Set Random Address is now
  skipped for instance 0x00 when the address is recorded already.
- hci_cc_le_set_adv_set_random_addr() checks the length of the command
  before it reads the address.
- The comment in hci_set_adv_set_random_addr_sync() names the new field.

Changes in v2, for the findings of the Sashiko review on v1:
- hci_cc_reset() clears hdev->adv_random_addr: a reset removes the
  advertising sets, also while the controller stays up (DUT mode).
- The comparisons in hci_sync.c take hdev->lock, which the command
  complete handlers hold when they record the addresses. The clear in
  hci_dev_close_sync() is under the lock as well.

v2: https://lore.kernel.org/linux-bluetooth/20261226090907.2693458-1-rolandschober1968@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261225212835.2335803-1-rolandschober1968@gmail.com/

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 29 +++++++++++++++-----
 net/bluetooth/hci_sync.c         | 46 +++++++++++++++++++++++++-------
 3 files changed, 59 insertions(+), 17 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaaeb7f..6fa74dd37690 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -365,6 +365,7 @@ struct hci_dev {
 	bdaddr_t	setup_addr;
 	bdaddr_t	public_addr;
 	bdaddr_t	random_addr;
+	bdaddr_t	adv_random_addr;
 	bdaddr_t	static_addr;
 	__u8		adv_addr_type;
 	__u8		dev_name[HCI_MAX_NAME_LENGTH];
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 31cbb4031b91..da6d88edac54 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -300,6 +300,9 @@ static u8 hci_cc_reset(struct hci_dev *hdev, void *data, struct sk_buff *skb)
 	hci_dev_lock(hdev);
 	hci_bdaddr_list_clear(&hdev->le_accept_list);
 	hci_bdaddr_list_clear(&hdev->le_resolv_list);
+	/* The reset removed the random address and the advertising sets */
+	bacpy(&hdev->random_addr, BDADDR_ANY);
+	bacpy(&hdev->adv_random_addr, BDADDR_ANY);
 	hci_dev_unlock(hdev);
 
 	return rp->status;
@@ -1482,22 +1485,28 @@ static u8 hci_cc_le_set_adv_set_random_addr(struct hci_dev *hdev, void *data,
 	struct hci_ev_status *rp = data;
 	struct hci_cp_le_set_adv_set_rand_addr *cp;
 	struct adv_info *adv;
+	size_t len;
 
 	bt_dev_dbg(hdev, "status 0x%2.2x", rp->status);
 
 	if (rp->status)
 		return rp->status;
 
-	cp = hci_sent_cmd_data(hdev, HCI_OP_LE_SET_ADV_SET_RAND_ADDR);
-	/* Update only in case the adv instance since handle 0x00 shall be using
-	 * HCI_OP_LE_SET_RANDOM_ADDR since that allows both extended and
-	 * non-extended adverting.
-	 */
-	if (!cp || !cp->handle)
+	cp = hci_sent_cmd_data_len(hdev, HCI_OP_LE_SET_ADV_SET_RAND_ADDR, &len);
+	if (!cp || len < sizeof(*cp))
 		return rp->status;
 
 	hci_dev_lock(hdev);
 
+	/* Set 0x00 has no adv_info of its own: an instance which uses it is
+	 * recorded by hci_set_adv_set_random_addr_sync().
+	 */
+	if (!cp->handle) {
+		bacpy(&hdev->adv_random_addr, &cp->bdaddr);
+		hci_dev_unlock(hdev);
+		return rp->status;
+	}
+
 	adv = hci_find_adv_instance(hdev, cp->handle);
 	if (adv) {
 		bacpy(&adv->random_addr, &cp->bdaddr);
@@ -1532,6 +1541,10 @@ static u8 hci_cc_le_remove_adv_set(struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	/* A removed set loses its random address */
+	if (!*instance)
+		bacpy(&hdev->adv_random_addr, BDADDR_ANY);
+
 	err = hci_remove_adv_instance(hdev, *instance);
 	if (!err)
 		mgmt_advertising_removed(hci_skb_sk(hdev->sent_cmd), hdev,
@@ -1559,6 +1572,8 @@ static u8 hci_cc_le_clear_adv_sets(struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	bacpy(&hdev->adv_random_addr, BDADDR_ANY);
+
 	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
 		u8 instance = adv->instance;
 
@@ -6784,7 +6799,7 @@ static void hci_le_ext_adv_term_evt(struct hci_dev *hdev, void *data,
 		if (adv)
 			bacpy(&conn->resp_addr, &adv->random_addr);
 		else if (!ev->handle)
-			bacpy(&conn->resp_addr, &hdev->random_addr);
+			bacpy(&conn->resp_addr, &hdev->adv_random_addr);
 	}
 
 unlock:
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..1b687417a5e6 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1279,6 +1279,21 @@ static int hci_disable_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 				     size, data, HCI_CMD_TIMEOUT);
 }
 
+/* The command complete handlers record the random addresses in hdev with
+ * hdev->lock held.
+ */
+static bool hci_random_addr_recorded(struct hci_dev *hdev, bdaddr_t *recorded,
+				     bdaddr_t *random_addr)
+{
+	bool equal;
+
+	hci_dev_lock(hdev);
+	equal = !bacmp(recorded, random_addr);
+	hci_dev_unlock(hdev);
+
+	return equal;
+}
+
 static int hci_set_adv_set_random_addr_sync(struct hci_dev *hdev, u8 instance,
 					    bdaddr_t *random_addr)
 {
@@ -1289,13 +1304,16 @@ static int hci_set_adv_set_random_addr_sync(struct hci_dev *hdev, u8 instance,
 
 	if (!instance) {
 		/* Instance 0x00 doesn't have an adv_info, instead it uses
-		 * hdev->random_addr to track its address so whenever it needs
-		 * to be updated this also set the random address since
+		 * hdev->adv_random_addr to track the address of its set. Keep
+		 * the random address of the controller the same, since
 		 * hdev->random_addr is shared with scan state machine.
 		 */
-		err = hci_set_random_addr_sync(hdev, random_addr);
-		if (err)
-			return err;
+		if (!hci_random_addr_recorded(hdev, &hdev->random_addr,
+					      random_addr)) {
+			err = hci_set_random_addr_sync(hdev, random_addr);
+			if (err)
+				return err;
+		}
 	} else {
 		hci_dev_lock(hdev);
 		adv = hci_find_adv_instance(hdev, instance);
@@ -1316,9 +1334,9 @@ static int hci_set_adv_set_random_addr_sync(struct hci_dev *hdev, u8 instance,
 
 	/* hci_cc_le_set_adv_set_random_addr() records the address of the
 	 * instance numbered as the handle, and leaves handle 0x00 to
-	 * hdev->random_addr, so record it here for an instance using another
-	 * handle: instance 1 on handle 0x00, on a controller supporting a
-	 * single advertising set.
+	 * hdev->adv_random_addr, so record it here for an instance using
+	 * another handle: instance 1 on handle 0x00, on a controller
+	 * supporting a single advertising set.
 	 */
 	hci_dev_lock(hdev);
 
@@ -1641,7 +1659,13 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 			}
 			hci_dev_unlock(hdev);
 		} else {
-			if (!bacmp(&random_addr, &hdev->random_addr))
+			/* hdev->random_addr doesn't tell: the address may have
+			 * been set with LE Set Random Address only, which
+			 * leaves the set without one.
+			 */
+			if (hci_random_addr_recorded(hdev,
+						     &hdev->adv_random_addr,
+						     &random_addr))
 				return 0;
 		}
 
@@ -6396,6 +6420,7 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	memset(hdev->dev_class, 0, sizeof(hdev->dev_class));
 	bacpy(&hdev->random_addr, BDADDR_ANY);
 	hci_dev_lock(hdev);
+	bacpy(&hdev->adv_random_addr, BDADDR_ANY);
 	hci_codec_list_clear(&hdev->local_codecs);
 	hci_dev_unlock(hdev);
 
@@ -7474,7 +7499,8 @@ static int hci_le_ext_directed_advertising_sync(struct hci_dev *hdev,
 	/* Check if random address need to be updated */
 	if (own_addr_type == ADDR_LE_DEV_RANDOM &&
 	    bacmp(&random_addr, BDADDR_ANY) &&
-	    bacmp(&random_addr, &hdev->random_addr)) {
+	    !hci_random_addr_recorded(hdev, &hdev->adv_random_addr,
+				      &random_addr)) {
 		err = hci_set_adv_set_random_addr_sync(hdev, 0x00,
 						       &random_addr);
 		if (err)
-- 
2.47.3

