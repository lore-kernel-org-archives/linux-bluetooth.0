Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894241;
	b=d2f6Km9DhTgyR4UgKDpZWrEq+KSIViQ2dapW/uTf6fBw6aohdAhYyR6zI9fofakE0TxU
	 dYcQ714pYMRVAHFHRG+Whbj1PxRLXSb0JIitESo47vEdKD3SuEGyIDSbO039cLJwm1oDp
	 xM01r9ZnBs31FgzmDUPXO75X/SUG/ZAbQjdnIUcEOpVBmhZx1nuCVPC1A/BBUMesE/9rC
	 4MM1V7V22IsiaY9CdZpQ0j2bfhVYqBm5tFHPXTOr9ukroMGtPLLEr26eHGw0ZiIjWKe7C
	 OHf6Q1dRKqhq6PpBABpu/Pr4xXnb6ai27E3lWSuMRt3t6qHT9gG9L7uDVUzZQJQgs/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=Vf5U44fq7HdT9bzOASPt0rpIz0PfXyQjhIvTC1QZZN35CB/h5tZVPMuTTU9hrnBWFeBn
	 9uocXfSWECN591sK4U0rqtaf8qCpUhAK1bPIqJJzJysHpL2ZOlEnWLuvwLToo5mRD79EI
	 0Asp0vmSDeyACo7sZmORw0rXJoELVQtA0heqL37CA41tBq+Rw3WGpMcMJ3rrYGwOuwb01
	 FV6p732zxaVT2Run5YSf3Y8cWKjacMFTX+VilBhD/i17ngReUIqAljOhUGsOIVi5c6TpV
	 IF+hIFynwWTFIBd3d5V6Fx7LEJZKvYqNNlMoZO5I4/yXWFngNSyqRztw4hjlBRlM1bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUGILi+a;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF63606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF63606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUGILi+a
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so1133805e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 01:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894240; x=1797499040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=aUGILi+aK1xWElo11EaCtfm27A8POwQ+70ZdSHZLoIrZHJnBJlHPwy6zQnhDMkkfDr
         iylRNfqP2ANAq6RRNfnjfUlwPFWD7Vhqgpyj5fWcdHCOD0X/ajtA4AJMDHrO+lBJ9ne0
         /c4j01J/u1QiddGYhNeBwaXAbz1BPs7bJgz9FQgiqXy1z7qumje20iPM+PYSSAroK5hE
         mc/GBOHQylhGvCovTXzt6PIYgp1X4nFCOeqAxcRJk9Qmp8oUYjjPuJ5zzgmfdXs0TTA/
         XpcQRzVZV+g2hPs4awy4IpSP/v6zIcKqWpzRHmLsFN0IgZ8t0+wDiA91ixhVkz59rvdH
         PehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894240; x=1797499040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=Hs5iksdpn/DDy6VQ2dJFdvsLB4ColrlvqoCm0fNB4ExaTjfDcckFYb8IF9E5a/OATK
         uh6Abdn6qX4GzWFizxTf3L0fhSXCp4i/SX4IfFvIUKeSJ1AysrkTU/lRpMeq8b6fS8/M
         pQhlBAwPdBdHPvqp2ybThZaIJDFoK8n9RSidViIaB2T78QRCdJFADozsvo14PczlO8U0
         OzIeyrN6LZ6a6X7wKf1Q5D+c5VOpWGt6mGNMTRPQpuan4KM23NBpZN72Vyjs+yF+29+2
         rhPeFCroOG2505mEIyIrr2CCbLan2M8x7k9zD8gGgpDzT8wUodyOeAo7pDjNxZQVwbtk
         9ZrQ==
X-Gm-Message-State: APuU4Z9jkgtot2uwxTxprAj4J9Y9tqjESuSRUgC9vvRoz2OANnrLE+lQ
	Ace4KZ5wCn0AMX64vlts1HaLJ36n9gNyVfPcC6TPzNd4sj+LqTDevsP+EvsTi43iBGl4ow==
X-Gm-Gg: AZFdTZcECmhu9bYzHHFGYocDbgFQmkgTFCbNZwcbvBjiqGQU0c50naKMkspGIEST1v6
	qveI9+uTgoqrLjKPt0pCztHl5l85jZfBhINbOscafGiL36B6PjM+1TnO7UnM+053NBbPaBjuL2q
	mmTByAW0U7JqlHxGFOsTXFD0N441REiJNnRg1kbndDGuQxtrj29ElBcCjYU67WMZXI95LlRHAhF
	0ByVITEjDmRSuyH/j18I+HUNneeUDtFCpgDOobwOQdQC/K/rlGbPbbGpszPC8co/++bvENvK3P/
	UyyVIGdZl+XzD0ceIUtil4iVZMvKJY/SjnYV0IwwppxyQgIBZAmRhlhy6qXRF5tek46eg7A4EB6
	SkNwkIXfIsYEOmg/zQEaxjfuXVTKJL4MuMYb+rfZf60e1EgE2wsHy4hHQiSnt7Q5oTc/kO/0BSe
	mPm1LhbJp5Bo7qEQ9TphroGXI0msri+KIQXhW+MBW3mbeJaTRyxR6TMABx0sJ8mdPN/X6e916Z1
	C2lVzStuA2OPpVAXjoL+k4yYmQfGx+qsXUKeV6dtKenBXtiVQDj1vn3qiql0xIZXZvKZL3IUOei
	xxgaR6lB8w+h5kf806EBF0Zv4H3uVf/1bEqZCNtn7rJg1o5cgrO1bQH0
X-Received: by 2002:a05:600c:6a9a:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc0ef1e240mr67146805e9.2.1796894239635;
        Thu, 10 Dec 2026 01:17:19 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm47966735e9.11.2026.12.10.01.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:17:19 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v13 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Thu, 10 Dec 2026 10:17:00 +0100
Message-ID: <20261210091703.531253-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210091703.531253-1-rolandschober1968@gmail.com>
References: <20261210091703.531253-1-rolandschober1968@gmail.com>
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

