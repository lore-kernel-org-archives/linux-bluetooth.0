Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902922;
	b=a9ZZXdRfM5DkxhUnmb9mv5M49zc7TSnocFlEKBcNsYny0r/AbU5hsO7vRIb1sOkjMcsy
	 acMEwiyYwHmRuQUE3IW++GTJQ3Lku3h/mzQ01/G0QQy6P/r3jLnaxxhbBcXbIsZI4eycV
	 IiX4rC/Rif2JWwqwLE5R85xbo8lVOVdW1t6qhQ4E/go1FH3HOAH7UAlIewZ6bw90+ZqQo
	 dEOLX+4WJIlgSUAfJsUr2LkVvIo72gRZmxYhQ+uqhlLH4y9eJBXGJooo5yJZ7jLsddcga
	 egHkkEh/r0X0gbhE0a+YsI42QNJPKE0H/I5NnPzxCMYOdqE8nUQxEhTo3Vqtoem7EXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=epsepc65GhuNQ0tTJUiDEGW7y6bvN0vlSbz1OkvxIDanSGNG8cPeeo2JQCa8QgIec555
	 SrRh51fSmqNM0QbYKYCulkzezKi3u5xstNQz7Saf55B1Xc3AwPSgYMdvuEvyXKlXKioVj
	 WKW0rC5DYc2ftxyxrK8DjAhA9LziH8OUIsZXLzrXLl84twQP0JygqJpIFL0w9oFjnfvxF
	 dSTBmzVyCA3mUUvTeWFoCC5+XaVRDn8qHDMi17DbvTQGMxIezH7qZOzHB/Brr6u0+bv0D
	 rhE/bbiUO8nA70ZhUQNcaZkTgFhX7p+rhoachT16C6zX27s/hrcbJlaV5pOqM2Au4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Px88OZI7;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451D5606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Px88OZI7
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso252623f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 03:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902920; x=1797507720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=Px88OZI7C8I7n/spl+NgpZ2ouzO6X9+XJjQuDgKx5Gpty6TpOHIXXLdiA+UzjG4c2/
         kprhev21l3szh+HfnEhDyj7Nc9Z4NVWf48eQTogO/sxAf2lwtxh3Cr12wb83x8w1deG7
         Iox84395mdz3aK8bhLuFsL1HKQ/nSLsf0XpkEwOSwR8rfLpeerTFfVlsnvw69wP4NoGV
         7HF4EsGZy+fRXoCZJZex+ycPdQWwRhVFbVqFNorXD3RA2btVEg7aGl/huPVgc9ynxhb5
         gXlcGO/ilanxVZrtdkY5ikTykbmDcFsctNiWNEQklYwVit2qKYH6GotOquZlRxVOycl7
         fjrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902920; x=1797507720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=o9h7tzfI5C4qEg7EHUCE607tjf40OGyx9XcaK9tpY2Bkq9EcVQ7UuEb5zsMws0WXEN
         yqSQdMOUUBurL0qtGhlGDIlJiUJyfQ/1jdfWg0b2VeMyFvvBUfAQcunJj6Wh9QIZDbGP
         Vw7rPp8vedti1D3bpGS9G46DNalFCR6py9AV4lMWnQQ0TCZdWBgs0fFqPhL8q9cLfI8B
         qVKcoKyVaaljqHF/thGHu4u7sLiHIZdnwSGLkfjyvofqCyg1G/nHe04CTroLsXDqpmFm
         VLv14KoBHUqlMM/eLSur/igOzl+BRdRBu0ZVeJE8B2MgqHzz/vEqTCs6+THdHh0s3+xd
         4xdg==
X-Gm-Message-State: APuU4Z+/JT4vQRk08YJRFOtpxY2W+jw7JfeS4pdyOOrXzS9ktQAxb6Xn
	n5HdzAb6n+wTju90tNrzwxVOm7f/TpODOBLo7keiM69JMCziwL4eg9p3E0uIl1mk/Nb+6w==
X-Gm-Gg: AZFdTZfYSg3oJKgRmLu5HBKNaLn4xKi03t4WfKcGDbWAbGqrWIPMfo2vkwe4KFB3M+v
	dnOpwBNWsufENR55k26iupG8W0N1RqzZNJq5btjTbROM23CFwNd1WjNPWD/FJCTES9nj+FisHKD
	SQfsvomLeT2N9uRgLLrAZEmgQvEcLOdgf6VPOZih4R0MQS6o3UoJJFLvo/SZRx4TYbOXeWMJjSP
	YVYuellGs9rscCe/j8ih0CBQoPMHu8pzQxe3V8e6yzdRwNlXj3Mj3ZTi62nqGibEAZVwF8qQ4rf
	jHH0Oe6TV8rx9DuBh72s8XpaijXVOMyXgnYdLmWxJlKZFsLCQCj6eSb2ZbpES9I4tFAYoxmOa2A
	PQMQ6Hha5dWmAt4xDojHlu6y6yqeSXV73aF/k9I2YjXslCjwQJn0i0nluusYwo0M5rrM2wtKu2Z
	E6rdSublhUgdjc9fJGxJlY9OBEl3HGNqYYi8wQ2hkZN8gRXSQ3zMM42nu06K16VuiaSP76cWQkY
	d1oD5YKb5u3098gtsfbEkTHPyO6ONq5RWF4AnN2AX5V9dAdKfST2KsNOu3N1fgM8eSZQMqKaRx8
	ePTfDbvAhZucbaZ5c++u2H6MrOR11OqiT90=
X-Received: by 2002:a05:600d:4443:10b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc0ee4b33dmr66977275e9.0.1796902919520;
        Thu, 10 Dec 2026 03:41:59 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm53899135e9.6.2026.12.10.03.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:41:59 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v15 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Thu, 10 Dec 2026 12:41:42 +0100
Message-ID: <20261210114145.656249-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210114145.656249-1-rolandschober1968@gmail.com>
References: <20261210114145.656249-1-rolandschober1968@gmail.com>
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

