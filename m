Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824761;
	b=Mb6hA91DXdZNeDt/ZS+L7PWXWlV5jvBg0f57cHbUzAe48nbAmCratBJhO6lKBDSKPNxA
	 7s8jnLgNrJ69/1lS2kDIBFpEE/qBLLEm1FhKMFFN/nw+vAXlEt658+FQ8dtXMONGCCiv+
	 b8xeHJYZ7Jynv09wsVTYRfI3sY5uhvD33RDEHxO3Mr71uC1bvrgmePLKqbkiDBllsu0mj
	 xo3V1vMqHsl+gYra9753s7/qYTU1ZYfY2Ts7Y36aSwdRtzgnsgxD2KN+qMZ5xZZyr+aB0
	 JqrbFQOF5j8JPUK/aPd53uzw2pge08pNP1iij6P+kgJdR9h9Z/ZJRsT8yLY6jkv9AFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=f1qmm0W4omX2SC1tLx71yMb9/wHKjeEgY6kXcrOLz4KSUxLj9KOYsYrCVF4IlpB8iIY/
	 DACndSGo/r1jia3YtiGhlH3LV8Wz/1ZBEuFXdDNchZCiwdz0CfXRVh7paVOvBcJQvdQBH
	 uTajirBk0KW2kSfnDz+JkhPgQKO6oUcCf2nWUPdCgtLlMo4bpA7mtbggTux1jOGUFVVAX
	 buh+Q7rrL70Jagi8tgXpQX8DYR0layJcgzDKCNaJUWiOXYYOi81GUu1wXWRg1lpRlVpTs
	 lVEHB8mnYOK1KeG6Y1aklT0fhnFwW0x2+z+tBfUu4TB5Ey+aOJj6BOxUHej42jllr1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgYwIikN;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7F3606A335
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 13:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7F3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgYwIikN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so1070295e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 05:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824760; x=1797429560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=sgYwIikNPVyM/hBrzHOywlgE3GFG6/U17Cut54GVMK5gwrAyW9p4mgXnsVfCjBTFHZ
         SappLKFVu7jHU939PPFPlW4aWKFjAopfk5UW7Z3UlUEay4KWB5tCVwBSFjVGv/YDRwtn
         NBwz0TAtHfk8SlEs0+Eu1injnCt28ngyyjxfOM4cRzPN7OZmTKRTSN6+4OPIPlr27dSg
         Sx+kgoAVqpClzgaK5eh4fyAi1dZSwLeHOKEGq1z6D41O5fFMWSZU0j16XKwdRsvCBxJr
         GuGBUEVsTyxkVj2KXqzfaRda6jmLhpMxVeqQMJmdOYDUYIEeaWaxVSZBQURm+ei7AA9F
         ZLlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824760; x=1797429560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=pAJqenSadczvLxaPW7+vAnbqKDvmw5WRMInSR5yscjztCFP/z6YspXGgEWxtQ8QSgF
         99pXWTQGSXa5rkecruj8qn0dwtsc+U8r7/6ceWmt0KXuRgx2L70dVYyzZMPGHC7Db6yl
         oF6hOLx13hrpsEVd+QtrT0SfqkGvGUw5HkYtEhKjSADZCe9zsAdSaFTH8yOdU6NKeYAB
         lda3lykkcPkDK+kuG4XNW6HtMoOXXfMDolvrxi3VvVPy+f6+65rcG1zJPmFXJN9HzXvB
         7Y2YwUucdNch18mM14NPy9CuUlfRJf6jrTMAi2LR43WVMxUZiNK836+yKVvZynowPZY5
         hqvQ==
X-Gm-Message-State: APuU4Z/L+lWMz6SCZEhx2uK/HD7M8R3HDBjG3nxnlpziDGFAd/bnVLtO
	0vpNscLddeUF7em+cBjJNhXrFmt4SV5yIWQDrW534ES/QqjbiXWs+w8Q3so283LS0z8=
X-Gm-Gg: AZFdTZfC8Om7rYCZPvGSDS7A9URpGH+OMQVJ2Dbz2svs000Rnn8XQqfMuE7rxMm8HlY
	TxD5Rv6rBWw+vEdvQhtItS0o0DYlKimzKhW0whNaIB+TflnkLbcSEOcuEgnxe0V2XmvXAB12b7h
	/v4zHqAgRNMF/Kttu9GPnh8jLzrSnUSmIkAK+7ihzCfnYJi7Y9vJPNsESTg49TTb7HA5IPDM3a2
	1Dtx2YZtmf1sX0sz0sfXQkJMivdN9GaefyJVNK4EMrtAtZkSmtb1Jp86Ayqao5Y6vz2Ll4CiKtB
	axwWjO/euKKbBY5jAsrSFbDkVWPcoU2UfAzzw/Z4yh7MNoXRwcuWsV/B+esn5HV4LEy9wSeu/Zt
	2xE44eqOjDQbMHvLg4/TCwMEnrn+Ge9GIUdgDPQsofvjd71xP4cCEvIsRRcZhW/MAF2nK7nsRLE
	5cD1Art1Sybk2tEvCBL05SZlT6JEPO8XrLHR+fSWgOky3434i2dNNJjbUJ9aNTxc+0rGvO+Rtuj
	utM8TEFe9SSdyvhb6JqQFuaC7ACuCWWqbOQAbVAITxRr/C8BDYol7qR9yLgMAiqOa1ZN5iZwztD
	XMC5DgTVP8z2VqLRZPgLz5XMvJ6/vK2bBND06gTM0+V1cbCjiDoj
X-Received: by 2002:a05:600c:a211:b0:4bb:b39d:d447 with SMTP id 5b1f17b1804b1-4bc11ef00camr16690145e9.1.1796824759800;
        Wed, 09 Dec 2026 05:59:19 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ceaa10sm36897445e9.6.2026.12.09.05.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:59:19 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v8 3/6] Bluetooth: MGMT: End an advertising command for its instance only
Date: Wed,  9 Dec 2026 14:58:44 +0100
Message-ID: <20261209135847.692804-4-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209135847.692804-1-rolandschober1968@gmail.com>
References: <20261209135847.692804-1-rolandschober1968@gmail.com>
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

