Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445826;
	b=YCxgz1Qb+vvYDR0kE56ZgoBlMDOkzyJQbj07ASYIcZKLsZdHSgeiYzKBRqDOCPmtp1dk
	 t4rwA78fWdn3kIG4WN9AQ03ST3OowQOfPeYNJ2rRJ5ujRKoNyYHETfrU2+1VjvK8yAYUu
	 r/+mgg7PVmUuFz3Vlcx6eWl5nvqumwgaJEfzt0H3P8HJ5GkX34bjZJM8zyoxGSfJoBbeJ
	 mQkyhKvyz8KslR2/bT0yjOmt5G/NsQn9/b02e9on5n+ugBMdWwFUwbxVwA0OlsguwvGr5
	 Mabo9LJE5o5aPsvZywNXs6jdbrny18zC3ybbQ9EPTdm/9UUR0DUYp1xg0CFe5+dL+VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=i3sgmfD9TIZlbmJHmRwAj2KCvlum6SFM14vNYDNYlTk=;
	b=hx2hWFmYqeixrmyaM5+F2I6eTYeaiHZyQIV02gx6vXkiYQgws3QDk4WWHzg+R1Ea5HpT
	 +qjnQhhp/cVhOQcXw0YF3kBOoM9FAHgEUwjGnrP3wd5KqgFDM7gw/V/iz56bDW2l/BXIq
	 xX8jKuExyf1oJ/eXp0NzdVWA/qaSrOFwjLoTr4PV5zI4QwjuV9MZEFgrhlB+LOJfspNrL
	 KV94aUZxHxWhbS+t2Sl98VZ6Ow7n0eq+98D7LjnKK4SXXcsJ/mCARopNhFUFgW/5++1Nq
	 EZ1TOtmtBFQH4cC4hLM7VlDjHALSQULXz6HddEf38wHO+G8ht6Kt42DEvoDZb0Es+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vC0p87J6;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B06606A682
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 08:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B06606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vC0p87J6
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f16c7562e9so39265f8f.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 00:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445824; x=1799050624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3sgmfD9TIZlbmJHmRwAj2KCvlum6SFM14vNYDNYlTk=;
        b=vC0p87J6g3u6oP5CB5vQOLnri21roFi7B99rULm8GiGKqf+6altgYLpz2i6WbxDoaV
         NL32U/TZZUEP4gMddJzOhgJye3nrI1UM/qu71Mbtw0wyjOze+PJGXXo2tqAqOWQ1r1Zx
         3wjNeCRo7Ju8YpeQuvJbGxN/xgrh38DADOVBiyZtwtqq6gccqlpBQ8ffD8NK7LpT/bKK
         p0+TZDxnsXAWWkoobC+gjZF2521DQgoJ3hdke93WxYYo00GxgIpkwlH31dJfciqWtLwl
         qfHLSYGccpNcSuwGQxa9jRjRCfprULTwlLuENoZV8bgKrqdFc7XlrnQsj9/K9CcGqR8+
         YbdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445824; x=1799050624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3sgmfD9TIZlbmJHmRwAj2KCvlum6SFM14vNYDNYlTk=;
        b=WMx3hUPVmjupQTbVj9KZhMUsfo3Hhwl+ezOWKpEGcPaFTQPOEfStcw5nv+Nc9klVif
         1uKEgeB3E24AWeOd2kdFXkhmIdQMUgnUSa3s0LLYch+IMLqVAtYGOM1TShhNuLChUX5T
         0ifAdVQut/JnoAqnee5FwZ+RWNssGub2LI7QgS/P24qGIx+qbrjqVD9iAqNdO1Hqj1jO
         Wrs6btZyZg7TDq8M0sPQCgnK+xRZI+ezWKV4qI3ZWUkgTld8wqfqnLTOHpBrCs8yPxW5
         FL5Uf8MQFfwcSOssW1Fb7Gxb9C3J6U1lRAgnHq5cNAt2tyFdiJcIrXqzy8tFGrk3sv5O
         793w==
X-Gm-Message-State: AB4q+uFoLZIBvToMAlzbQXaurvR6y5CH6dZAamoPCO+QG/sICjBg+HuU
	41GoQ79JRJ4dzTtDbvEjCfEOaLoU6j/JGIcqCPXZ/JS1OzoZidpIPry0kN1h9hf3
X-Gm-Gg: AZFdTZdDD4cn9dzkFer/mV4PaI7fQ8aiuo1qSiVwCb09OG+Mpmf15dummdS39ZL21oS
	kYot+jPo3hUVkNs3W+WBQoqDH349DNCDm9sPdx3U/USK6gx1+M2WMlgmP4Bzm75n9/lqmsFc3oH
	H753YyA2hVk6lP/N6y1EeyPdAce6UUFOYy9pDwcA923EER0huu3WRFSF5prg7tDuILjAHtR+sKS
	+bRVfQ4/VvUz+u9aze6SAuspmuy/0ZqoHug4Du7INJtj8cFqaC9l7vKRWtcifhieFgcB7UGSSiS
	ej6qr8z8wAP7RG19Po3G2/6bseEpAnlQTEv56UN4jdSiyo4q7OUEj6dOcQJufSuqH+GxmutQJxS
	CUOf26xAUpZM5XHdfJL4otq1nybdAW5cPfiFI8yx8kgKL8fDIeUnBFMi+wU3b/3GZDhSnjlhbzq
	0SO1RTvTvPS9RK7DVitZQZQRP7Mk8AixvYTlZJDDn7UHr4pLlXNEtcRHEpbfwWKLvQq8BrhjheR
	TSU5uiHRHTY02/BCYuWhSltU29V2oWixoXJDgC/eZ9vpXUt+o8PDhSV3BDyd+svXrKdu4InUtYE
	W/KM0pJRbucs1sea3aQGJVa/AQuvwooH8Rw7vQc1Q5HFEIjR1HmELHCvRW71jopC38GcAm/lWw=
	=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr212078365e9.1.1798445824161;
        Mon, 28 Dec 2026 00:17:04 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b399:800:cc48:2076:d2df:7277])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm308407385e9.4.2026.12.28.00.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:17:03 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [PATCH v4] Bluetooth: hci_sync: Fix missing random address of set 0x00
Date: Mon, 28 Dec 2026 09:16:52 +0100
Message-ID: <20261228081652.294075-1-rolandschober1968@gmail.com>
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
Changes in v4, for the review of Luiz on v2:
- The comparisons in hci_sync.c do not take hdev->lock anymore, and
  hci_random_addr_recorded() is gone: they run on the cmd_sync thread
  only, and the handlers record the address for a command which that
  thread waits for. The other comparisons with hdev->random_addr in
  hci_sync.c do not take the lock either.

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

v3: https://lore.kernel.org/linux-bluetooth/20261226115635.2872663-1-rolandschober1968@gmail.com/
v2: https://lore.kernel.org/linux-bluetooth/20261226090907.2693458-1-rolandschober1968@gmail.com/
v1: https://lore.kernel.org/linux-bluetooth/20261225212835.2335803-1-rolandschober1968@gmail.com/

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        | 29 ++++++++++++++++++++++-------
 net/bluetooth/hci_sync.c         | 27 +++++++++++++++++----------
 3 files changed, 40 insertions(+), 17 deletions(-)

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
index 1213df28abd8..bc0102596f11 100644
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
@@ -1316,9 +1318,9 @@ static int hci_set_adv_set_random_addr_sync(struct hci_dev *hdev, u8 instance,
 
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
 
@@ -6396,6 +6402,7 @@ int hci_dev_close_sync(struct hci_dev *hdev)
 	memset(hdev->dev_class, 0, sizeof(hdev->dev_class));
 	bacpy(&hdev->random_addr, BDADDR_ANY);
 	hci_dev_lock(hdev);
+	bacpy(&hdev->adv_random_addr, BDADDR_ANY);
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

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.47.3

