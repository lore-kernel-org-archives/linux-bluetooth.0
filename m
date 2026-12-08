Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735600;
	b=phELNRkPrmnhCyeVOsbeRY77R/L4zTAj/CEja+UAQZQOL9I92XjA9CD1iI2lM6yLRWxk
	 ZXqrKAoTORk/sjar+pcjpnBPpXqwkWCvLeIgGppECbdPTC9g2Xfmg3UoeDgAJic5C358x
	 IcGvp1aMm3b4wslwL1s+EMyCEXJb2W721yY2VYh3Qo1Q5D+2vg3e9P93zZR5vyu9C6KAH
	 wdrzj52nqR2x01wuo2U+gKiBNz9EFa3KHQX7V6DU9YK1Ouwkls60jI1T5y7KHKWJEO6f+
	 3YajIXs1CXvWXa0o7ehuoQsRLXmWHFaITE2gyJ2578/3gklRDF2e8K5oKLfYgQSFKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RTb5r+3EEtATILbHhNqCS9k2JF6Y4QVzee/CojgXMaY=;
	b=ClUoe27ZLwGFIjLkpNGircQcAY9SZtuhK25axkISsJfrCwoKTQC685NiuecSX4jz1Utf
	 UYDBo5qeeg91QPsnZQyFwC7Fu7TY08SvDHkeDz+NO8vTR3885WNcncgWFgvJzNPVFuR20
	 9diPPgoNoa0wJGX9MaH5STN6fchCV0C44xconpcNBrf1Epnf1iqizwlgbH616Kkfw9JuV
	 WTSkPMNBkxiNZ/UAcW/T3X+/MzG7ZbqwgnAYYa+N6ER04bR1S5Y1v0eLBAlid4E0UiwFj
	 M+gileiRwaKWBSqfxpIbYaE4Gy8dD7GdQrrvrUHT1jw07DwkP0wgaNjhDMZoban2EKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S1YmQl/Z";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309F5606A334
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309F5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1YmQl/Z
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso11468415e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735599; x=1797340399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTb5r+3EEtATILbHhNqCS9k2JF6Y4QVzee/CojgXMaY=;
        b=S1YmQl/Z3jCkFqqN7wOcaYmYEq3HSI6LjQg55qC4k7aUgXYccXqHHIaLiAFeBcIVcD
         q6gWXHmBwTpcRTR0tHOKMi+kHtjeFNNCo7hSiUX6WA8trR+KeRA6+LmOEzRbP8yBCYLR
         H+1ZRbavIrNY843Q1M2ozhir/hiKkziX1CYiaGeAN6mxoqTdt3f9y2DJn+lzWcZVaxNg
         HpPJTZqzxhXFP22wTmeI+/GRUAFkIW8UDOXaXkAku+lHQ193SpBJsbQyNklXjSdyJua3
         Wi9O2gWbyDlOA/B+3ZoVYH7BlLi8Jl3xlctpKaqeuGVnufWC9w80oODk/+IjRzqc3FiA
         0wTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735599; x=1797340399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RTb5r+3EEtATILbHhNqCS9k2JF6Y4QVzee/CojgXMaY=;
        b=m18x0QOmYgwiBCcD5dEoNi/LeY3qtxBZbB2nvqIgz8GdelbohtnXVXef3aGm+3Buqo
         h3I8Et6DQYYLdTg5c1eM5oLHtl9kiLQW/l9PElb5lXy2ULyeSgXgyArvPaISy5DQhyXB
         vK+4imZAIYK1FejMZ7n6NzkoZY1550NmR4uP5lPhp7wqd+6oPt7AFYuf3+1tzUFJk7yN
         L0UV8900YwyBn10Y8X10uhvXhkJns2fnh9iMZRechrd066EHvXPc1NAz1av5d6+Nm+CF
         yYlvYD+ajlfW+Kd3zGSyuuE/I7ERANCbuHHxA0aNXb5bHEA14btrFsu6AwCtQ1WXMH3R
         pFhA==
X-Gm-Message-State: APuU4Z8jLii1OX9d2HKObc7h+MLOpruDUVfB3+oln4cZAOWRYnxNa6zQ
	kU9iJXjre8FAVhw8GrKTz8X0FobD0yCEGHwexmT6Cd1jPCMaV6ybCccFCDPJ8QeN
X-Gm-Gg: AZFdTZdEROVKLNbaTh+W4j+V3IMbHvsDWPEp9myK5v6fUx4PsiUCiDalJNqPYBM7ppg
	TnheS+lJoxSXNn3VbIKJwFYwKBcNqnt25Wy1Dn0x3Vi56DZD2D+cEOKHArHs1y7p9jLRbeefhqg
	1DoR+7sQXdvC10OSkosoeRmoX40Aq+rZ7IWAlFQiT6Pkp8LE1FgozX1G50eJxCnOWfv1LNrhEB3
	OzgcAxnSYcPto1iWWNbONSCQnTdd4m9bc9xAlF5O1m+DM8A9MUOgFbhqv3dwEquX5+LbMEAUSuM
	+aqDfN+XYa+qffrhk02kAjZPZWysbKiHmihPXE1hm8QfHAmS5kmPGKzsnqEzyn/15bwunTBHqbg
	JzYpQTFnZLXwwqWgH5AO5+P0bHcpbw31TUKvhhJs0qXvrvBXsEoVk+VUjEKQu964dCwSm6UcRvm
	Wf4ZNDaM8qLN0J969jz+PCugqw33rkUQenTo0JU0C8eDD7zY2cdrB3pqn+1+AMcjHMazvAMUeBb
	U/0+/fV19tI6/eW4pn2GsXqEUuHyrtC6+L8Ext7HAB/3VojHlSwL12VDtg6MH1myBLHpTM959p3
	04H/5ikMCHGPbXtIQpNS4pGwyEfwt4eavMdoxSbQQA8w1R4ARw==
X-Received: by 2002:a05:600c:5d2:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bbf109ba7dmr150286775e9.1.1796735598385;
        Tue, 08 Dec 2026 05:13:18 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c52957sm51694305e9.2.2026.12.08.05.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:18 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v4 4/7] Bluetooth: MGMT: End an advertising command for its instance only
Date: Tue,  8 Dec 2026 14:12:58 +0100
Message-ID: <20261208131301.362874-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131301.362874-1-rolandschober1968@gmail.com>
References: <20261208131301.362874-1-rolandschober1968@gmail.com>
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
index c97b34ea1f1a..8f104b2158c5 100644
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

