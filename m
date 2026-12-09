Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848457;
	b=Bq2HEChRGFdVm8agskpYEbjrPAvQ0O6q/DGeLwLsmeov3EKUnx/qnfPR6gasCjEqgVKl
	 gd+diunZQdO/t5xiBy4j0qB5H+Ebt/nsvaHSDOsDqBTja0D/CPebjYA0gEnD+ms+TfS09
	 brkn8sBo9QS0m1MmfuLPfGo0FZW12/ftQP06M0W/OuPiw9LN61npb6cSN+HO6IfPK7J21
	 4xwNcP4PRGMXSJ9uBKWfXSGU45agAs5q5wuD1S/Uq/VESc/ibhU99BGLJqOVGnVFOb9tY
	 jNFuaVyJT5/VR7+N8IEUCez7sx6a6+iHGW3KTUeny1LZECs8ih72vig6uxOZ0MYNueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=MCP+0uLDlCBkvGivcsWXDMIV6T91HlG1lSSlX5Y3/VnbAnHMGz2q5xyfjdhaieaOV6c0
	 5cHNsZS16Sl4JzhhDaebd5zIHWih/+hMD3ROo1jxr84yqJJDbqi5PkQYR6KWzSUF2N/8T
	 TAXe9Y8sWArskYwCZXdyR/QyyKzBPc5Jm0y8iGmNs8YSiCjnvpWXKFh3Bbgl0EsuZR7Ow
	 fbNdsJReWZcAU2idaLTJh22JQR/I61/g1LZC3+iMaPH/TQLf7ruvgVG8dHMloHQaHpd3F
	 dm1KmciWDGLSsSXYJYUhIKsGgbe5OKzK82OLbvdwVshZhI2drx0V0STPSXbJdDBkjCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRf38ZEc;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAA8606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DAA8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRf38ZEc
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so1404695e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848455; x=1797453255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=uRf38ZEcEphi15mPQTi0ewZZyWPi4Uqmq20U5t6wN+Z5akvAjbwgcbgn1a6lXUeg41
         EEeStWeVekQR8ucG7XDLvcQWTIKdnU9rqt+/WxkCGfV8Vt54bFfSHejni0xTokdJgp5i
         GKdKQ0VAM740STdW22u30gWoBBMpzCv1ia77iqeclC0MU5e/xe/tcaZg7BtqTy5FIIhj
         WFQz5I6F7E3VkSQGwT23pfkE2/CYR2FWAkC4EEdIHCFQN29PvWcieD0QARoXkbL9jm2Z
         e+W38917+dya+mWUUinwdD+lpeUQMuJ6iOrlaF//7UOVTUHUyJXPWy1QUsSuSYdnJeg6
         BDoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848455; x=1797453255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=YBhfqFmJy+ZTW8d8gfoCoPfb2lpn+bAjo3wUtym8rcq5gCTWDkRAl8e0lGq38hGdNV
         6pWEjoCeNBpbQPE8oq3f1Y0mKPbRgeJZkUP8UNQnFbI0QeE9taOEZh1nC569V2yZnFAX
         8Qpq+qWD2fKEkENc8BanrxZQvZjzh7evNM97U6AoQ+Cd98l0GnQIqyehJxupw6+gFGP2
         0o5BKpjhO9nfQBclLKA2EWR9s+tbMUJxUIUEYYfGFeyRczwkdUhKQloznw31T6YIOenc
         qvz2QHAtlHDDe92eHN/spTgr9YKgT6SXbsnpFQND9rRJTIS/eWw/zF4eQyhxKrWZDQmE
         czEw==
X-Gm-Message-State: APuU4Z9Q7eREi2I0pTjAD/ETEwdxeHXoPcy4jcwuAlRtyRhLRObnmvOv
	vol6QOQxZrspC0d+EVX83zuMWNR2kPKTjEdM/LOV6rTS/hbuUfpqWhzHCtFFY8aW9O4=
X-Gm-Gg: AZFdTZdfuuc45C7XEkkNIjiB2DPjGfTAIe1WQPITFI5Yys3KUUyAIp6xuku6eAcayZq
	u1rMsY0zQJukaGuyVBsNhzhEq2oi/D2Q6G4VnJzOjg6l44opSdvp3tPSqBnMfjmYzwni58XcZVI
	HLTMPBjLgF3wxmdT/JhOGQQK0znGOKMRJy2IJ6fP4J42QexYic4w1gLXhJ7Dgu/CKw0r74H52Ls
	r8EWQtMHaYJ+ETg2M/Z0gnwiFHZPHQBiOSdTd5hukBTSByxEVVlzAjsm29yb2LuBkt0kz8XjPzx
	j2XitMLvigrOsNUJmU/yVupDWUsb5b774+dzouY4fXY1DWKLfJ2fNJioN2xYsSsEJOm+lI2oF0e
	KmnCF7IldDOmge/BY5yO/laVxhRq88TqsKq4CP/b9ONOHLqI0dlE+xvnIJNMyklEfnJCrbdLWS9
	LGY1JmZ90A3dZawnjwjOIyws1+LuZaRfo55cp/f1NLfT9+M1eo9Gq7CXk0hU9y+ZDSzhQ8CKZQ+
	vT27UqiAj3GijDOCLI/BXy2ybuMGOoiW4M7GS+uGZ/h1Tit/GEKcg0o6fBB+E0h2LyWfvqtfqXl
	r5Hs4xM4/qEn7YvWviWVGyiehJJkkW8UU8pjmGQWaVWJUzaa90ureCJx67RXyXE8Q4YkOBgXEw=
	=
X-Received: by 2002:a05:600c:620f:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bc11e2c97cmr42404315e9.0.1796848455444;
        Wed, 09 Dec 2026 12:34:15 -0800 (PST)
Received: from localhost.localdomain (mail.stadtwerke-dachau.de. [37.156.81.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aaf2cbasm3446715e9.4.2026.12.09.12.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:34:15 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v10 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Wed,  9 Dec 2026 21:33:49 +0100
Message-ID: <20261209203352.199162-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209203352.199162-1-rolandschober1968@gmail.com>
References: <20261209203352.199162-1-rolandschober1968@gmail.com>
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

