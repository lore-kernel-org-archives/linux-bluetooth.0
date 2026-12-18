Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579324;
	b=qjcPKtuLX5kbTJQlS8SPsb7vzUqZiI8/euPf/46dhSEeKJHOlL8sDuWya/dLntXSSfPo
	 n12N8zKWW4F0LhQc+K4+6eTnTOBEvbP836/W4LDyME/Ciz+1kCUoygOVrX3k5EOmdCrIq
	 iN6NGnjPFsOAHQ2y+wDwJWQxVkxkMqFplgSKWtZGJg8cC3i99IL93vbJEk3GcnmsRiTG1
	 0eBqm9ZWCPcHPEHe3xeY64qVXx6jX74hVqsHeKpJDCIs5x6XBBl1L9FC4U3HQq23bPrAl
	 min3AIwfFSJnaM9UF0ghe2YBzJxO4L3G7GvznczKi7lKjqt/ZQmH9A/3TCYGABmYxUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=o/HV6KDbol+mA+imMwVV5OgH51DqSP3ZjyUcrelsJV0=;
	b=CMrZdqshib6dAe1IOuRwWTjgw2W6eaSFo0f1bGKvqZfvTWu4txU4arsDGPSPvXkl+4HD
	 ajdpZ07Vpb7zDSIUvc+9+5I1BTXaDUQgb3/8ZSL0Oaq/dbhWRzv01hzD9s15rbqvZQVWd
	 388lSS/vMArXTOCZcXMwPpjvhrjmboVROJktSXeAHEgdMIe6qZbAdgaGaReM51mYOAsH2
	 n0mptfXcSpCckGs82QvgPqAzAR2WYpPiknWkpUt2Ugg5Tczf2P5vkNIxJxZ9oVYUoOAV/
	 zHXA24o8moO+JZgojqy5R51218agV7powfrElSf1p2fq/wUdZ4OIJl8VxcOtVrcjTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=QxKI4zg9;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C876606A33A
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C876606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=QxKI4zg9
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b035644debso15511171fa.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579322; x=1798184122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o/HV6KDbol+mA+imMwVV5OgH51DqSP3ZjyUcrelsJV0=;
        b=QxKI4zg9ndMGVmR7rDHOKs8c44BF5ODzR4Kx6IU2pOHZvETT9lytIAkGa8d5CdbimX
         n8LQuNyAINyUIlwkkVZHhphvYQWG/7WZH938JNVlGeM+T1qdp26bAKjvul4PsT4O9RBI
         zxI9QQpbhnQslsSwChqLS03QZZBeIO1mr3ss4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579322; x=1798184122;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/HV6KDbol+mA+imMwVV5OgH51DqSP3ZjyUcrelsJV0=;
        b=o7/GJJi0Ed53purUgn85CmlZuXQBIgvC5Yy7qBJzmhJ3A3VKYAYV0D+JOugMW+Lmij
         za5IyeaUmImmdsdwOxANZ2MUGXNjx0VLy6xOcgwQ2pILOD2IWDyBRYlWyKHCfH92KCxe
         TreKK7qyAGFO1i16X9PWVAsKpizR/KWHbvAlFrxyD/XMCBF0nKe5hJuj++5jwyjA81FD
         Fo4Wuh40ZgfRkOqDq4/4huy+NiAiHJj3LZCBv/7Mpu2DHWLIWx05CVjAUJtyX/hPd131
         P3nbllNf+mudY4VKtSJXdU/+z6aRTfkxiJkbqa/+roOR2fopjQliocyrNT9cbEcj0u3m
         KNzQ==
X-Gm-Message-State: AB4q+uECKcIoqIlnU9gNjPWMBAryMpL+J4XAkAV0VVa6VpLRS8P076rH
	n1d+syBpbPGsdnuBTT1jP9KgiYjDj1Jt63IRSJdD8/fAlOc7vTdhtn74gqx7ERB/Sen4Pye1j2t
	Z6IKrwAvEMw==
X-Gm-Gg: AZFdTZe4Pt6iFm9D1S2hBl3VTrG9jqI87GvPZGW/Q28gaKwQCUeSlBm146gwwWtj6TE
	T8CeMiSgIZc9zVv8z2SLuIm6xS4Yy16enTmCUiTEHuohGpHtgGpfftk9612xK9wnUfok4imlb3P
	4UkYifTZ/liM02WPs4oDHCFHIZbg4rr5ExrmmrzRIcGn3kE+11R63da18vBKlycXFmjr9CxLBDg
	tMhV+QivN/N1ukkZZE+y93NSH6nE9AXKr31D901iRY+Xq8n+xp4wqcb3KTUFI0S1/5j+VgdCTyC
	U31DBLQcTvsUkTJ7AZtayrXmURSU2Cj3GiS1gXYeWQpfo6E7SGJoWFzTCbTIyM4+tkQvAlLBaGv
	NqT0f9myOc61NqUkwd42VQQ/fOvyJYFOWCtA6AwIZDhU45Tv6AVzhKMkD+Ro2cosYsgqCutrhCx
	g0vd9U+XkXzPMh8YTsbOZ6cx/WhusjkOzA0uidXAo74Nem1JrzPggJTCySgOiTd1orvyt1l2qN7
	qb8IsY6C5h0JI7Ym5kXGe/OhSKgTBqDmie0E+DzEPV8xvWu9hnJ5kjalXsFQ3/74cJEXmEu0TTD
	/GmflzRLunBxCu54SRMiLCsjFCqKS0bHaEWfM6ctrE8+OuGDXynua5Mr5g/xA50+Fo5C24jrmDF
	fFzJSaXDC3+rnqRpD4NLS2HpovQ38V/GB/3rpZswvsq7yNtVLJEy5/P4=
X-Received: by 2002:a05:6512:682:b0:5c3:35f6:bc44 with SMTP id 2adb3069b0e04-5c55ae9a9f0mr1398918e87.42.1797579322533;
        Thu, 17 Dec 2026 23:35:22 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5400dea38sm2294578e87.0.2026.12.17.23.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:22 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Cc: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjornenge@users.noreply.github.com>
Subject: [PATCH BlueZ v2 2/3] avrcp: Keep notifications when the addressed player stays the same
Date: Fri, 18 Dec 2026 08:35:18 +0100
Message-ID: <20261218073519.2712548-3-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218073519.2712548-1-asbjorn@hanafjedle.net>
References: <20261218073519.2712548-1-asbjorn@hanafjedle.net>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Asbjørn Enge <asbjornenge@users.noreply.github.com>

SetAddressedPlayer for the player that is addressed already completed
every player specific notification with Addressed Player Changed, though
nothing changed. A car (Tesla) then registered only that event again,
asked to browse, and never registered for a track change again: it never
showed what played. The player that is addressed already is accepted
without the change.

Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index cf67acef7..a2554910e 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -1866,6 +1866,14 @@ static uint8_t avrcp_handle_set_addressed_player(struct avrcp *session,
 		goto err;
 	}
 
+	/* The player that is addressed already: nothing changes, so the
+	 * player specific notifications the CT registered stay as they are
+	 * (completing them with Addressed Player Changed made a car register
+	 * only that event again, and never learn of a track).
+	 */
+	if (player == target_get_player(session))
+		return AVC_CTYPE_ACCEPTED;
+
 	/* Don't emit player changed immediately since PTS expect the
 	 * response of SetAddressedPlayer before the event.
 	 */
-- 
2.53.0

