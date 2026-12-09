Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807008;
	b=d1EHecfcG1bQ19UMHqx3j0oamcqYmZIaNFIvGEpwkAq35gRY+1vzil3nWP8oRij5r65s
	 D8pb0oT8q/9nacec7M02C5H5OQZ4twj7RjNyU/QwcgVQllm4Fb9k26kJNGz5nUgC5br+7
	 UGN7F1CfN4vD5yu/ZS70tjGy7sF0mOrJRnWxRmkNP8M82pteeklUaYg2BIXdYLlpoq7oT
	 ywzbvLccaAHZ0HkcBtvFUI3mGqB6uoz363ttfdKn6NQkC8HFsKPsE8vmLadu9dIC5ZrKs
	 uNEeF68/VbaA36MlzSEhgKbEneVk/8FACw4EOerGmYmESGfwPTTrZAwP7O2g0ERjUmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pm0H+j8htNJEAPBNySpQIE5HLpba+ZXyut0YbirwB7M=;
	b=AnVtOC3Fxx2ypla+yxcIzHZnfTssp6gFi46rh/BzQEZ8YdmwoyZTjfdVGh2oh8wCnBu6
	 14d+AFnUsRF66W5qrXVXZlA2a2jxo0ddcQFgwOBnvSJoWj1+BCb8zPSu2siOZTBcKZcuv
	 v2fFcVbf4gil/pmJFAVbxq6b9BAHBKLcs+Pp2Wa622FrOj47Or3ddUcjQXmJ5d85L7LFB
	 WI8kbIMM2oIplmfPoQwgIabLJfT46cqVoAiNuhNrRgCW/5H5+iLsJh/JaoKYzrRWOIxPE
	 dLBVZ4ddiPCk7N380dby4eH2R+DPQZiKqfjvQ5AJBQF8WXnU9UznpXWtbBxLumjEOmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG8R8Jlu;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647AA606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG8R8Jlu
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb66245c51so539805e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807007; x=1797411807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pm0H+j8htNJEAPBNySpQIE5HLpba+ZXyut0YbirwB7M=;
        b=XG8R8Jlu2+qdkLo0W8BpnwehCIOO5lqnSZAKvIvw2A9Y21ZU3q5RI6Vvz4OqgOaQoS
         5RFXNBq68HuJNV7BnbDPgVMjz2KPOy2rjHHs60UAhUL/oq7H25F9z4jtiv64g1zG+3L4
         vmNfRqnJHyqHW7ZOeIffcHZKI3zQanNAZfGczlAWXIXoM7rQElvc9BZ6+dsacU8ZR6ON
         2qWXqmjnLr6tJHNy1yHH7WjwOR9+kvbdK+tySC5lNDcMagX7FfO6DbNud4hxNprSjUzP
         Zqcy3Lih2Nxl+5G2SeVuZvtahk/lr9rjCD2fzKoV4dG5jk1eMqBDtaSeqTOXEleDRVVw
         Uv/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807007; x=1797411807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pm0H+j8htNJEAPBNySpQIE5HLpba+ZXyut0YbirwB7M=;
        b=WpdRU3Z/mD7HS6DDtEkjXKOLUQW/AUo3NPpOITYmFV6c0havcbO0gsK6m3mUQwjTFr
         IrDJURk3GyRg4kGwZUZHMp1XhDLinT0vtt4EeF04VtPonqOm3iAzCmyrg6IXLtwzynZ9
         0bnPaNH8fd7SboTFaNn2XMqcso1tIRMAVkVFNEuEQi0D+GFzcI7pcbl9vdrtDtlNZuYH
         jQhKZvjBoznPHJRhNzinUmNQ08N26hdwn92/GLnIxkaSz7ECwIvtwgmbqs1/Nlf4V4KZ
         YnOFhBjWogE8KoFDjJ49Ao7EKbDiRBRgqxElgqLLjYVw4CWa/X3zsadQoM0/COZMaf/a
         HPyQ==
X-Gm-Message-State: APuU4Z/F0F3ukQsF+O9DUPjiD2ZFBXe+3qON4na8UjwFtHzGMsqOOAuw
	UKlgjTws7Vz8W3Q5zv0CvtJ5//mGEK749ypb7bP0i+5Fcj4ZpWm7hKAfsxbI3RmzG34=
X-Gm-Gg: AZFdTZcOo1pAMkuy/ERqJLvIJhQr1zlzFa9Ey+C2xMl1xWvyIkstKXa/5lN7fueKaIF
	vVTZWMyVRHdFb6mhQdIg9tAjQFH7I/+BtuEIFiQzZcOvKwJXprD8mVVS+dVbx4y2fpx5KbdQDyH
	FAhoO6F8dK6D2FsKrqOR2Buu1OebhIdUQqjUCuBnOuENDL7Scmdyy7xE+iWlcTJXhYetTigxr8P
	P4xBvPATSiHAIWzMTXTNSMCxBzuPq2xro12XfMSIMkITxBcPP4CZE7/azjlVhExIaEDghnzEw7r
	DcbqHnHSMI3/9nlL+CcZKV7JiFHi4LwT8lIzeCg9fRWKP/CClB+Z2IU3YT+6W2Cc4X0dCVxgiRZ
	T+LPu2CfErfL+TgCAG94lCWUWN0nU6puHp4ez+Eu4kPfWVQBAtGqXE9eCA31JsieobhlgF4YgSl
	nO9Uq16ww9uf/C2qiqNN0gU3RaMgo06BErRcI8xdQs0lPZzRIT7EECDVmCo/ahLQk95WSqqc3GB
	oaQtjj9+pyG8jHA/A5+18aSUKmyOvLWV32sfqPudFTcBrtucJ32ga7kogwecDMnEWxaCTTXAbqR
	ncsyhn3SM+EoTEbz2FsJ2dDl8iteItnkYO8=
X-Received: by 2002:a05:600c:a012:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc11e2c181mr11524755e9.0.1796807006645;
        Wed, 09 Dec 2026 01:03:26 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dacf82sm17823305e9.12.2026.12.09.01.03.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:03:26 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v5 3/6] Bluetooth: MGMT: End an advertising command for its instance only
Date: Wed,  9 Dec 2026 10:03:07 +0100
Message-ID: <20261209090310.174832-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090310.174832-1-rolandschober1968@gmail.com>
References: <20261209090310.174832-1-rolandschober1968@gmail.com>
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
index da53d1718e13..a7c3de023175 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9236,32 +9236,31 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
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

