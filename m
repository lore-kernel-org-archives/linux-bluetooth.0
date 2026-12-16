Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428308;
	b=iRspltqJbuzZ0Ro0lDV7uA0IKSNy5FEdr4JDqeWXMKVKrPC7hlVTDRPlv4HMgBO80RmS
	 3TlNCGsvREW+7s5I8CtycttJ8lrBdR/w1BsJiGlci9xtjs5jU36RVqoKneyEHWwvMMHw2
	 fnH4upnTHadNPlNqNgNW1R2Le+pLQnl4NxVv+DcyK5gQCFztH8kbcEvJGau30OQBIpg/3
	 lHbKrCWfuV5JdwR3CB7Z+ZWS75oxdgzdYwdl6AZOqH/Chc0vG/PmG20xEg3aHRz71Rg6u
	 NwgEpL7P5O3wij9jzUsWHl2wszRGQJkYmFWSrjqSpC/43Njz9xr9ggPjzQwfjcRnG2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7/qMXUh9w1765AgdexEmuqdv2BiuBxIaqUwdFbBQcyQ=;
	b=SYKpDJ5R/E6K58zo3LJlOyamj35GVwjVrV3oXOkys1Q9A8C9Gp3+kvjlEiq668/VM2WL
	 +KMhBr8ouybosLNJZTllb8EdflOrz+Ae01ZP9RJQWqehhSGCIOTbdF1ulaYtEa0rkRIXd
	 qa8b+TUDurNAg1+UHE93K0eO05gfjiKNURA0skX3yK5kRzR/c8u8jK38sm8MSFu3tmGy3
	 PkEqYdylTFEOALaGAnA3WYB4J6O8MWjjuo9yDMQPue6icm5ux2pnMXi7GsYYlTJfXwWut
	 rPJtCc+4BRJBjSGNCp2Vb+L0XLFT98hyEg9iFDxowyiylCKY2a8UVdjafCY5vSt+Jjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=JaKtfKOR;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE2D606A321
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE2D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=JaKtfKOR
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso17948891fa.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428306; x=1798033106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/qMXUh9w1765AgdexEmuqdv2BiuBxIaqUwdFbBQcyQ=;
        b=JaKtfKORXN1bYiW2E4lO0aZQwQ7TqcDV2kAN8mX//3HYNHBDMOuu0GoXlwm9wQerte
         XHN3dRMehBERzIa3H/ZhDquDUnd25xRAz3Q/XZAzKHITLY0m1pNqb+H7IYlfcF66aBrb
         8/bOWOG/m1oMqiD/+BqKWXht6O8+OvUpX43Bg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428306; x=1798033106;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/qMXUh9w1765AgdexEmuqdv2BiuBxIaqUwdFbBQcyQ=;
        b=XebfaS44Gwx2Rp76uSTduSjDQal41hCOTwVug5fpmPwBDjj6qtJOPMbCQsg/CRiw4K
         LlVt3OYGWpORs00e3CJOQ++g5GE3viGw+1INr85YERzbOCRp18z8utgTqkNfaLfugzA5
         b3bNM4zniph2alSDGy1Xdy4+uPl3EsycsnA69VPkA7NNSbv56sPm8z2/MlamTg9VlyC+
         I2QiYVDO+0cr9C1UT+0ikcn1pxWVv6nYT4S/ChPy8xywm33Fn0YZ7DCwlsK1TGK7zCGg
         kPLurGvwfcoYe4yzC2gqVa4jE4/9CV614fP4zclcP19k1AppvUHkonAFdunfVTge044H
         wyag==
X-Gm-Message-State: AB4q+uH9va2gdwDGpc1p06MABn0Q0SH4NGvKFHdvcShbSFjjJ6BSxdyZ
	Oz3SV1U2em2y3+uATdwZgNIgv3/EQb/aLziI1aD9fa6OgluEZdDWQR2wfZt2rQuNRVQ3Nn624kB
	EGC13euhEqA==
X-Gm-Gg: AZFdTZfcspkGIUcbnDpDvUpdZ2LIjp6K8K3x5mXPb/udSAWVsp1tXp14pyYqMOrWzob
	E3Px4aZ3cATEbva9m/hy7IibvIFasyTH/TGkq7uzQFErR+6v6zP63nbDahVAZcs9oUmz2Y8C1p9
	I383q8pJYTPsczGk1mzFQewhqPpr982GfRt+487yP7BwmussTDnh5YJ9+Qu3UBE97gHMXGSHYtt
	h9RFAYJwW3/dl01ChqZ1f7ZVKRD/nPdloHK9kKKb4gxLtu6umu+QFVgI+qgqqexhQ8J/kgKt+4Q
	ryGIDx7ZAhOu+7wrrAlD+/F5chE1/2F+7gNw2F4XDBqEI3TFBlRkWAauheshoYFQ+SWQ876IXf1
	fGCAp9UBSdJoVuDqBiunZdTYcZD97TwWQIdvhHBu5Ly3SADpPxPKy9NDr3AyEWiL1kwvb+IB2xM
	jabxB5bzhcDPG/Kt4k2xciLFPq7Ja1h88lSUeS/w5GrMMdPGxH1k9H+2V9pXv4fX7aC1KnBLeJE
	bEUCRo85eh0xXl+kBMioKgFSY6SVV4Lxc2Fsr9Hi3ZcSDe3fNjyky105fdiKjLaOajGFivFXQvf
	UuifoKaeN4bnfD3sQX5qGidwi7UOL/ZCeGC/gQPW8Y5iGesSp1oaHqTeCub267JWhHnomeCoQh1
	y9prt0UTFlDygx/Wa1WZ4DJDsbPvlR3Z7HdkooRQDNdsc6kkkaWwb5KzC+IJr+rxjwObbU6oUdv
	Pw
X-Received: by 2002:a2e:be8c:0:b0:3ae:25c8:dc3a with SMTP id 38308e7fff4ca-3ba071edf81mr6564241fa.8.1797428305889;
        Wed, 16 Dec 2026 05:38:25 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e34csm6446171fa.33.2026.12.16.05.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:25 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Cc: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjornenge@users.noreply.github.com>
Subject: [PATCH BlueZ 1/2] avrcp: Keep notifications when the addressed player stays the same
Date: Wed, 16 Dec 2026 14:38:23 +0100
Message-ID: <20261216133824.4013567-2-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133824.4013567-1-asbjorn@hanafjedle.net>
References: <20261216133824.4013567-1-asbjorn@hanafjedle.net>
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
index 8e60ca670..17f553c1a 100644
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

