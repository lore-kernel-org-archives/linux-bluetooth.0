Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948455;
	b=WhpgaE8oSUDPGkkU8FpU2l/SGnpdjERtx25u2z/pKG2ItlV55+I6UQlAwrsmBo6OkQfR
	 pLvx87+2qAKZ6kv3xTQfYXJ/mxwoTnJrW/QhYpDHEKLOs3C55mQoTNDZc+x8azlmc4oL1
	 QCC6pW23IBt+QYfpZrt4Flworwn+llK9gF4gueBUFqkHOeTdY8125wjwFpwsQDGfxPMe8
	 zdVYEPri6KidxRF0bgzothabZONBtSXGkvSNMEzvi5dtr6Xk5DPGdZPBRMHHTOJNbqD4Z
	 psLAM7DhzfRQMc99dsPOHjDzMYexgJmCcSEm8eYIgRYrEK4P+XgZcLGvybupzph8UEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bFauBK+PvocMd4qEWE9WM5yjqyroSNjjkDsbPbUD/Qw=;
	b=v4fSF6otLVJcKRoeVtg/enkkBKkGh18K6EJ1ilO/dgkytgt3+rzffHwg18/u5aL1kDvS
	 YS4mRtVS+C5ZoJ+HA609WX2OvZNX+gD1SoJY9hqLAjC/G4i+ynyXBN5MIxJdD8TUA8vNF
	 XVImImrHUWZVfIRrJvK9eNraokh8BrXYt+Wpx0dMEU4E/zQhu8E3ykK5zkp/6wNrPfLYt
	 6z9lmsIqZ3rFr2Q71JXZ19MPHo45WjaJ4xQFs2WrOEtTSBIsxURRuQr0k0iLPNTNdyMkR
	 QjSoNvjmywPPMGaXzf2qVIzse8xTceUnTAeRGpip1bDNCOUq8oYh8rfnI1PlMDkGtpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wnf8Ta+A;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1861606A68A
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 14:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1861606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wnf8Ta+A
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc56e6f2bso176605e9.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948453; x=1798553253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bFauBK+PvocMd4qEWE9WM5yjqyroSNjjkDsbPbUD/Qw=;
        b=Wnf8Ta+Afq7OGgYNiFEZijljinSptvaLj7QQBuC1JTugvLlbD7JEXYq0nmZJ0v6mNv
         BRw8zWoQb40ORNKI5Ibj0BKOgRLAuBkV5XSbDFgopEcd6/DCPN8wE8GVxOeEiMr4KH3Z
         88ZO1aJSVJcaC/wRCEYeA4oGjKlkqPlqmU4u83fdcROABqqgT7T7My2s3WwRexFCJByh
         cVE+f0pQ8dA+eL/tjqSS2e5vXpW/SVy+A95NnNrQVCbH5LWoBLXa8xLhNP00pHkP8XrB
         bHQ2m0zgmPOyoqfLGp0bZjqR+MLwawM2bj2xyv2TGt8M8sH2zASw8HWlsR9oJoqdbKbs
         UAyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948453; x=1798553253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bFauBK+PvocMd4qEWE9WM5yjqyroSNjjkDsbPbUD/Qw=;
        b=DCedk1talxQJCThK+IFyIyVxsJExCdW3O3hPEvD019oxe876UTvCt1UDct74RI2hrK
         3VOhtRTWttJ7orCDbEc2uADcAP43Y6eBtQQ+qZfw1Mo8IN85xLMcd4I5SIPnrqjStCtY
         hEz1XRR/uA0kUacxq2b+HfgdyAxGxMosmsibZE9pKURW52zh/cP/sHVPdXfNUv5pZelg
         Ig24Qnr4pMZgurmrfcyfZIBkJDy6GeJNiYmgPZ3kG8pB9EKM9H+Ha4llyD4Fif7oBaUM
         SAGY9u2PtaFgXYbobrTi/fDVAWfIYpCywou69o6X5GIVPh4Cs7Z3zFSFawfDBmzeJdG8
         3fJg==
X-Gm-Message-State: AB4q+uG6ZgT09KaFdd38YRpN44/zu+cRvlSp4hwe4td+B836V/L+fknp
	Sl2htUuZ2Whx1Tn+FUa3buAonFSG7MkQpjqOrH5vfCe2cakMcLiMjO/C5MmrO9F3
X-Gm-Gg: AZFdTZcDH9DWA6aeuCt47Iaj2Y4Df5OHNJVGWkKKeNa+j9U1SAmTERsTW+KcoHeNbks
	xCF3hVfCGPZdjY5iKhTzlWravyo9szxMnlAhIV3/NhlUxcaAkuxkRObvTEDliMeCuxbSdsFOBYo
	5H//qecpK1wSL28m+87bqX5FAOmsZBpOQFSrai3ZvBduZV8AyBvgykcVutNU/lWWG4FpdEUhXPr
	Ury2y1rrLsOX3bOl+ErcruP2lXPELiO+e9eZdLs/1sAQb0/f5OERCvv33GzxZMMHCtp41lF5WNY
	+rMiycUnqX/ZmfJllM4AlWFV0FTLxBkDjEjwaQm1+CGdm8n3I8rJstrNthSA+Dd1DEKyXq8+p4B
	DA8/HX/2G260N1hfBksmL1aWbMiUPR1luUo78bjEI4vejoILjsm8xaveNUtDiZBpALNG7qXQsHq
	QgEdWTpsZMHqT+flqQatAYSH6J9hwr1ATqoMvkAJ51yic+1enLU8n5rIUz8SO3B8xyUzWymP0Zs
	57sY2290FotdFItw1be43vQYUg1IbcOmLRAIfYW2Tm9GIdH/i18BNzSz2kVYAjr6RnYlBwiSuDA
	pGReAuS+cD0YVTNxoCbgbnUimdfRfWv/rEMrz/0GG1lO9P20quu++iy+LGk1r5RNjIq04VJvkU4
	=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr36549695e9.1.1797948452917;
        Tue, 22 Dec 2026 06:07:32 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a5:7b00:6edb:a554:bdbe:1b26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm301629175e9.7.2026.12.22.06.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:07:32 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH 5/7] Bluetooth: Keep other advertising off the train of a PA socket
Date: Tue, 22 Dec 2026 15:07:16 +0100
Message-ID: <20261222140718.653612-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222140718.653612-1-rolandschober1968@gmail.com>
References: <20261222140718.653612-1-rolandschober1968@gmail.com>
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

A PA socket starts its train only on a controller which advertises
nothing else, and uses advertising instance 1 for it. Keep it that way
while the train exists, which HCI_LE_PA_TRAIN tells:

 - Set Advertising on, Add Advertising, Add Extended Advertising
   Parameters and Add Extended Advertising Data are refused with Busy.
   The first two would advertise next to the train, and Add Advertising
   for instance 1 would turn the instance of the train into its own.
   Add Extended Advertising Data drops the instance it is called for
   when it fails, so it is refused before it looks at the instance.
 - Remove Advertising is refused with Busy. For instance 1 or for all
   instances it would remove the set of the train, and the socket would
   not get to know of it.
 - hci_bind_bis() fails with -EBUSY, so an ISO broadcast socket cannot
   set up a BIG. A BIG takes the first advertising instance no other
   BIG has, which is instance 1.
 - Mesh Send is refused with Busy. A transmission adds an instance of
   its own next to the train.

The checks are made under hdev->lock, as the checks of the socket are,
so of two requests the one which comes first stays.

The advertising set of the train is disabled while advertising is
paused and enabled again afterwards, as any other set is. Its periodic
advertising goes on meanwhile.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_conn.c |  7 +++++++
 net/bluetooth/mgmt.c     | 30 ++++++++++++++++++++++++++++--
 2 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 9116545467fd..03c81e723c91 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -2372,6 +2372,13 @@ struct hci_conn *hci_bind_bis(struct hci_dev *hdev, bdaddr_t *dst, __u8 sid,
 	__u8 eir[HCI_MAX_PER_AD_LENGTH];
 	struct hci_link *link;
 
+	/* The train of a PA socket has the advertising of its controller to
+	 * itself. The socket checks the other way round, also under
+	 * hdev->lock, so of the two the one which comes first stays.
+	 */
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN))
+		return ERR_PTR(-EBUSY);
+
 	/* Look for any BIS that is open for rebinding */
 	conn = hci_conn_hash_lookup_big_state(hdev, qos->bcast.big, BT_OPEN,
 					      HCI_ROLE_MASTER);
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 881a507a95d4..c91293b09e93 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -2703,6 +2703,13 @@ static int mesh_send(struct sock *sk, struct hci_dev *hdev, void *data, u16 len)
 		goto done;
 	}
 
+	/* A transmission would add an instance next to the train */
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_MESH_SEND,
+				      MGMT_STATUS_BUSY);
+		goto done;
+	}
+
 	memset(&rp, 0, sizeof(rp));
 	rp.max_handles = MESH_HANDLES_MAX;
 
@@ -6979,6 +6986,13 @@ static int set_advertising(struct sock *sk, struct hci_dev *hdev, void *data,
 
 	val = !!cp->val;
 
+	/* Nothing else advertises next to the train of a PA socket */
+	if (val && hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_SET_ADVERTISING,
+				      MGMT_STATUS_BUSY);
+		goto unlock;
+	}
+
 	/* The following conditions are ones which mean that we should
 	 * not do any HCI communication but directly send a mgmt
 	 * response to user space (after toggling the flag if
@@ -9276,9 +9290,14 @@ static bool requested_adv_flags_are_valid(struct hci_dev *hdev, u32 adv_flags)
 	return true;
 }
 
+/* The train of a PA socket has the advertising of its controller to
+ * itself: it uses the first instance, and Remove Advertising would end it
+ * without its socket knowing.
+ */
 static bool adv_busy(struct hci_dev *hdev)
 {
-	return pending_find(MGMT_OP_SET_LE, hdev);
+	return pending_find(MGMT_OP_SET_LE, hdev) ||
+	       hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN);
 }
 
 /* Global advertising, enabled with MGMT_OP_SET_ADVERTISING, uses instance 0
@@ -9757,6 +9776,13 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 
 	hci_dev_lock(hdev);
 
+	/* The instance of the train of a PA socket is not dropped below */
+	if (hci_dev_test_flag(hdev, HCI_LE_PA_TRAIN)) {
+		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_ADD_EXT_ADV_DATA,
+				      MGMT_STATUS_BUSY);
+		goto unlock;
+	}
+
 	adv_instance = hci_find_adv_instance(hdev, cp->instance);
 
 	if (!adv_instance) {
@@ -9926,7 +9952,7 @@ static int remove_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	if (pending_find(MGMT_OP_SET_LE, hdev)) {
+	if (adv_busy(hdev)) {
 		err = mgmt_cmd_status(sk, hdev->id, MGMT_OP_REMOVE_ADVERTISING,
 				      MGMT_STATUS_BUSY);
 		goto unlock;
-- 
2.47.3

