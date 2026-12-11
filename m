Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981220;
	b=wjIrSUOLjqc2uvrAMrCriahfccTXDx6Rl+uAfBi6pPJUE76wnzKYH45glqYE56Agbbfa
	 PSNPlrkfqQGAGzULPxMEzBmjAMrI4y9spmIASFoGw1kbxr/v1dlcp1NkGce64qVr3K3oq
	 YJTYS8I0IgZqQIGmAWdk+Vyg6mWA8TCMZaEDUDTXU/NZ1AgKaIzlY+JNRkJIDxZQkten7
	 H/RSZdec5MrHJo/LRDRSgpD1rs4MduhUSfhEIaPn1YrKvB9hG2TyBAI84U9T9NBQ1u7kx
	 uZOcLtjhsdvzTXnXbgkF06GgRLWPdgQKtgxCvPZGjJ0ErYrGzGskveiKu+JAcvMmcxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=YoMMII1yFb35mOPcYEg+5eDc3YHXFs883WdlnTLGwIOzLLzAJgesvPAWn9fYUlzgG2iH
	 /rckPGZxtXoBVI/Ex9uBdLZvp+7Y+fEu/M8vPBgJZZ0IGFdX/lnPXs8UruOUiyoxzQM4k
	 s5ODLgYv8SgDm/heJiZBWQDbhT62x1vOtQukbrptKn9Ky2/OvFYPjARRawM6h6Uyunnxs
	 YQk9/fgUBJizIujOjYoygQBCLRqoK1ivbAE+IfKFqyzOkApPqKJkjEItpC98lFQCAi+d+
	 pGqpBpN1I/HksX5rqAN/Xhd/MXS2leeujOmjzKrhp1lIpjNg/aiMw69hSzWBKQjbVHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LPzlzX1H;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32960606A325
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32960606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LPzlzX1H
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2ab0e6f9so231455e9.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981217; x=1797586017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=LPzlzX1HRDITvaeh1Ij6sXGoS67PgJs/pSNPSVWRvzBM8N0iHXIQqhEf+SfSSx/9HL
         L0CPn+RpUJ9eEJWqU8XvsfuGZibOSEwdPFwkAbR7Fkd7ow4nwwo+xf1W7HfEKav/+vXW
         1PGo1+mJ8nGILx4DfIOgEab5dV/L0KIPV/r0jnhGBIllEldpdMmK10ghwkZjIwCqX48y
         FAjzYLFOr5s2dBH0SML5fSx8Hi1tyCa75ugvJN3kD6ZS7OkHs4PBNTCMl94xzi3jmzQm
         EnP3VJFsQyNprz2Fya5FFiyn4ORPTSJmGJAiwP+dd1eLSPv6bfhRKkCf9CJPw3a0QhKK
         JN6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981217; x=1797586017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=u2tjh+RbafC5oXcoJM1nzhDWmmNw++85jASIE/QK4csg5DRJSd+FDL2Od4k8tW8je5
         +uZDHCs6+gQl+d3hRD+BWwswwWsNrVBI+p5IgWn6YpQZQ16NQsNsK7u7A/zUo8lCGdc8
         ICxTzEYuEiUxIhL0+0fnphIbBZsqokU9hbgekA8R8hUOh097sqxW/3qBJTERyMi3nOB5
         Lp1ejD6hcHUyuDjMxCjsRsZGSDhZp3nu9lY64U0yX6vmR1dMHLdxsHGNoCdkSbgAm0q2
         Z6K2zZfIPXmfod3em11UlYtX31nPLe4Dr5WoaM+YNEEKLOuYPya6Ivo37L9RXU9urJmi
         KAwg==
X-Gm-Message-State: APuU4Z+BXdD+H/gb3ejkq2X4BaQRHWWhFPNHyUUCWbZJq8epGKuw07mU
	bTn6gWrK8l8hlBeXKFbQ25DUhb+G7Mg5TJnJ7cjBJNrNKwM2v4x1UoOAzdwAh4AKYK4=
X-Gm-Gg: AZFdTZfR5QguTy53SAxR8Z72R4Yg5ziwSI2gaHVRazKWyqZCAnbsbcu4J1Weo0dY84N
	r7HsrEJIRHz7aXaZKVjJ48nxngyc/OTuaii5TlAeyuGUR53esIENdBlberivZX/N5F/IhdVdj3J
	4+aTw40dh/rTfYHzxddoH7r546XABxcmI5QeR63/mGaDqR36S+MPAhdrwssdFyhfyM15BbaDCdP
	yEKXM/AoTAVj0O89LDd2QVdbyojSQRs174NMaVkgroobf9qouiM6eJHCaiTK34rddxyeNrNZyVy
	UHHdi8Kwu468HdYkQqrRKnV27Hkaf+YkfLToeAukY9ej3H7rmbo5iSYd5LXn5fArAq/VDPPDR1D
	6NgEL6qJNlAYb7CHxCEoB6gM8cXxQYF3eFKlpp7KgQUG71eY2HO66KEcZXZz2g+dK9mp5Cl+afF
	b58oalTYvDaqb+/okkymFWIL9Auox8mvfiln8RGwHjwd4gtG+RUnz9Hq+BYUbt6qd4Ajg7MLNtS
	aedPBDz2HDX9wuh9doL6L4CKLQ/EdWgA3DIXcD5vO7RC0c9AZV5jMPeAvhcOEGC5Ej3/mCGeeKt
	BmE6Q0ZOYA0Tl1Se9r/iVj72JgAbpe/fKKk=
X-Received: by 2002:a05:600c:604c:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc279f9b3amr21784735e9.2.1796981217495;
        Fri, 11 Dec 2026 01:26:57 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm34573635e9.0.2026.12.11.01.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:26:57 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v20 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Fri, 11 Dec 2026 10:26:42 +0100
Message-ID: <20261211092645.139008-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211092645.139008-1-rolandschober1968@gmail.com>
References: <20261211092645.139008-1-rolandschober1968@gmail.com>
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

add_adv_complete() ends Add Advertising and Add Extended Advertising
Data. It walks all advertising instances: on success it clears the
pending mark of each of them, and on failure it removes every pending
instance and sends Advertising Removed for it.

An instance is pending from Add Extended Advertising Parameters until
its Add Extended Advertising Data. A command for another instance
which completes in between takes the mark from it, or removes it
although none of its own commands failed, with an Advertising Removed
for an instance whose Advertising Added was never sent.

The commands run one by one in the cmd_sync queue and each has its own
completion, so handle the instance of the command only.

The periodic advertising commands which follow rely on the mark: a
periodic instance is not advertised before its data is set, and takes
its parameters only until then.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/mgmt.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..107d0b1c3dd2 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9230,32 +9230,31 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
 static void add_adv_complete(struct hci_dev *hdev, struct sock *sk, u8 instance,
 			     int err)
 {
-	struct adv_info *adv, *n;
+	struct adv_info *adv;
 
 	bt_dev_dbg(hdev, "err %d", err);
 
 	hci_dev_lock(hdev);
 
-	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
-		u8 instance;
-
-		if (!adv->pending)
-			continue;
-
-		if (!err) {
-			adv->pending = false;
-			continue;
-		}
+	/* Only the instance of the command: another one may be pending
+	 * between Add Extended Advertising Parameters and its data.
+	 */
+	adv = hci_find_adv_instance(hdev, instance);
+	if (!adv || !adv->pending)
+		goto unlock;
 
-		instance = adv->instance;
+	if (!err) {
+		adv->pending = false;
+		goto unlock;
+	}
 
-		if (hdev->cur_adv_instance == instance)
-			cancel_adv_timeout(hdev);
+	if (hdev->cur_adv_instance == instance)
+		cancel_adv_timeout(hdev);
 
-		hci_remove_adv_instance(hdev, instance);
-		mgmt_advertising_removed(sk, hdev, instance);
-	}
+	hci_remove_adv_instance(hdev, instance);
+	mgmt_advertising_removed(sk, hdev, instance);
 
+unlock:
 	hci_dev_unlock(hdev);
 }
 
-- 
2.47.3

