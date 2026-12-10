Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890352;
	b=jmF2/A4iR0pSJ9BtFp1Vc9mwGXdvsib73zvo1P0d6quO/IuI2VoBdtMB22slOWUU/Leo
	 CTYZOOAkChei+a/D2RUlWyYcJutUN2kjgdMO16yn36cCK5WIFuPW65amuiROw1dntVGzp
	 3Cn7r4DWt+4i3gCMajCMYuC1Q2+iqTrWQ7vxZxApyGfsjxiTnfykJ7LKXh/rYzZKMbIJd
	 +FP21eaemX4rc/HXOH+XsWk1Lek8VNsVGnQb0W7rdraimw2myxVd1XdXQXE0QCivwgCJh
	 SnqEub8ewGr2raMmdzqKUIFjgC7adfc2LrZsFfxPWjKYUfAlEeoqsBCd4Ib3XWvxteg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=3gq1DA+cc+r0va54rYohpGmEZufOUY6B6hwrIHigeRG8xDQlXqN3dUAVHB/jMpgfR7PL
	 HaqxjjC9cE69+7rpVVcj2W9rYQ0DTLM2gzy/n2fLR7evt1SlEerivv9j2PcBqCUvaEyia
	 g6TBVMz0ZhofbPUWh0jVi1e+0uZGnpIadxJ1L1u1UnTLxYTt6V5FGdurfzD8yAaTp46Ic
	 8iR3enAs+GwFDJ6uxamaA0DQbFeX/KUbb96DTzjutzqDEPdfpzZoJannCwulybwhku0lh
	 pBnKW36X2aFh4iJRDVFqGUXDO2eDd9feD9vKZ5vRviOjffJUC1skmAevSX0XAOC3NKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILGZzMDL;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA74C606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA74C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILGZzMDL
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4dd794ecbbbso170648f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 00:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890350; x=1797495150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=ILGZzMDLgOzmZCtC4/A5pRZdSDg0OyJdWX/FAl077F0v9x98HuJC5Wfz0VS4MqrcJW
         IOpMnctKnk3A9kuGwzlZPrBNW+2qu4A/nLogKrNLdn9GXHqRTD3OzuVRfZBVKmqUWNBM
         EP5bofv4HH3oQTo5xtmRs/8YoYSG7Yy+BXmoguUM82TVUfMKD0a8pSqVfvgCRgx5uyQ2
         rDgAfLwo2lQfRHgRaq5PsJJlJcz9kW+0cLRpjqe+69A6eABJVwuuF77V1soI3fe8Q8Jm
         L+GFW4WnC8UEE5DVp6GGaL1caCLcU36Js2PQL4tZgw92zV3mwrkhRGAgMCHZ0jX6zsPt
         9GaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890350; x=1797495150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=vBYejH6g2moQVj9LyqsHPoGGo4M7z5d4an839sNkm9sbqPyjhkPveVr/lM54iJ8rYS
         8Odgn0AABvut4z3QyXqM8rFxzlhz3CaePLfBBkEH9iyV6vMuRU13z5/yxFGcaa4cI0Bk
         wEYdWiA2ZfwqmEuCJqrQAzgZfNmHSiy3Y88Yx8byF9lug5GCUcDDHEWBUWycDyFgCpqK
         Y9i060bjoSCHzmTXKKrCofkXDvZWtjd+fWGdz7SZgpr4BVCmqpV8s9A014COpoVgu5Zu
         xHgVTWhH0tvoXx7J3+WnfTRy4RwERK1+00NDGVv08ZzpksHVn60XzNmf5ATlOh/eyX+3
         v7aw==
X-Gm-Message-State: APuU4Z+QCAuJefg8gO6z//zNt0C3QoSlEe+PNW0lk3U9KFTYvUNr0VgA
	UzmiPfGQAFWRUPrLqrMgknEZ/Jr3QLIma79BLq5DpcAG4qm2xEHHGWvsi5ZUqT8MzcnhhA==
X-Gm-Gg: AZFdTZcTipn+DCPTTUsMPvY2vBkkVQlDUwb+kFoAhYldEofNhM1byqGYdj0L41RFHRO
	ghjdQU3q0y0VZyyjN0QcKBzaSUH3nG7iGAlIcgTZy/6LrYD1XjNMy7uDMA7RNQTHPoqh9+G3y0z
	Jju/xg3C9ycJWK4wE3Bf7K/y59TXw4e0KPhyyhx2mjn8eRxocs2maDClNXYpBRGXwxl7/LZYne4
	H7VnM7ZhICYfWYY/Y0toIhbGJ6Ioem/rQVcsnWdg0zvxX9F6CEWHGs8QaJSas5tVCwv3vMrSrYT
	lOcea4ipnkL0REHbOcLWJtkrepvQ8rB9DmV6hGZqpoZARJmMu8Z2qaYcFZ031gXhmQYwe9ANPe0
	VBcn8Q/3TT51McGTFfjVL9NmoCR4xM2ECYW4PGP68iizMH7/xAIHN4a9211JIHVmupLcc0mc4Ab
	+7kROl/oMsOGv/OogYTH2SMXdOAcMFZ6DROQRNaEOr26jVdANOfhgoXfuILphPHoUP6n5FN0+BJ
	4tyQjzeO2kYNiVrMeh9IVl+/kHHNNaisBuUpslsYa5EBDDicq9TDykN0Oz8uURtjOwCIm5o2igH
	nGINU1oCj+YIyZW0j1Gvl8lZXmkC+VI+rrs=
X-Received: by 2002:a05:600d:10:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bc11ede5a4mr44701955e9.1.1796890350000;
        Thu, 10 Dec 2026 00:12:30 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aaf2cbasm30023215e9.4.2026.12.10.00.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:12:29 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v12 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Thu, 10 Dec 2026 09:12:12 +0100
Message-ID: <20261210081215.472994-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210081215.472994-1-rolandschober1968@gmail.com>
References: <20261210081215.472994-1-rolandschober1968@gmail.com>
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

