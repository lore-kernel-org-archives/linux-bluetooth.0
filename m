Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922985;
	b=PM9FTnoK71PS+sm8HX/+Juq95vt1VyF80fj+/L+Q2RfXZDQRFvrnkFEf0XQNP7Ep9IDA
	 Ck0Mcb/IwU3gVRdXv/ZMRwR7+8i/B8gBBrme+m05pjcWb5M7WXf0g34gXO4auX7AUCYPg
	 shUEsxgnBxvzPVeCqcOkP/bB+KYdikUhkeOP8HsRY24B+roXI0DuqZIO9ohfsw2kR4JuW
	 ZEFwa/A2d7eynXhOrNtrKcWPZJgoZU11tMRPRc+GiLtutSKFUw6tYLljbgdDssnI9XdqP
	 10/gxxKOQX538J/hoeyWPKx9XbBge+OvU54DtqdQKS5tbafEKMZ6MIcxQaX695EA0Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=xLiLu4ZskksHsTV+Oo2cmCivIUk65SVCglCURiHqOiSWoq92icvKs/v5SE95jllY/A8b
	 xRWQ5hpnQO6l9akdVxrkUruaz+Gwf9lwYSsKun2Duu8jEaj5KYpADPd5dSqrDlKTIuVvv
	 UpsiKIoTsMhCZR1qllG7YhdkzmCDuhhbC/b8j7lVnnQqxQwm3OHI8GHL0S3wApCWUcShS
	 N6s3W+JbLHcN0dsRVDFmS/E4Srm9BclRgqsJXDOb6jZurUt57Q7UOHQyBzBnGgRqjdmBm
	 otVNZCKgn1wVvi7g/pOj8R9FYj9OKr6rd4c7Lz+5gqpe8u+bGxcCrRiFY24W9iN5rbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECzK1hDb;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1F1606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECzK1hDb
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49d611f6938so142849f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922983; x=1797527783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=ECzK1hDbDAySn0Pk7hwsH4DOHuK7+2r3lCXFuO2yIjAhAtt7gbvTo1RgGDBkRDx2+8
         /poHZSAjr8+v4UG92nKigO3EFKBzSn8AX90MaER2+1fLDxJKHfsXdaDufTx9At8fn2a/
         DPfHw7pv8fyWBdtOVL4ywpLwzrtB6ia3ngCMy/pFYCtTjljOkVwi/IleMBdgW7unnuFK
         2sLWFOfdKabSdJ449DlwniCQcw/l3OcS9nmFVBN79w/J4xo8mKQ0LvS6pQls8mhh9EEY
         5DLg0alW6hhraMW6l4bBVdvuJtXp8XDw2qTjNojOIYhadSKzrde8/FyVSA+qArJy7WGU
         BQ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922983; x=1797527783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=UXAJ83ig5g962BSj8fB1JG46GFMhVTObW8WICEBVaaLpEkICDxufS3qXMZwI3c4IN9
         SwOfKPf1dCQrQJBpU0e6VaVxPuKeve/A6k+bw6yJdiU2cX4B7j4NbqHCC99fmmiMHKL4
         bkvuxRPoZQWb/3H7xK4zggWXwaPiperoxhJrLqng8ITe0P5S6h/4eVYiWNx0cogUalN1
         1sDDviurGqPBqwcIHmX4kPGp35yr7u9wfMyv7RmlUZ+yf14SjQEP8Id8Eyar3KyonDmO
         mnBFdqH3gSlOhXgXCSgwKJp8Dzlufg6qQnXt7s9/L5t1KG9ZcOYnstYcdEDKhnGctwE8
         8gRQ==
X-Gm-Message-State: AB4q+uHeNuurycLun3qG5I/Cu/d7Ariuc4LsgC86a6xJtNcMFWcT7Ijx
	dsa1D5veP9WkBtBp0Q3X2RI4CuorwwQ8eu4UCxaeP8n+KU1xuppnP3l4MkOixIvk
X-Gm-Gg: AZFdTZeaWmCrm2ripxX9TcNxpXJEHsmfFvYHKM5o9GeSSTZz7j4yfxeuUrAuHMchNvS
	xAEUtiBQG/5pNl8PMo/2mRjBhkZeKMVSNiJ6T0zHeZ3FQPCPHTD5g0SqkZ3DiaxHvKArhe8+O1G
	6P06A6buXlJ5q8CJf7wCHdryzo8Z9Ct1hmI852tBFG7pRT5xiT8aniB/W3cIYu67uXoKzrPN2Mx
	AZc8oaSBikz8QwiTkJ949lXQQbBL9DOE/7G56Ng+oSepdGKnM7IKw2Io1Cb62xmQmv4YRtf2e06
	NZxSwa1avDXFDpJnW/Re+5102iUvKMNDTdFbnH8vDHfC+o+c+8yS2gNdVWrqQm8gIgQcf5AdJ2O
	nISww8qKvR0xP5GwHzcim06I+j0ec9BZQXFwjXCjmW/qpuIgVqMazS4arlIJ7SVRiQSJbUl1AHJ
	RbwS/pr/Z2bhMfUNZv7RQweo5+9qg2ehGtX0GhVFOg0P3Vy4rl9syplSK0ujRRsH7oWTTtSeaoT
	vIV9xyElMT/8WVSmIrK75WZFgrNtRHgzHhGo6jXwNwV926a/Bab6uE7323Mf4s6ts91uZpRX7ZF
	tc8nezIauMoVd6LGxfqdhW1qR1zWAy+qecR0NPFmWK194fdxbMei61RMhOZwS12Yt95zx/A=
X-Received: by 2002:a05:6000:2211:b0:48e:6651:d82b with SMTP id ffacd0b85a97d-4e0f4a34335mr8839320f8f.2.1796922983428;
        Thu, 10 Dec 2026 09:16:23 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a6:8700:5cbd:d9e7:e8c3:398d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm14561382f8f.37.2026.12.10.09.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:16:23 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v17 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Thu, 10 Dec 2026 18:15:51 +0100
Message-ID: <20261210171554.995660-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210171554.995660-1-rolandschober1968@gmail.com>
References: <20261210171554.995660-1-rolandschober1968@gmail.com>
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

