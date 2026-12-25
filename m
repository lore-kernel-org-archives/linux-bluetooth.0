Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234136;
	b=KXRD3tdtGyVu+oE2GkO78xYgoN2gJj3Raq0rmh4sKx3eXoMn+AB081eKwEJii8mCbzjb
	 aRDeOUDebhxIy4wdQOv5lRGmPvO9wzEXjTBCmb0ugVg2fWN9GvUQ2vjhwsiLZjR4OPJt3
	 bAQDJp7YVup/Jt6bxhA9W/i/CNV6DWdIoXH6RrCS46Yb5kJAj9MRnk4RqpwZOx3oPzjwr
	 UCrUcy8Lme/Feob3pYg5FPN+h/qa0y0NiCuOLx5be69eWh+9xbkx1QK3ABXIFfKQkIUa0
	 4y+bc9Vc/yS1cDnoPiz1675dzAMmV4YaTV0Ob00hVyvkb0gQswHAR7/NZAHZVU2aiNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Dg+4wLy3+Jh8WmYnV5bl4VkCPSbNoKZeNTmLUQfEgAs=;
	b=1JfA9ZJn9JgOG0dAeePXg2sEF1MMQoeVMf15ly+9UKShXfl7brGgYKBX34eoQ+0zM4d/
	 th2ooOJ12RgDLFZ77r681Ahah61wlxdoHgzGLBetIua3QLmyXcNXXF540i0yfso1vWI7M
	 bBpiK5K5h5DZJsyk0RBilTQV0MiIe0122SIIHeIwu/XrdXu3cjKiGYQ5OMCl6VQCAZDOZ
	 DvE9vPqOkZo7ugOpfx+vRt5CRrtfHUO7L0jbo3csmOq8Tb/a2OfiT9sZn+MJFl4S0QZQq
	 3VOrqMH2EWfZ0phHYoagkya7R4QMrJ+LUs3JGJbKruDDRBeZOfZMAD352ShbQFAPBtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWGX+Obu;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51705606A320
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 21:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51705606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWGX+Obu
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff4ed9feaso452722f8f.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 13:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798234135; x=1798838935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dg+4wLy3+Jh8WmYnV5bl4VkCPSbNoKZeNTmLUQfEgAs=;
        b=yWGX+ObuAxWmh9uV5p4KPUYsvssuacu3w8HguwtREdM5B0tBRt9miBN4WoG0qGzi3e
         lQXO69Cjb1WW06lt/YXZyF7irxqGIE1p1dVO++Thervj559hwfQUFE9p2K69H5I493nl
         zxdlYPDGDMTKp1DNhFFf2BiIDuOvY7Sp9reIBqsaA79Dh4Y5MLXLrRdHeghod0Wex0id
         BmluJKnzm6p3FoNQP7S6q0M9tAp0WTkiLhH8yfGCIaiiqc1Y600SuYuZVjEBboo+K8BA
         9AuGOhTz8A6NrbZZCe/Ro35uYEAoqLr12AlRQGLkSRyvFjJhfsWAngL6Ih5aM3RISvpf
         oSxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798234135; x=1798838935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dg+4wLy3+Jh8WmYnV5bl4VkCPSbNoKZeNTmLUQfEgAs=;
        b=wpNa855SCCG5hJC+GweQY77/iGoV5ECjTlly1ozB/RbGhRnyE5EvY9z2pEnh533Oby
         AZ8ORCdBCm1bG2VQaYP2c4MBNzANm7gP08HgttVWPJJ3rKo1YWblcKP6DncWjJns6R4j
         OISivSgk33cgskNKOJFprgPiUl4eetWaHOBLqNoak0DpZwGeUksQziCnYfBa9Hvto2H5
         gGC2s4BbnOX7d+T8hEVkHWIkYhPs1daJBCkgdgyTbIQwUaOR+TNF8wohKaFcNF4tW7d7
         l4j6ykx4xaEXCTUo0Yp3ot3xva/tftoc3RfOdTJ+PDlRkXyUPTEdHxE77xmAWYFFGDQi
         SIxg==
X-Gm-Message-State: AB4q+uEJD/IuPAcAabcm9CeDyrudUPD9gxN4czyVCeBJWvsA7PP55mSi
	asrt+WZqnj+qiDUMlO1PLQPzbINmXxKKrxopslN/go5E9J9dbwO6oun4RTlgmg==
X-Gm-Gg: AZFdTZfNGbiTPNGV8EGA7uyfP6NomXinOXHJfQs+tBm2xc7XXpxSfqRLbvhyuYMXasP
	gCcJW9mT3c/sI0xXc5pLuWzZt5qnKhQqCWfPhF6Jj922zfInLGzNENCiymDn4JrIW6pFhlEyvaJ
	TXUs5TJ7C++/bv/lNA02zGbxTZdknAJe7MBGMHGHyiZodQJKBGUd84zf3QhHikO+BuIkne2R/Uo
	/3BaSOvdXjdCFUYJl0QOEBz+h3dsKQzGkVnd8ijopfxIDtkfhWgEABVxziY99Tq2NI0QBNxZWQs
	c1c9cMY1rwtQVoWcy5DEVCaYI9ASY/c7hRz6Y7Bp7DeF6ronjAJjkzO6yhhpTyFyjItEqtWHcjl
	YJk8m3WqHA6ivhKGdjNvTvPDk338B1Km5s0pc02wSfMAcJ7m4IET12wo8Uhlln6BxV00obE5KGM
	RjnUrMLFt9VLyt0eZLS8Q6Hwg4tjqj10oiH7Vv/NU+pKWkkuFHUDUcQP/VN6dLK66p6z96LrYUd
	Y5YXLnWmDUaxa93oa3mJGfTViZW36TA+hT7bJu78l3qWx6QPbERLuPtBEhP9lSu2a0+4gIxizIg
	pT29G1T3KdIDIKlThqBEsxv4wGcs/uCxiJdSR8grHLIqjF4EPbHGW/ZgBAObBS4CIkXSYlAqgYm
	tpng8gii4mEtrPGipMu9t
X-Received: by 2002:a05:6000:610:b0:4f1:5817:ae39 with SMTP id ffacd0b85a97d-4f15817affcmr5234449f8f.5.1798234134356;
        Fri, 25 Dec 2026 13:28:54 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a3:5600:2d9e:cf0d:4543:2d54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm28328352f8f.48.2026.12.25.13.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:28:54 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [PATCH] Bluetooth: hci_sync: Fix missing random address of set 0x00
Date: Fri, 25 Dec 2026 22:28:35 +0100
Message-ID: <20261225212835.2335803-1-rolandschober1968@gmail.com>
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
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 23 +++++++++++++++++------
 net/bluetooth/hci_sync.c         | 21 ++++++++++++++-------
 3 files changed, 32 insertions(+), 13 deletions(-)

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
index 31cbb4031b91..dfd8442ac60a 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -1489,15 +1489,20 @@ static u8 hci_cc_le_set_adv_set_random_addr(struct hci_dev *hdev, void *data,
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
@@ -1532,6 +1537,10 @@ static u8 hci_cc_le_remove_adv_set(struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	/* A removed set loses its random address */
+	if (!*instance)
+		bacpy(&hdev->adv_random_addr, BDADDR_ANY);
+
 	err = hci_remove_adv_instance(hdev, *instance);
 	if (!err)
 		mgmt_advertising_removed(hci_skb_sk(hdev->sent_cmd), hdev,
@@ -1559,6 +1568,8 @@ static u8 hci_cc_le_clear_adv_sets(struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	bacpy(&hdev->adv_random_addr, BDADDR_ANY);
+
 	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
 		u8 instance = adv->instance;
 
@@ -6784,7 +6795,7 @@ static void hci_le_ext_adv_term_evt(struct hci_dev *hdev, void *data,
 		if (adv)
 			bacpy(&conn->resp_addr, &adv->random_addr);
 		else if (!ev->handle)
-			bacpy(&conn->resp_addr, &hdev->random_addr);
+			bacpy(&conn->resp_addr, &hdev->adv_random_addr);
 	}
 
 unlock:
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..235d0b9682b1 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1289,13 +1289,15 @@ static int hci_set_adv_set_random_addr_sync(struct hci_dev *hdev, u8 instance,
 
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
+		if (bacmp(random_addr, &hdev->random_addr)) {
+			err = hci_set_random_addr_sync(hdev, random_addr);
+			if (err)
+				return err;
+		}
 	} else {
 		hci_dev_lock(hdev);
 		adv = hci_find_adv_instance(hdev, instance);
@@ -1641,7 +1643,11 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 			}
 			hci_dev_unlock(hdev);
 		} else {
-			if (!bacmp(&random_addr, &hdev->random_addr))
+			/* hdev->random_addr doesn't tell: the address may have
+			 * been set with LE Set Random Address only, which
+			 * leaves the set without one.
+			 */
+			if (!bacmp(&random_addr, &hdev->adv_random_addr))
 				return 0;
 		}
 
@@ -6395,6 +6401,7 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	memset(hdev->eir, 0, sizeof(hdev->eir));
 	memset(hdev->dev_class, 0, sizeof(hdev->dev_class));
 	bacpy(&hdev->random_addr, BDADDR_ANY);
+	bacpy(&hdev->adv_random_addr, BDADDR_ANY);
 	hci_dev_lock(hdev);
 	hci_codec_list_clear(&hdev->local_codecs);
 	hci_dev_unlock(hdev);
@@ -7474,7 +7481,7 @@ static int hci_le_ext_directed_advertising_sync(struct hci_dev *hdev,
 	/* Check if random address need to be updated */
 	if (own_addr_type == ADDR_LE_DEV_RANDOM &&
 	    bacmp(&random_addr, BDADDR_ANY) &&
-	    bacmp(&random_addr, &hdev->random_addr)) {
+	    bacmp(&random_addr, &hdev->adv_random_addr)) {
 		err = hci_set_adv_set_random_addr_sync(hdev, 0x00,
 						       &random_addr);
 		if (err)
-- 
2.47.3

