Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480263;
	b=HiByjRRO29S+VlcWGF7AA5ujcY3b0mjuRwM20WiW5I97gfcjl5lmnCyIQYj7xt0yBqVh
	 RyzRwDsjx6Skhju8OQAfKhE8B0MzD5bPYoyO350uk6JSF4awuCqW95KarKxYj8Xn5TVgG
	 Y9QW+iYAJ0JaFp9MGqgBrVe4wRh7kywVP7FBXKViwazm0irMKo2qEaCr2cLf9AW/igQ0O
	 r1NoKfEUxPni08b+zSQabfjKCoYpduBkx+qfMlIGrj5SXK0BOPl2JWsaU6rzLz7ZpxvgC
	 AgXXmI4WgRwCAPQZfcGxzyNAHtRfOG/E0omLKPwCxHZpgavNlkZVWJpZu/le+HntOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B1lX2I/5gw21FK3bYJduX9sqPAEAx/AOzDbZQBm4CeA=;
	b=W8myrZ7fJaU315c4j0uaiyuxYvXspsQOf9+p91BTB8IqYvD6S82HGgGXoggD0jwI7gVL
	 dXnqgcDHYFtx1jo6sJncGnWDYiB9Lwdg1OR8zX7T8ZbPQhnpDhfE7lGBoS/9Lc7ZVgwuH
	 GhsVl6d7IcnEuPR8IfJmKr/NlEcdtobK5QwPwZz6+V75aSNCJDGNBc4CVQ8m/IOCInYoC
	 g1hPAbn0/Q3Mv7FLPGem6b5sBoGlgnbaxhbxDOfZgceEXf9h9XEofmyEgoBKip9AMY5Bv
	 kKWPHZgWxZ6cTRdUC/cIgEtCbgFvCi7HTDKtDQcWOONAKqVKj7EUWVAk3aWwCEhbWSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gHN/VVGL";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C563606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 17:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C563606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHN/VVGL
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so40700835e9.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 09:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480262; x=1799085062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B1lX2I/5gw21FK3bYJduX9sqPAEAx/AOzDbZQBm4CeA=;
        b=gHN/VVGLvH4PLO0K61sptG+rlpytbI8WqGQJPQkDQp80hKcYz+gskNLgBRjEKGhUQg
         PJJfgQog4k0No6rjKv7MA7caNTtaotTcjmsbz6WmbGoIGZV9muoH3QdGZzaZRYgVk8sR
         zcL7pozWx+gyLRZNcXn6KUXqdE2SwruBMn7b/OhU1wUrA+LPq9wLDdprlfPZoIDxNwip
         2hNN1zif8M835DuIy0hwwRI7VHMMoML7Ze/W6hnzKRfnRS6INOKPVP3KklmrE1bKODiE
         0305cIjFFyvaaoc5IJF3CWOngdBSQcgiFrTu74vCvcmrQbZjt2j5V1UYyQer3mK7R9T4
         7CfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480262; x=1799085062;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B1lX2I/5gw21FK3bYJduX9sqPAEAx/AOzDbZQBm4CeA=;
        b=jX4pIDrNTrwHr+LRCaqfejHllsAz13mjgvAYk22vksjq0amAiSJAhZg2HPRDWBEP6Q
         bRGRIj4e8DNTOL59FVy8eVm6TkugFS3hFKv5trbAV8dz3PhhEXqGkW7sk6qlscNcvSdT
         kV5tI0x7bIa05BRTvqYRslY9TmKKrmtj2m0D3lamLvoCIXygLdKb6pVkKm9oRbbsVo1N
         NxkIUGzMEzmMFCR9kjrzUNnWjSy8G8RdRL63eZvfX/MmS6QxqPy5rkLlLQNQQvfxcbJH
         RzIJbi/tCKciCPqCnD5Xxb2PI763C/aIdu5AIyoVH1grMan3AdSZGY4Zq7wbSvxgQuc0
         78jg==
X-Gm-Message-State: AB4q+uHc7XxF3UtU8N7NwNaKZjKdUZMVwn0Y8ZuL3L14VLgb7CvVzXOT
	ZfgHSvjbFJO07qXyruBo++Bb94EwxuI8SGpGBugZfeFvbDey6CJaF8yB/I3bk30ivhhMEgZc
X-Gm-Gg: AZFdTZctq92W8FkVEQItwUAkFcBrILIjdsfy3B/KE5GHSjSeJ2N7GpxpYlVkgcki0z3
	+cPtHvgV0zuhmoVj3HmiMk6Rrvm+HWsQ/ubwGLQ49FIF4QnX4AxydPFGfHGzFKrTAcybeWnzEEt
	tOwIH2zn2zXULzTUczxo73DyXV32ScCXuK2ysLLr7CkPe1S5vhvlA1eU47QcK9RdS0uRRb/OiIB
	p1hET8ISObL5X6zWTb0G8frCr/2/iZjFCpP0B8dVyoBndPssFuBiuVyaTdYG9GWymVB6MekWLm6
	qfbZNspmnF5TVbyISiXz1Hnb1x2PexzYp3ujbsfXqLJwXTfa60VXrAx85r58iC+Flxka5Dy5psu
	7tTrE0QRT245+s6qroetaeKLhH54j1CE+pNtXY+Byw+FOCiEdmTySpkeYOcj9G/uM+4goJqF5AE
	ccLEFYKCgxmbpEEnlsISm7BDHejEahl7QN8PfkgJDTS5tHADsgCAbuY1HAVQwyuoYcy5ufryI35
	77X/YgRh1p7BjO6ca2ggy8Dt+Vj8/Tl/jOuzrAxh0zxk4ChNrlGZAITPAuTKFJKwpCllxRmjyhv
	ou25dn+be9NT7KAOSSoHAE0w4cb6gte5ACOFGo/795qi8ZDWRJ2x6zzyTintma5vvsr6F0EWOQ=
	=
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr343143075e9.27.1798480261404;
        Mon, 28 Dec 2026 09:51:01 -0800 (PST)
Received: from KFsFedora ([2a09:bac1:1e00:8::5d0:2c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm733366465e9.4.2026.12.28.09.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:51:01 -0800 (PST)
From: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: [PATCH v2] Bluetooth: hci: Ignore the sync handle on a failed PA transfer
Date: Mon, 28 Dec 2026 21:18:06 +0330
Message-ID: <20261228174853.699336-1-kazem.firouzmandi@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When a Periodic Advertising Sync Transfer (PAST) fails, the host
must ignore Sync_Handle (Bluetooth Core Specification, Vol 4,
Part E, Sec 7.7.65.24).

hci_le_past_received_evt() stores the invalid handle on the pending
PA connection and, if processing is deferred, on the new PA connection.
Rejecting a failed transfer can also terminate an unrelated sync if
the controller reports its handle in the event.

Guard both assignments and the termination request with a status
check, as for direct PA synchronization. Keep the existing failure
notification to ISO.

Fixes: 33b2835f0b7e ("Bluetooth: HCI: Add initial support for PAST")
Signed-off-by: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
---
Changes in v2:
- Restore tabs and line breaks damaged by my mail client in v1.
  No code changes. Please disregard v1.

 net/bluetooth/hci_event.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 31cbb4031..362819b99 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6830,13 +6830,15 @@ static void hci_le_past_received_evt(struct hci_dev *hdev, void *data,
 		goto unlock;
 	}
 
-	conn->sync_handle = le16_to_cpu(ev->sync_handle);
+	if (!ev->status)
+		conn->sync_handle = le16_to_cpu(ev->sync_handle);
 	conn->sid = HCI_SID_INVALID;
 
 	mask |= hci_proto_connect_ind(hdev, &ev->bdaddr, PA_LINK,
 				      &flags);
 	if (!(mask & HCI_LM_ACCEPT)) {
-		hci_le_pa_term_sync(hdev, ev->sync_handle);
+		if (!ev->status)
+			hci_le_pa_term_sync(hdev, ev->sync_handle);
 		goto unlock;
 	}
 
@@ -6850,7 +6852,8 @@ static void hci_le_past_received_evt(struct hci_dev *hdev, void *data,
 	if (IS_ERR(pa_sync))
 		goto unlock;
 
-	pa_sync->sync_handle = le16_to_cpu(ev->sync_handle);
+	if (!ev->status)
+		pa_sync->sync_handle = le16_to_cpu(ev->sync_handle);
 
 	if (ev->status) {
 		set_bit(HCI_CONN_PA_SYNC_FAILED, pa_sync->flags);

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.98.0

