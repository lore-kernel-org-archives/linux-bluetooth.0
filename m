Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276164;
	b=OvQIQ44/niaTLnzrHMwl2cBrSK/gAVBG1+QVia4XTWGT9ezzv8fstV85yxxRUcNXxAMI
	 K90m4WL6OKqTqKM44eIUVSI+iT4mIhJd1JahXgpzGgibeMztc39WDmS+RSVpRGW0/HBvJ
	 09glb/tizeYMsTOB3/YKlKm3gd4JbIc7vga2NXEamOfe7MO6drx9iYsWfInrOS22IHXmm
	 IqJCbksG6C1ZM9+ZDLbN1rX4PKoe57lfEweccN1BgNF6VYrkOv2meMJ1PkihP656sH+3I
	 YlANk5CXYpS/jz1fSZg9e63OhzhWtnQYteKzmoRbZzikO41J3q9mp1GVSQC/+GPikcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yJUR6aciAwOUYerTBkwXHN58yQ2CHQHseaMl2H3rDp4=;
	b=ATKmJ6P0qMvxjkzXJAjfzTfRvUvOmWvO3GEkBW7DZz+Fd4pvVWee3aI+HyYbUJm6Uj83
	 EWjThlCZ4rsPl+Ivs2vDtkG+BGiaTPzHVDtqy7aK6QqBAgZCIknAVtwDU/840FYsCTDEd
	 1l5V7e58enz5jzdHqmPaZWtjVieD/DAtEjd2P6IBmmTQOeAN0URvL97+4bwantprf7L5g
	 l0myd9HG0wLCcjSpdlK99NW6C9c3KXd4dJGrvB1ZcFLVReN8Qc6qVmwrPtstAa4gRAHzV
	 6lNgechKWel6DMeTSLQPtlqROPJxIffPyM2nspX3J/D6dQt2kZYSxnes1Q2TpI7Fz2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivrcQDp8;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D624606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 09:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D624606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivrcQDp8
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so5513335e9.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 01:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276163; x=1798880963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJUR6aciAwOUYerTBkwXHN58yQ2CHQHseaMl2H3rDp4=;
        b=ivrcQDp8l35N8aLtlEjID01mJQTJmrnPg/auwHO0ilpnU/PFOiopJztjdbUSd+f3uT
         sisGI6YIr6NgB/gucIbX6+eZDJfyR3bJReUKT+eKalqSy5aVYuz5ShEuQcrxZ5PZsK8h
         wKjR587QTWbLQ5MXM3CpuV0taVm9Ax1vXq1R97gLScmYlU9YcLFz5DL/fKfZFCSDdmuR
         CQXu7mCoqq/DksXpq9UjMEvoaqk86cjZxw/hD9s/z8N/gh6lKgZ4SHsM5oFXVHeNpn84
         LN/QsR6V+A4WQGa3GcG9btESjxlxWVS3YzwB2YAFh1ornvIKy7W0TFFXYPXljX/5OL4R
         Ll1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276163; x=1798880963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJUR6aciAwOUYerTBkwXHN58yQ2CHQHseaMl2H3rDp4=;
        b=uFLhUrqpPh/uqT5vIPvRrs2+25sYREYIcgurYpnoTJOBHh0P2Lm2Gi5icAxpu5ybUZ
         smCmeujpTRf4AZG7Wyvor95tYtCjEiWFDG5e+0ZAcDCFeTiPGcCu+nIN05CexzV9uHBX
         F2NywsK0eTt2e2XT3dPgZLAuDbnA/aA4HC/LD9yq5fDOAEMbzQavQ4uMiqjJwEPXORdE
         mmj/QvteOsqFgKnjuBhba/tOJ2DhfOfdzHRwkSvu8tAH1HlhbYqCPgx07Zc8KZeUkU/+
         qi2O6nSNIAVXKV1WguEysRr2UwhyUmAiMdoD9ObtQe6XezVpyApeU3Ww5V+mHTasB8sr
         cUDQ==
X-Gm-Message-State: AB4q+uFKr5oTjTo6SFBuF6dY9bNxx+oViyHN4BSfR1iPe3MVNU38p7UG
	HzIzVk6DX15GgzyrZsN4/idWwcajJiv2JqsysI2ZKv5Aq3VvwH514czvtOKwjA==
X-Gm-Gg: AZFdTZdJM3d+7pX/EMsGm7/DhzxKRZzL0lIPjkGDbV8KQ8vCXOjChxqqvMhlv71tXwy
	AKYd0RGVnD5pUohspyvRZoBXSI+UVW1sOM5MVOvFMMm1ph/U/IqsI8jMK5lVZ2hoNjmGNsa12Af
	d9h8JvPFnhOHFie7RD0KK/2m+tTkHsQnQDU3QVpE+Vj/1o7kje+s8HG5TzIv94VpYcSAAWGhaIG
	iX5XjRqs5B24fcMZkDINomjMXtmvNweyHq6n62wbCUi+gZCksX04ACIlaRZkK0aiyZl9JfR7c1x
	QJqPDe57ThR33SyBYZLXIZDS+f2Pt2RlKMwgbpHAV8UMTbEKMafaWgXqA2NlvacR/xfHox3gSpb
	oQO8twMk7/TnlP2O0ZsgNSgLCEkrfDlzzswFcXVDmfOHv/vwB2BmLDemHdOjv9psEqG6NwmaORs
	IMmIBtGjRV1lxhs6p3WnShTr3coWP0ls0AoC8cEXco41Nh8m13jl6xQ6JKb2nHhJj/rrohYJi6C
	ubP4uShSPaLyBLACVcsyyxFki7QCbj76uagqezCMmCuaCEtBwyBE34Q23GlCR78lIr219ctxThN
	C94q9fXU1QJmDlNFgh1GYwyFyf3WxHfl6PSuuTwq2Jari8HTDWt4nHVNTivQ6hGcrEoF1cAIAmz
	/784irzqNiFHapgm61SP0
X-Received: by 2002:a05:6000:25ca:b0:4f1:5400:81d3 with SMTP id ffacd0b85a97d-4f15400840emr8142290f8f.1.1798276162525;
        Sat, 26 Dec 2026 01:09:22 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3b5:8400:2135:2bb7:a71f:c79a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm45850802f8f.50.2026.12.26.01.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:09:22 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [PATCH v2] Bluetooth: hci_sync: Fix missing random address of set 0x00
Date: Sat, 26 Dec 2026 10:09:07 +0100
Message-ID: <20261226090907.2693458-1-rolandschober1968@gmail.com>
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
Changes in v2, for the two findings of the Sashiko review on v1:
- hci_cc_reset() clears hdev->adv_random_addr: a reset removes the
  advertising sets, also while the controller stays up (DUT mode).
- The comparisons in hci_sync.c take hdev->lock, which the command
  complete handlers hold when they record the addresses. The clear in
  hci_dev_close_sync() is under the lock as well.

v1: https://lore.kernel.org/linux-bluetooth/20261225212835.2335803-1-rolandschober1968@gmail.com/

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 25 +++++++++++++++-----
 net/bluetooth/hci_sync.c         | 40 ++++++++++++++++++++++++++------
 3 files changed, 53 insertions(+), 13 deletions(-)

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
index 31cbb4031b91..d8e889a75a04 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -300,6 +300,8 @@ static u8 hci_cc_reset(struct hci_dev *hdev, void *data, struct sk_buff *skb)
 	hci_dev_lock(hdev);
 	hci_bdaddr_list_clear(&hdev->le_accept_list);
 	hci_bdaddr_list_clear(&hdev->le_resolv_list);
+	/* The reset removed the advertising sets */
+	bacpy(&hdev->adv_random_addr, BDADDR_ANY);
 	hci_dev_unlock(hdev);
 
 	return rp->status;
@@ -1489,15 +1491,20 @@ static u8 hci_cc_le_set_adv_set_random_addr(struct hci_dev *hdev, void *data,
 		return rp->status;
 
 	cp = hci_sent_cmd_data(hdev, HCI_OP_LE_SET_ADV_SET_RAND_ADDR);
-	/* Update only in case the adv instance since handle 0x00 shall be using
-	 * HCI_OP_LE_SET_RANDOM_ADDR since that allows both extended and
-	 * non-extended adverting.
-	 */
-	if (!cp || !cp->handle)
+	if (!cp)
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
@@ -1532,6 +1539,10 @@ static u8 hci_cc_le_remove_adv_set(struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	/* A removed set loses its random address */
+	if (!*instance)
+		bacpy(&hdev->adv_random_addr, BDADDR_ANY);
+
 	err = hci_remove_adv_instance(hdev, *instance);
 	if (!err)
 		mgmt_advertising_removed(hci_skb_sk(hdev->sent_cmd), hdev,
@@ -1559,6 +1570,8 @@ static u8 hci_cc_le_clear_adv_sets(struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	bacpy(&hdev->adv_random_addr, BDADDR_ANY);
+
 	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
 		u8 instance = adv->instance;
 
@@ -6784,7 +6797,7 @@ static void hci_le_ext_adv_term_evt(struct hci_dev *hdev, void *data,
 		if (adv)
 			bacpy(&conn->resp_addr, &adv->random_addr);
 		else if (!ev->handle)
-			bacpy(&conn->resp_addr, &hdev->random_addr);
+			bacpy(&conn->resp_addr, &hdev->adv_random_addr);
 	}
 
 unlock:
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..04ce739b3218 100644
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

