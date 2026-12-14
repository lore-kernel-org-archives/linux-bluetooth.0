Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269315;
	b=4U27aEC+ZU7SJNyerqEd/atyPaPVy/65q69RbV6UvyFnAHRFztgnQI0LfZ/Uu3K+G/rR
	 tTnnBxnci8PADwLBkSVg8FsjYuKZjrsFTfde0jIb4iFQLTwKdsm3bpJDEWRDNWf1MZ/8e
	 FHoxzgg5Uw/GpKs08b5rj+nS9baztVPtuMTky0ZneCVBUmQxZDpkzgYLO87PqIaamXEwG
	 9+kfZeP+bXX+CEQ+yk8wbi/evm/FkT05sOoAVKRBjkQ00F/c7R3YNOQAq9suif5CV3z0+
	 M550CkNHXuH1MJAmGPKph4SA5LZVCY7NsOruB7F1TSsLnqV/F6CsPRmedj5s5FNm81A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mdf9ooi44XCabfOjLm9mGB0lymwuot39nHZK9xc6n2A=;
	b=hwyJ7WEoqPjaYajXanqMvuWrv2eXbfBWYp68viD4VykLAa1i5dCRTc9m9+QE87la5c/H
	 cbhUmgEoj5E4LQ2SzotPJXs9/Evlhluvxx71AmZjq6UWF5BnfdfOdrYSG4aGBdXcKvMuV
	 QU2C95VVabRBBe6mV4jpe3H+ePoxYWrIM2zuia+MBfQcDq+TWVg6YuQFuXND1DYBe//ho
	 htWQd4BVvK9LHaAjpaS/7blTX6WI8V5lS7qHv402DDWCguypUFEnwC32YmKxqOBjRg0zW
	 xQuLV93W27s4B+nNk33A9HtL/IWoU19/KgqiNv+D7YimvNVdTqEihFGYvHtkT4zznjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjXcheze;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED6C606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjXcheze
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f039516555so1108450e0c.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269314; x=1797874114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mdf9ooi44XCabfOjLm9mGB0lymwuot39nHZK9xc6n2A=;
        b=bjXchezeb4+FIsNFIP/kqTb4AY7HnmqwoRX3imQQ8YQTq6A3QF11t6pO0wvYP0/G3d
         7XIyjBsdy9/QE45nWLpwR+7/yIoe7ZEuAboBF/kbMADIhcJPVwgoKeCr7NWf2g95lkE0
         kZmq6NezFSjwYVHtZMpWIqsCXT+/6GI2CYU07TDlStrapRM0mQmt/x1HvUMNsy4Z7H9Z
         O+TWeO3br4VNl6+AMogyvF++nIQlKFp8Os7/pWG05ncMnKa1tqkUCBLBWNpXe9hrjbOx
         wrfWMG+/IT+N9C5OG/IjUbN5h0sLZyUZrCrFUBCcfW2GT6W5tDGGhd3qO60mUfikjC5j
         nEIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269314; x=1797874114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mdf9ooi44XCabfOjLm9mGB0lymwuot39nHZK9xc6n2A=;
        b=A7BdscX/5goz3OgPean8iP6Gg3LXWl0cLxJ7JYJlz9tydERgnxHNkoAIXTPJkhGQCn
         rIN6Wvezit1emfUpr7itHp8qvAkkdhg1AwDlKLi5IUTIShBCYu1LqeTje/emdTPuyr4z
         ANlW+d+mjLI+yxDALjfxMAfjLHLLFrK39bSedl1ZDLixwTTu8RaMjki31B1UXrApAqle
         irEWwuioXVeEdF/XJHy+SjDClMedPnBtEs7G2gSCQ6f2q6Jc8c1d5mM3/w1UnzagzIKn
         G7rogfmj8r5liYeSz9G4oWbQIV2FnVwEYQuWi16WYTqXCbGG6rURjtZG+xAOaVYC9xtO
         O72w==
X-Gm-Message-State: AB4q+uEfwYweYQbUpxHZXJxwW7As3qnphpwiu5ZcXTSVJQIR7qkFKcdd
	sqzSZFcsF4aoMv6zHbQr8c7rY5Te2v93eftns+iZn6GRXbsnFUECO65ponBZfRW0
X-Gm-Gg: AZFdTZd6hhpmjnIw8uq4SP6XMN/0iRWQEvuBQoqJacasMh3g9VXDyfB1Rfo6u48NPTk
	IrKZ3eIeLu2Sc0GrC4NXxtCWgTh/8HDi0NTbQEmEO7mYjx3D9phaQ/lqnqOKgiUwBrBGLsUsU72
	wQrp/xg6BS92ZidLqK3CGjLp8E9dETpbHI5MDyFJnKGN7hcR+34MDhAgR8JC+/0IsuftfM1QIkt
	qS20OVVm8BbuaG/UkqzHTLFreXU1P2d1FoqjPbNQc9mW+UwwEl2GL/0YkOZfTcbGa/rRYCsyiPf
	4+dF8Wp//J4kZ7hk3eQaDxH4oNPqY21ri8FYGDgDF0tPBjL4b03mS4b04kugj9TuTGtKh4B4wb3
	CNub40oo4pkfYvnwE0GDAziPr3bKHeuHi82lpPRHuYAUSH3SIWf6oC9DwgnsJ1QJQUU2BWA9RdH
	28CiDuIoHGNVSNghRgglyA972wsALgz7ATrBEX/LIB6FOYGJYh7u1wgZGkJlfmi1oVdx6nAbRbi
	0/hGgsY1N9B/66G8mUOTJI4zRHCqrEunGkLKeBaYySNfTf4DhPAQrqqQWD5tcGzkJg2Ke02O6kP
	Ag4A7whvbAQi39nWaHhnmowu31hh3YRTRai8GyPjzzBuTNAvCwi/mgntTZJzLhwUhBWo5sWScOc
	0nW/f2Rs8p3W2N/QdOrBE9fL39fzKLLcHiL22PlOLRp4UCIg6ovXPXng=
X-Received: by 2002:a05:6122:e265:b0:5f0:3994:6311 with SMTP id 71dfb90a1353d-5f18022edbfmr3576736e0c.18.1797269313943;
        Mon, 14 Dec 2026 09:28:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17de72651sm1869484e0c.1.2026.12.14.09.28.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:28:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 1/3] doc/org.bluez.MediaTransport: Document Broadcast Sink QoS entries
Date: Mon, 14 Dec 2026 12:28:20 -0500
Message-ID: <20261214172822.1053639-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214172822.1053639-1-luiz.dentz@gmail.com>
References: <20261214172822.1053639-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

The maximum transport latency and the retransmissions of a Broadcast
Source are not sent over the air, so a Broadcast Sink has no Latency or
Retransmissions to report.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/org.bluez.MediaTransport.rst | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/org.bluez.MediaTransport.rst b/doc/org.bluez.MediaTransport.rst
index e50ec3f200c5..1343bd83e846 100644
--- a/doc/org.bluez.MediaTransport.rst
+++ b/doc/org.bluez.MediaTransport.rst
@@ -332,6 +332,9 @@ Possible values for both Unicast and Broadcast:
 
 	Indicates configured transport latency (ms).
 
+	Not available for a Broadcast Sink, as the maximum transport latency
+	of a Broadcast Source is not sent over the air.
+
 :uint16 SDU:
 
 	Indicates configured maximum SDU.
@@ -358,6 +361,9 @@ Possible values for both Unicast and Broadcast:
 
 	Indicates configured retransmissions.
 
+	Not available for a Broadcast Sink, as the retransmissions of a
+	Broadcast Source are not sent over the air.
+
 boolean Desynchronized [readwrite, optional, CIS only, testing, experimental]
 `````````````````````````````````````````````````````````````````````````````
 
-- 
2.56.1

