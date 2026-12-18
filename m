Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579330;
	b=3KSB0ggUHWgpnNXE0MAL8nt8wmiOTsd05gGZG8ZD1ST8FOJnIrMFTMkHjTgxTCUKbBeB
	 DsgtsXJmHa3F/creHV294v+Cso8hNQgRCXEceWhgBZPiUtXRvSDCD2uh2hlgUu1MB22P7
	 jLrMi65T7lfUTTOBzikvcss7Zqw8X9/C6b7y1O/BxZK8/rm01zRNbIri9O7r8TSMxE/ck
	 NuBSzhlBlllBh700SXM4nLZapuyiXnYPxf1oQ0gfREx5YrWUeEWjxfVgf0gDhP25kicBF
	 zuU4LyWkBB7fec9HKYIo1oyqKW6mymV6rYcIDa45T3AnIWvg88wPGinKUPweeMTXeTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=isvCoJ+BZAizwRgVwMJwAonZpwJlYLQUrnD4ZNGo+AQ=;
	b=bJrTcxcIGzSyErh9uPfTeVrLbdYS3Z/3pnIE8iAtrc9EFb9UBkdQwowATeaGPQc52D0c
	 8BTbRxFKs8Hp+YSEzfRnNja1aXut/KijaEMmoaWjUBCrL3S2tZr2PQGX38Lj09Sjza6AH
	 b4AGT5hVEGj6Hi1sjRFj9kjqZ+9A4KRRBhZyEDty+H87WatEgylTUr5WTdaRCdDWn3WV2
	 VjjNtP82MhgBXv0iuboi79aZSzozb4QKnToHsnpsBf33nl9kaUwv4ibJmLEuTutWjRsGa
	 0G2qdJ/ItC6fx1GCJLpuxhUyzDlLcGc0Nc2d1X731syd8y7AWAWIJxhcSKl4vT2aIYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=JObUDM8g;
	arc=none smtp.remote-ip=74.125.230.69
Received: from mail-lr2-f5.google.com (mail-lr2-f5.google.com [74.125.230.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CB1606A334
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CB1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=JObUDM8g
Received: by mail-lr2-f5.google.com with SMTP id 38308e7fff4ca-3b8f736d041so9926901fa.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579328; x=1798184128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=isvCoJ+BZAizwRgVwMJwAonZpwJlYLQUrnD4ZNGo+AQ=;
        b=JObUDM8gzE0fqj/Cid6nfMimfgmYvJNESZ4R27r6hD+5KjEymhe0dugK/+IHNiS0et
         sjrol5OpnW7py1uPQpQKbXbVx0ysAPyZLLSuKOtV/Q3KGA3Z7dOlTlTDlSZis41T7FH1
         /rDhT1WxFUg4HOGH7sxdpLXnmsxOVX4bbd1Ts=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579328; x=1798184128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=isvCoJ+BZAizwRgVwMJwAonZpwJlYLQUrnD4ZNGo+AQ=;
        b=GKu5aRr2O9h4EWXcFYhXMS0VrXaCKWuBPZo27l5H0T3Y7EC0nRKmtSegnNWFQ0r+Ou
         HcZtqhvTa1MkTE/HT8yq82DJ+DQXox+BkzFnpYhujK9WLIMMwB6HSSmkH2RmiW8yoG1F
         NiP7pjZ2q2cDqDudBYT3IJcFAaNEDpHkc5Prk+LL+Ify91dPjjyKoJMl6oOtISS5F+pO
         yLQbCDNKP/bHzdofIiZDHkMaHLv+W88mMMEkrY3rVywVz5V1o6V4zvSKxZexbY3Tx0fL
         VL3N9zHIr8ZqwUXBZIzNsd086F6YWaYtyK5FEgMbp/6X30+38aAXpTc+xpC1imn+4j9D
         OCPw==
X-Gm-Message-State: AB4q+uG7wals23/gJBWiSgq3BZ0u+Ej3XO0+XrK0URVGqDLbVHRxb4wG
	Q0pEC+shKfpfG+4atooLs57arcjAsN6uwnWMDt6neztxabMvtPZeiteFPlr0TNXn/HZWi+m7ACn
	6/JLVA5KGrB7k
X-Gm-Gg: AZFdTZfam0AyM0BCP6H/ndKqHoE3ki0Q+BF0cr/qpHgDbnAeWnKTvfF9RZqhKmskuDx
	XXiO7KTIXoIoLlsgLg3/AJHoP0yPZqUZgaUrm/lQYfj/RSnV8BQFxHEgEA2h2xdjTWGcMabXokE
	LyPSrScX5a2sGYy3Jm4AQo6a2xI6BMFTjucVQNj0uC656ohrXINnN3mBCqCjz93RnPVssMp4qLE
	e7zq9OuV0H0ZTx5edhpq+2N5kWgDG47xFGM9r1GVe5N++dRI9f1/m8pXgoI5EhuC9/cmZdPzKv3
	59VlnNmZ8uxJLPNUrfxCYM2CA81tJ2g61tOlr7kvcQwByGBXhZJ7wdPLD6CMTcj32uPy+mUA6S+
	dUcwYROk6uXXUnVaqca5prRLm/kwchr0ILSYT2blIfGKhlfeGXLTZY5o1Qds0RmwVxfyYDD9vte
	0kPOw8HTuaslm3TUBuKpVR/O2nKo5CQZzGOArr6FYSByPWhbxQJGUalF0HLjKRm6kl94tDGsvz/
	mBxjEW1A1RW3or6ct9yLnwaPB64pXL+cVc5We1KyeDNQYm5rma7qClNEyu5E5vjS+sO3Eudj9TW
	P3i2AafUNHpL1/6JS49UJyDZBD5gab5Tnhp2aFasJGL9nItFOD6LGrsjTsyIOih2kfLB4685WM3
	tyQaR0kM7AJEL5TyuvXGMMPDw2J4RUUMKW7l+taOMfK2c8159rVrBmFE=
X-Received: by 2002:a05:6512:1081:b0:5c3:b41c:dbdb with SMTP id 2adb3069b0e04-5c55ac847c1mr1159801e87.27.1797579328057;
        Thu, 17 Dec 2026 23:35:28 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56d5ad75esm249976e87.35.2026.12.17.23.35.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:27 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 5/5] doc/org.bluez.Media: Document mpris:artUrl of players
Date: Fri, 18 Dec 2026 08:35:23 +0100
Message-ID: <20261218073523.2713073-6-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218073523.2713073-1-asbjorn@hanafjedle.net>
References: <20261218073523.2713073-1-asbjorn@hanafjedle.net>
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

Document the cover art of local players, served to AVRCP controllers,
and that bluetoothd has to be able to read the file.

Assisted-by: Claude:claude-opus-5-5
---
 doc/org.bluez.Media.rst | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/doc/org.bluez.Media.rst b/doc/org.bluez.Media.rst
index 1352a822d..90540a1ac 100644
--- a/doc/org.bluez.Media.rst
+++ b/doc/org.bluez.Media.rst
@@ -91,6 +91,14 @@ MPRIS 2.2 spec:
 
 http://specifications.freedesktop.org/mpris-spec/latest/
 
+If the **Metadata** of the player has an **mpris:artUrl** naming a local JPEG
+file (file:// URI), the file is served to AVRCP controllers as the cover art
+of the current track (AVRCP 1.6 Cover Art). Other cover art is ignored.
+A controller asking for the thumbnail gets it if the file is a 200*200 JPEG;
+a larger one is served as the image only.
+The file has to be readable by bluetoothd: with the hardening of its systemd
+service (ProtectHome) that rules out files under /home and /run/user.
+
 Note: If the sender disconnects its objects are automatically unregistered.
 
 Possible Errors:
-- 
2.53.0

