Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912090;
	b=k7/ew6YGc4ywglYcqpWcde2HgRWyPRGmqALLCkMZ9O6dCgGHNYKpCnLmROfECAoA8cMZ
	 2fRwZX4CuQ3gHoBBCNMZrBcOF9e+zotz1vCBLY4r6gLBsfuqdFavxVhg3SNBhwpPsRDjh
	 vtDVJua7WABEKNvmBZoVR0wYiDOyhWmwdKWfQKZGa1omyFsLqXq9aYU5fQWxcnMEimahe
	 T6zTtFGF0+u1d268WDBQR7dsyKAJFt0944vAq9uKI0NXJ+THogoYNkWC/Q6rkMejg0J7u
	 MbW10uXLM97lGIudVcuniPIF3xUTYKCDgEk1qi8R3OGnyZxLHMCR7arhF8e229sGIbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=2ozrfrCFhiv7EKK+Nd7y87FIZZt3aazLi6GJBjD7RkUVpgdjhA5atUEDV9QhrZRrEoON
	 k91k2qwLFZbyLIGiTle9DeB/eyIK43oVybsnvold0cu/hARQjK7oIdop+uOSGlL+AqjBX
	 TIsHjW0wqrNLuUyDlNGziuX4CcYBlHjA1Dhrg/dS3sWBvOW4DwsrBeg3WcRcrP/tQIgwH
	 Uex0sxEhpWuoZUu8y3yZAwvYIjdIAB3w4cOuOjWSqKlaI9MLlW5sS5ztkVsyN7Fperdii
	 BeL2NOD84mh34xepcd79tCItNmn0OjZLtp2s+7cgc8yPotTPu+mrNVNuxU+E4w0nVzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLdAOFzH;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44026606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 14:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44026606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLdAOFzH
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so2508565e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 06:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912088; x=1797516888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=MLdAOFzH+Icsvh9yL8Ydg8hJIfSMsTO/6QQ8SeJZMjkTj2qNEwiTlo2fxljXT4k7l6
         /gOOXRZtQJCfhrzCyPgDheRzqmj9UwLBgP2NY6u+xaPqD/DTIh6b4BH5JWey1ovBQpJt
         E9P8M/15negXPlpZxbVPXg+fQ6WUFJQumkCC/CGwFm22kI5/XD30/Cg26LeZP1hLBGD8
         NIxvo5gIL6KVfPsGRshl4q7eIo8UQdkvlcgLp8LdlF+FvyAIvy8/Tdu/8EmsNchLFWKS
         EAN0Glt1JWUeZbYB5aibb1vukVNFXqj40Y71Kaffk6Lw0rJAZ0HMAqPhDZAnTzh9MRgp
         Dh1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912088; x=1797516888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=AMGAIm9ee1S7JZkxOHaCD1V8bR+JK8uw06QEPvWJ9U0Y6Zo/B8L2jBdfosRYxKc+k4
         WNyIOvwthcdEhyO3FyKdXNqx9rZ41NyHsS8Jj0YqNj2AvigGFyg+XBboqMDw2OhjXqpf
         aaqAAdGyN8cvXyQndy+k/E335k7D7iH5K+3up0h2l5zp3PbWxVEqP7o9AVZVIAs9XTrs
         ctO20puHZ72Lz1jeDJ75fgJfISX+C9wN25BiD/MVYpvkA/FKyNaWZsrsqEZMp6DxmglN
         XEYaMSjnfS0EHSF1f6T5hSI2/H4SLSUIeAOhIWOlitl/IDPAJaXihMB6yLM07ku5p5PR
         44Pg==
X-Gm-Message-State: APuU4Z+oIfRmw7cC2p/g7O5VsHhToI4ZMn66/Du1S6OmAPSVlFTAuFMU
	Eqrno6qC57D/G1w0pJj0yPc3YYNUcHmjiqFyVysqRtl1lp4wSt2b9aOxXcK3phxGUGI=
X-Gm-Gg: AZFdTZdPZwdWhkc8/FFqqeoMcbFVu5u3yd60HDhB/wlJhtfCR/Tyfcg2BIFmerXP1Ic
	vmOfsNEEl0p5tEzJ7QHNxBZqJk/8Z5LzodpPD9KlA9HTzk5PtkimW2xCzueQrVnpCIcksxAjZQ/
	FpaOyehT9iERsWAd0Ar6JzfWdOCOuYyH8f3WRUfn/mWiEzLYg3asIYvZ8WkdM0hGaR3ATGVh3cL
	VqSkecOAo1M0nwox+W1YERA0LIVYgnb2GHzVma0+ja+k0gQ9w3Ho26CI6BJQlrYakTG5JIbRiOE
	b2jCw9OYPQLvSSKdU5mdCHYqyDK3EFsP2TM8PEQx+RtoCIzXuzGJsvWWJCdRc8Pa1ucTDCezIzj
	h1qbDyyxfaa0A8tJtdqhJ9FkVFdjqXi51nM/BLbBFF+yqAqdGjY1je5oLh38UHMAWiZAPMsbpUz
	YxWy4JbQrIYJMiPqSybFWM0KZsVAWYBtDDlsXaelNmig0bfVP0TfuZIk9zbToQb/SuPWlorl1Zj
	fCb4BXHqLOihsMYWoyTsJOtvRjyuynOQJblAweQP00XayB2J/WiUQ4otDQFku1V8Kww1jbOngCd
	dOUWlw6q0lpbigNCNqWRZIDmJLZsJphWOG8=
X-Received: by 2002:a05:600c:5343:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bc11e2c971mr58988995e9.0.1796912088283;
        Thu, 10 Dec 2026 06:14:48 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm63033165e9.9.2026.12.10.06.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:14:48 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v16 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Thu, 10 Dec 2026 15:14:24 +0100
Message-ID: <20261210141427.878046-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210141427.878046-1-rolandschober1968@gmail.com>
References: <20261210141427.878046-1-rolandschober1968@gmail.com>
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

