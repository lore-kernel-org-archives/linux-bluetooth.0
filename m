Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882671;
	b=ucjg3hPoyHKP6shONUpOQGN2Wu9iToIuMordYU6CE0Y+/JjUgtX8RekLog1RDjVSBDE3
	 dO3NwApqKrBJkFuXECDc50yK8BbU4hy3//CCVs+YyiT9wWma0wGaKfnCYp2ROFTZoYBco
	 B9FNpjeZnVSfs58k2nojlHfQMcBEAHlRsffKBnqM+tbUO8fZskocbMvSQtsqBWph9cD7j
	 EhvTkx2t4nhHQL4guagMyTxasYwNcZbAoWCdY2V3ezj0bIO5Va6rp0axErMpTgIDGbYc6
	 UNBwvs3U/CxkQ/a07iZtwWMHs/sTLo/hW9i5KEGbEtxHSbZDwdtsGwbVbBKuHUcyN+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=4AUEAC5XVI2mognNiGeR4VeYe1pdZzyqnMOzIF80f8oNBgoEvmB8e+52efjUp6upeAQf
	 JM84nJUhBANEUWTiu7U1JTK5UwRjJ8ZDHt5ZbM8qBXTgIIrLMm0cA5M7BXdjLg4lbjaiQ
	 kat8xN/TNCIEKGHRlYun7RrwCLBbqAeUnufkI+igdlxswsd3oPBT8wW2aUKFKJFol9o0C
	 cst4wUr0mzyVvTA9hvv3VJmAua7l1OKWGKtcbbgXA9D8IxIG399NjX/A5f7CwwhQxjkaW
	 LqVFeRLelA/GV9mwctZs2Tg+J8ROPTYwF5D17F6xvRq3QLaOTMY82LMvVPfx1zZmIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A03Iq2J4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01781606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01781606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A03Iq2J4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso2113275e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 22:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882669; x=1797487469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=A03Iq2J4b34E+a9Hb2dJi7sfVrToT4ZnsF0CYnkkCC7RdK4cihXdAJ0q/u4C9/Japc
         OMOCuR09ocqwsdHncRZlLTRyvi/Md/X9xtz/vg0ddJQMgf+Fqb7HfKHj+PUnNN1Yrojb
         A8EgtMxiR6PtKDd8ZzUbScLsbFukTvjaB7U3KYJAgYtHlmLMl7CFl1PkDeN46D9kGr81
         W3eEbjEQCjvKQ2qougst4GGV/MfnxxvfYZCQDQ67fgHqwdMN/gzpi5zAygz5SPNMei5f
         mhTd3r+ei8zIiCKeknDLC2lj53Wf8O18r0qo7zCQuDpTouXc3qlDm684RKCoxEya6kMd
         SkGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882669; x=1797487469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=Okzqs+ORhNGXJSKbndRyePyG1AW50TSnoNMlN3KhowXEH9KkH3JT3p41vCVs2h3rkW
         d+6Kda/DNKgbTnlf6auI7v7UQ4VgyJj3w3V5r4DvlnSZc2hgLBnZpt3AqeTyhFUKUrTs
         00RYQDErTCdC+G7QZoI6jvwnOQ83m5jK7RDVzYDyhlg3gZFBfGr7x7iFlurBxOyBfczu
         SUmWwZ144bA0CnkPkAratozB/yrQrRN0Y4wBoicUuK7uli3S9DsW7UQdgy3XWVOh2Yqi
         OZ1Y41ol5cawEY7ESzAUDxF2sBbDvVA5nkJSNGECLBUZTcEgXLjLASNOd6Fo9fY4kEwJ
         9AWQ==
X-Gm-Message-State: AB4q+uEgT9PZk71e55ee/PwLt0noH0SNcEz6Q+X6OGXuU4zpLatcYdIw
	DjmhX6k7O8sZasR5TLrhWdftQJrT8kRqjHCslvBlYyk+MDGldPfq4a2ZlETQta5qBQk=
X-Gm-Gg: AZFdTZcheOA0LywDD7wc5wStn/NQiY7glvvwSZNjyyG3MDwaBJRO5TfOVppjI2fTDp1
	QuFKcO4Zh4wCTd7EkD1x1XZfctwf8dE5dJaMp54ygYHelgq2LdbUL2BoVX3/8SULQ+XBAiQVraX
	MVC77Jy+AQ+MAFa8ZeaHTvgdh/b1obrizjaFJkDZ9V8luTiUxHfZJGiF78u8vcDQheXZcoJMX7S
	dnPcqN9jF9rFfVJXkbiEVTox2buYC2URtTNYBPFvOcqnyiIONAQOm5qGa0lGlLuAndZQQ/ao3wB
	yXpExArtDBKebCPJtKkrzkYRNioDL62giPzFpve637KBcmJzlfGvSxD9W3eyPlR9q9fq/EbOU4h
	yzwcAcjLMKWngeewC5UAZm3H6tj6X9NDGhcf8WoFtZ1AczhVUUtyglyh8HTsXF72ch5PJx9n5w7
	R/o2TkIyoAjMnvxLVRxmn44HTXbn94HaIp4MWKQOYldX6ML9Q2Ssp3LyPCWFik3S08I+ywjbqei
	FBR3frUgxIjQbyQehZSSSNSWB+Jo28XrnTFUhGesM2MWVzF/opZo3a/+w9ttMwS8t3C5fzG6pPr
	wi6Il7j3BmecF4tjyHlZn3GemiiKAeQJJeRcreUjw66qkvUf
X-Received: by 2002:a05:6000:26cc:b0:4dd:a1ee:20a with SMTP id ffacd0b85a97d-4e0f1618e2emr5532325f8f.0.1796882669389;
        Wed, 09 Dec 2026 22:04:29 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a6:8700:5cbd:d9e7:e8c3:398d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm10490223f8f.28.2026.12.09.22.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:04:29 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v11 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Thu, 10 Dec 2026 07:03:59 +0100
Message-ID: <20261210060402.423651-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210060402.423651-1-rolandschober1968@gmail.com>
References: <20261210060402.423651-1-rolandschober1968@gmail.com>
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

